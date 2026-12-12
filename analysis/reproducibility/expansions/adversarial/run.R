#!/usr/bin/env Rscript

suppressPackageStartupMessages(library(ggplot2))
args <- commandArgs(trailingOnly = TRUE)
stopifnot(length(args) <= 1L)
out <- if (length(args)) args[[1]] else "results"
dir.create(out, recursive = TRUE, showWarnings = FALSE)
read <- function(path) read.csv(path, fileEncoding = "UTF-8", na.strings = "")
save_table <- function(data, name) {
  write.csv(data, file.path(out, paste0(name, ".csv")), row.names = FALSE, na = "")
}
z <- qnorm(.975)
se_from_ci <- function(lower, upper) (upper - lower) / (2 * z)

# Same-regimen clinical comparisons at the early PET landmark and final visit.
pet <- read(Sys.getenv("PET_INPUT", "../results/pet_model_inputs.csv"))
pet_sources <- read("../data/pet_clinical.csv")
pet <- subset(pet, !is.na(early_week))
pet <- cbind(pet, pet_sources[match(pet$study, pet_sources$study),
  c("early_suvr_reduction", "terminal_suvr_reduction", "early_source")])
pet$reading_radius_cl <- 0
converted <- !is.na(pet$early_suvr_reduction)
pet$reading_radius_cl[converted] <- with(pet[converted, ],
  (terminal_pet + .05) * (early_suvr_reduction + .0005) /
    (terminal_suvr_reduction - .0005) - early_cl)
pet$reading_radius_cl[pet$study == "TRAILBLAZER-ALZ 2"] <- 1
pet$pet_method <- ifelse(converted, "converted SUVR",
  ifelse(is.na(pet$early_pet_se), "digitized PET", "tabulated"))

visits <- read("data/visits.csv")
visits$clinical_method <- "tabulated"
visits$placebo_se <- NA_real_
visits$active_se <- NA_real_
visits$reading_radius <- 0
fig <- read("data/early_figure.csv")
scale <- with(fig, axis_tick / (axis_tick_y - axis_zero_y))
fig$placebo_change <- (fig$placebo_y - fig$axis_zero_y) * scale
fig$active_change <- (fig$active_y - fig$axis_zero_y) * scale
fig$benefit <- (fig$placebo_change - fig$active_change) * ifelse(fig$endpoint == "CDR-SB", 1, -1)
fig$placebo_se <- fig$placebo_bar_pixels * abs(scale)
fig$active_se <- fig$active_bar_pixels * abs(scale)
fig_se <- sqrt(fig$placebo_se^2 + fig$active_se^2)
fig$ci_lower <- fig$benefit - z * fig_se
fig$ci_upper <- fig$benefit + z * fig_se
fig$reading_radius <- 2 * fig$reading_pixels * abs(scale)
fig$clinical_method <- "digitized arm means and SE bars"
visits <- rbind(visits, fig[names(visits)])
stopifnot(!anyDuplicated(visits[c("trial", "endpoint", "week")]),
  all(visits$ci_lower < visits$benefit & visits$ci_upper > visits$benefit))
save_table(visits, "clinical_visit_estimates")

early <- merge(visits, pet, by.x = "trial", by.y = "study")
early <- subset(early, abs(week - early_week) <= 2)
terminal <- subset(visits, week >= 76 & week <= 80)
visit_columns <- c("trial", "endpoint", "week", "placebo_change", "benefit", "ci_lower", "ci_upper")
paired <- merge(early, terminal[visit_columns], by = c("trial", "endpoint"),
  suffixes = c("_early", "_terminal"))
stopifnot(!anyDuplicated(paired[c("trial", "endpoint")]), nrow(subset(paired, endpoint == "CDR-SB")) == 4,
  all(paired$week_terminal == paired$clinical_week))
orientation <- ifelse(paired$endpoint == "CDR-SB", 1, -1)
paired$extra_benefit <- paired$benefit_terminal - paired$benefit_early
paired$placebo_worsening_early <- orientation * paired$placebo_change_early
paired$placebo_worsening_terminal <- orientation * paired$placebo_change_terminal
paired$early_proportion <- paired$benefit_early / paired$placebo_worsening_early
paired$terminal_proportion <- paired$benefit_terminal / paired$placebo_worsening_terminal
paired$extra_at_constant_proportion <- with(paired,
  early_proportion * (placebo_worsening_terminal - placebo_worsening_early))
