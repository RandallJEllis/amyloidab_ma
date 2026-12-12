# Living Amyloid Evidence: unified reproducibility package

## Release 0.7.0

Start with the [corrections](CORRECTIONS.md) and [audit tables](AUDIT.md). Run the quick start below from this folder. All four retrospective companions run after the core analysis. Their inputs and published snapshots live in [expansions](expansions/README.md). The companion pipeline reads fresh timing, annotation, PET and dose outputs during the build. It compares 26 companion CSVs at a scaled tolerance of 1e−8 and checks the three PNGs for successful creation. Font rendering can differ across systems.

[Daily function](expansions/daily_function/README.md) · [Dose response](expansions/dose_response/README.md) · [Joint protocol](expansions/adversarial_protocol.md) · [Adversarial results](expansions/adversarial/README.md)

## Release 0.6.0

`code/12_cdr_sb_sensitivities.R` adds two exploratory checks using the v0.5.1 evidence set. First, it compares the CDR-SB pools after checking clinical visits against the trial reports, requiring recorded PET, and limiting the PET-to-clinical gap to 13 or 4 weeks. The models use the existing ≥10 CL restriction where indicated and retain the release SMDs. Second, it compares pooled CDR-SB intervals for CLARITY AD and TRAILBLAZER-ALZ 2 using the published adjusted contrasts and the release's arm-based inputs. The output includes common-effect, REML Wald, Hartung–Knapp and fixed-heterogeneity intervals.

The methods and results document presents both checks. The four `cdr_sb_*.csv` files in `results/audit/tables/` provide the estimates and trial-level inputs. Source references and the two adjusted estimates are recorded in `data/curated/`. The primary, extended and continuous-clearance estimates reproduce v0.5.1. The evidence search cutoff is 7 August 2025.

## Release 0.5.1

The 1 December 2026 correction moves three SCarlet RoAD clinical contrasts to 24 months, verifies its PET visit at week 100, uses published adjusted effects for the seven reviewed SCarlet RoAD and EXPEDITION 3 endpoints, and corrects stopping reasons for two bapineuzumab trials. The [trial-report input table](data/curated/clinical_contrasts.csv) and [audit](AUDIT.md) document the evidence. Cochrane reproduction uses the original export. Commit 9ad1e69 preserves the comparison with v0.5.0. The search cutoff is 7 August 2025.

Percent slowing is calculated from verified adjusted treatment contrasts and placebo changes when the placebo group worsens by at least 0.25 points. Other trial ratios are left missing. The reviewed adjustments apply to the point-scale results. Exported SMD effects keep their original estimands.

## Release 0.5.0: continuous-clearance explorer

Release date: 2 October 2026. The literature search cutoff remains 7 August 2025.

The website now exposes the existing ADAS-Cog, CDR-SB and MMSE 18-month SMD meta-regressions with linked trial inputs, weights, and pointwise 95% confidence bands. `code/11_continuous_clearance.R` reproduces the existing all-PET slopes and adds an approximate timing-screen sensitivity and leave-one-trial/drug-out models. It runs after the pairing audit and before the registry builder in `run_all.sh`.

The all-PET model includes every numeric mapping available for the selected clinical endpoint, including increases and small reductions; unknown or quarantined PET is excluded and never imputed as zero. The timing screen retains PET at 78 ± 13 weeks, without certifying dose or population compatibility. Models use REML and Hartung–Knapp inference (k − 2 degrees of freedom), an estimated intercept and a continuous predictor in 10-CL units. Confidence bands describe the mean association only and stop at the observed predictor range. Bubble areas use inverse (clinical variance + residual heterogeneity) weights. Models with fewer than four trials or fewer than two distinct predictor values are not estimated; this computational minimum does not establish statistical reliability. The timing-screen MMSE set has only three trials.

The new `results/audit/tables/continuous_clearance_explorer.json` contains models, curves, full membership and every omission sensitivity. Companion `continuous_clearance_models.csv`, `continuous_clearance_inputs.csv` and `continuous_clearance_sensitivity.csv` provide tabular downloads. Existing clinical estimates and PET mappings are unchanged. No new primary-source verification is claimed, PET predictor uncertainty is not modelled, and trial-level associations cannot establish mediation or clinical meaningfulness. All added sensitivities are exploratory and unadjusted for multiplicity.

## Release 0.4.0: biomarker-confirmed clearance without approval selection

