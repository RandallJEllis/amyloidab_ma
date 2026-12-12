#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(metafor)
  library(ggplot2)
  library(dplyr)
  library(readr)
})

root <- normalizePath(".")
release_config <- jsonlite::fromJSON(file.path(root, "config/release.json"))
clearance_thresholds <- sort(unique(as.integer(release_config$clearanceThresholds)))
if (!length(clearance_thresholds) || anyNA(clearance_thresholds) || any(clearance_thresholds <= 0) || !10L %in% clearance_thresholds) {
  stop("release.json must define positive Centiloid thresholds including 10 CL")
}
data_path <- file.path(root, "data/raw/cochrane/CD016297-analysis-data/CD016297-data-rows.csv")
overall_path <- file.path(root, "data/raw/cochrane/CD016297-analysis-data/CD016297-overall-estimates-and-settings.csv")
study_info_path <- file.path(root, "data/raw/cochrane/CD016297-study-data/CD016297-study-information.csv")
out_dir <- file.path(root, "generated/primary")
fig_dir <- file.path(out_dir, "figures")
dir.create(fig_dir, recursive = TRUE, showWarnings = FALSE)

rows <- read_csv(data_path, show_col_types = FALSE, na = c("", "NA", "#N/A"))
overall <- read_csv(overall_path, show_col_types = FALSE, na = c("", "NA", "#N/A"))
study_info <- read_csv(study_info_path, show_col_types = FALSE, na = c("", "NA", "#N/A"))
names(rows) <- make.names(names(rows), unique = TRUE)
names(overall) <- make.names(names(overall), unique = TRUE)

cochrane_settings <- overall %>%
  filter(Analysis.group <= 9) %>%
  transmute(
    analysis_id = paste(Analysis.group, Analysis.number, sep = "."),
    cochrane_ci_method = CI.method,
    cochrane_p_value = Effect.P
  )
if (anyDuplicated(cochrane_settings$analysis_id) ||
    any(is.na(cochrane_settings$cochrane_ci_method)) ||
    any(!cochrane_settings$cochrane_ci_method %in% c("HKSJ", "Wald"))) {
  stop("Cochrane inference settings are missing, duplicated, or use an unsupported CI method.")
}

# Use one terminal reduction and visit per pivotal trial across all analyses.
pet <- read_csv("expansions/data/pet_clinical.csv", show_col_types = FALSE)
mapping <- read_csv("data/curated/pet_mapping.csv", show_col_types = FALSE)
stopifnot(!anyDuplicated(pet$study), !anyDuplicated(na.omit(mapping$companion)),
          setequal(pet$study, na.omit(mapping$companion)),
          all((mapping$status == "direct") == !is.na(mapping$companion)))
mapping <- mapping %>% left_join(pet %>% select(study, reduction_cl, week = pet_week, terminal_source),
                                 by = c("companion" = "study")) %>%
  mutate(amyloid_change_cl = coalesce(-reduction_cl, amyloid_change_cl),
         pet_week = coalesce(week, pet_week))
stopifnot(all(is.na(mapping$amyloid_change_cl) == (mapping$status %in% c("unknown","quarantined"))),
          all(is.na(mapping$amyloid_change_cl) == is.na(mapping$pet_week)))
amyloid_map <- mapping %>% select(Study, amyloid_change_cl, amyloid_source, mapping_note)
dir.create("generated/audit", recursive = TRUE, showWarnings = FALSE)
write_csv(mapping %>% select(-week, -reduction_cl), "generated/audit/pet_reconciliation.csv")

biomarker_confirmed_studies <- c(
  "CLARITY AD 2023", "CREAD 2022", "CREAD 2 2022", "EMERGE 2022", "ENGAGE 2022",
  "ENVISION", "EXPEDITION 3 2018", "GRADUATE I 2023", "GRADUATE II 2023",
  "Marguerite RoAD 2024", "SCarlet RoAD 2017",
  "TRAILBLAZER-ALZ 2 2023"
)

source_biomarker_studies <- study_info$Study[
  grepl("Inclusion criteria \\(PET/CSF\\):", study_info[["Char: Participants"]])
]
if (!setequal(biomarker_confirmed_studies, source_biomarker_studies)) {
  stop("Biomarker-confirmed classification disagrees with the Cochrane study-characteristics source. Missing from code: ",
       paste(setdiff(source_biomarker_studies, biomarker_confirmed_studies), collapse = ", "),
       "; unsupported in code: ", paste(setdiff(biomarker_confirmed_studies, source_biomarker_studies), collapse = ", "))
}

