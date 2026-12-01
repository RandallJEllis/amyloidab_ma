#!/usr/bin/env Rscript
# Exploratory audit outputs. Does not alter the Cochrane class-pool estimand.
suppressPackageStartupMessages({library(readr); library(dplyr); library(metafor)})
dir.create("generated/audit", recursive = TRUE, showWarnings = FALSE)
d <- read_csv("generated/primary/cleaned_analysis_rows.csv", show_col_types = FALSE,
              col_types = cols(analysis_id = col_character(), source_analysis_id = col_character()))
pet_weeks <- c("EMERGE 2022"=78, "ENGAGE 2022"=78, "CREAD 2 2022"=53,
 "CREAD 2022"=105, "TRAILBLAZER-ALZ 2 2023"=76, "CLARITY AD 2023"=78,
 "SCarlet RoAD 2017"=100, "GRADUATE I 2023"=116, "GRADUATE II 2023"=116)
d <- d %>% mutate(
 clinical_window = case_when(
  grepl("above 24", Analysis.name) ~ ">24 months",
  grepl("24 months", Analysis.name) ~ "24 months",
  grepl("18 months", Analysis.name) ~ "18 months",
  grepl("12 months", Analysis.name) ~ "12 months"
 ),
 nominal_week = case_when(clinical_window == "24 months" ~ 104,
                          clinical_window == "18 months" ~ 78,
                          clinical_window == "12 months" ~ 52),
 timing_reference_week = coalesce(clinical_week, nominal_week),
 pet_week = unname(pet_weeks[Study]),
 pairing_status = case_when(is.na(amyloid_change_cl) ~ "Unknown / quarantined",
  is.na(pet_week) ~ "PET time requires verification",
  !is.na(timing_reference_week) & abs(pet_week - timing_reference_week) > 13 ~ "Time mismatch",
  !is.na(clinical_week) ~ "Time-compatible at verified clinical visit; PET population requires review",
  !is.na(nominal_week) | (clinical_window == ">24 months" & pet_week > 104) ~
    "Time-compatible at nominal window; dose and population require source verification",
  clinical_window == ">24 months" ~ "Time mismatch",
  TRUE ~ "Clinical timing requires verification"),
 instrument_status = coalesce(instrument, if_else(grepl("ADAS", Analysis.name),
   "Exact ADAS-Cog version requires trial-level verification; MD provisional",
   "Verify version, change score and analysis population in source")),
 source_locator = paste("CD016297-data-rows.csv", Study, source_analysis_id, sep=" | "),
 source_review_status = if_else(is.na(clinical_source),
   "Clinical visit and estimand retain source-export classification",
   "Clinical visit and adjusted contrast checked against trial report"))
write_csv(d %>% select(Study, analysis_id, Analysis.name, clinical_window, pet_week,
 clinical_week, timing_reference_week, amyloid_change_cl, amyloid_source, mapping_note,
 pairing_status, instrument_status, source_locator, source_review_status, clinical_source,
 clinical_source_url), "generated/audit/pet_clinical_pairings.csv")

# Metadata used in the website's calculation inspector, including raw-MD inputs.
write_csv(d %>% transmute(study=Study, analysis_id, outcome=Analysis.name,
 experimental_n=Experimental.N, control_n=Control.N,
 experimental_mean=Experimental.mean, control_mean=Control.mean,
 experimental_sd=Experimental.SD, control_sd=Control.SD,
 effect=Mean, ci_low=CI.start, ci_high=CI.end, variance=vi,
 raw_md, raw_variance, raw_method, adjusted_md, adjusted_ci_low, adjusted_ci_high,
 adjusted_control_change, exported_arm_estimand, clinical_week, active_dose, analysis_population,
 clinical_source, clinical_source_url, source_analysis_id,
 amyloid_change_cl, pairing_status, instrument_status, source_locator),
 "generated/audit/calculation_inputs.csv")