The new **Biomarker-confirmed, ≥10 CL reduction** condition requires both biomarker confirmation at enrollment and a recorded placebo-adjusted reduction of at least 10 CL. It places no restriction on antibody approval. The prior approval-restricted condition remains available for comparison. The approval restriction and the numerical 10 CL cutoff are investigator choices, not criteria specified by Snyder et al.

Across all endpoints, this condition includes EMERGE, ENGAGE, CLARITY AD, TRAILBLAZER-ALZ 2, SCarlet RoAD, GRADUATE I, and GRADUATE II. The latter three are gantenerumab trials excluded by the approval restriction. Only trials reporting the selected endpoint contribute to its estimate. In this dataset all ≥10 CL trials also required biomarker confirmation, so this condition currently reproduces the unrestricted ≥10 CL results.

## Release 0.3.0 threshold-sensitivity changes

Read [AUDIT.md](AUDIT.md) before interpreting this release. The ≥10-CL rule is investigator-defined; Snyder et al. did not specify a numerical clearance threshold. Marguerite RoAD's prior high-dose extension PET mapping is quarantined. Independent-filter sensitivities and a pairing ledger show the consequences and unresolved uncertainties. The exact ADAS-Cog version and clinical estimand review is still pending, so raw MD companions remain provisional.

This release adds an explicit investigator-defined Centiloid sensitivity ladder at **≥2, ≥4, ≥6, ≥8, ≥10, and ≥12 CL**. The existing ≥10-CL response condition is unchanged; the additional thresholds show how estimates vary when the plaque-reduction rule is changed. Snyder et al. did not specify a numerical clearance threshold, so none of these thresholds should be interpreted as a response-defined or validated clinical cutoff.

The literature search is current through **7 August 2025**. The analysis release date is separate. Historical v0.1.1 PDF reports/workbooks are archived presentation artifacts and may contain superseded results. Use `manuscript/methods-results.md`, the current CSV snapshots, and `site/evidence.json` for this release.

### Marguerite RoAD PET clarification