if (anyDuplicated(amyloid_map$Study)) stop("Duplicate PET mapping keys")
if (any(!unique(rows$Study[rows$Analysis.group <= 9]) %in% amyloid_map$Study)) stop("Unmapped study in clinical data")

dat <- rows %>%
  filter(Analysis.group <= 9) %>%
  left_join(amyloid_map, by = "Study") %>%
  mutate(
    analysis_id = paste(Analysis.group, Analysis.number, sep = "."),
    is_rr = grepl("ARIA|SAE|Mortality|Infusion|discontinuation", Analysis.name, ignore.case = TRUE),
    is_md = grepl("mean difference", Analysis.name, ignore.case = TRUE),
    yi = Mean,
    sei = (CI.end - CI.start) / (2 * qnorm(0.975)),
    vi = sei^2,
    biomarker_confirmed = Study %in% biomarker_confirmed_studies,
    approved_generation = Subgroup %in% c("Aducanumab", "Donanemab", "Lecanemab") |
      Study %in% c("EMERGE 2022", "ENGAGE 2022", "ENVISION", "TRAILBLAZER-ALZ 2 2023", "CLARITY AD 2023"),
    active_2026 = Subgroup %in% c("Donanemab", "Lecanemab") |
      Study %in% c("TRAILBLAZER-ALZ 2 2023", "CLARITY AD 2023")
  ) %>%
  mutate(
    yi = replace(yi, is_rr, log(Mean[is_rr])),
    sei = replace(sei, is_rr,
                  (log(CI.end[is_rr]) - log(CI.start[is_rr])) / (2 * qnorm(0.975))),
    vi = sei^2
  )
for (threshold in clearance_thresholds) {
  flag <- paste0("clearance_ge_", threshold, "cl")
  dat[[flag]] <- !is.na(dat$amyloid_change_cl) & dat$amyloid_change_cl <= -threshold
}
dat$demonstrated_clearance <- dat[["clearance_ge_10cl"]]
dat$biomarker_clearance <- dat$biomarker_confirmed & dat$demonstrated_clearance
dat$response_primary <- dat$biomarker_confirmed & dat$approved_generation & dat$demonstrated_clearance
excluded_rows <- dat %>% filter(!is.finite(yi) | !is.finite(vi) | vi <= 0) %>%
  mutate(exclusion_reason = "Nonfinite effect or nonpositive/nonfinite sampling variance")
write_csv(excluded_rows, file.path(out_dir, "excluded_analysis_rows.csv"))
dat <- dat %>% filter(is.finite(yi), is.finite(vi), vi > 0)
if (anyDuplicated(paste(dat$Study, dat$analysis_id))) stop("Duplicate study-outcome contrast")
cochrane_dat <- dat

# Apply adjudications to the exploratory analyses. Keep the original analysis
# IDs and effects available for exact reproduction and contrast-level provenance.
clinical <- read_csv(file.path(root, "data/curated/clinical_contrasts.csv"), show_col_types = FALSE,
  col_types = cols(source_analysis_id = col_character(), analysis_id = col_character(),
    direct_md_id = col_character(), adjusted_control_change = col_double()))
