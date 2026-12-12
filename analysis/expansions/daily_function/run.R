#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(metafor)
  library(ggplot2)
})
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) <= 1)
out <- if (length(args)) args[[1]] else "results"
analysis_dir <- "../../reproducibility"

trials <- read.csv("data/trials.csv", fileEncoding = "UTF-8")
d <- read.csv("data/contrasts.csv", fileEncoding = "UTF-8")
anchor <- read.csv(file.path(analysis_dir, "results/audit/tables/cdr_sb_timing_inputs.csv"))
anchor <- subset(anchor, analysis_id == "2.1" & clinical_week >= 76 & clinical_week <= 80)
stopifnot(!anyDuplicated(trials$unit), !anyDuplicated(trials$cochrane_unit),
  setequal(trials$cochrane_unit, anchor$study),
  all(trials$week == anchor$clinical_week[match(trials$cochrane_unit, anchor$study)]),
  all(d$unit %in% trials$unit),
  all(d$interval_method %in% c("reported", "from_p", "welch")),
  all(d$comparison %in% c("matched", "instrumental sensitivity")))

primary <- subset(d, comparison == "matched")
stopifnot(setequal(primary$domain, c("cognition", "global", "function")),
  all(table(factor(primary$unit, levels = trials$unit), primary$domain) == 1),
  all(primary$instrument[primary$domain == "global"] == "CDR-SB"),
  all(d$domain[d$comparison == "instrumental sensitivity"] == "function"),
  !anyDuplicated(d[c("unit", "domain", "comparison")]))

z <- qnorm(.975)
reported <- d$interval_method == "reported"
from_p <- d$interval_method == "from_p"
welch <- d$interval_method == "welch"
stopifnot(all(with(d[reported, ], lower < estimate & estimate < upper)),
  all(with(d[welch, ], active_n_at_visit > 1 & placebo_n_at_visit > 1 &
    active_sd > 0 & placebo_sd > 0)))
d$estimate[!reported] <- with(d[!reported, ], active_mean_change - placebo_mean_change)
d$se <- (d$upper - d$lower) / (2 * z)

# The pooled EXPEDITION paper reports adjusted arm changes and two-sided
# contrast p-values. Invert the printed p-values for nominal normal intervals.
p <- as.numeric(d$reported_p[from_p])
stopifnot(all(p > 0 & p < 1), all(d$estimate[from_p] != 0))
d$se[from_p] <- abs(d$estimate[from_p]) / qnorm(p / 2, lower.tail = FALSE)
d$lower[from_p] <- d$estimate[from_p] - z * d$se[from_p]
d$upper[from_p] <- d$estimate[from_p] + z * d$se[from_p]

# ENVISION supplied descriptive observed changes by arm at week 78.
v_active <- with(d[welch, ], active_sd^2 / active_n_at_visit)
v_placebo <- with(d[welch, ], placebo_sd^2 / placebo_n_at_visit)
df <- with(d[welch, ], (v_active + v_placebo)^2 /
  (v_active^2 / (active_n_at_visit - 1) + v_placebo^2 / (placebo_n_at_visit - 1)))
d$se[welch] <- sqrt(v_active + v_placebo)
welch_margin <- qt(.975, df) * d$se[welch]
d$lower[welch] <- d$estimate[welch] - welch_margin
d$upper[welch] <- d$estimate[welch] + welch_margin

stopifnot(all(is.finite(d$estimate) & is.finite(d$se) & d$se > 0),
  all(d$lower < d$estimate & d$estimate < d$upper))
has_means <- is.finite(d$active_mean_change) & is.finite(d$placebo_mean_change)
stopifnot(all(with(d[has_means, ],
  abs(estimate - (active_mean_change - placebo_mean_change)) <= .021)))

# Keep native active-minus-placebo effects and add benefit-oriented flags.
d$favors_treatment <- with(d, ifelse(domain == "function", estimate > 0, estimate < 0))
d$ci_favors_treatment <- with(d, ifelse(domain == "function", lower > 0, upper < 0))
d <- cbind(trials[match(d$unit, trials$unit),
  c("trial", "agent", "week", "active_regimen", "analysis_population", "sparse_terminal_data",
    "pooled_subgroup")], d)
matched <- subset(d, comparison == "matched")
function_rows <- subset(matched, domain == "function")

sets <- list(
  all_matched = trials$unit,
  exclude_sparse_visit = trials$unit[!trials$sparse_terminal_data],
  exclude_sparse_and_pooled_subgroup = trials$unit[!trials$sparse_terminal_data & !trials$pooled_subgroup],
  clarity_and_trailblazer = c("clarity", "trailblazer2")
)
directions <- do.call(rbind, lapply(names(sets), function(name) {
  m <- matched[matched$unit %in% sets[[name]], ]
  f <- subset(m, domain == "function")
  data.frame(cohort = name, analysis_units = nrow(f),
    function_point_favors = sum(f$favors_treatment),
    function_interval_favors = sum(f$ci_favors_treatment),
    function_test_passed = sum(f$ci_favors_treatment & f$inference == "gate passed"),
    all_three_points_favor = sum(tapply(m$favors_treatment, m$unit, all)),
    all_three_intervals_favor = sum(tapply(m$ci_favors_treatment, m$unit, all)))
}))

