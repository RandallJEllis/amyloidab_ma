#!/usr/bin/env Rscript

suppressPackageStartupMessages(library(metafor))
output <- commandArgs(trailingOnly = TRUE)
stopifnot(length(output) <= 1)
out <- if (length(output)) output[[1]] else "results"
dir.create(out, recursive = TRUE, showWarnings = FALSE)

read_data <- function(name) read.csv(file.path("data", name), fileEncoding = "UTF-8")

readings <- read_data("figure_readings.csv")
stopifnot(!anyDuplicated(readings[c("measure", "trial", "stratum")]),
  all(readings$y0 != readings$y1))
scale <- with(readings, (value1 - value0) / (y1 - y0))
readings$active <- with(readings, value0 + (active_y - y0) * scale)
readings$placebo <- with(readings, value0 + (placebo_y - y0) * scale)

pet <- read_data("pet_clinical.csv")
stopifnot(!anyDuplicated(pet$study),
  all(abs(pet$clinical_week - pet$pet_week) <= 4),
  all(pet$cdr_low < pet$cdr_md & pet$cdr_md < pet$cdr_high),
  all(pet$reduction_cl > 0 & pet$residual_cl >= 0),
  all(is.na(pet$reduction_low) == is.na(pet$reduction_high)),
  all(with(subset(pet, !is.na(reduction_low)), reduction_low < reduction_cl & reduction_cl < reduction_high)),
  all(is.na(pet$early_low) == is.na(pet$early_high)),
  all(with(subset(pet, !is.na(early_low)), early_low < early_reported_cl & early_reported_cl < early_high)))
z <- qnorm(.975)
pet$vi <- ((pet$cdr_high - pet$cdr_low) / (2 * z))^2

pet$early_cl <- pet$early_reported_cl
suvr <- is.finite(pet$early_suvr_reduction)
pet$early_cl[suvr] <- with(pet[suvr, ], early_suvr_reduction * reduction_cl / terminal_suvr_reduction)
figure_pet <- subset(readings, measure == "Early PET")
stopifnot(!anyDuplicated(figure_pet$trial), all(figure_pet$trial %in% pet$study))
pet$early_cl[match(figure_pet$trial, pet$study)] <- figure_pet$placebo - figure_pet$active
stopifnot(identical(is.finite(pet$early_cl), is.finite(pet$early_week)),
  all(with(subset(pet, !is.na(early_week)), early_week >= 24 & early_week <= 27 & early_cl > 0)))

pet$terminal_pet <- pet$reduction_cl
pet$early_pet <- pet$early_cl
pet$residual_pet <- pet$residual_cl
pet$terminal_pet_se <- (pet$reduction_high - pet$reduction_low) / (2 * z)
pet$early_pet_se <- (pet$early_high - pet$early_low) / (2 * z)
pet$residual_pet_se <- NA_real_