source_keys <- c("Study", "source_analysis_id")
dat <- dat %>% mutate(source_analysis_id = analysis_id)
outcomes <- dat %>% distinct(analysis_id, Analysis.name, is_rr, is_md)
if (nrow(problems(clinical)) || anyDuplicated(clinical[source_keys]) ||
    nrow(anti_join(clinical, filter(dat, !is_rr, !is_md), by = source_keys)) ||
    any(!clinical$analysis_id %in% outcomes$analysis_id[!outcomes$is_rr & !outcomes$is_md]) ||
    any(!na.omit(clinical$direct_md_id) %in% outcomes$analysis_id[outcomes$is_md]) ||
    !all(with(clinical, is.finite(clinical_week) & clinical_week > 0 &
      is.finite(adjusted_ci_low) & adjusted_ci_low < adjusted_md & adjusted_md < adjusted_ci_high &
      is.finite(adjusted_ci_high) & (is.na(adjusted_control_change) | is.finite(adjusted_control_change)) &
      !is.na(clinical_source) & !is.na(clinical_source_url)))) {
  stop("A clinical contrast adjudication has missing, invalid, or unmatched inputs.")
}
dat <- dat %>%
  select(-analysis_id, -Analysis.name) %>%
  left_join(clinical, by = source_keys, relationship = "one-to-one") %>%
  mutate(analysis_id = coalesce(analysis_id, source_analysis_id)) %>%
  left_join(select(outcomes, analysis_id, Analysis.name), by = "analysis_id", relationship = "many-to-one") %>%
  mutate(
    raw_md = coalesce(adjusted_md, Experimental.mean - Control.mean),
    raw_variance = coalesce(((adjusted_ci_high - adjusted_ci_low) / (2 * qnorm(.975)))^2,
      Experimental.SD^2 / Experimental.N + Control.SD^2 / Control.N),
    raw_available = !is_rr & !is_md & is.finite(raw_md) & is.finite(raw_variance) & raw_variance > 0,
    raw_md = if_else(raw_available, raw_md, NA_real_),
    raw_variance = if_else(raw_available, raw_variance, NA_real_),
    raw_method = case_when(
      is.finite(adjusted_md) ~ "Published adjusted change from baseline",
      raw_available ~ "Exported arm summaries; estimand unverified"
    )
  ) %>% select(-raw_available)

# The export also has standalone adjusted MD analyses at 24 months for ADAS-Cog
# and CDR-SB. Add the verified SCarlet contrasts there without changing the
# corresponding SMDs or counting any trial twice within an analysis.
direct_md <- dat %>% filter(!is.na(direct_md_id)) %>%
  select(-analysis_id, -Analysis.name) %>%
  mutate(analysis_id = direct_md_id, is_md = TRUE,
    Mean = adjusted_md, CI.start = adjusted_ci_low, CI.end = adjusted_ci_high,
    yi = Mean, vi = raw_variance, sei = sqrt(vi),
    raw_md = NA_real_, raw_variance = NA_real_) %>%
  left_join(select(outcomes, analysis_id, Analysis.name), by = "analysis_id", relationship = "many-to-one")
dat <- bind_rows(dat, direct_md) %>% select(-direct_md_id)

# Apply the reported ENGAGE functional interval only to the direct MD.
# The source reproduction above keeps the exported SE and original CI.
engage <- read_csv("expansions/daily_function/data/contrasts.csv", show_col_types = FALSE) %>%
  filter(unit == "engage", domain == "function", comparison == "matched")
idx <- which(dat$Study == "ENGAGE 2022" & dat$analysis_id == "3.8")
stopifnot(length(idx) == 1, dat$is_md[idx], nrow(engage) == 1,
          dat$GIV.SE[idx] == 5.74, dat$Mean[idx] == engage$estimate,
          engage$lower < engage$estimate, engage$estimate < engage$upper)
dat$CI.start[idx] <- dat$adjusted_ci_low[idx] <- engage$lower
dat$CI.end[idx] <- dat$adjusted_ci_high[idx] <- engage$upper
dat$adjusted_md[idx] <- engage$estimate
dat$sei[idx] <- (engage$upper - engage$lower) / (2 * qnorm(.975))
dat$vi[idx] <- dat$sei[idx]^2
dat$clinical_week[idx] <- 78
dat$instrument[idx] <- engage$instrument
dat$active_dose[idx] <- "High dose, target 10 mg/kg every four weeks"
dat$analysis_population[idx] <- "Randomized and dosed efficacy population"
dat$raw_method[idx] <- "Direct MD with SE reconstructed from published interval"
dat$clinical_source[idx] <- engage$source_detail
dat$clinical_source_url[idx] <- engage$source_url

if (anyDuplicated(dat[c("Study", "analysis_id")])) stop("Duplicate adjudicated study-outcome contrast")