invalid_n <- d %>% filter((!is.na(Experimental.N) & Experimental.N <= 0) | (!is.na(Control.N) & Control.N <= 0))
write_csv(invalid_n, "generated/audit/invalid_denominators.csv")
if(nrow(invalid_n)) stop("Nonpositive denominators found")
bad_events <- d %>% filter(is_rr & ((!is.na(Experimental.cases) & (Experimental.cases > Experimental.N | Experimental.cases < 0)) | (!is.na(Control.cases) & (Control.cases > Control.N | Control.cases < 0))))
write_csv(bad_events, "generated/audit/invalid_event_counts.csv")
if(nrow(bad_events)) stop("Events exceed denominator")

fit <- function(x) {
 if(!nrow(x)) return(tibble(k=0L, estimate=NA_real_,ci_low=NA_real_,ci_high=NA_real_,p_value=NA_real_,tau2=NA_real_))
 if(nrow(x)==1) {
  se <- sqrt(x$vi)
  margin <- qnorm(.975) * se
  return(tibble(k=1L,estimate=x$yi,ci_low=x$yi-margin,ci_high=x$yi+margin,p_value=2*pnorm(-abs(x$yi/se)),tau2=0))
 }
 m <- rma.uni(yi=x$yi,vi=x$vi,method="REML",test=if(nrow(x)>=3) "knha" else "z")
 tibble(k=nrow(x),estimate=as.numeric(m$b),ci_low=m$ci.lb,ci_high=m$ci.ub,p_value=m$pval,tau2=m$tau2)
}
out <- list(); index <- 1L
for(id in unique(d$analysis_id)) for(biomarker in c(FALSE,TRUE)) for(approved in c(FALSE,TRUE)) for(cutoff in c(NA,2,4,5,6,8,10,12,20,30)) for(time_match in c(FALSE,TRUE)) {
 x <- d %>% filter(analysis_id==id)
 if(biomarker) x <- x %>% filter(biomarker_confirmed)
 if(approved) x <- x %>% filter(approved_generation)
 if(!is.na(cutoff)) x <- x %>% filter(!is.na(amyloid_change_cl), -amyloid_change_cl >= cutoff)
 if(time_match) x <- x %>% filter(grepl("^Time-compatible",pairing_status))
 z <- fit(x)
 is_rr <- d$is_rr[match(id,d$analysis_id)]
 if(is_rr) z <- z %>% mutate(across(c(estimate,ci_low,ci_high),exp))
 out[[index]] <- bind_cols(tibble(analysis_id=id,outcome=d$Analysis.name[match(id,d$analysis_id)],
 measure=if(is_rr) "RR" else if(d$is_md[match(id,d$analysis_id)]) "MD" else "SMD",
 biomarker,approved,cutoff_cl=cutoff,time_match,studies=paste(x$Study,collapse="; ")),z)
 index <- index+1L
}
write_csv(bind_rows(out),"generated/audit/independent_filter_sensitivities.csv")

# Leave-one-study-out regressions expose leverage in small ecological analyses.
reg <- list(); index <- 1L
for(id in c("1.1","1.4","2.1")) {
 x <- d %>% filter(analysis_id==id,!is.na(amyloid_change_cl)) %>% mutate(clearance=-amyloid_change_cl/10)
 for(omit in c("None",x$Study)) {
  y <- x %>% filter(Study!=omit)
  if(nrow(y)<4 || length(unique(y$clearance))<2) next
  m <- rma.uni(yi=yi,vi=vi,mods=~clearance,data=y,method="REML",test="knha")
  reg[[index]] <- tibble(analysis_id=id,omitted=omit,k=nrow(y),slope_per_10cl=as.numeric(m$b[2]),ci_low=m$ci.lb[2],ci_high=m$ci.ub[2],p_value=m$pval[2],interpretation="Exploratory ecological association; PET uncertainty not modelled")
  index <- index+1L
 }
}
write_csv(bind_rows(reg),"generated/audit/clearance_influence.csv")
cat("Generated pairing, input, filter and regression influence audit tables.\n")