score_fold <- function(cohort, held_out, models) {
  train <- cohort[cohort$drug != held_out, ]
  hold <- cohort[cohort$drug == held_out, ]
  k <- nrow(train)
  moderators <- setdiff(models, "intercept_only")
  estimable <- k >= 3 && length(unique(train$drug)) >= 2 &&
    all(vapply(train[moderators], function(x) length(unique(x)) >= 2, logical(1)))

  do.call(rbind, lapply(models, function(model) {
    use_pet <- model != "intercept_only"
    test_value <- if (use_pet) hold[[model]] else NA_real_
    test_se <- if (use_pet) hold[[paste0(model, "_se")]] else NA_real_
    rows <- data.frame(drug = held_out, study = hold$study, training_comparisons = k,
      training_drugs = length(unique(train$drug)), training_studies = paste(train$study, collapse = "; "),
      observed_cdr_md = hold$cdr_md, model, held_out_pet_cl = test_value, held_out_pet_se_cl = test_se,
      extrapolation = NA, estimate = NA_real_, lower = NA_real_, upper = NA_real_,
      lower_pet_se_5 = NA_real_, upper_pet_se_5 = NA_real_,
      lower_pet_se_10 = NA_real_, upper_pet_se_10 = NA_real_,
      lower_reported_pet_se = NA_real_, upper_reported_pet_se = NA_real_,
      status = if (estimable) "estimated" else "Insufficient training data for paired scoring")
    if (!estimable) return(rows)

    # Scale every PET predictor to a change of 10 CL.
    train_value <- train[[model]]
    fit_data <- train[c("cdr_md", "vi")]
    if (use_pet) fit_data$pet10 <- train_value / 10
    fit <- rma.uni(yi = cdr_md, vi = vi, mods = if (use_pet) ~ pet10 else ~ 1,
      data = fit_data, method = "REML", test = "adhoc")
    pred <- if (use_pet) predict(fit, newmods = test_value / 10) else predict(fit)
    rows$estimate <- pred$pred
    v <- pred$se^2 + fit$tau2 + hold$vi
    critical <- qt(.975, df = k - fit$p)
    margin <- critical * sqrt(v)
    rows$lower <- rows$estimate - margin
    rows$upper <- rows$estimate + margin
    if (use_pet) {
      rows$extrapolation <- test_value < min(train_value) | test_value > max(train_value)
      slope <- coef(fit)[[2]]
      margin5 <- critical * sqrt(v + (slope * .5)^2)
      margin10 <- critical * sqrt(v + slope^2)
      margin_reported <- critical * sqrt(v + (slope * test_se / 10)^2)
      rows$lower_pet_se_5 <- rows$estimate - margin5
      rows$upper_pet_se_5 <- rows$estimate + margin5
      rows$lower_pet_se_10 <- rows$estimate - margin10
      rows$upper_pet_se_10 <- rows$estimate + margin10
      rows$lower_reported_pet_se <- rows$estimate - margin_reported
      rows$upper_reported_pet_se <- rows$estimate + margin_reported
    }
    rows
  }))
}

cohorts <- list(weeks_76_to_80 = subset(pet, clinical_week >= 76 & clinical_week <= 80),
  add_week_116 = pet)
predictions <- do.call(rbind, lapply(names(cohorts), function(name) {
  d <- cohorts[[name]]
  models <- c("intercept_only", "terminal_pet", "residual_pet")
  if (all(is.finite(d$early_cl))) models <- c(models, "early_pet")
  folds <- lapply(unique(d$drug), function(drug) score_fold(d, drug, models))
  cbind(cohort = name, do.call(rbind, folds))
}))
predictions$absolute_error <- abs(predictions$estimate - predictions$observed_cdr_md)
predictions$covered <- with(predictions, lower <= observed_cdr_md & observed_cdr_md <= upper)
predictions$interval_width <- predictions$upper - predictions$lower
scored <- subset(predictions, status == "estimated")
drug_scores <- aggregate(cbind(absolute_error, covered, interval_width) ~ cohort + drug + model,
  scored, mean)
scores <- aggregate(cbind(absolute_error, covered, interval_width) ~ cohort + model, drug_scores, mean)
names(scores)[3:5] <- c("drug_weighted_mae_points", "drug_weighted_coverage", "drug_weighted_pi_width")
scores$scored_drugs <- mapply(function(cohort, model) {
  sum(drug_scores$cohort == cohort & drug_scores$model == model)
}, scores$cohort, scores$model)
scores$total_drugs <- vapply(cohorts[scores$cohort], function(d) length(unique(d$drug)), integer(1))
stopifnot(all(scored$interval_width > 0), all(!mapply(function(drug, studies) {
  any(pet$drug[match(strsplit(studies, "; ", fixed = TRUE)[[1]], pet$study)] == drug)
}, predictions$drug, predictions$training_studies)))

events <- read_data("clinical_events.csv")
stopifnot(with(events, all(active_events >= 0 & active_events <= active_n & active_n > 0 &
  placebo_events >= 0 & placebo_events <= placebo_n & placebo_n > 0)),
  !anyDuplicated(events[c("trial", "stratum", "endpoint")]))
events$active_per_1000 <- 1000 * events$active_events / events$active_n
events$placebo_per_1000 <- 1000 * events$placebo_events / events$placebo_n
events$difference_per_1000 <- events$active_per_1000 - events$placebo_per_1000