fit_meta <- function(d, ci_method = NULL, p_method = c("current", "cochrane")) {
  p_method <- match.arg(p_method)
  k <- nrow(d)
  if (k == 0) return(NULL)
  if (k == 1) {
    est <- d$yi[1]; se <- sqrt(d$vi[1]); crit <- qnorm(0.975)
    return(tibble(k = 1, estimate = est, ci_low = est - crit * se,
                  ci_high = est + crit * se, p_value = 2 * pnorm(-abs(est / se)),
                  tau2 = 0, i2 = NA_real_))
  }
  if (!is.null(ci_method) && !ci_method %in% c("HKSJ", "Wald")) {
    stop("Unsupported CI method: ", ci_method)
  }
  ci_test_type <- if (is.null(ci_method)) {
    if (k >= 3) "knha" else "z"
  } else if (ci_method == "HKSJ") {
    "knha"
  } else {
    "z"
  }
  fit <- rma.uni(yi = d$yi, vi = d$vi, method = "REML", test = ci_test_type)
  p_value <- if (p_method == "cochrane") {
    # The Cochrane export records HKSJ confidence intervals but its Effect P
    # values correspond closely to the unadjusted normal/Wald calculation.
    wald_fit <- rma.uni(yi = d$yi, vi = d$vi, method = "REML", test = "z")
    wald_fit$pval
  } else {
    fit$pval
  }
  tibble(k = k, estimate = as.numeric(fit$b), ci_low = fit$ci.lb,
         ci_high = fit$ci.ub, p_value = p_value, tau2 = fit$tau2, i2 = fit$I2)
}

clearance_scenarios <- setNames(lapply(clearance_thresholds, function(threshold) {
  flag <- paste0("clearance_ge_", threshold, "cl")
  local({ selected_flag <- flag; function(x) x[[selected_flag]] })
}), paste0("Demonstrated clearance: >=", clearance_thresholds, " CL"))
scenarios <- c(list(
  "Cochrane class pool" = function(x) rep(TRUE, nrow(x)),
  "Biomarker-confirmed" = function(x) x$biomarker_confirmed
), clearance_scenarios, list(
  "Biomarker-confirmed, >=10 CL reduction" = function(x) x$biomarker_clearance,
  "Response primary: clearing approved-generation trials" = function(x) x$response_primary,
  "Currently active agents: lecanemab + donanemab" = function(x) x$active_2026
))

analysis_keys <- dat %>%
  distinct(analysis_id, Analysis.name, is_rr, is_md) %>%
  left_join(cochrane_settings %>% select(analysis_id, cochrane_ci_method), by = "analysis_id")
if (any(is.na(analysis_keys$cochrane_ci_method))) {
  stop("At least one primary analysis lacks a Cochrane CI method setting.")
}
summary_rows <- list()
idx <- 1
for (i in seq_len(nrow(analysis_keys))) {
  key <- analysis_keys[i, ]
  base <- dat %>% filter(analysis_id == key$analysis_id)
  for (scenario_name in names(scenarios)) {
    keep <- scenarios[[scenario_name]](base)
    fit <- fit_meta(base[keep %in% TRUE, , drop = FALSE])
    if (!is.null(fit)) {
      if (key$is_rr) {
        fit <- fit %>% mutate(estimate = exp(estimate), ci_low = exp(ci_low), ci_high = exp(ci_high))
      }
      summary_rows[[idx]] <- bind_cols(
        tibble(analysis_id = key$analysis_id, outcome = key$Analysis.name,
               measure = ifelse(key$is_rr, "RR", ifelse(key$is_md, "MD", "SMD")), scenario = scenario_name), fit
      )
      idx <- idx + 1
    }
  }
}
summary_tbl <- bind_rows(summary_rows) %>% arrange(analysis_id, scenario)

# Reproduce the original export before applying source adjudications. The
# compatible check uses the source CI methods and Wald inference for Effect P.
fit_source_pool <- function(compatible = FALSE) {
  bind_rows(lapply(seq_len(nrow(analysis_keys)), function(i) {
    key <- analysis_keys[i, ]
    base <- filter(cochrane_dat, analysis_id == key$analysis_id)
    fit <- if (compatible) {
      fit_meta(base, ci_method = key$cochrane_ci_method, p_method = "cochrane")
    } else {
      fit_meta(base)
    }
    if (key$is_rr) fit <- fit %>% mutate(across(c(estimate, ci_low, ci_high), exp))
    id <- tibble(analysis_id = key$analysis_id, outcome = key$Analysis.name,
                 measure = ifelse(key$is_rr, "RR", ifelse(key$is_md, "MD", "SMD")),
                 scenario = "Cochrane class pool")
    if (compatible) id <- mutate(id, ci_method = key$cochrane_ci_method, p_method = "Wald/z")
    bind_cols(id, fit)
  })) %>% arrange(analysis_id)
}
cochrane_summary_tbl <- fit_source_pool(compatible = TRUE)

