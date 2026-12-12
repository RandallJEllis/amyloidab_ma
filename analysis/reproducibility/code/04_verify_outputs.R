#!/usr/bin/env Rscript

root <- normalizePath(".")
tolerance <- 1e-8

compare_csv <- function(expected_path, actual_path) {
  if (!file.exists(actual_path)) stop("Missing generated file: ", actual_path)
  expected <- read.csv(expected_path, check.names = FALSE, stringsAsFactors = FALSE,
                       colClasses = "character", na.strings = NULL)
  actual <- read.csv(actual_path, check.names = FALSE, stringsAsFactors = FALSE,
                     colClasses = "character", na.strings = NULL)
  if (!identical(names(expected), names(actual))) stop("Column mismatch: ", actual_path)
  if (!identical(dim(expected), dim(actual))) stop("Dimension mismatch: ", actual_path)

  for (name in names(expected)) {
    x <- expected[[name]]
    y <- actual[[name]]
    x_missing <- is.na(x) | x == "" | x == "NA"
    y_missing <- is.na(y) | y == "" | y == "NA"
    if (!identical(x_missing, y_missing)) stop("Missing-value mismatch in ", actual_path, " column ", name)
    populated <- !x_missing
    if (!any(populated)) next
    xn <- suppressWarnings(as.numeric(x[populated]))
    yn <- suppressWarnings(as.numeric(y[populated]))
    numeric_column <- all(is.finite(xn)) && all(is.finite(yn))
    if (numeric_column) {
      scale <- pmax(1, abs(xn), abs(yn))
      if (any(abs(xn - yn) > tolerance * scale)) stop("Numeric mismatch in ", actual_path, " column ", name)
    } else if (!identical(x[populated], y[populated])) {
      stop("Text mismatch in ", actual_path, " column ", name)
    }
  }
  message("PASS ", actual_path)
}

compare_directory <- function(reference_dir, generated_dir) {
  reference_files <- sort(list.files(reference_dir, pattern = "\\.csv$", full.names = TRUE))
  if (!length(reference_files)) stop("No reference CSV files in ", reference_dir)
  for (reference_path in reference_files) {
    compare_csv(reference_path, file.path(generated_dir, basename(reference_path)))
  }
}

compare_directory(file.path(root, "results/primary/tables"), file.path(root, "generated/primary"))
compare_directory(file.path(root, "results/extended/tables"), file.path(root, "generated/extended"))
compare_directory(file.path(root, "results/audit/tables"), file.path(root, "generated/audit"))

message("PASS: all published CSV tables reproduced within tolerance ", tolerance)

for (stage in c(".", "daily_function", "dose_response", "adversarial")) {
  ref <- file.path("expansions", stage, "results")
  fresh <- file.path("generated", ref)
  stopifnot(identical(list.files(ref), list.files(fresh)))
  compare_directory(ref, fresh)
  for (path in list.files(fresh, pattern = "[.]png$", full.names = TRUE)) {
    stopifnot(file.size(path) > 1000, identical(readBin(path, "raw", 8),
      as.raw(c(137,80,78,71,13,10,26,10))))
  }
}

# Cross-check independently reported inputs and the signs used by each analysis.
load_table <- function(path) read.csv(path, stringsAsFactors = FALSE)
pet <- load_table("generated/expansions/results/pet_model_inputs.csv")
map <- load_table("generated/audit/pet_reconciliation.csv")
direct <- subset(map, status == "direct")
idx <- match(pet$study, direct$companion)
stopifnot(nrow(direct) == 6, all(pet$terminal_pet == -direct$amyloid_change_cl[idx]),
          all(pet$pet_week == direct$pet_week[idx]))
visits <- load_table("generated/audit/cdr_sb_timing_inputs.csv")
stopifnot(isTRUE(all.equal(visits$pet_week, map$pet_week[match(visits$study, map$Study)])))
arms <- subset(load_table("expansions/dose_response/data/arms.csv"),
               arm == "high" & endpoint == "Amyloid PET" & trial %in% c("EMERGE","ENGAGE"))
stopifnot(nrow(arms) == 2, all(arms$change_vs_placebo == -pet$terminal_pet[match(arms$trial, pet$study)]))
bio <- subset(load_table("expansions/adversarial/data/biomarkers.csv"),
              endpoint == "Amyloid PET" & week == 76 & population == "Combined tau" & trial == "TRAILBLAZER-ALZ 2")
stopifnot(nrow(bio) == 1, round(-bio$contrast, 1) == pet$terminal_pet[pet$study == bio$trial])
landmark <- subset(load_table("generated/expansions/adversarial/results/landmark_results.csv"), endpoint == "CDR-SB")
idx <- match(landmark$trial, pet$study)
stopifnot(nrow(landmark) == 4, !anyDuplicated(landmark$trial),
          all(abs(landmark$benefit_terminal + pet$cdr_md[idx]) <= .005),
          all(abs(landmark$extra_benefit - (landmark$benefit_terminal - landmark$benefit_early)) < tolerance))
replay <- load_table("generated/expansions/daily_function/results/engage_se_sensitivity.csv")
pool <- subset(load_table("generated/primary/all_outcome_sensitivity_results.csv"),
               analysis_id == "3.8" & scenario == "Cochrane class pool")
stopifnot(nrow(pool) == 1, nrow(replay) == 2,
          abs(pool$estimate - replay$estimate[replay$method == "ENGAGE trial-report SE"]) < tolerance)
message("PASS: companion snapshots, PET calibration, visits, clinical signs and ENGAGE replay")
