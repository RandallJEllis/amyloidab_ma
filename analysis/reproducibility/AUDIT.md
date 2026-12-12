# Consolidation audit · 12 December 2026

[Decisions and numerical impact](CORRECTIONS.md) · [All 17 PET mappings](results/audit/tables/pet_reconciliation.csv) · [Calibration sensitivity](results/audit/tables/pet_calibration_sensitivity.csv) · [ENGAGE replay](expansions/daily_function/results/engage_se_sensitivity.csv) · [Release differences](manifest/release-differences.csv)

The ledger compares pooled specifications and regressions against the local 0.6.0 checkpoint. The following dated sections describe earlier versions.

# CDR-SB sensitivity analyses, 1 December 2026

The timing check uses source-dated CDR-SB visits at weeks 76–80, 100–108, and 109 or later. It retains the release SMDs and Centiloid estimates. CLARITY AD's clinical and PET endpoints use the FDA review's week 79 in this check. CREAD and CREAD 2 PET timing follows the compilation underlying those inherited estimates, with PET dose, population, and magnitude outside this timing check. Source locators and eligibility decisions are in the timing input CSV. [CLARITY AD FDA review](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2024/761269Orig1s001.pdf) · [Imbimbo et al., Table 1](https://doi.org/10.1093/brain/awae216)

The two-trial interval check includes each pivotal trial's published adjusted CDR-SB contrast. With one trial per drug, the pooled interval is sensitive to the method for handling heterogeneity. The fixed heterogeneity settings show conditional uncertainty across a range of τ values in CDR-SB points. The follow-up and interval analyses are exploratory.

# Trial-report corrections, 1 December 2026

[clinical_contrasts.csv](data/curated/clinical_contrasts.csv) records the seven reviewed source rows, original Cochrane IDs, corrected analysis IDs, exact visits and instruments, doses, populations, and trial-reported adjusted MDs and confidence limits. The SCarlet RoAD 225 mg comparisons excluded APOE ε4 homozygotes. EXPEDITION 3 reported secondary endpoint contrasts descriptively after the primary endpoint missed its statistical criterion. The other arm-based MDs retain unverified estimands. The EXPEDITION 3 SMDs still represent the exported final-score contrasts. Percent slowing requires the verified adjusted contrast and placebo decline from the same trial analysis.

SCarlet RoAD's week-104 clinical results and week-100 PET meet the timing screen at 24 months. ADAS-Cog13 and CDR-SB also contribute their adjusted contrasts to the standalone 24-month MD analyses. The placebo changes for the restricted 225 mg comparisons could not be verified from the published placebo column, so these ratios are missing. The SCarlet RoAD Centiloid magnitude remains inherited from the prior compilation. The PET substudy and clinical population still require compatibility assessment. The original export is preserved for Cochrane reproduction. See [Ostrowitzki et al., Table 2 and Figure 3](https://doi.org/10.1186/s13195-017-0318-y) and [Honig et al., Table 2](https://doi.org/10.1056/NEJMoa1705971).

Bapineuzumab 3000 and 3001 remain early-terminated trials. Their stopping reasons are verified as an efficacy decision based on companion trials, distinct from the ARIA-related withdrawal of the 2.0 mg/kg arm in study 3000. [Vandenberghe et al.](https://doi.org/10.1186/s13195-016-0189-7)

# Continuous-clearance addition, 2 October 2026

The release 0.5.0 continuous explorer exposes all recorded PET–clinical pairs and their existing verification status. An optional 78 ± 13 week timing screen is an exploratory restriction only. The new R stage exports fitted curves and pointwise confidence bands, trial weights, all membership decisions, and leave-one-trial/drug-out slopes. Existing all-PET slopes are checked against the primary analysis. Models with fewer than four trials are not estimated. None of these changes resolves the primary-source, dose or population uncertainties described below, and PET measurement error remains unmodelled. Treat every continuous model as exploratory; there are only 5–8 trials in the unrestricted endpoint-specific sets.

# Scientific audit and interpretation, 23 September 2026

Release 0.4.0 adds biomarker-confirmed ≥10 CL reduction without approval selection. Approval selection in the retained comparator was an investigator choice, not a Snyder et al. criterion. The new condition includes gantenerumab when the endpoint is available; all ≥10 CL trials in the present dataset also required biomarkers, so its results match the clearance-only condition. There are 11 primary conditions.

This is a single-reviewer audit, not independent duplicate extraction. Release 0.3.0 retains the original Cochrane evidence set and makes uncertainty in investigator-defined restrictions explicit. The literature search remains current through 7 August 2025; this release does not claim a new systematic search. The release-wide clearance sensitivity ladder is ≥2, ≥4, ≥6, ≥8, ≥10, and ≥12 Centiloids (CL); the ≥10 CL member remains the response-conforming condition.

## Confirmed implementation defects corrected

- The integrity audit now reads fresh primary and extended outputs. It checks duplicate study/outcome keys, missing annotations, confidence-interval ordering, variances, identifiers and reproduction of the source estimates and compatible inference.
- Every row excluded for an invalid effect or variance is exported. Positive denominator and event-count checks run in the audit stage.
- “Response criteria” is replaced in the interface by the explicit investigator-defined inclusion rule. The historical machine key is retained so earlier results remain comparable. Snyder et al. did not specify 10 CL, a time tolerance, or this conjunction of criteria.
- The manuscript is generated from the release registry. Prior manuscript counts and descriptions of prospective specification are superseded.
- The evidence search date is separate from the analysis release date.
- The Centiloid threshold ladder is read from `config/release.json` and used to generate the primary R scenarios, website controls, manuscript wording, and verification expectations. No ladder value is presented as a Snyder et al. cutoff.

## PET mapping correction

The former Marguerite RoAD entry was −59.65 CL, described as high-dose gantenerumab at 208 weeks. Its mapping did not establish a placebo-adjusted PET contrast compatible with the randomized clinical phase. Neve et al. distinguish low-dose double-blind treatment from high-dose open-label treatment and describe PET changes in the extension. We quarantine the old measurement rather than substitute an inferred value. This changes clearance-selected results but does not exclude the trial's clinical data from unrestricted conditions.

Source: Neve et al., 2024, doi:10.3233/JAD-240221, study-design and “Assessment of changes in amyloid load over time” sections. GRADUATE week 116 PET design is documented in Bateman et al., doi:10.1056/NEJMoa2304430, Biomarkers section.

## Remaining source uncertainties

`pet_clinical_pairings.csv` records every included outcome pairing. A time-compatible label checks only an approximate time screen; it does not certify dose, population, PET subgroup, tracer, adjustment model or primary-source numerical verification. Other Centiloid entries inherited from the compilation remain provisional until independently checked. No unknown PET value is treated as evidence of zero amyloid reduction.

The independent time-screen sensitivity uses ±13 weeks around nominal 18- or 24-month windows, and PET after 104 weeks for the >24-month category. These are new exploratory operational choices. A trial with available PET can remain in the historical ≥10-CL condition despite a time mismatch; the stricter time-screen condition makes the impact visible.

## Effect measures and inferential limits

The raw-MD companion uses exported arm means, SDs and corresponding N. Exact ADAS-Cog versions and adjusted-contrast compatibility still require source review. The displayed MD is not an SMD back-conversion. Do not automatically promote all MD results to a common-scale confirmatory analysis. A future verified extraction should record exact version, range, phase, dose, time, population, randomized N, analyzed N, adjusted estimate and its SE, and source page/table.

The package supplies exploratory independent-filter estimates for every retained outcome, including empty sets. It does not infer significance of differences between overlapping conditions. Selection based on approval or futility can select successful agents. Clearance regressions have few observations, ignore PET predictor measurement error and cannot establish mediation. Leave-one-study-out slopes expose influential observations. No causal interpretation or claim of absence of functional unblinding follows from these regressions.

Clinical benchmark tooltips now explain the individual-change origin and mismatch with between-group effects at 18 months. Historical PDF reports and workbooks are retained as clearly labeled v0.1.1 artifacts; the generated manuscript, current tables and registry supersede their numerical summaries where changed.

## Release and review

The authoritative source is `analysis/reproducibility` in the repository. The previous release remains available at baseline Git commit b95530a. New files, raw hashes, environment versions, and generated results are versioned together. Before journal submission, a second reviewer should verify primary-source PET values, clinical estimands and instrument versions; this audit does not certify those unresolved items.