raw_dat <- dat %>% filter(is.finite(raw_variance)) %>% mutate(yi_raw = raw_md, vi_raw = raw_variance)

raw_summary_rows <- list(); idx <- 1
raw_keys <- raw_dat %>% distinct(analysis_id, Analysis.name)
for (i in seq_len(nrow(raw_keys))) {
  key <- raw_keys[i, ]
  base <- raw_dat %>% filter(analysis_id == key$analysis_id) %>% mutate(yi = yi_raw, vi = vi_raw)
  for (scenario_name in names(scenarios)) {
    keep <- scenarios[[scenario_name]](base)
    fit <- fit_meta(base[keep %in% TRUE, , drop = FALSE])
    if (!is.null(fit)) {
      raw_summary_rows[[idx]] <- bind_cols(
        tibble(analysis_id = key$analysis_id, outcome = key$Analysis.name,
               measure = "MD", scenario = scenario_name), fit
      )
      idx <- idx + 1
    }
  }
}
raw_summary_tbl <- bind_rows(raw_summary_rows) %>% arrange(analysis_id, scenario)

# Trial-level random-effects meta-regression. The predictor is plaque reduction
# in 10-Centiloid units, coded positive for more clearance.
fit_meta_reg <- function(d, raw = FALSE) {
  if (raw) d <- d %>% mutate(yi = yi_raw, vi = vi_raw)
  d <- d %>% filter(!is.na(amyloid_change_cl)) %>% mutate(clearance_10cl = -amyloid_change_cl / 10)
  if (nrow(d) < 4) return(NULL)
  fit <- rma.uni(yi = yi, vi = vi, mods = ~ clearance_10cl, data = d,
                 method = "REML", test = "knha")
  ci <- confint(fit)
  tibble(
    outcome = unique(d$Analysis.name), measure = ifelse(raw, "MD", "SMD"),
    k = nrow(d), intercept = coef(fit)[1], slope_per_10cl = coef(fit)[2],
    slope_ci_low = fit$ci.lb[2], slope_ci_high = fit$ci.ub[2],
    slope_p = fit$pval[2], tau2 = fit$tau2, i2 = fit$I2
  )
}

reg_targets <- c("1.1", "1.4", "2.1", "3.1", "3.2")
reg_results <- bind_rows(lapply(reg_targets, function(id) {
  d <- dat %>% filter(analysis_id == id)
  fit_meta_reg(d, raw = FALSE)
}))
raw_reg_results <- bind_rows(lapply(c("1.1", "1.4", "2.1", "3.1", "3.2"), function(id) {
  d <- raw_dat %>% filter(analysis_id == id)
  fit_meta_reg(d, raw = TRUE)
}))
reg_results <- bind_rows(reg_results, raw_reg_results)

# Reproduction check against the supplied overall-estimate file.
cochrane_reported <- overall %>%
  filter(Analysis.group <= 9) %>%
  transmute(analysis_id = paste(Analysis.group, Analysis.number, sep = "."),
            cochrane_estimate = Mean, cochrane_ci_low = CI.start,
            cochrane_ci_high = CI.end)
cochrane_reported_full <- overall %>%
  filter(Analysis.group <= 9) %>%
  transmute(analysis_id = paste(Analysis.group, Analysis.number, sep = "."),
            cochrane_estimate = Mean, cochrane_ci_low = CI.start,
            cochrane_ci_high = CI.end, cochrane_p_value = Effect.P,
            cochrane_ci_method = CI.method)
repro <- fit_source_pool() %>%
  left_join(cochrane_reported, by = "analysis_id") %>%
  mutate(abs_difference = abs(estimate - cochrane_estimate))

cochrane_repro <- cochrane_summary_tbl %>%
  left_join(cochrane_reported_full, by = "analysis_id") %>%
  mutate(
    abs_estimate_difference = abs(estimate - cochrane_estimate),
    abs_ci_low_difference = abs(ci_low - cochrane_ci_low),
    abs_ci_high_difference = abs(ci_high - cochrane_ci_high),
    abs_p_value_difference = abs(p_value - cochrane_p_value)
  )