Marguerite RoAD remains part of the clinical evidence base; the correction concerns only its trial-level amyloid PET classification. The randomized study evaluated low-dose gantenerumab (105/225 mg every 4 weeks) versus placebo. After the randomized phase was stopped for futility, participants could enter an open-label extension with substantially higher doses, up to 1,200 mg every 4 weeks. The previously used **−59.65 Centiloid** value came from that later high-dose extension (reported at approximately 208 weeks), not from a compatible placebo-adjusted PET contrast during the randomized clinical phase. See Neve et al., [*Long-Term Safety of Gantenerumab in Participants with Alzheimer’s Disease*](https://doi.org/10.3233/JAD-240221).

Because the extension measurement combines a different dose, treatment phase, time point, and comparison context, it cannot be used to classify the randomized Marguerite RoAD clinical outcome as having achieved the investigator-defined **≥10-CL reduction** threshold. The value is therefore **quarantined as unknown**, rather than replaced with an inferred estimate or interpreted as evidence that the treatment failed to remove amyloid. The pairing ledger records the reason in `results/audit/tables/pet_clinical_pairings.csv`, and the mapping is visible in `results/primary/tables/amyloid_clearance_mapping.csv`.

This means Marguerite RoAD:

- remains eligible for **All antibodies**;
- remains eligible for **Biomarker-confirmed**, because amyloid pathology was required at enrollment;
- remains available for randomized clinical and safety outcomes in conditions that do not require a PET value;
- is not counted as a demonstrated-clearance trial, and therefore is not eligible for the **Clears ≥10 CL** or the biomarker-confirmed/approved/≥10-CL intersection; and
- is not assigned a value in continuous-clearance analyses.

The clinical rows are not deleted or re-estimated. Endpoint-specific analyzed sample sizes remain those supplied by Cochrane; for example, the 24-month ADAS-Cog row has 16 analyzed participants in the gantenerumab arm and 30 in placebo, whereas the study-level randomized population was 387. Removing the incompatible PET mapping affects only clearance-dependent results: seven 24-month clearance-selected specifications become empty and other 24-month estimates change from two contributing studies to one. The 18-month headline estimates are unchanged. The complete numerical ledger is `manifest/release-differences.csv`.

For a pinned environment, run `Rscript environment/restore.R`, then `sh run_all.sh`. The `renv.lock` includes R 4.4.2 and transitive package versions. `environment/install_dependencies.R` is a convenience fallback, not a pinned restoration. A fresh computer needs network access and, where binary packages are unavailable, R build tools.

Additional pipeline outputs:

- `results/audit/tables/pet_clinical_pairings.csv`: pairing status and source locator for every retained clinical row.
- `results/primary/tables/amyloid_clearance_mapping.csv`: the numeric active-minus-placebo Centiloid change, source, and qualification note for every trial with a recorded mapping; the same table is downloadable from the website as `amyloid-clearance-mapping.csv`.
- `calculation_inputs.csv`: arm inputs, raw effect reconstruction, variances and denominator fields.
- `independent_filter_sensitivities.csv`: all outcomes crossed with enrollment, approval, PET thresholds and approximate time-screen options, including empty sets.
- `clearance_influence.csv`: leave-one-study-out ecological regression sensitivity.
- `manifest/release-differences.csv`: changed estimates relative to v0.6.0.
- `generated/manuscript/methods-results.md`: recreated by `code/09_manuscript.mjs` after every run.

`code/08_traceability.R` runs before registry assembly; audit snapshots are verified alongside primary and extended snapshots. The integrity audit reads the newly generated files. The repository's `scripts/release.mjs` assembles the website and single ZIP from this source tree; `--accept-snapshots` is reserved for intentional reviewed release updates. Source history at baseline commit cf474bf preserves the previous release.

Evidence version: **0.7.0**

Evidence date: **12 December 2026**

This single archive reproduces the statistical results displayed by Living Amyloid Evidence from the complete Cochrane CD016297 data package. It contains the raw Cochrane input, both analysis stages, published result snapshots, the exact website evidence registry, documentation, checksums, and automated verification.

## Quick start

You need R 4.4.2 and Node.js 22 (also tested on 20.17). The statistical scripts require the R packages `metafor`, `dplyr`, `readr`, `tidyr`, `ggplot2`, and `jsonlite`.

From this directory:

```sh
Rscript environment/restore.R
sh run_all.sh
```

`run_all.sh` performs the complete auditable chain:

1. Reads the raw Cochrane analysis files in `data/raw/cochrane/`.
2. Generates every primary table, JSON object, and statistical figure.
3. Uses those generated primary tables as the only input to the extended analysis.
4. Generates every extended table, JSON object, and statistical figure.
5. Runs the audits and four companion analyses. Builds the exact `evidence.json` collection used by the public website.
6. Compares all generated CSVs with the published snapshots and compares the generated website registry with the published registry.

Recreated files are written to `generated/`; the immutable published snapshots remain under `results/` and `site/`. A successful run ends with:

```text
PASS: primary, extended, audit and companion tables and website evidence registry match the published package.
```

## What “primary” and “extended” mean

**Primary** identifies the first pipeline stage, not confirmatory status: reproduction of the Cochrane class pools followed by investigator-defined restrictions motivated by the published response, raw-scale mean differences, and continuous amyloid-clearance meta-regression. These analyses were not prospectively registered.

**Extended** means the second-stage analyses developed to investigate additional criticisms in the response. It starts from the generated primary cleaned rows and examines individual antibodies, early termination, target class, absolute safety, clinical-threshold compatibility, trial-level moderators, leave-one-antibody-out influence, percentage slowing, and descriptive benefit-harm profiles.

The extended results cannot be generated until the primary stage succeeds. That dependency is explicit in `run_all.sh`.

## Primary evidence-set conditions and the clearance ladder

The number of contributing studies is outcome-specific: a trial belongs to a condition globally but contributes only when it reports the selected endpoint and time point.

| Condition | Rule | Globally eligible studies |
|---|---|---|
| All antibodies / Cochrane class pool | Every eligible trial in the corresponding Cochrane analysis | All 17 trials listed below |
| Biomarker-confirmed | Amyloid pathology required at enrollment in the Cochrane study-characteristics source | CLARITY AD; CREAD; CREAD 2; EMERGE; ENGAGE; ENVISION; EXPEDITION 3; GRADUATE I; GRADUATE II; Marguerite RoAD; SCarlet RoAD; TRAILBLAZER-ALZ 2 |
| Clears >=2 CL | Matched placebo-adjusted amyloid PET change <= -2 Centiloids; missing values are excluded, not imputed | EMERGE; ENGAGE; CREAD 2; TRAILBLAZER-ALZ 2; SCarlet RoAD; CLARITY AD; GRADUATE I; GRADUATE II |
| Clears >=4 CL | Matched placebo-adjusted amyloid PET change <= -4 Centiloids; missing values are excluded, not imputed | EMERGE; ENGAGE; TRAILBLAZER-ALZ 2; SCarlet RoAD; CLARITY AD; GRADUATE I; GRADUATE II |
| Clears >=6 CL | Matched placebo-adjusted amyloid PET change <= -6 Centiloids; missing values are excluded, not imputed | EMERGE; ENGAGE; TRAILBLAZER-ALZ 2; SCarlet RoAD; CLARITY AD; GRADUATE I; GRADUATE II |
| Clears >=8 CL | Matched placebo-adjusted amyloid PET change <= -8 Centiloids; missing values are excluded, not imputed | EMERGE; ENGAGE; TRAILBLAZER-ALZ 2; SCarlet RoAD; CLARITY AD; GRADUATE I; GRADUATE II |
| Clears >=10 CL | Matched placebo-adjusted amyloid PET change <= -10 Centiloids; missing values are excluded, not imputed | EMERGE; ENGAGE; TRAILBLAZER-ALZ 2; SCarlet RoAD; CLARITY AD; GRADUATE I; GRADUATE II |
| Clears >=12 CL | Matched placebo-adjusted amyloid PET change <= -12 Centiloids; missing values are excluded, not imputed | EMERGE; ENGAGE; TRAILBLAZER-ALZ 2; SCarlet RoAD; CLARITY AD; GRADUATE I; GRADUATE II |
| Biomarker-confirmed, approved agents, ≥10 CL reduction | Biomarker-confirmed **and** approved-generation **and** clears >=10 CL | EMERGE; ENGAGE; CLARITY AD; TRAILBLAZER-ALZ 2 |
| Lecanemab + donanemab | Currently active-agent sensitivity at the evidence date | CLARITY AD; TRAILBLAZER-ALZ 2 |

The trial flags used by the website are in `results/primary/tables/cleaned_analysis_rows.csv`. The separately sourced clinical annotations used by extended analyses are in `results/extended/tables/trial_annotations.csv`. These files are both retained because they serve different purposes; the code and source-note columns make every classification inspectable.

## Trials and agents covered

The package contains 17 trials of seven antibodies:

| Antibody | Trials |
|---|---|
| Aducanumab | EMERGE; ENGAGE; ENVISION |
| Bapineuzumab | 3000 Non Carriers; 3001 Carriers; Bapineuzumab-301; Bapineuzumab-302 |
| Crenezumab | CREAD; CREAD 2 |
| Donanemab | TRAILBLAZER-ALZ 2 |
| Gantenerumab | SCarlet RoAD; Marguerite RoAD; GRADUATE I; GRADUATE II |
| Lecanemab | CLARITY AD |
| Solanezumab | EXPEDITION/EXPEDITION 2; EXPEDITION 3 |

Six trials are coded as terminated for futility and nine as terminated early for any reason, matching the counts stated by Cochrane. The detailed status, target-class, biomarker, and source notes are in `trial_annotations.csv`.

## Directory map

```text
README.md                         This guide
CITATION.cff                      Citation metadata
run_all.sh                        One-command end-to-end reproduction
verify.sh                         Standalone verification
code/
  01_primary_reanalysis.R         Cochrane data -> primary results
  02_extended_reanalysis.R        Generated primary rows -> extended results
  03_build_evidence_registry.mjs  Primary + extended JSON -> website registry
  04_verify_outputs.R             Table-by-table CSV comparison
  05_verify_evidence.mjs          Website-registry comparison
  06–12                           Provenance, integrity, manuscript and sensitivities
  13_companions.sh                Rebuild four companion analyses in order
expansions/                       Companion code, extractions, protocol and reference results
data/curated/                     Clinical adjudications and PET linkage
data/raw/
  README.md                       Raw-data provenance and direct inputs
  cochrane/                       Complete supplied CD016297 data package
results/
  audit/tables/                   Audit and calibration snapshots
  primary/tables/                 Published primary CSV and JSON snapshots
  extended/tables/                Published extended CSV and JSON snapshots
site/
  README.md                       Website data explanation
  evidence.json                   Exact published evidence registry
environment/
  restore.R                       Restore locked dependencies
  check.R                         Verify effective R and package versions
  session-info.txt                Environment used for the published run
  R-packages.csv                  Direct package versions used
manifest/
  SHA256SUMS.txt                  Checksums for all non-manifest distributed files
  file-provenance.csv             File-level source/generator/role index
  website-field-provenance.csv    Website collection -> result source map
generated/                        Created only when the pipeline is run
```

## Raw Cochrane data

`data/raw/cochrane/` is the complete supplied Cochrane Review Data Package for CD016297. It contains:

- Analysis data: overall estimates/settings, subgroup estimates, and every study row in every analysis.
- Study data: study characteristics, study arms, study results, risk-of-bias assessments, included references, ongoing studies, awaiting-classification studies, and excluded studies.
- Other references and the Cochrane data-package provenance page.

The primary analysis reads only `CD016297-data-rows.csv` and `CD016297-overall-estimates-and-settings.csv`; the remaining raw files are included so the source package is complete. No raw values are overwritten. Checksums allow a user to confirm that their copy has not changed. `manifest/file-provenance.csv` inventories every distributed file. `manifest/SHA256SUMS.txt` covers every file except itself, `file-provenance.csv`, and the regenerated `integrity-audit.csv`; the first two are excluded because regenerating either manifest would recursively change its own digest, and the audit CSV is excluded because supported R/readr platforms can serialize its numeric summary fields differently while preserving the same pass/fail checks.

## Primary generated files

All primary tabular snapshots are under `results/primary/` and are generated by `code/01_primary_reanalysis.R`. The figures listed below are regenerated into `generated/primary/`; the corresponding published images are omitted from this computational archive to keep the single download compact.

| File | Meaning |
|---|---|
| `tables/cleaned_analysis_rows.csv` | Master trial-outcome rows after group filtering, effect transformations, Centiloid join, and class, biomarker, approval, active-agent, response, and clearance-threshold flags |
| `tables/amyloid_clearance_mapping.csv` | Trial-level Centiloid estimate, source, dose/time qualification, and missingness note |
| `tables/all_outcome_sensitivity_results.csv` | Every available outcome under every estimable evidence-set condition |
| `tables/raw_mean_difference_results.csv` | Same-scale unstandardized mean differences when arm means, SDs, and N are complete |
| `tables/continuous_clearance_meta_regression.csv` | SMD and raw-MD slopes per additional 10 CL cleared |
| `tables/reproduction_check.csv` | Reconstructed class-pool point estimates compared with the supplied Cochrane overall estimates |
| `tables/cochrane_compatible_class_pool_results.csv` | Class-pool estimates using each Cochrane analysis's recorded CI method and Cochrane-compatible p-value convention |
| `tables/cochrane_compatible_reproduction_check.csv` | Direct confidence-interval and p-value comparison for the Cochrane-compatible class pools |
| `tables/analysis_results.json` | Machine-readable bundle of all primary objects used downstream |
| `figures/priority_endpoint_comparison.png` | Priority endpoint comparison across conditions |
| `figures/raw_mean_difference_comparison.png` | Raw-scale condition comparison |
| `figures/clearance_meta_regression_*.png` | Trial-level clearance/effect plots for ADAS-Cog and CDR-SB |

The primary models use inverse-variance random effects with REML, Hartung-Knapp inference for three or more studies, and normal/Wald inference for one or two studies. Risk ratios are pooled on the log scale and exponentiated for reporting. See comments in the R script for exact formulas and direction conventions.

For direct comparison with Cochrane, the primary script also writes a separately labelled Cochrane-compatible class-pool output. It uses the `CI method` recorded in `CD016297-overall-estimates-and-settings.csv` for each analysis (15 HKSJ and 26 Wald settings among groups 1–9) and uses the exported Effect P convention, which closely matches normal/Wald p-values even when the CI method is HKSJ. The main sensitivity tables retain the internally consistent REML/HKSJ convention described above.

## Extended generated files

All extended tabular snapshots are under `results/extended/` and are generated by `code/02_extended_reanalysis.R` from the newly generated primary rows. Extended figures are regenerated into `generated/extended/` and are not duplicated as published image snapshots in this archive.

| File | Meaning |
|---|---|
| `tables/trial_annotations.csv` | Auditable agent, target, biomarker, termination, and source coding |
| `tables/annotated_rows.csv` | Primary rows joined to the extended trial annotations |
| `tables/agent_results.csv` | Antibody-specific estimates for every available outcome |
| `tables/raw_agent_results.csv` | Antibody-specific raw mean differences |
| `tables/agent_interactions.csv` | Omnibus tests of between-antibody differences when estimable |
| `tables/termination_sensitivities.csv` | Class pool, exclude-futility, and exclude-all-early-termination estimates |
| `tables/raw_termination_sensitivities.csv` | Termination sensitivities on raw clinical scales |
| `tables/target_class_results.csv` | Estimates by predominant amyloid target class |
| `tables/leave_one_agent_out.csv` | Class estimate after removing each antibody in turn |
| `tables/absolute_safety.csv` | Agent-specific risk differences, excess events per 1000, and NNH/NNTB |
| `tables/absolute_safety_scenarios.csv` | Absolute safety under the main evidence-set conditions |
| `tables/mid_compatibility.csv` | Raw-effect confidence intervals compared with thresholds cited by Cochrane |
| `tables/moderator_results.csv` | Biomarker, futility, publication-year, and ARIA-E proxy meta-regressions |
| `tables/benefit_harm.csv` | Separate agent-level efficacy and harm dimensions without a composite score |
| `tables/percent_slowing.csv` | Descriptive trial-level slowing relative to control decline |
| `tables/quality_control.csv` | Expected study, antibody, termination, and missing-annotation checks |
| `tables/extended_results.json` | Machine-readable bundle of all extended objects |
| `figures/individual_antibody_efficacy.png` | Agent estimates for central efficacy outcomes |
| `figures/absolute_aria_e_by_antibody.png` | Absolute ARIA-E excess by antibody |
| `figures/benefit_harm_matrix.png` | Efficacy and ARIA-E displayed as separate dimensions |

Extended subgroup models use the same REML/Hartung-Knapp convention, with a DerSimonian-Laird fallback only if sparse REML fitting fails. Interactions and moderators are exploratory and unadjusted for multiplicity.

## Reports and workbooks

The public website provides the primary and extended PDF reports and Excel workbooks as separate downloads. They are presentation snapshots derived from the statistical JSON and figures, are not analysis inputs, and are not duplicated in this computational archive. The one-command pipeline intentionally treats them as optional: reproducing the statistical tables and website registry does not require the specialized workbook/report formatting runtime.

## From results to the website

`code/03_build_evidence_registry.mjs` reads the generated primary and extended JSON files plus the generated primary cleaned rows. It writes `generated/site/evidence.json`, which must match `site/evidence.json`. `manifest/website-field-provenance.csv` identifies the source object for every top-level website collection.

The website performs filtering and visualization only; it does not refit a meta-analysis in the browser.

## Verification and expected differences

The cleaned analysis table retains the original generic inverse-variance fields GIV.Mean, GIV.SE and exported Weight as source metadata. Use yi, sei and vi for the fitted model. See the ENGAGE 3.8 replay for the effect of the corrected SE. Each scenario estimates its own weights.


`verify.sh` compares primary, extended, audit and companion CSVs with its published counterpart. Text fields, row order, column order, and missingness must match exactly; numeric fields must agree within a relative tolerance of 1e-8. It then checks that the complete generated website registry matches the published JSON object.

The published run reproduced all Cochrane class-pool point estimates with a maximum absolute difference below 0.00005. Some confidence intervals can differ from RevMan because small-sample and Hartung-Knapp implementations differ across software.

The Cochrane-compatible comparison is provided separately so that exact review-oriented checks do not silently change the inferential convention used by the response-driven sensitivity analyses.

## Interpretation guardrails

- The response-conforming condition is a post-publication sensitivity definition, not a randomized comparison of clearing versus non-clearing antibodies.
- The 10-CL threshold is operational; missing or ambiguous trial-level clearance values are not imputed.
- Continuous clearance analyses are ecological trial-level meta-regressions and cannot demonstrate individual-level mediation.
- Agent and target-class comparisons are cross-trial, not randomized head-to-head comparisons.
- Clinical-threshold analyses test compatibility with values cited in the literature; they do not establish a universal patient-level or between-group MID.
- Exploratory P values are not adjusted for multiplicity.
- This package is research synthesis, not individualized medical advice or a clinical-practice guideline.

## Support and citation

Repository: <https://github.com/RandallJEllis/amyloidab_ma>

Use `CITATION.cff` for package citation metadata. Scientific use should also cite the Cochrane CD016297 review, the response that motivated the specifications, and the eventual associated reanalysis manuscript.