paired$proportionality_cross_product <- with(paired,
  benefit_terminal * placebo_worsening_early - benefit_early * placebo_worsening_terminal)
paired$excess_over_constant_proportion <- paired$extra_benefit - paired$extra_at_constant_proportion
paired$terminal_se <- with(paired, se_from_ci(ci_lower_terminal, ci_upper_terminal))

# For figures, fitted arm covariance is unknown as well as visit covariance.
# Each grid point describes uncertainty conditional on both assumptions.
correlations <- expand.grid(visit_rho = c(-1, 0, .25, .5, .75, .90), arm_rho = c(-1, 0, .5))
gain_intervals <- do.call(rbind, lapply(seq_len(nrow(correlations)), function(i) {
  a <- correlations[i, ]
  d <- paired
  d$visit_rho <- a$visit_rho
  d$arm_rho <- ifelse(is.na(d$active_se), NA, a$arm_rho)
  d$early_se <- with(d, ifelse(is.na(active_se), se_from_ci(ci_lower_early, ci_upper_early),
    sqrt(placebo_se^2 + active_se^2 - 2 * a$arm_rho * placebo_se * active_se)))
  gain_se <- with(d, sqrt(terminal_se^2 + early_se^2 - 2 * a$visit_rho * terminal_se * early_se))
  d$gain_lower <- d$extra_benefit - z * gain_se
  d$gain_upper <- d$extra_benefit + z * gain_se
  d$gain_lower_with_reading <- d$gain_lower - d$reading_radius
  d$gain_upper_with_reading <- d$gain_upper + d$reading_radius
  early_lower <- ifelse(is.na(d$arm_rho), d$ci_lower_early, d$benefit_early - z * d$early_se)
  d$retained_early_benefit <- with(d, early_lower - reading_radius > 0 & ci_lower_terminal > 0 &
    gain_lower_with_reading > -.10)
  d$stable_absolute_benefit <- with(d, retained_early_benefit & gain_upper_with_reading < .10)
  d
}))
gain_columns <- c("trial", "drug", "endpoint", "clinical_method", "pet_method", "early_source",
  "early_week", "week_early", "week_terminal", "early_cl", "early_pet_se", "reading_radius_cl",
  "placebo_n", "active_n", "placebo_worsening_early", "placebo_worsening_terminal", "benefit_early",
  "ci_lower_early", "ci_upper_early", "benefit_terminal", "ci_lower_terminal", "ci_upper_terminal",
  "extra_benefit", "early_proportion", "terminal_proportion", "extra_at_constant_proportion",
  "excess_over_constant_proportion", "proportionality_cross_product", "early_se", "terminal_se",
  "visit_rho", "arm_rho", "gain_lower", "gain_upper", "gain_lower_with_reading",
  "gain_upper_with_reading", "retained_early_benefit", "stable_absolute_benefit")
gain_intervals <- unique(gain_intervals[gain_columns])
save_table(gain_intervals, "gain_intervals")
main <- subset(gain_intervals, visit_rho == .5 & (is.na(arm_rho) | arm_rho == 0))
stopifnot(!anyDuplicated(main[c("trial", "endpoint")]))
save_table(main, "landmark_results")

# These slopes describe four different trials. Reading ranges propagate input
# rounding and digitization, and do not include clinical sampling uncertainty.
cdr <- subset(paired, endpoint == "CDR-SB")
cohorts <- list(all_trials = cdr, tabulated_clinical = subset(cdr, clinical_method == "tabulated"),
  both_inputs_tabulated = subset(cdr, clinical_method == "tabulated" & pet_method == "tabulated"))