write_csv(dat, file.path(out_dir, "cleaned_analysis_rows.csv"))
write_csv(amyloid_map, file.path(out_dir, "amyloid_clearance_mapping.csv"))
write_csv(summary_tbl, file.path(out_dir, "all_outcome_sensitivity_results.csv"))
write_csv(raw_summary_tbl, file.path(out_dir, "raw_mean_difference_results.csv"))
write_csv(reg_results, file.path(out_dir, "continuous_clearance_meta_regression.csv"))
write_csv(repro, file.path(out_dir, "reproduction_check.csv"))
write_csv(cochrane_summary_tbl, file.path(out_dir, "cochrane_compatible_class_pool_results.csv"))
write_csv(cochrane_repro, file.path(out_dir, "cochrane_compatible_reproduction_check.csv"))
if (requireNamespace("jsonlite", quietly = TRUE)) {
  jsonlite::write_json(
    list(
      amyloid_mapping = amyloid_map,
      outcome_sensitivities = summary_tbl,
      raw_mean_differences = raw_summary_tbl,
      meta_regressions = reg_results,
      reproduction = repro,
      cochrane_compatible_class_pool = cochrane_summary_tbl,
      cochrane_compatible_reproduction = cochrane_repro,
      cleaned_rows = dat
    ),
    file.path(out_dir, "analysis_results.json"),
    dataframe = "rows", na = "null", auto_unbox = TRUE, digits = 15, pretty = TRUE
  )
}

# Priority endpoint comparison plot.
priority_ids <- c("1.1", "2.1", "3.5", "3.6", "4.2", "4.7", "5.1", "6.1", "9.1")
priority <- summary_tbl %>%
  filter(analysis_id %in% priority_ids,
         scenario %in% c("Cochrane class pool", "Response primary: clearing approved-generation trials",
                         "Demonstrated clearance: >=10 CL", "Currently active agents: lecanemab + donanemab")) %>%
  mutate(outcome_label = paste0(analysis_id, " ", outcome),
         scenario = factor(scenario, levels = c("Cochrane class pool", "Response primary: clearing approved-generation trials",
                                               "Demonstrated clearance: >=10 CL", "Currently active agents: lecanemab + donanemab")))

p <- ggplot(priority, aes(x = estimate, y = scenario, xmin = ci_low, xmax = ci_high, color = scenario)) +
  geom_vline(data = priority %>% distinct(outcome_label, measure),
             aes(xintercept = ifelse(measure == "RR", 1, 0)), color = "grey70", linewidth = 0.35) +
  geom_errorbarh(height = 0.18, linewidth = 0.45) + geom_point(size = 1.8) +
  facet_wrap(~ outcome_label, scales = "free_x", ncol = 2) +
  scale_color_manual(values = c("#5B6573", "#5C7AEA", "#00A087", "#D95F02", "#7B2CBF"), drop = FALSE) +
  labs(x = "Effect estimate (SMD or risk ratio; see panel)", y = NULL,
       title = "Cochrane class pooling versus response-conforming sensitivity analyses") +
  theme_minimal(base_size = 9) + theme(legend.position = "none", panel.grid.minor = element_blank(),
                                       strip.text = element_text(face = "bold", size = 8))
ggsave(file.path(fig_dir, "priority_endpoint_comparison.png"), p, width = 11, height = 12, dpi = 220)

# Raw-scale efficacy plot at the comparable 18-month time point.
raw_priority <- raw_summary_tbl %>%
  filter(analysis_id %in% c("1.1", "1.4", "2.1", "3.1", "3.2"),
         scenario %in% c("Cochrane class pool", "Response primary: clearing approved-generation trials",
                         "Demonstrated clearance: >=10 CL", "Currently active agents: lecanemab + donanemab")) %>%
  mutate(outcome_label = paste0(analysis_id, " ", outcome),
         scenario = factor(scenario, levels = c("Cochrane class pool", "Response primary: clearing approved-generation trials",
                                               "Demonstrated clearance: >=10 CL", "Currently active agents: lecanemab + donanemab")))
