#!/usr/bin/env Rscript

suppressPackageStartupMessages({
  library(dplyr)
  library(metafor)
  library(readr)
})

keys <- c("study", "analysis_id")
id_columns <- cols(analysis_id = col_character())
windows <- tibble::tribble(
  ~analysis_id, ~window, ~first_week, ~last_week,
  "2.1", "18 months", 76, 80,
  "2.2", "24 months", 100, 108,
  "2.3", "Above 24 months", 109, Inf
)
contrasts <- read_csv("generated/primary/cleaned_analysis_rows.csv",
  col_types = id_columns, show_col_types = FALSE) %>%
  filter(analysis_id %in% windows$analysis_id) %>%
  transmute(study = Study, analysis_id, outcome = Analysis.name, agent = Subgroup,
    release_clinical_week = clinical_week, clearance_cl = -amyloid_change_cl,
    smd = yi, smd_variance = vi, raw_md, raw_variance, active_2026)

visits <- read_csv("data/curated/cdr_sb_visit_sources.csv", col_types = id_columns, show_col_types = FALSE)
stopifnot(!nrow(problems(visits)), !anyDuplicated(visits[keys]),
  !nrow(anti_join(visits, contrasts, by = keys)), !nrow(anti_join(contrasts, visits, by = keys)),
  all(is.finite(visits$clinical_week) & visits$clinical_week > 0),
  !anyNA(visits$clinical_source), !anyNA(visits$clinical_source_url),
  all(is.na(visits$pet_week) | (visits$pet_week > 0 & !is.na(visits$pet_time_source) & !is.na(visits$pet_time_source_url))))

timing_inputs <- contrasts %>%
  left_join(visits, by = keys, relationship = "one-to-one") %>%
  left_join(windows, by = "analysis_id", relationship = "many-to-one") %>%
  mutate(
    within_clinical_window = between(clinical_week, first_week, last_week),
    pet_gap_weeks = abs(pet_week - clinical_week),
    pet_available = is.finite(clearance_cl),
    pet_within_13_weeks = pet_available & is.finite(pet_gap_weeks) & pet_gap_weeks <= 13,
    pet_within_4_weeks = pet_within_13_weeks & pet_gap_weeks <= 4,
    clears_10_cl = pet_available & clearance_cl >= 10
  )
stopifnot(all(is.na(timing_inputs$release_clinical_week) |
  timing_inputs$release_clinical_week == timing_inputs$clinical_week),
  all(is.finite(timing_inputs$smd)), all(is.finite(timing_inputs$smd_variance) & timing_inputs$smd_variance > 0))

fit_mean <- function(y, v, method = "REML", test = "z", tau = NA_real_) {
  k <- length(y)
  if (k == 0) {
    return(tibble(k = k, status = "No contributing comparisons", estimate = NA_real_,
      ci_low = NA_real_, ci_high = NA_real_, tau2 = NA_real_, df = NA_real_))
  }
  if (k == 1) {
    margin <- qnorm(.975) * sqrt(v)
    return(tibble(k = k, status = "Single trial", estimate = y,
      ci_low = y - margin, ci_high = y + margin, tau2 = NA_real_, df = NA_real_))
  }
  fit <- rma.uni(yi = y, vi = v, method = method, test = test, tau2 = tau^2)
  tibble(k = k, status = "Pooled", estimate = as.numeric(fit$b), ci_low = fit$ci.lb,
    ci_high = fit$ci.ub, tau2 = fit$tau2, df = if (test == "z") NA_real_ else k - 1)
}

timing_results <- timing_inputs %>%
  group_by(analysis_id, window, outcome) %>%
  group_modify(~ {
    d <- .x
    verified <- d$within_clinical_window
    scopes <- list(
      all = rep(TRUE, nrow(d)),
      clinical_window = verified,
      pet_recorded = verified & d$pet_available,
      pet_recorded_10 = verified & d$clears_10_cl,
      gap_13 = verified & d$pet_within_13_weeks,
      gap_13_10 = verified & d$pet_within_13_weeks & d$clears_10_cl,
      gap_4 = verified & d$pet_within_4_weeks,
      gap_4_10 = verified & d$pet_within_4_weeks & d$clears_10_cl
    )
    labels <- c("All release comparisons", "Verified clinical window", "Recorded PET",
      "Recorded PET and ≥10 CL", "PET within 13 weeks", "PET within 13 weeks and ≥10 CL",
      "PET within 4 weeks", "PET within 4 weeks and ≥10 CL")
    bind_rows(lapply(seq_along(scopes), function(i) {
      selected <- d[scopes[[i]], ]
      inference <- if (nrow(selected) >= 3) "knha" else "z"
      bind_cols(tibble(scope = names(scopes)[i], scenario = labels[i], measure = "SMD",
        studies = paste(selected$study, collapse = "; ")),
        fit_mean(selected$smd, selected$smd_variance, test = inference))
    }))
  }) %>% ungroup()