for (omitted_drug in unique(cdr$drug)) {
  cohorts[[paste("omit", omitted_drug)]] <- subset(cdr, drug != omitted_drug)
}
slope_weights <- function(x, weight) {
  centered <- (x - weighted.mean(x, weight)) / 20
  weight * centered / sum(weight * centered^2)
}
slope <- function(x, y, weight) sum(slope_weights(x, weight) * y)
display_cdr <- subset(main, endpoint == "CDR-SB")
widest_cdr <- subset(gain_intervals, endpoint == "CDR-SB" & visit_rho == -1 & (is.na(arm_rho) | arm_rho == -1))
slopes <- do.call(rbind, lapply(names(cohorts), function(name) {
  d <- cohorts[[name]]
  if (nrow(d) < 2) {
    return(data.frame(cohort = name, weighting = NA, trials = nrow(d), drugs = length(unique(d$drug)),
      points_per_20_cl = NA, excess_points_per_20_cl = NA, reading_min = NA, reading_max = NA,
      conditional_lower = NA, conditional_upper = NA, widest_lower = NA, widest_upper = NA))
  }
  signs <- as.matrix(expand.grid(rep(list(c(-1, 1)), 2 * nrow(d))))
  do.call(rbind, lapply(c("equal per antibody", "equal per trial"), function(weighting) {
    weight <- if (weighting == "equal per antibody") 1 / as.numeric(table(d$drug)[d$drug]) else rep(1, nrow(d))
    perturbed <- apply(signs, 1, function(s) slope(
      d$early_cl + s[seq_len(nrow(d))] * d$reading_radius_cl,
      d$extra_benefit + tail(s, nrow(d)) * d$reading_radius, weight))
    coef <- slope_weights(d$early_cl, weight)
    effect <- sum(coef * d$extra_benefit)
    width <- function(intervals) {
      m <- intervals[match(d$trial, intervals$trial), ]
      z * sqrt(sum((coef * se_from_ci(m$gain_lower, m$gain_upper))^2))
    }
    data.frame(cohort = name, weighting = weighting, trials = nrow(d), drugs = length(unique(d$drug)),
      points_per_20_cl = effect,
      excess_points_per_20_cl = slope(d$early_cl, d$excess_over_constant_proportion, weight),
      reading_min = min(perturbed), reading_max = max(perturbed),
      conditional_lower = effect - width(display_cdr), conditional_upper = effect + width(display_cdr),
      widest_lower = effect - width(widest_cdr), widest_upper = effect + width(widest_cdr))
  }))
}))
save_table(slopes, "landmark_slopes")

# Replication across independently randomized trials and within-trial doses.
arms <- read("../../data/raw/cochrane/CD016297-analysis-data/CD016297-data-rows.csv")
replication_trials <- c("EMERGE", "ENGAGE")
raw <- subset(arms, Analysis.group == 2 & Analysis.number == 1 & Study %in% paste(replication_trials, 2022))
raw <- raw[match(paste(replication_trials, 2022), raw$Study), ]
stopifnot(nrow(raw) == 2, !anyNA(raw$Experimental.mean))
adjusted <- subset(visits, trial %in% replication_trials & endpoint == "CDR-SB" & week == 78)
adjusted <- adjusted[match(replication_trials, adjusted$trial), ]
replication <- rbind(
  data.frame(method = "Cochrane arm summaries", trial = replication_trials,
    effect = raw$Control.mean - raw$Experimental.mean,
    se = sqrt(raw$Experimental.SD^2 / raw$Experimental.N + raw$Control.SD^2 / raw$Control.N)),
  data.frame(method = "Published adjusted contrasts", trial = replication_trials,
    effect = adjusted$benefit, se = se_from_ci(adjusted$ci_lower, adjusted$ci_upper)))
replication_gap <- do.call(rbind, lapply(split(replication, replication$method), function(d) {
  data.frame(method = d$method[1], trial = "EMERGE minus ENGAGE", effect = d$effect[1] - d$effect[2],
    se = sqrt(sum(d$se^2)))
}))
replication <- rbind(replication, replication_gap)
replication$lower <- replication$effect - z * replication$se
replication$upper <- replication$effect + z * replication$se
direct_adjusted <- replication$method == "Published adjusted contrasts" & replication$trial %in% replication_trials
replication$lower[direct_adjusted] <- adjusted$ci_lower
replication$upper[direct_adjusted] <- adjusted$ci_upper
save_table(replication, "pivotal_replication")