p2 <- ggplot(raw_priority, aes(x = estimate, y = scenario, xmin = ci_low, xmax = ci_high, color = scenario)) +
  geom_vline(xintercept = 0, color = "grey70", linewidth = 0.35) +
  geom_errorbarh(height = 0.18, linewidth = 0.45) + geom_point(size = 1.8) +
  facet_wrap(~ outcome_label, scales = "free_x", ncol = 2) +
  scale_color_manual(values = c("#5B6573", "#5C7AEA", "#00A087", "#D95F02", "#7B2CBF"), drop = FALSE) +
  labs(x = "Raw mean difference (active minus placebo)", y = NULL,
       title = "Unstandardized efficacy effects at approximately 18 months") +
  theme_minimal(base_size = 9) + theme(legend.position = "none", panel.grid.minor = element_blank(),
                                       strip.text = element_text(face = "bold", size = 8))
ggsave(file.path(fig_dir, "raw_mean_difference_comparison.png"), p2, width = 11, height = 8, dpi = 220)

# Scatterplots for the two central clinical outcomes.
for (id in c("1.1", "2.1")) {
  d <- dat %>% filter(analysis_id == id, !is.na(amyloid_change_cl)) %>%
    mutate(clearance = -amyloid_change_cl, label = gsub(" [0-9]{4}$", "", Study))
  fit <- rma.uni(yi = yi, vi = vi, mods = ~ I(clearance / 10), data = d,
                 method = "REML", test = "knha")
  grid <- data.frame(clearance = seq(min(d$clearance), max(d$clearance), length.out = 100))
  pred <- predict(fit, newmods = grid$clearance / 10)
  grid$pred <- pred$pred; grid$lo <- pred$ci.lb; grid$hi <- pred$ci.ub
  p3 <- ggplot(d, aes(clearance, yi)) +
    geom_ribbon(data = grid, aes(x = clearance, ymin = lo, ymax = hi), fill = "#5C7AEA", alpha = 0.15, inherit.aes = FALSE) +
    geom_line(data = grid, aes(x = clearance, y = pred), color = "#3558C7", linewidth = 0.8, inherit.aes = FALSE) +
    geom_point(aes(size = 1 / vi, color = Subgroup), alpha = 0.85) +
    geom_text(aes(label = label), nudge_y = 0.025, size = 2.4, check_overlap = TRUE) +
    geom_hline(yintercept = 0, color = "grey65", linewidth = 0.35) +
    scale_size_continuous(range = c(2, 6), guide = "none") +
    labs(x = "Placebo-adjusted amyloid plaque reduction (Centiloids)", y = "Standardized mean difference",
         title = unique(d$Analysis.name), subtitle = "Random-effects meta-regression; bubble area reflects precision") +
    theme_minimal(base_size = 9) + theme(panel.grid.minor = element_blank(), legend.position = "bottom")
  ggsave(file.path(fig_dir, paste0("clearance_meta_regression_", gsub("\\.", "_", id), ".png")),
         p3, width = 8.5, height = 5.5, dpi = 220)
}

cat("Wrote", nrow(summary_tbl), "sensitivity estimates and", nrow(reg_results), "meta-regressions\n")
cat("Maximum absolute reproduction difference:", max(repro$abs_difference, na.rm = TRUE), "\n")

# Separate changes in calibration from changes in trial linkage.
scenarios <- list(previous = mapping$previous_cl,
  calibration_only = ifelse(mapping$status == "direct", mapping$amyloid_change_cl, mapping$previous_cl),
  current = mapping$amyloid_change_cl,
  direct_only = ifelse(mapping$status == "direct", mapping$amyloid_change_cl, NA_real_))
comparison <- bind_rows(lapply(names(scenarios), function(key) {
  bind_rows(lapply(c("1.1","1.4","2.1"), function(id) {
    x <- filter(dat, analysis_id == id)
    x$amyloid_change_cl <- scenarios[[key]][match(x$Study, mapping$Study)]
    m <- fit_meta_reg(x)
    if (is.null(m)) m <- tibble(outcome = unique(x$Analysis.name), measure = "SMD",
                                k = sum(!is.na(x$amyloid_change_cl)))
    mutate(m, scenario = key, studies = paste(x$Study[!is.na(x$amyloid_change_cl)], collapse = "; "))
  }))
}))
write_csv(comparison, "generated/audit/pet_calibration_sensitivity.csv")