# Pool CDR-SB and daily function in parallel on each exact instrument-specific
# trial set. Use adjusted effects and omit the two sparse end-of-study samples.
pooled_function <- subset(function_rows, unit %in% sets$exclude_sparse_visit)
instrument_sets <- split(pooled_function, pooled_function$instrument)
parallel <- do.call(rbind, lapply(names(instrument_sets), function(instrument) {
  f <- instrument_sets[[instrument]]
  g <- subset(matched, domain == "global" & unit %in% f$unit)
  stopifnot(setequal(f$unit, g$unit), nrow(f) == nrow(g))
  do.call(rbind, lapply(list(f, g), function(rows) {
    k <- nrow(rows)
    if (k == 1) {
      estimate <- rows$estimate
      lower <- rows$lower
      upper <- rows$upper
      method <- "Single trial"
    } else {
      fit <- rma.uni(yi = rows$estimate, vi = rows$se^2, method = "REML", test = "adhoc")
      estimate <- as.numeric(fit$b)
      lower <- fit$ci.lb
      upper <- fit$ci.ub
      method <- "REML with modified Hartung-Knapp"
    }
    data.frame(function_instrument = instrument, outcome = rows$instrument[[1]],
      analysis_units = k, trial_set = paste(rows$trial, collapse = " | "),
      method, estimate, lower, upper)
  }))
}))

# Replay Cochrane's native ADCS-ADL-MCI inputs with the existing release's
# inference method and replace only ENGAGE's exported standard error.
raw <- read.csv(file.path(analysis_dir,
  "data/raw/cochrane/CD016297-analysis-data/CD016297-data-rows.csv"), fileEncoding = "UTF-8-BOM")
raw <- subset(raw, Analysis.group == 3 & Analysis.number == 8)
is_engage <- raw$Study == trials$cochrane_unit[trials$unit == "engage"]
engage <- subset(function_rows, unit == "engage")
stopifnot(sum(is_engage) == 1, nrow(engage) == 1, all(raw$GIV.SE > 0),
  abs(raw$GIV.Mean[is_engage] - engage$estimate) < 1e-8)
audit <- do.call(rbind, lapply(c("Cochrane export", "ENGAGE trial-report SE"), function(method) {
  se <- raw$GIV.SE
  if (method == "ENGAGE trial-report SE") se[is_engage] <- engage$se
  fit <- rma.uni(yi = raw$GIV.Mean, vi = se^2, method = "REML", test = "knha")
  weights <- 1 / (se^2 + fit$tau2)
  data.frame(method, studies = nrow(raw), engage_se = se[is_engage],
    engage_weight_percent = 100 * weights[is_engage] / sum(weights),
    estimate = as.numeric(fit$b), lower = fit$ci.lb, upper = fit$ci.ub)
}))

dir.create(out, recursive = TRUE, showWarnings = FALSE)
write_result <- function(rows, name) {
  write.csv(rows, file.path(out, name), row.names = FALSE, na = "", fileEncoding = "UTF-8")
}
write_result(matched, "matched_effects.csv")
write_result(directions, "direction_summary.csv")
write_result(parallel, "matched_instrument_pools.csv")
write_result(subset(d, comparison == "instrumental sensitivity"), "instrumental_adl_sensitivity.csv")
write_result(audit, "engage_se_sensitivity.csv")

plot_data <- function_rows
plot_data$trial <- factor(plot_data$trial, levels = rev(trials$trial))
plot_data$instrument <- factor(plot_data$instrument,
  levels = c("ADCS-ADL-MCI", "ADCS-ADL", "ADCS-iADL"))
plot_data$evidence <- factor(
  ifelse(plot_data$inference == "gate passed", "Prespecified test passed", "Descriptive or supportive"),
  levels = c("Prespecified test passed", "Descriptive or supportive"))
figure <- ggplot(plot_data, aes(x = estimate, y = trial, color = evidence)) +
  geom_vline(xintercept = 0, linewidth = .4, linetype = "dashed", color = "#6b7783") +
  geom_segment(aes(x = lower, xend = upper, yend = trial), linewidth = .65) +
  geom_point(aes(shape = evidence), size = 2.6, stroke = .85) +
  facet_wrap(~ instrument, ncol = 1, scales = "free", space = "free_y") +
  scale_color_manual(values = c("#0a6074", "#67737e")) +
  scale_shape_manual(values = c(16, 1)) +
  labs(title = "Daily function at weeks 76–80",
    subtitle = "Effects are in points on the scale shown. Positive values favor treatment.",
    x = "Treatment minus placebo with nominal 95% interval", y = NULL, color = NULL, shape = NULL) +
  theme_minimal(base_size = 12) +
  theme(legend.position = "bottom", panel.grid.major.y = element_blank(),
    panel.grid.minor = element_blank(), panel.spacing = grid::unit(.8, "lines"),
    strip.text = element_text(face = "bold", hjust = 0),
    plot.title = element_text(face = "bold"), plot.margin = margin(12, 18, 10, 12))
ggsave(file.path(out, "daily_function.png"), figure, width = 8, height = 7, dpi = 160, bg = "white")

print(directions, row.names = FALSE)
print(audit, row.names = FALSE)