dose <- read(Sys.getenv("DOSE_INPUT", "../dose_response/results/correlation_sensitivity.csv"))
widest <- subset(dose, rho == 0)
widest$rho <- -1
widest$se <- widest$lower_arm_se + widest$higher_arm_se
widest$ci_lower <- widest$estimate - z * widest$se
widest$ci_upper <- widest$estimate + z * widest$se
dose <- rbind(dose, widest)
adu <- subset(dose, trial %in% replication_trials)
dose_gaps <- do.call(rbind, lapply(split(adu, list(adu$endpoint, adu$rho), drop = TRUE), function(d) {
  d <- d[match(replication_trials, d$trial), ]
  stopifnot(nrow(d) == 2, identical(d$trial, replication_trials))
  sign <- if (d$endpoint[1] == "ADCS-ADL-MCI") 1 else -1
  effect <- sign * (d$estimate[1] - d$estimate[2])
  se <- sqrt(sum(d$se^2))
  data.frame(endpoint = d$endpoint[1], rho = d$rho[1], emerge_increment = sign * d$estimate[1],
    engage_increment = sign * d$estimate[2], difference = effect, lower = effect - z * se,
    upper = effect + z * se)
}))
save_table(dose_gaps, "dose_replication")

amyloid <- subset(dose, endpoint == "Amyloid PET", select = c(comparison, rho, unit, estimate, ci_upper))
names(amyloid)[3:5] <- c("pet_unit", "pet_estimate", "pet_upper")
cdr_dose <- merge(subset(dose, endpoint == "CDR-SB"), amyloid, by = c("comparison", "rho"))
early_doses <- read("data/early_doses.csv")
early_doses$lower_removal_cl <- with(early_doses, lower_reduction_suvr * cl_per_suvr)
early_doses$higher_removal_cl <- with(early_doses, higher_reduction_suvr * cl_per_suvr)
early_doses$early_extra_cl <- early_doses$higher_removal_cl - early_doses$lower_removal_cl
save_table(early_doses, "early_dose_separation")
cdr_dose <- merge(cdr_dose, early_doses[c("comparison", "early_extra_cl")], by = "comparison", all.x = TRUE)
benchmarks <- do.call(rbind, lapply(c(.10, .25, .50), function(margin) {
  with(cdr_dose, data.frame(comparison, trial, kind, visit, highest_regimen_restriction, rho,
    terminal_pet_unit = pet_unit, terminal_extra_removal = -pet_estimate, terminal_pet_lower = -pet_upper,
    pet_point_reaches_10_cl = ifelse(pet_unit == "Centiloids", -pet_estimate >= 10, NA),
    pet_interval_exceeds_10_cl = ifelse(pet_unit == "Centiloids", -pet_upper > 10, NA),
    early_extra_cl, cdr_benefit = -estimate, cdr_lower = -ci_upper, cdr_upper = -ci_lower, margin,
    rules_out_margin = -ci_lower < margin, supports_margin = -ci_upper > margin,
    within_equivalence_margin = -ci_upper > -margin & -ci_lower < margin))
}))
save_table(benchmarks, "dose_benchmarks")

clearance <- read("data/clearance.csv")
clearance$active_observed <- with(clearance, active_clear / active_scanned)
clearance$placebo_observed <- with(clearance, placebo_clear_min / placebo_scanned)
clearance$active_lower <- with(clearance, active_clear / active_randomized)
clearance$active_upper <- with(clearance, (active_clear + active_randomized - active_scanned) / active_randomized)
clearance$placebo_lower <- with(clearance, placebo_clear_min / placebo_randomized)
clearance$placebo_upper <- with(clearance, (placebo_clear_max + placebo_randomized - placebo_scanned) / placebo_randomized)
clearance$rd_lower <- clearance$active_lower - clearance$placebo_upper
clearance$rd_upper <- clearance$active_upper - clearance$placebo_lower
stopifnot(all(clearance$active_scanned <= clearance$active_randomized),
  all(clearance$placebo_scanned <= clearance$placebo_randomized))
save_table(clearance, "clearance_missingness_bounds")

# Effects in disjoint baseline subgroups. Where the treatment-by-stage model
# is unavailable, independence is an approximate working covariance.
stage <- read("data/stage.csv")
stopifnot(is.numeric(stage$interaction_p), all(grepl("^https://", stage$source)),
  !anyDuplicated(stage[c("trial", "stratifier", "endpoint", "week", "stage")]))
save_table(stage, "stage_estimates")
stage_id <- c("trial", "stratifier", "endpoint", "week")
stage_pair <- merge(subset(stage, stage == "Earlier"), subset(stage, stage == "Later"),
  by = stage_id, suffixes = c("_early", "_late"))