# Newcombe's difference interval uses Wilson limits for both binomial proportions.
# Progression numerators come from censored analyses and are paired with the
# published time-to-event estimates and confidence intervals.
safety <- events$endpoint != "Recorded global CDR progression"
stopifnot(all(with(events[!safety, ], 0 < hr_low & hr_low < hr & hr < hr_high)),
  all(is.na(events$hr[safety])))
wilson <- function(x, n) {
  p <- x / n
  centre <- (p + z^2 / (2 * n)) / (1 + z^2 / n)
  margin <- z * sqrt(p * (1 - p) / n + z^2 / (4 * n^2)) / (1 + z^2 / n)
  list(low = centre - margin, high = centre + margin)
}
a <- wilson(events$active_events[safety], events$active_n[safety])
b <- wilson(events$placebo_events[safety], events$placebo_n[safety])
pa <- events$active_per_1000[safety] / 1000
pb <- events$placebo_per_1000[safety] / 1000
events$rd_low_per_1000 <- NA_real_
events$rd_high_per_1000 <- NA_real_
events$rd_low_per_1000[safety] <- 1000 * (pa - pb - sqrt((pa - a$low)^2 + (b$high - pb)^2))
events$rd_high_per_1000[safety] <- 1000 * (pa - pb + sqrt((a$high - pa)^2 + (pb - b$low)^2))

progression <- subset(readings, measure == "Progression",
  select = c(trial, stratum, window, active, placebo, source, note))
progression$method <- "Kaplan–Meier plot"

# Use the same baseline stage weights for both arms. The dossier reports the
# stage-specific definition in its subgroup curves and event table.
clarity <- subset(events, trial == "CLARITY AD" & endpoint == "Recorded global CDR progression")
stage_names <- c("Mild cognitive impairment", "Mild dementia")
stage_counts <- clarity[match(stage_names, clarity$stratum), ]
stage_curves <- subset(progression, trial == "CLARITY AD")
stage_curves <- stage_curves[match(stage_names, stage_curves$stratum), ]
overall_counts <- subset(clarity, stratum == "Overall")
stopifnot(nrow(overall_counts) == 1,
  sum(stage_counts$active_n) == overall_counts$active_n,
  sum(stage_counts$placebo_n) == overall_counts$placebo_n,
  sum(stage_counts$active_events) == overall_counts$active_events,
  sum(stage_counts$placebo_events) == overall_counts$placebo_events)
stage_weights <- stage_counts$active_n + stage_counts$placebo_n
standardized <- data.frame(trial = "CLARITY AD", stratum = "Overall (stage-specific thresholds)",
  window = "18 months",
  active = weighted.mean(stage_curves$active, stage_weights),
  placebo = weighted.mean(stage_curves$placebo, stage_weights),
  source = paste(stage_curves$source, collapse = " | "),
  note = "Both arms standardized to the pooled MCI and mild dementia proportions in Table 4-24's analysis set.",
  method = "Stage-standardized Kaplan–Meier plots")
progression <- rbind(standardized, progression)

stopifnot(all(progression$active >= 0 & progression$active <= 1),
  all(progression$placebo >= 0 & progression$placebo <= 1))
progression$approx_active_per_1000 <- round(progression$active * 1000)
progression$approx_placebo_per_1000 <- round(progression$placebo * 1000)
progression$approx_difference_per_1000 <- with(progression, round((active - placebo) * 1000))
progression[c("active", "placebo")] <- NULL

write_result <- function(data, name) {
  write.csv(data, file.path(out, name), row.names = FALSE, na = "")
}
write_result(pet[c("study", "drug", "clinical_week", "pet_week", "early_week",
  "early_cl", "terminal_pet", "residual_pet", "early_pet_se", "terminal_pet_se", "cdr_md", "cdr_low",
  "cdr_high")], "pet_model_inputs.csv")
write_result(predictions, "pet_predictions.csv")
write_result(scores, "pet_prediction_summary.csv")
write_result(events, "absolute_outcomes.csv")
write_result(progression, "fixed_horizon_progression.csv")
print(scores, row.names = FALSE)