pivotal <- read_csv("data/curated/cdr_sb_pivotal_contrasts.csv", col_types = id_columns, show_col_types = FALSE)
pivotal_trials <- timing_inputs %>% filter(analysis_id == "2.1", active_2026)
stopifnot(!nrow(problems(pivotal)), nrow(pivotal_trials) == 2, !anyDuplicated(pivotal[keys]),
  !nrow(anti_join(pivotal, pivotal_trials, by = keys)), !nrow(anti_join(pivotal_trials, pivotal, by = keys)),
  all(is.finite(pivotal$adjusted_md) & is.finite(pivotal$ci_low) & is.finite(pivotal$ci_high) &
    pivotal$ci_low < pivotal$adjusted_md & pivotal$adjusted_md < pivotal$ci_high),
  !anyNA(pivotal$contrast_source), !anyNA(pivotal$contrast_source_url))

interval_inputs <- pivotal_trials %>%
  inner_join(pivotal, by = keys, relationship = "one-to-one") %>%
  transmute(study, analysis_id, outcome, agent, clinical_week, population, contrast_source,
    contrast_source_url, adjusted_md, adjusted_ci_low = ci_low, adjusted_ci_high = ci_high,
    adjusted_se = (ci_high - ci_low) / (2 * qnorm(.975)),
    release_md = raw_md, release_se = sqrt(raw_variance))
stopifnot(all(is.finite(interval_inputs$release_md)),
  all(is.finite(interval_inputs$release_se) & interval_inputs$release_se > 0))

methods <- tibble::tribble(
  ~method_id, ~scenario, ~estimator, ~test, ~assumed_tau,
  "common_effect", "Common-effect Wald", "EE", "z", NA_real_,
  "reml_wald", "REML Wald", "REML", "z", NA_real_,
  "reml_hk", "REML Hartung–Knapp", "REML", "knha", NA_real_,
  "reml_modified_hk", "REML modified Hartung–Knapp", "REML", "adhoc", NA_real_,
  "tau_010", "Wald at fixed τ = 0.10", "REML", "z", 0.10,
  "tau_025", "Wald at fixed τ = 0.25", "REML", "z", 0.25,
  "tau_050", "Wald at fixed τ = 0.50", "REML", "z", 0.50
)

interval_results <- bind_rows(lapply(c("reported_adjusted", "release_arm_summary"), function(input_set) {
  adjusted <- input_set == "reported_adjusted"
  y <- if (adjusted) interval_inputs$adjusted_md else interval_inputs$release_md
  se <- if (adjusted) interval_inputs$adjusted_se else interval_inputs$release_se
  bind_rows(lapply(seq_len(nrow(methods)), function(i) {
    m <- methods[i, ]
    bind_cols(tibble(analysis_id = "2.1", outcome = first(interval_inputs$outcome), measure = "MD",
      input_set = input_set, method_id = m$method_id, scenario = m$scenario,
      assumed_tau_points = m$assumed_tau, studies = paste(interval_inputs$study, collapse = "; ")),
      fit_mean(y, se^2, method = m$estimator, test = m$test, tau = m$assumed_tau))
  }))
}))

# Reference fits are expected to reproduce the released estimates.
reference <- read_csv("generated/primary/all_outcome_sensitivity_results.csv",
  col_types = id_columns, show_col_types = FALSE) %>%
  filter(analysis_id %in% windows$analysis_id, scenario == "Cochrane class pool")
comparison <- filter(timing_results, scope == "all") %>%
  inner_join(reference %>% select(analysis_id, k, estimate, ci_low, ci_high),
    by = "analysis_id", suffix = c("", "_reference"), relationship = "one-to-one")
baseline <- read_csv("generated/primary/raw_mean_difference_results.csv",
  col_types = id_columns, show_col_types = FALSE) %>%
  filter(analysis_id == "2.1", scenario == "Currently active agents: lecanemab + donanemab")
release_fit <- filter(interval_results, input_set == "release_arm_summary", method_id == "reml_wald")
stopifnot(nrow(comparison) == nrow(windows), all(comparison$k == comparison$k_reference),
  nrow(baseline) == 1, release_fit$k == baseline$k)
for (field in c("estimate", "ci_low", "ci_high")) {
  stopifnot(all(abs(comparison[[field]] - comparison[[paste0(field, "_reference")]]) < 1e-8),
    abs(release_fit[[field]] - baseline[[field]]) < 1e-8)
}

write_csv(timing_inputs %>% select(-release_clinical_week, -raw_md, -raw_variance, -active_2026, -first_week, -last_week),
  "generated/audit/cdr_sb_timing_inputs.csv")
write_csv(timing_results, "generated/audit/cdr_sb_timing_sensitivity.csv")
write_csv(interval_inputs, "generated/audit/cdr_sb_interval_inputs.csv")
write_csv(interval_results, "generated/audit/cdr_sb_interval_sensitivity.csv")
cat("Generated CDR-SB follow-up and two-trial interval sensitivities. Reference fits reproduced.\n")