stage_gap <- do.call(rbind, lapply(c(-1, 0, .5), function(rho) {
  with(stage_pair, {
    effect <- benefit_early - benefit_late
    low_se <- se_from_ci(ci_lower_early, ci_upper_early)
    high_se <- se_from_ci(ci_lower_late, ci_upper_late)
    se <- sqrt(low_se^2 + high_se^2 - 2 * rho * low_se * high_se)
    data.frame(trial, stratifier, endpoint, week, benefit_early, benefit_late, earlier_minus_later = effect,
      rho, lower = effect - z * se, upper = effect + z * se, reported_interaction_p = interaction_p_early)
  })
}))
save_table(stage_gap, "stage_interactions")

biomarkers <- read("data/biomarkers.csv")
biomarkers$placebo_lower <- with(biomarkers, placebo_change - z * placebo_se)
biomarkers$placebo_upper <- with(biomarkers, placebo_change + z * placebo_se)
save_table(biomarkers, "downstream_biomarkers")

# In the donanemab tau PET ANCOVA, the registry reports both arm SEs and
# the contrast CI. Reconstruct covariance to test fractional attenuation.
tau <- subset(biomarkers, endpoint == "Frontal tau PET" & !is.na(ci_lower) & !is.na(active_se))
stopifnot(nrow(tau) == 1)
tau_cov <- with(tau, (active_se^2 + placebo_se^2 - se_from_ci(ci_lower, ci_upper)^2) / 2)
stopifnot(abs(tau_cov) <= tau$active_se * tau$placebo_se)
attenuation <- do.call(rbind, lapply(c(.25, .50), function(fraction) {
  with(tau, {
    remainder <- 1 - fraction
    beyond_margin <- remainder * placebo_change - active_change
    se <- sqrt(remainder^2 * placebo_se^2 + active_se^2 - 2 * remainder * tau_cov)
    data.frame(trial, week, fraction, beyond_margin, lower = beyond_margin - z * se,
      upper = beyond_margin + z * se, estimated_arm_covariance = tau_cov)
  })
}))
save_table(attenuation, "frontal_tau_attenuation")

coverage <- read("data/coverage.csv")
annotations <- read(Sys.getenv("ANNOTATIONS_INPUT", "../../results/extended/tables/trial_annotations.csv"))
stopifnot(nrow(coverage) == 17, !anyDuplicated(coverage$study), setequal(coverage$study, annotations$Study))
save_table(merge(coverage, annotations[c("Study", "termination_status", "termination_reason", "biomarker_status")],
  by.x = "study", by.y = "Study", sort = FALSE), "study_coverage")

plot_rows <- subset(main, endpoint == "CDR-SB")
plot_rows$label_y <- ifelse(plot_rows$trial == "ENGAGE", plot_rows$extra_benefit - .12, plot_rows$extra_benefit)
g <- ggplot(plot_rows, aes(early_cl, extra_benefit, colour = drug)) +
  geom_hline(yintercept = 0, linewidth = .4, colour = "grey55") +
  geom_vline(xintercept = 30, linetype = "dotted", linewidth = .6, colour = "grey45") +
  geom_errorbar(aes(ymin = gain_lower_with_reading, ymax = gain_upper_with_reading), width = 1.1) +
  geom_point(size = 3.2) +
  geom_text(aes(y = label_y, label = trial), colour = "#243642", hjust = -.12, vjust = -.6, size = 3.8) +
  scale_x_continuous(breaks = seq(0, 80, 10), limits = c(8, 83)) +
  scale_colour_manual(values = c(aducanumab = "#B06233", donanemab = "#167D78", lecanemab = "#435FB0"),
    guide = "none") +
  labs(title = "Early plaque removal and subsequent clinical benefit",
    x = "Extra amyloid removed by weeks 24–27 (Centiloids)",
    y = "Additional CDR-SB benefit (points)",
    caption = paste("Additional benefit is the change in the treatment effect from the early visit to weeks 76–80.",
      "Approximate 95% intervals assume 0.5 visit correlation and zero fitted-arm correlation where needed.", sep = "\n")) +
  theme_minimal(base_size = 12) +
  theme(plot.title.position = "plot", plot.title = element_text(face = "bold", size = 17),
    panel.grid.minor = element_blank(), plot.caption = element_text(hjust = 0),
    plot.margin = margin(12, 18, 12, 12))
ggsave(file.path(out, "landmark.png"), g, width = 9.1, height = 4.6, dpi = 220, bg = "white")
