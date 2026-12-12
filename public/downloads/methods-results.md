# Methods and Results: exploratory reanalysis

Release 0.6.0; generated 2026-12-01. Source literature search through 2025-08-07. This document is a submission draft; independent extraction verification remains pending.

## Methods

We reanalyzed aggregate data from Cochrane CD016297 to examine sensitivity to population, antibody inclusion and target-engagement definitions motivated by Snyder et al. These investigator-defined analyses were not prospectively registered. The 10-Centiloid reduction threshold was not specified by Snyder et al.; the release also reports investigator-defined clearance sensitivities at ≥2 CL, ≥4 CL, ≥6 CL, ≥8 CL, ≥10 CL, ≥12 CL. Primary and extended refer to pipeline stages, rather than confirmatory status. The supplied Cochrane study labels, including a combined EXPEDITION/EXPEDITION 2 entry, were retained; counts refer to contributing analysis units.

Clinical and safety outcomes in Cochrane groups 1–9 use the exported categories with the documented trial-report corrections. The week-104 SCarlet RoAD ADAS-Cog13, CDR-SB and MMSE contrasts enter the 24-month analyses. The class pool was compared with biomarker-required enrollment, operational ≥10-CL and threshold-ladder reduction conditions, biomarker-required trials of approved-generation antibodies with ≥10-CL reduction, and lecanemab plus donanemab. We additionally analyzed biomarker-confirmed trials with ≥10 CL reduction regardless of approval. The approval restriction in the earlier intersection is an investigator-defined sensitivity choice, not a criterion specified by Snyder et al. Missing or quarantined PET measurements were not imputed. Marguerite RoAD's previous −59.65 CL mapping was quarantined because the mapping did not establish a compatible randomized-phase placebo-adjusted PET contrast. The trial remains eligible for conditions not requiring a PET value.

SMD and RR inputs use the Cochrane export. The exported EXPEDITION 3 SMDs standardize final-score differences. Verified adjusted point-scale effects use a change-from-baseline estimand. Standard errors were reconstructed from 95% intervals using a normal quantile, with risk ratios transformed to the log scale. Random-effects models used REML with Hartung–Knapp inference for at least three contributing units and normal inference for smaller sets. The separately generated Cochrane-compatible checks retain the original export membership and follow the source inference settings. All model choices and convergence exceptions are recorded in executable code.

Raw MD companions use the published adjusted change-from-baseline contrast for the adjudicated SCarlet RoAD and EXPEDITION 3 endpoints. Sampling variances are reconstructed from the reported 95% CIs. For the remaining arm-based inputs, the companions subtract the exported arm means and use SD_active²/N_active + SD_control²/N_control. These reconstructions remain provisional pending source verification of instrument versions, denominators and estimands. In particular, ADAS-Cog versions must not be assumed interchangeable merely because they share a name. No SMD-to-MD back-conversion was performed. Percent slowing is reported only when the adjusted contrast and placebo decline come from the same verified analysis and the decline is at least 0.25 points.

Additional exploratory specifications independently vary biomarker and approval restrictions, PET reduction cutoffs (none, 2, 4, 5, 6, 8, 10, 12, 20, 30 CL), and an approximate PET time-matching screen. The time screen uses ±13 weeks around the verified clinical visit or the nominal window when the visit is unverified. Unverified visits in the >24-month category require PET after week 104. It is an investigator-defined sensitivity rule and does not certify matching dose or population. Small trial-level PET regressions and leave-one-study-out regressions describe ecological associations; predictor uncertainty is not modelled and mediation is not established.

Extended models examine antibody identity, termination, target class, absolute safety, clinical-threshold compatibility, moderators and influence. Conditions overlap, so point-estimate differences are descriptive and do not constitute independent subgroup tests. No multiplicity adjustment was applied. Clinical benchmark lines contextualize individual-change thresholds from other populations and time horizons; they do not establish minimum important randomized between-group effects.

Reproduction includes fresh-output integrity checks, complete CSV snapshot comparison, exact website-registry comparison and a pinned R environment. Raw inputs, exclusions, PET pairing decisions, analysis inputs, all results and machine-readable provenance are included in the release.

## Results

The registry contains 17 study labels and 355 primary condition–outcome estimates. Contributing counts vary by endpoint and condition; the registry does not count repeated endpoint observations as additional participants. The release difference ledger compares this release with v0.5.1. It records changes in trial counts, point estimates and intervals.

### Principal 18-month outcomes

| Outcome | Condition | Measure | k | Estimate | 95% CI | P |
|---|---|---|---:|---:|---|---:|
| ADAS-Cog scale at 18 months | Biomarker-confirmed | SMD | 7 | -0.134 | -0.196 to -0.071 | 0.002 |
| ADAS-Cog scale at 18 months | Biomarker-confirmed, >=10 CL reduction | SMD | 4 | -0.158 | -0.237 to -0.079 | 0.008 |
| ADAS-Cog scale at 18 months | All antibodies | SMD | 12 | -0.114 | -0.165 to -0.063 | 0.000 |
| ADAS-Cog scale at 18 months | Currently active agents: lecanemab + donanemab | SMD | 2 | -0.168 | -0.240 to -0.097 | 0.000 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=10 CL | SMD | 4 | -0.158 | -0.237 to -0.079 | 0.008 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=12 CL | SMD | 4 | -0.158 | -0.237 to -0.079 | 0.008 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=2 CL | SMD | 6 | -0.132 | -0.238 to -0.025 | 0.025 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=4 CL | SMD | 5 | -0.128 | -0.257 to 0.000 | 0.050 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=6 CL | SMD | 5 | -0.128 | -0.257 to 0.000 | 0.050 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=8 CL | SMD | 5 | -0.128 | -0.257 to 0.000 | 0.050 |
| ADAS-Cog scale at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | SMD | 4 | -0.158 | -0.237 to -0.079 | 0.008 |
| CDR-SB scale at 18 months | Biomarker-confirmed | SMD | 7 | -0.161 | -0.308 to -0.014 | 0.037 |
| CDR-SB scale at 18 months | Biomarker-confirmed, >=10 CL reduction | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 18 months | All antibodies | SMD | 8 | -0.141 | -0.266 to -0.017 | 0.032 |
| CDR-SB scale at 18 months | Currently active agents: lecanemab + donanemab | SMD | 2 | -0.238 | -0.337 to -0.140 | 0.000 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=10 CL | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=12 CL | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=2 CL | SMD | 5 | -0.191 | -0.390 to 0.008 | 0.056 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=4 CL | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=6 CL | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=8 CL | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |

### Raw-scale companion results

These estimates use verified adjusted contrasts where available and arm summaries for the remaining inputs.

| Outcome | Condition | Measure | k | Estimate | 95% CI | P |
|---|---|---|---:|---:|---|---:|
| ADAS-Cog scale at 18 months | Biomarker-confirmed | MD | 7 | -1.245 | -1.607 to -0.884 | 0.000 |
| ADAS-Cog scale at 18 months | Biomarker-confirmed, >=10 CL reduction | MD | 4 | -1.312 | -1.773 to -0.850 | 0.003 |
| ADAS-Cog scale at 18 months | All antibodies | MD | 12 | -1.073 | -1.518 to -0.627 | 0.000 |
| ADAS-Cog scale at 18 months | Currently active agents: lecanemab + donanemab | MD | 2 | -1.396 | -1.988 to -0.803 | 0.000 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=10 CL | MD | 4 | -1.312 | -1.773 to -0.850 | 0.003 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=12 CL | MD | 4 | -1.312 | -1.773 to -0.850 | 0.003 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=2 CL | MD | 6 | -1.063 | -1.884 to -0.243 | 0.021 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=4 CL | MD | 5 | -1.026 | -2.040 to -0.011 | 0.049 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=6 CL | MD | 5 | -1.026 | -2.040 to -0.011 | 0.049 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=8 CL | MD | 5 | -1.026 | -2.040 to -0.011 | 0.049 |
| ADAS-Cog scale at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | MD | 4 | -1.312 | -1.773 to -0.850 | 0.003 |
| CDR-SB scale at 18 months | Biomarker-confirmed | MD | 7 | -0.365 | -0.728 to -0.001 | 0.049 |
| CDR-SB scale at 18 months | Biomarker-confirmed, >=10 CL reduction | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 18 months | All antibodies | MD | 8 | -0.339 | -0.639 to -0.039 | 0.032 |
| CDR-SB scale at 18 months | Currently active agents: lecanemab + donanemab | MD | 2 | -0.564 | -0.808 to -0.320 | 0.000 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=10 CL | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=12 CL | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=2 CL | MD | 5 | -0.431 | -0.878 to 0.017 | 0.056 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=4 CL | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=6 CL | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=8 CL | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |

### Complete primary results

| Outcome | Condition | Measure | k | Estimate | 95% CI | P |
|---|---|---|---:|---:|---|---:|
| ADAS-Cog scale at 18 months | Biomarker-confirmed | SMD | 7 | -0.134 | -0.196 to -0.071 | 0.002 |
| ADAS-Cog scale at 18 months | Biomarker-confirmed, >=10 CL reduction | SMD | 4 | -0.158 | -0.237 to -0.079 | 0.008 |
| ADAS-Cog scale at 18 months | All antibodies | SMD | 12 | -0.114 | -0.165 to -0.063 | 0.000 |
| ADAS-Cog scale at 18 months | Currently active agents: lecanemab + donanemab | SMD | 2 | -0.168 | -0.240 to -0.097 | 0.000 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=10 CL | SMD | 4 | -0.158 | -0.237 to -0.079 | 0.008 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=12 CL | SMD | 4 | -0.158 | -0.237 to -0.079 | 0.008 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=2 CL | SMD | 6 | -0.132 | -0.238 to -0.025 | 0.025 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=4 CL | SMD | 5 | -0.128 | -0.257 to 0.000 | 0.050 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=6 CL | SMD | 5 | -0.128 | -0.257 to 0.000 | 0.050 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=8 CL | SMD | 5 | -0.128 | -0.257 to 0.000 | 0.050 |
| ADAS-Cog scale at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | SMD | 4 | -0.158 | -0.237 to -0.079 | 0.008 |
| ADAS-Cog scale at 24 months | Biomarker-confirmed | SMD | 3 | -0.047 | -0.514 to 0.420 | 0.705 |
| ADAS-Cog scale at 24 months | Biomarker-confirmed, >=10 CL reduction | SMD | 1 | -0.025 | -0.237 to 0.187 | 0.819 |
| ADAS-Cog scale at 24 months | All antibodies | SMD | 3 | -0.047 | -0.514 to 0.420 | 0.705 |
| ADAS-Cog scale at 24 months | Demonstrated clearance: >=10 CL | SMD | 1 | -0.025 | -0.237 to 0.187 | 0.819 |
| ADAS-Cog scale at 24 months | Demonstrated clearance: >=12 CL | SMD | 1 | -0.025 | -0.237 to 0.187 | 0.819 |
| ADAS-Cog scale at 24 months | Demonstrated clearance: >=2 CL | SMD | 1 | -0.025 | -0.237 to 0.187 | 0.819 |
| ADAS-Cog scale at 24 months | Demonstrated clearance: >=4 CL | SMD | 1 | -0.025 | -0.237 to 0.187 | 0.819 |
| ADAS-Cog scale at 24 months | Demonstrated clearance: >=6 CL | SMD | 1 | -0.025 | -0.237 to 0.187 | 0.819 |
| ADAS-Cog scale at 24 months | Demonstrated clearance: >=8 CL | SMD | 1 | -0.025 | -0.237 to 0.187 | 0.819 |
| ADAS-Cog scale above 24 months | Biomarker-confirmed | SMD | 2 | -0.118 | -0.206 to -0.029 | 0.009 |
| ADAS-Cog scale above 24 months | Biomarker-confirmed, >=10 CL reduction | SMD | 2 | -0.118 | -0.206 to -0.029 | 0.009 |
| ADAS-Cog scale above 24 months | All antibodies | SMD | 2 | -0.118 | -0.206 to -0.029 | 0.009 |
| ADAS-Cog scale above 24 months | Demonstrated clearance: >=10 CL | SMD | 2 | -0.118 | -0.206 to -0.029 | 0.009 |
| ADAS-Cog scale above 24 months | Demonstrated clearance: >=12 CL | SMD | 2 | -0.118 | -0.206 to -0.029 | 0.009 |
| ADAS-Cog scale above 24 months | Demonstrated clearance: >=2 CL | SMD | 2 | -0.118 | -0.206 to -0.029 | 0.009 |
| ADAS-Cog scale above 24 months | Demonstrated clearance: >=4 CL | SMD | 2 | -0.118 | -0.206 to -0.029 | 0.009 |
| ADAS-Cog scale above 24 months | Demonstrated clearance: >=6 CL | SMD | 2 | -0.118 | -0.206 to -0.029 | 0.009 |
| ADAS-Cog scale above 24 months | Demonstrated clearance: >=8 CL | SMD | 2 | -0.118 | -0.206 to -0.029 | 0.009 |
| MMSE scale at 18 months | Biomarker-confirmed | SMD | 6 | 0.106 | 0.002 to 0.209 | 0.046 |
| MMSE scale at 18 months | Biomarker-confirmed, >=10 CL reduction | SMD | 3 | 0.103 | -0.159 to 0.365 | 0.234 |
| MMSE scale at 18 months | All antibodies | SMD | 7 | 0.119 | 0.036 to 0.201 | 0.013 |
| MMSE scale at 18 months | Currently active agents: lecanemab + donanemab | SMD | 1 | 0.146 | 0.036 to 0.256 | 0.009 |
| MMSE scale at 18 months | Demonstrated clearance: >=10 CL | SMD | 3 | 0.103 | -0.159 to 0.365 | 0.234 |
| MMSE scale at 18 months | Demonstrated clearance: >=12 CL | SMD | 3 | 0.103 | -0.159 to 0.365 | 0.234 |
| MMSE scale at 18 months | Demonstrated clearance: >=2 CL | SMD | 4 | 0.104 | -0.053 to 0.261 | 0.125 |
| MMSE scale at 18 months | Demonstrated clearance: >=4 CL | SMD | 3 | 0.103 | -0.159 to 0.365 | 0.234 |
| MMSE scale at 18 months | Demonstrated clearance: >=6 CL | SMD | 3 | 0.103 | -0.159 to 0.365 | 0.234 |
| MMSE scale at 18 months | Demonstrated clearance: >=8 CL | SMD | 3 | 0.103 | -0.159 to 0.365 | 0.234 |
| MMSE scale at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | SMD | 3 | 0.103 | -0.159 to 0.365 | 0.234 |
| MMSE scale at 24 months | Biomarker-confirmed | SMD | 3 | 0.013 | -0.233 to 0.259 | 0.838 |
| MMSE scale at 24 months | Biomarker-confirmed, >=10 CL reduction | SMD | 1 | 0.048 | -0.164 to 0.260 | 0.657 |
| MMSE scale at 24 months | All antibodies | SMD | 3 | 0.013 | -0.233 to 0.259 | 0.838 |
| MMSE scale at 24 months | Demonstrated clearance: >=10 CL | SMD | 1 | 0.048 | -0.164 to 0.260 | 0.657 |
| MMSE scale at 24 months | Demonstrated clearance: >=12 CL | SMD | 1 | 0.048 | -0.164 to 0.260 | 0.657 |
| MMSE scale at 24 months | Demonstrated clearance: >=2 CL | SMD | 1 | 0.048 | -0.164 to 0.260 | 0.657 |
| MMSE scale at 24 months | Demonstrated clearance: >=4 CL | SMD | 1 | 0.048 | -0.164 to 0.260 | 0.657 |
| MMSE scale at 24 months | Demonstrated clearance: >=6 CL | SMD | 1 | 0.048 | -0.164 to 0.260 | 0.657 |
| MMSE scale at 24 months | Demonstrated clearance: >=8 CL | SMD | 1 | 0.048 | -0.164 to 0.260 | 0.657 |
| ADAS-Cog 24 months mean difference | Biomarker-confirmed | MD | 3 | -0.497 | -4.309 to 3.315 | 0.631 |
| ADAS-Cog 24 months mean difference | Biomarker-confirmed, >=10 CL reduction | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog 24 months mean difference | All antibodies | MD | 3 | -0.497 | -4.309 to 3.315 | 0.631 |
| ADAS-Cog 24 months mean difference | Demonstrated clearance: >=10 CL | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog 24 months mean difference | Demonstrated clearance: >=12 CL | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog 24 months mean difference | Demonstrated clearance: >=2 CL | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog 24 months mean difference | Demonstrated clearance: >=4 CL | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog 24 months mean difference | Demonstrated clearance: >=6 CL | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog 24 months mean difference | Demonstrated clearance: >=8 CL | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| CDR-SB scale at 18 months | Biomarker-confirmed | SMD | 7 | -0.161 | -0.308 to -0.014 | 0.037 |
| CDR-SB scale at 18 months | Biomarker-confirmed, >=10 CL reduction | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 18 months | All antibodies | SMD | 8 | -0.141 | -0.266 to -0.017 | 0.032 |
| CDR-SB scale at 18 months | Currently active agents: lecanemab + donanemab | SMD | 2 | -0.238 | -0.337 to -0.140 | 0.000 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=10 CL | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=12 CL | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=2 CL | SMD | 5 | -0.191 | -0.390 to 0.008 | 0.056 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=4 CL | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=6 CL | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=8 CL | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | SMD | 4 | -0.177 | -0.380 to 0.025 | 0.069 |
| CDR-SB scale at 24 months | Biomarker-confirmed | SMD | 3 | 0.043 | -0.107 to 0.193 | 0.340 |
| CDR-SB scale at 24 months | Biomarker-confirmed, >=10 CL reduction | SMD | 1 | 0.051 | -0.161 to 0.263 | 0.640 |
| CDR-SB scale at 24 months | All antibodies | SMD | 3 | 0.043 | -0.107 to 0.193 | 0.340 |
| CDR-SB scale at 24 months | Demonstrated clearance: >=10 CL | SMD | 1 | 0.051 | -0.161 to 0.263 | 0.640 |
| CDR-SB scale at 24 months | Demonstrated clearance: >=12 CL | SMD | 1 | 0.051 | -0.161 to 0.263 | 0.640 |
| CDR-SB scale at 24 months | Demonstrated clearance: >=2 CL | SMD | 1 | 0.051 | -0.161 to 0.263 | 0.640 |
| CDR-SB scale at 24 months | Demonstrated clearance: >=4 CL | SMD | 1 | 0.051 | -0.161 to 0.263 | 0.640 |
| CDR-SB scale at 24 months | Demonstrated clearance: >=6 CL | SMD | 1 | 0.051 | -0.161 to 0.263 | 0.640 |
| CDR-SB scale at 24 months | Demonstrated clearance: >=8 CL | SMD | 1 | 0.051 | -0.161 to 0.263 | 0.640 |
| CDR-SB scale above 24 months | Biomarker-confirmed | SMD | 2 | -0.070 | -0.159 to 0.019 | 0.121 |
| CDR-SB scale above 24 months | Biomarker-confirmed, >=10 CL reduction | SMD | 2 | -0.070 | -0.159 to 0.019 | 0.121 |
| CDR-SB scale above 24 months | All antibodies | SMD | 2 | -0.070 | -0.159 to 0.019 | 0.121 |
| CDR-SB scale above 24 months | Demonstrated clearance: >=10 CL | SMD | 2 | -0.070 | -0.159 to 0.019 | 0.121 |
| CDR-SB scale above 24 months | Demonstrated clearance: >=12 CL | SMD | 2 | -0.070 | -0.159 to 0.019 | 0.121 |
| CDR-SB scale above 24 months | Demonstrated clearance: >=2 CL | SMD | 2 | -0.070 | -0.159 to 0.019 | 0.121 |
| CDR-SB scale above 24 months | Demonstrated clearance: >=4 CL | SMD | 2 | -0.070 | -0.159 to 0.019 | 0.121 |
| CDR-SB scale above 24 months | Demonstrated clearance: >=6 CL | SMD | 2 | -0.070 | -0.159 to 0.019 | 0.121 |
| CDR-SB scale above 24 months | Demonstrated clearance: >=8 CL | SMD | 2 | -0.070 | -0.159 to 0.019 | 0.121 |
| CDR-SB 24 months mean difference | Biomarker-confirmed | MD | 3 | 0.134 | -0.262 to 0.529 | 0.283 |
| CDR-SB 24 months mean difference | Biomarker-confirmed, >=10 CL reduction | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB 24 months mean difference | All antibodies | MD | 3 | 0.134 | -0.262 to 0.529 | 0.283 |
| CDR-SB 24 months mean difference | Demonstrated clearance: >=10 CL | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB 24 months mean difference | Demonstrated clearance: >=12 CL | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB 24 months mean difference | Demonstrated clearance: >=2 CL | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB 24 months mean difference | Demonstrated clearance: >=4 CL | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB 24 months mean difference | Demonstrated clearance: >=6 CL | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB 24 months mean difference | Demonstrated clearance: >=8 CL | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| DAD total score at 18 months | All antibodies | SMD | 4 | 0.041 | -0.160 to 0.243 | 0.559 |
| DAD total score at 18 months | Demonstrated clearance: >=2 CL | SMD | 1 | 0.039 | -0.175 to 0.253 | 0.719 |
| DAD total score at 18 months | Demonstrated clearance: >=4 CL | SMD | 1 | 0.039 | -0.175 to 0.253 | 0.719 |
| DAD total score at 18 months | Demonstrated clearance: >=6 CL | SMD | 1 | 0.039 | -0.175 to 0.253 | 0.719 |
| DAD total score at 18 months | Demonstrated clearance: >=8 CL | SMD | 1 | 0.039 | -0.175 to 0.253 | 0.719 |
| ADCS-ADL score at 18 months | Biomarker-confirmed | SMD | 2 | 0.088 | 0.004 to 0.173 | 0.041 |
| ADCS-ADL score at 18 months | All antibodies | SMD | 3 | 0.092 | 0.026 to 0.157 | 0.026 |
| ADCS-ADL score at 18 months | Demonstrated clearance: >=2 CL | SMD | 1 | 0.328 | -0.437 to 1.093 | 0.401 |
| ADCS-ADL score at 24 months | Biomarker-confirmed | SMD | 2 | 0.087 | -0.517 to 0.691 | 0.778 |
| ADCS-ADL score at 24 months | All antibodies | SMD | 2 | 0.087 | -0.517 to 0.691 | 0.778 |
| ADCS-ADL score above 24 months | Biomarker-confirmed | SMD | 2 | 0.069 | -0.019 to 0.158 | 0.123 |
| ADCS-ADL score above 24 months | Biomarker-confirmed, >=10 CL reduction | SMD | 2 | 0.069 | -0.019 to 0.158 | 0.123 |
| ADCS-ADL score above 24 months | All antibodies | SMD | 2 | 0.069 | -0.019 to 0.158 | 0.123 |
| ADCS-ADL score above 24 months | Demonstrated clearance: >=10 CL | SMD | 2 | 0.069 | -0.019 to 0.158 | 0.123 |
| ADCS-ADL score above 24 months | Demonstrated clearance: >=12 CL | SMD | 2 | 0.069 | -0.019 to 0.158 | 0.123 |
| ADCS-ADL score above 24 months | Demonstrated clearance: >=2 CL | SMD | 2 | 0.069 | -0.019 to 0.158 | 0.123 |
| ADCS-ADL score above 24 months | Demonstrated clearance: >=4 CL | SMD | 2 | 0.069 | -0.019 to 0.158 | 0.123 |
| ADCS-ADL score above 24 months | Demonstrated clearance: >=6 CL | SMD | 2 | 0.069 | -0.019 to 0.158 | 0.123 |
| ADCS-ADL score above 24 months | Demonstrated clearance: >=8 CL | SMD | 2 | 0.069 | -0.019 to 0.158 | 0.123 |
| ADCS-ADL-MCI score at 18 months | Biomarker-confirmed | SMD | 4 | 0.225 | 0.116 to 0.335 | 0.007 |
| ADCS-ADL-MCI score at 18 months | Biomarker-confirmed, >=10 CL reduction | SMD | 3 | 0.224 | 0.052 to 0.396 | 0.030 |
| ADCS-ADL-MCI score at 18 months | All antibodies | SMD | 4 | 0.225 | 0.116 to 0.335 | 0.007 |
| ADCS-ADL-MCI score at 18 months | Currently active agents: lecanemab + donanemab | SMD | 1 | 0.247 | 0.148 to 0.346 | 0.000 |
| ADCS-ADL-MCI score at 18 months | Demonstrated clearance: >=10 CL | SMD | 3 | 0.224 | 0.052 to 0.396 | 0.030 |
| ADCS-ADL-MCI score at 18 months | Demonstrated clearance: >=12 CL | SMD | 3 | 0.224 | 0.052 to 0.396 | 0.030 |
| ADCS-ADL-MCI score at 18 months | Demonstrated clearance: >=2 CL | SMD | 3 | 0.224 | 0.052 to 0.396 | 0.030 |
| ADCS-ADL-MCI score at 18 months | Demonstrated clearance: >=4 CL | SMD | 3 | 0.224 | 0.052 to 0.396 | 0.030 |
| ADCS-ADL-MCI score at 18 months | Demonstrated clearance: >=6 CL | SMD | 3 | 0.224 | 0.052 to 0.396 | 0.030 |
| ADCS-ADL-MCI score at 18 months | Demonstrated clearance: >=8 CL | SMD | 3 | 0.224 | 0.052 to 0.396 | 0.030 |
| ADCS-ADL-MCI score at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | SMD | 3 | 0.224 | 0.052 to 0.396 | 0.030 |
| ADCS-iADL score at 18 months | Biomarker-confirmed | SMD | 1 | 0.209 | 0.097 to 0.320 | 0.000 |
| ADCS-iADL score at 18 months | Biomarker-confirmed, >=10 CL reduction | SMD | 1 | 0.209 | 0.097 to 0.320 | 0.000 |
| ADCS-iADL score at 18 months | All antibodies | SMD | 1 | 0.209 | 0.097 to 0.320 | 0.000 |
| ADCS-iADL score at 18 months | Currently active agents: lecanemab + donanemab | SMD | 1 | 0.209 | 0.097 to 0.320 | 0.000 |
| ADCS-iADL score at 18 months | Demonstrated clearance: >=10 CL | SMD | 1 | 0.209 | 0.097 to 0.320 | 0.000 |
| ADCS-iADL score at 18 months | Demonstrated clearance: >=12 CL | SMD | 1 | 0.209 | 0.097 to 0.320 | 0.000 |
| ADCS-iADL score at 18 months | Demonstrated clearance: >=2 CL | SMD | 1 | 0.209 | 0.097 to 0.320 | 0.000 |
| ADCS-iADL score at 18 months | Demonstrated clearance: >=4 CL | SMD | 1 | 0.209 | 0.097 to 0.320 | 0.000 |
| ADCS-iADL score at 18 months | Demonstrated clearance: >=6 CL | SMD | 1 | 0.209 | 0.097 to 0.320 | 0.000 |
| ADCS-iADL score at 18 months | Demonstrated clearance: >=8 CL | SMD | 1 | 0.209 | 0.097 to 0.320 | 0.000 |
| ADCS-iADL score at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | SMD | 1 | 0.209 | 0.097 to 0.320 | 0.000 |
| ADCS-ADL 24 months mean difference | Biomarker-confirmed | MD | 2 | 0.648 | -4.920 to 6.215 | 0.820 |
| ADCS-ADL 24 months mean difference | All antibodies | MD | 2 | 0.648 | -4.920 to 6.215 | 0.820 |
| ADCS-ADL-MCI 18 months mean difference | Biomarker-confirmed | MD | 4 | 1.896 | 1.402 to 2.390 | 0.001 |
| ADCS-ADL-MCI 18 months mean difference | Biomarker-confirmed, >=10 CL reduction | MD | 3 | 1.879 | 1.391 to 2.366 | 0.004 |
| ADCS-ADL-MCI 18 months mean difference | All antibodies | MD | 4 | 1.896 | 1.402 to 2.390 | 0.001 |
| ADCS-ADL-MCI 18 months mean difference | Currently active agents: lecanemab + donanemab | MD | 1 | 2.000 | 1.196 to 2.804 | 0.000 |
| ADCS-ADL-MCI 18 months mean difference | Demonstrated clearance: >=10 CL | MD | 3 | 1.879 | 1.391 to 2.366 | 0.004 |
| ADCS-ADL-MCI 18 months mean difference | Demonstrated clearance: >=12 CL | MD | 3 | 1.879 | 1.391 to 2.366 | 0.004 |
| ADCS-ADL-MCI 18 months mean difference | Demonstrated clearance: >=2 CL | MD | 3 | 1.879 | 1.391 to 2.366 | 0.004 |
| ADCS-ADL-MCI 18 months mean difference | Demonstrated clearance: >=4 CL | MD | 3 | 1.879 | 1.391 to 2.366 | 0.004 |
| ADCS-ADL-MCI 18 months mean difference | Demonstrated clearance: >=6 CL | MD | 3 | 1.879 | 1.391 to 2.366 | 0.004 |
| ADCS-ADL-MCI 18 months mean difference | Demonstrated clearance: >=8 CL | MD | 3 | 1.879 | 1.391 to 2.366 | 0.004 |
| ADCS-ADL-MCI 18 months mean difference | Biomarker-confirmed, approved agents, ≥10 CL reduction | MD | 3 | 1.879 | 1.391 to 2.366 | 0.004 |
| Any ARIA at 18 months | Biomarker-confirmed | RR | 2 | 2.397 | 2.075 to 2.768 | 0.000 |
| Any ARIA at 18 months | Biomarker-confirmed, >=10 CL reduction | RR | 2 | 2.397 | 2.075 to 2.768 | 0.000 |
| Any ARIA at 18 months | All antibodies | RR | 2 | 2.397 | 2.075 to 2.768 | 0.000 |
| Any ARIA at 18 months | Currently active agents: lecanemab + donanemab | RR | 2 | 2.397 | 2.075 to 2.768 | 0.000 |
| Any ARIA at 18 months | Demonstrated clearance: >=10 CL | RR | 2 | 2.397 | 2.075 to 2.768 | 0.000 |
| Any ARIA at 18 months | Demonstrated clearance: >=12 CL | RR | 2 | 2.397 | 2.075 to 2.768 | 0.000 |
| Any ARIA at 18 months | Demonstrated clearance: >=2 CL | RR | 2 | 2.397 | 2.075 to 2.768 | 0.000 |
| Any ARIA at 18 months | Demonstrated clearance: >=4 CL | RR | 2 | 2.397 | 2.075 to 2.768 | 0.000 |
| Any ARIA at 18 months | Demonstrated clearance: >=6 CL | RR | 2 | 2.397 | 2.075 to 2.768 | 0.000 |
| Any ARIA at 18 months | Demonstrated clearance: >=8 CL | RR | 2 | 2.397 | 2.075 to 2.768 | 0.000 |
| Any ARIA at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | RR | 2 | 2.397 | 2.075 to 2.768 | 0.000 |
| Symptomatic ARIA H at 18 months | Biomarker-confirmed | RR | 1 | 2.997 | 0.606 to 14.807 | 0.178 |
| Symptomatic ARIA H at 18 months | Biomarker-confirmed, >=10 CL reduction | RR | 1 | 2.997 | 0.606 to 14.807 | 0.178 |
| Symptomatic ARIA H at 18 months | All antibodies | RR | 1 | 2.997 | 0.606 to 14.807 | 0.178 |
| Symptomatic ARIA H at 18 months | Currently active agents: lecanemab + donanemab | RR | 1 | 2.997 | 0.606 to 14.807 | 0.178 |
| Symptomatic ARIA H at 18 months | Demonstrated clearance: >=10 CL | RR | 1 | 2.997 | 0.606 to 14.807 | 0.178 |
| Symptomatic ARIA H at 18 months | Demonstrated clearance: >=12 CL | RR | 1 | 2.997 | 0.606 to 14.807 | 0.178 |
| Symptomatic ARIA H at 18 months | Demonstrated clearance: >=2 CL | RR | 1 | 2.997 | 0.606 to 14.807 | 0.178 |
| Symptomatic ARIA H at 18 months | Demonstrated clearance: >=4 CL | RR | 1 | 2.997 | 0.606 to 14.807 | 0.178 |
| Symptomatic ARIA H at 18 months | Demonstrated clearance: >=6 CL | RR | 1 | 2.997 | 0.606 to 14.807 | 0.178 |
| Symptomatic ARIA H at 18 months | Demonstrated clearance: >=8 CL | RR | 1 | 2.997 | 0.606 to 14.807 | 0.178 |
| Symptomatic ARIA H at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | RR | 1 | 2.997 | 0.606 to 14.807 | 0.178 |
| Any ARIA E at 18 months | Biomarker-confirmed | RR | 6 | 10.816 | 7.385 to 15.840 | 0.000 |
| Any ARIA E at 18 months | Biomarker-confirmed, >=10 CL reduction | RR | 4 | 11.127 | 7.300 to 16.959 | 0.000 |
| Any ARIA E at 18 months | All antibodies | RR | 11 | 10.022 | 6.529 to 15.383 | 0.000 |
| Any ARIA E at 18 months | Currently active agents: lecanemab + donanemab | RR | 2 | 9.534 | 6.211 to 14.636 | 0.000 |
| Any ARIA E at 18 months | Demonstrated clearance: >=10 CL | RR | 4 | 11.127 | 7.300 to 16.959 | 0.000 |
| Any ARIA E at 18 months | Demonstrated clearance: >=12 CL | RR | 4 | 11.127 | 7.300 to 16.959 | 0.000 |
| Any ARIA E at 18 months | Demonstrated clearance: >=2 CL | RR | 6 | 10.617 | 7.907 to 14.257 | 0.000 |
| Any ARIA E at 18 months | Demonstrated clearance: >=4 CL | RR | 5 | 10.693 | 7.680 to 14.889 | 0.000 |
| Any ARIA E at 18 months | Demonstrated clearance: >=6 CL | RR | 5 | 10.693 | 7.680 to 14.889 | 0.000 |
| Any ARIA E at 18 months | Demonstrated clearance: >=8 CL | RR | 5 | 10.693 | 7.680 to 14.889 | 0.000 |
| Any ARIA E at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | RR | 4 | 11.127 | 7.300 to 16.959 | 0.000 |
| Any ARIA E at 24 months | Biomarker-confirmed | RR | 4 | 7.494 | 1.592 to 35.268 | 0.026 |
| Any ARIA E at 24 months | Biomarker-confirmed, >=10 CL reduction | RR | 1 | 17.904 | 4.351 to 73.676 | 0.000 |
| Any ARIA E at 24 months | All antibodies | RR | 4 | 7.494 | 1.592 to 35.268 | 0.026 |
| Any ARIA E at 24 months | Demonstrated clearance: >=10 CL | RR | 1 | 17.904 | 4.351 to 73.676 | 0.000 |
| Any ARIA E at 24 months | Demonstrated clearance: >=12 CL | RR | 1 | 17.904 | 4.351 to 73.676 | 0.000 |
| Any ARIA E at 24 months | Demonstrated clearance: >=2 CL | RR | 1 | 17.904 | 4.351 to 73.676 | 0.000 |
| Any ARIA E at 24 months | Demonstrated clearance: >=4 CL | RR | 1 | 17.904 | 4.351 to 73.676 | 0.000 |
| Any ARIA E at 24 months | Demonstrated clearance: >=6 CL | RR | 1 | 17.904 | 4.351 to 73.676 | 0.000 |
| Any ARIA E at 24 months | Demonstrated clearance: >=8 CL | RR | 1 | 17.904 | 4.351 to 73.676 | 0.000 |
| Any ARIA E above 24 months | Biomarker-confirmed | RR | 2 | 9.350 | 4.515 to 19.362 | 0.000 |
| Any ARIA E above 24 months | Biomarker-confirmed, >=10 CL reduction | RR | 2 | 9.350 | 4.515 to 19.362 | 0.000 |
| Any ARIA E above 24 months | All antibodies | RR | 2 | 9.350 | 4.515 to 19.362 | 0.000 |
| Any ARIA E above 24 months | Demonstrated clearance: >=10 CL | RR | 2 | 9.350 | 4.515 to 19.362 | 0.000 |
| Any ARIA E above 24 months | Demonstrated clearance: >=12 CL | RR | 2 | 9.350 | 4.515 to 19.362 | 0.000 |
| Any ARIA E above 24 months | Demonstrated clearance: >=2 CL | RR | 2 | 9.350 | 4.515 to 19.362 | 0.000 |
| Any ARIA E above 24 months | Demonstrated clearance: >=4 CL | RR | 2 | 9.350 | 4.515 to 19.362 | 0.000 |
| Any ARIA E above 24 months | Demonstrated clearance: >=6 CL | RR | 2 | 9.350 | 4.515 to 19.362 | 0.000 |
| Any ARIA E above 24 months | Demonstrated clearance: >=8 CL | RR | 2 | 9.350 | 4.515 to 19.362 | 0.000 |
| Symptomatic ARIA E at 18 months | Biomarker-confirmed | RR | 2 | 52.490 | 10.448 to 263.704 | 0.000 |
| Symptomatic ARIA E at 18 months | Biomarker-confirmed, >=10 CL reduction | RR | 2 | 52.490 | 10.448 to 263.704 | 0.000 |
| Symptomatic ARIA E at 18 months | All antibodies | RR | 2 | 52.490 | 10.448 to 263.704 | 0.000 |
| Symptomatic ARIA E at 18 months | Currently active agents: lecanemab + donanemab | RR | 2 | 52.490 | 10.448 to 263.704 | 0.000 |
| Symptomatic ARIA E at 18 months | Demonstrated clearance: >=10 CL | RR | 2 | 52.490 | 10.448 to 263.704 | 0.000 |
| Symptomatic ARIA E at 18 months | Demonstrated clearance: >=12 CL | RR | 2 | 52.490 | 10.448 to 263.704 | 0.000 |
| Symptomatic ARIA E at 18 months | Demonstrated clearance: >=2 CL | RR | 2 | 52.490 | 10.448 to 263.704 | 0.000 |
| Symptomatic ARIA E at 18 months | Demonstrated clearance: >=4 CL | RR | 2 | 52.490 | 10.448 to 263.704 | 0.000 |
| Symptomatic ARIA E at 18 months | Demonstrated clearance: >=6 CL | RR | 2 | 52.490 | 10.448 to 263.704 | 0.000 |
| Symptomatic ARIA E at 18 months | Demonstrated clearance: >=8 CL | RR | 2 | 52.490 | 10.448 to 263.704 | 0.000 |
| Symptomatic ARIA E at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | RR | 2 | 52.490 | 10.448 to 263.704 | 0.000 |
| Symptomatic ARIA E above 24 months | Biomarker-confirmed | RR | 2 | 15.547 | 4.331 to 55.802 | 0.000 |
| Symptomatic ARIA E above 24 months | Biomarker-confirmed, >=10 CL reduction | RR | 2 | 15.547 | 4.331 to 55.802 | 0.000 |
| Symptomatic ARIA E above 24 months | All antibodies | RR | 2 | 15.547 | 4.331 to 55.802 | 0.000 |
| Symptomatic ARIA E above 24 months | Demonstrated clearance: >=10 CL | RR | 2 | 15.547 | 4.331 to 55.802 | 0.000 |
| Symptomatic ARIA E above 24 months | Demonstrated clearance: >=12 CL | RR | 2 | 15.547 | 4.331 to 55.802 | 0.000 |
| Symptomatic ARIA E above 24 months | Demonstrated clearance: >=2 CL | RR | 2 | 15.547 | 4.331 to 55.802 | 0.000 |
| Symptomatic ARIA E above 24 months | Demonstrated clearance: >=4 CL | RR | 2 | 15.547 | 4.331 to 55.802 | 0.000 |
| Symptomatic ARIA E above 24 months | Demonstrated clearance: >=6 CL | RR | 2 | 15.547 | 4.331 to 55.802 | 0.000 |
| Symptomatic ARIA E above 24 months | Demonstrated clearance: >=8 CL | RR | 2 | 15.547 | 4.331 to 55.802 | 0.000 |
| Any ARIA H at 18 months | Biomarker-confirmed | RR | 3 | 1.648 | 0.472 to 5.750 | 0.228 |
| Any ARIA H at 18 months | Biomarker-confirmed, >=10 CL reduction | RR | 2 | 2.138 | 1.784 to 2.563 | 0.000 |
| Any ARIA H at 18 months | All antibodies | RR | 3 | 1.648 | 0.472 to 5.750 | 0.228 |
| Any ARIA H at 18 months | Currently active agents: lecanemab + donanemab | RR | 2 | 2.138 | 1.784 to 2.563 | 0.000 |
| Any ARIA H at 18 months | Demonstrated clearance: >=10 CL | RR | 2 | 2.138 | 1.784 to 2.563 | 0.000 |
| Any ARIA H at 18 months | Demonstrated clearance: >=12 CL | RR | 2 | 2.138 | 1.784 to 2.563 | 0.000 |
| Any ARIA H at 18 months | Demonstrated clearance: >=2 CL | RR | 3 | 1.648 | 0.472 to 5.750 | 0.228 |
| Any ARIA H at 18 months | Demonstrated clearance: >=4 CL | RR | 2 | 2.138 | 1.784 to 2.563 | 0.000 |
| Any ARIA H at 18 months | Demonstrated clearance: >=6 CL | RR | 2 | 2.138 | 1.784 to 2.563 | 0.000 |
| Any ARIA H at 18 months | Demonstrated clearance: >=8 CL | RR | 2 | 2.138 | 1.784 to 2.563 | 0.000 |
| Any ARIA H at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | RR | 2 | 2.138 | 1.784 to 2.563 | 0.000 |
| Any ARIA H at 24 months | Biomarker-confirmed | RR | 4 | 1.275 | 1.077 to 1.510 | 0.020 |
| Any ARIA H at 24 months | Biomarker-confirmed, >=10 CL reduction | RR | 1 | 1.228 | 0.811 to 1.859 | 0.332 |
| Any ARIA H at 24 months | All antibodies | RR | 4 | 1.275 | 1.077 to 1.510 | 0.020 |
| Any ARIA H at 24 months | Demonstrated clearance: >=10 CL | RR | 1 | 1.228 | 0.811 to 1.859 | 0.332 |
| Any ARIA H at 24 months | Demonstrated clearance: >=12 CL | RR | 1 | 1.228 | 0.811 to 1.859 | 0.332 |
| Any ARIA H at 24 months | Demonstrated clearance: >=2 CL | RR | 1 | 1.228 | 0.811 to 1.859 | 0.332 |
| Any ARIA H at 24 months | Demonstrated clearance: >=4 CL | RR | 1 | 1.228 | 0.811 to 1.859 | 0.332 |
| Any ARIA H at 24 months | Demonstrated clearance: >=6 CL | RR | 1 | 1.228 | 0.811 to 1.859 | 0.332 |
| Any ARIA H at 24 months | Demonstrated clearance: >=8 CL | RR | 1 | 1.228 | 0.811 to 1.859 | 0.332 |
| Any ARIA H above 24 months | Biomarker-confirmed | RR | 2 | 1.865 | 1.519 to 2.289 | 0.000 |
| Any ARIA H above 24 months | Biomarker-confirmed, >=10 CL reduction | RR | 2 | 1.865 | 1.519 to 2.289 | 0.000 |
| Any ARIA H above 24 months | All antibodies | RR | 2 | 1.865 | 1.519 to 2.289 | 0.000 |
| Any ARIA H above 24 months | Demonstrated clearance: >=10 CL | RR | 2 | 1.865 | 1.519 to 2.289 | 0.000 |
| Any ARIA H above 24 months | Demonstrated clearance: >=12 CL | RR | 2 | 1.865 | 1.519 to 2.289 | 0.000 |
| Any ARIA H above 24 months | Demonstrated clearance: >=2 CL | RR | 2 | 1.865 | 1.519 to 2.289 | 0.000 |
| Any ARIA H above 24 months | Demonstrated clearance: >=4 CL | RR | 2 | 1.865 | 1.519 to 2.289 | 0.000 |
| Any ARIA H above 24 months | Demonstrated clearance: >=6 CL | RR | 2 | 1.865 | 1.519 to 2.289 | 0.000 |
| Any ARIA H above 24 months | Demonstrated clearance: >=8 CL | RR | 2 | 1.865 | 1.519 to 2.289 | 0.000 |
| SAE at 18 months | Biomarker-confirmed | RR | 6 | 0.996 | 0.841 to 1.178 | 0.949 |
| SAE at 18 months | Biomarker-confirmed, >=10 CL reduction | RR | 4 | 1.081 | 0.883 to 1.324 | 0.308 |
| SAE at 18 months | All antibodies | RR | 9 | 1.041 | 0.920 to 1.179 | 0.475 |
| SAE at 18 months | Currently active agents: lecanemab + donanemab | RR | 2 | 1.160 | 0.988 to 1.361 | 0.070 |
| SAE at 18 months | Demonstrated clearance: >=10 CL | RR | 4 | 1.081 | 0.883 to 1.324 | 0.308 |
| SAE at 18 months | Demonstrated clearance: >=12 CL | RR | 4 | 1.081 | 0.883 to 1.324 | 0.308 |
| SAE at 18 months | Demonstrated clearance: >=2 CL | RR | 5 | 1.048 | 0.860 to 1.276 | 0.548 |
| SAE at 18 months | Demonstrated clearance: >=4 CL | RR | 4 | 1.081 | 0.883 to 1.324 | 0.308 |
| SAE at 18 months | Demonstrated clearance: >=6 CL | RR | 4 | 1.081 | 0.883 to 1.324 | 0.308 |
| SAE at 18 months | Demonstrated clearance: >=8 CL | RR | 4 | 1.081 | 0.883 to 1.324 | 0.308 |
| SAE at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | RR | 4 | 1.081 | 0.883 to 1.324 | 0.308 |
| SAE at 24 months | Biomarker-confirmed | RR | 4 | 1.031 | 0.792 to 1.342 | 0.737 |
| SAE at 24 months | Biomarker-confirmed, >=10 CL reduction | RR | 1 | 0.856 | 0.602 to 1.217 | 0.386 |
| SAE at 24 months | All antibodies | RR | 4 | 1.031 | 0.792 to 1.342 | 0.737 |
| SAE at 24 months | Demonstrated clearance: >=10 CL | RR | 1 | 0.856 | 0.602 to 1.217 | 0.386 |
| SAE at 24 months | Demonstrated clearance: >=12 CL | RR | 1 | 0.856 | 0.602 to 1.217 | 0.386 |
| SAE at 24 months | Demonstrated clearance: >=2 CL | RR | 1 | 0.856 | 0.602 to 1.217 | 0.386 |
| SAE at 24 months | Demonstrated clearance: >=4 CL | RR | 1 | 0.856 | 0.602 to 1.217 | 0.386 |
| SAE at 24 months | Demonstrated clearance: >=6 CL | RR | 1 | 0.856 | 0.602 to 1.217 | 0.386 |
| SAE at 24 months | Demonstrated clearance: >=8 CL | RR | 1 | 0.856 | 0.602 to 1.217 | 0.386 |
| SAE above 24 months | Biomarker-confirmed | RR | 2 | 0.824 | 0.667 to 1.017 | 0.071 |
| SAE above 24 months | Biomarker-confirmed, >=10 CL reduction | RR | 2 | 0.824 | 0.667 to 1.017 | 0.071 |
| SAE above 24 months | All antibodies | RR | 2 | 0.824 | 0.667 to 1.017 | 0.071 |
| SAE above 24 months | Demonstrated clearance: >=10 CL | RR | 2 | 0.824 | 0.667 to 1.017 | 0.071 |
| SAE above 24 months | Demonstrated clearance: >=12 CL | RR | 2 | 0.824 | 0.667 to 1.017 | 0.071 |
| SAE above 24 months | Demonstrated clearance: >=2 CL | RR | 2 | 0.824 | 0.667 to 1.017 | 0.071 |
| SAE above 24 months | Demonstrated clearance: >=4 CL | RR | 2 | 0.824 | 0.667 to 1.017 | 0.071 |
| SAE above 24 months | Demonstrated clearance: >=6 CL | RR | 2 | 0.824 | 0.667 to 1.017 | 0.071 |
| SAE above 24 months | Demonstrated clearance: >=8 CL | RR | 2 | 0.824 | 0.667 to 1.017 | 0.071 |
| Mortality at 18 months | Biomarker-confirmed | RR | 4 | 0.790 | 0.198 to 3.154 | 0.625 |
| Mortality at 18 months | Biomarker-confirmed, >=10 CL reduction | RR | 2 | 1.312 | 0.695 to 2.479 | 0.402 |
| Mortality at 18 months | All antibodies | RR | 7 | 1.173 | 0.615 to 2.236 | 0.568 |
| Mortality at 18 months | Currently active agents: lecanemab + donanemab | RR | 2 | 1.312 | 0.695 to 2.479 | 0.402 |
| Mortality at 18 months | Demonstrated clearance: >=10 CL | RR | 2 | 1.312 | 0.695 to 2.479 | 0.402 |
| Mortality at 18 months | Demonstrated clearance: >=12 CL | RR | 2 | 1.312 | 0.695 to 2.479 | 0.402 |
| Mortality at 18 months | Demonstrated clearance: >=2 CL | RR | 3 | 0.920 | 0.058 to 14.570 | 0.908 |
| Mortality at 18 months | Demonstrated clearance: >=4 CL | RR | 2 | 1.312 | 0.695 to 2.479 | 0.402 |
| Mortality at 18 months | Demonstrated clearance: >=6 CL | RR | 2 | 1.312 | 0.695 to 2.479 | 0.402 |
| Mortality at 18 months | Demonstrated clearance: >=8 CL | RR | 2 | 1.312 | 0.695 to 2.479 | 0.402 |
| Mortality at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | RR | 2 | 1.312 | 0.695 to 2.479 | 0.402 |
| Mortality at 24 months | Biomarker-confirmed | RR | 4 | 1.055 | 0.291 to 3.816 | 0.904 |
| Mortality at 24 months | Biomarker-confirmed, >=10 CL reduction | RR | 1 | 0.341 | 0.069 to 1.674 | 0.185 |
| Mortality at 24 months | All antibodies | RR | 4 | 1.055 | 0.291 to 3.816 | 0.904 |
| Mortality at 24 months | Demonstrated clearance: >=10 CL | RR | 1 | 0.341 | 0.069 to 1.674 | 0.185 |
| Mortality at 24 months | Demonstrated clearance: >=12 CL | RR | 1 | 0.341 | 0.069 to 1.674 | 0.185 |
| Mortality at 24 months | Demonstrated clearance: >=2 CL | RR | 1 | 0.341 | 0.069 to 1.674 | 0.185 |
| Mortality at 24 months | Demonstrated clearance: >=4 CL | RR | 1 | 0.341 | 0.069 to 1.674 | 0.185 |
| Mortality at 24 months | Demonstrated clearance: >=6 CL | RR | 1 | 0.341 | 0.069 to 1.674 | 0.185 |
| Mortality at 24 months | Demonstrated clearance: >=8 CL | RR | 1 | 0.341 | 0.069 to 1.674 | 0.185 |
| Mortality above 24 months | Biomarker-confirmed | RR | 2 | 0.697 | 0.125 to 3.884 | 0.681 |
| Mortality above 24 months | Biomarker-confirmed, >=10 CL reduction | RR | 2 | 0.697 | 0.125 to 3.884 | 0.681 |
| Mortality above 24 months | All antibodies | RR | 2 | 0.697 | 0.125 to 3.884 | 0.681 |
| Mortality above 24 months | Demonstrated clearance: >=10 CL | RR | 2 | 0.697 | 0.125 to 3.884 | 0.681 |
| Mortality above 24 months | Demonstrated clearance: >=12 CL | RR | 2 | 0.697 | 0.125 to 3.884 | 0.681 |
| Mortality above 24 months | Demonstrated clearance: >=2 CL | RR | 2 | 0.697 | 0.125 to 3.884 | 0.681 |
| Mortality above 24 months | Demonstrated clearance: >=4 CL | RR | 2 | 0.697 | 0.125 to 3.884 | 0.681 |
| Mortality above 24 months | Demonstrated clearance: >=6 CL | RR | 2 | 0.697 | 0.125 to 3.884 | 0.681 |
| Mortality above 24 months | Demonstrated clearance: >=8 CL | RR | 2 | 0.697 | 0.125 to 3.884 | 0.681 |
| NPI-Q score at 12 months | Biomarker-confirmed | SMD | 1 | 0.086 | -0.183 to 0.356 | 0.532 |
| NPI-Q score at 12 months | All antibodies | SMD | 1 | 0.086 | -0.183 to 0.356 | 0.532 |
| NPI-Q score at 12 months | Demonstrated clearance: >=2 CL | SMD | 1 | 0.086 | -0.183 to 0.356 | 0.532 |
| NPI-Q score at 18 months | Biomarker-confirmed | SMD | 2 | 0.119 | -0.175 to 0.413 | 0.427 |
| NPI-Q score at 18 months | All antibodies | SMD | 2 | 0.119 | -0.175 to 0.413 | 0.427 |
| Infusion reaction at 18 months | Biomarker-confirmed | RR | 3 | 3.580 | 0.069 to 185.613 | 0.299 |
| Infusion reaction at 18 months | Biomarker-confirmed, >=10 CL reduction | RR | 2 | 7.663 | 1.509 to 38.921 | 0.014 |
| Infusion reaction at 18 months | All antibodies | RR | 3 | 3.580 | 0.069 to 185.613 | 0.299 |
| Infusion reaction at 18 months | Currently active agents: lecanemab + donanemab | RR | 2 | 7.663 | 1.509 to 38.921 | 0.014 |
| Infusion reaction at 18 months | Demonstrated clearance: >=10 CL | RR | 2 | 7.663 | 1.509 to 38.921 | 0.014 |
| Infusion reaction at 18 months | Demonstrated clearance: >=12 CL | RR | 2 | 7.663 | 1.509 to 38.921 | 0.014 |
| Infusion reaction at 18 months | Demonstrated clearance: >=2 CL | RR | 3 | 3.580 | 0.069 to 185.613 | 0.299 |
| Infusion reaction at 18 months | Demonstrated clearance: >=4 CL | RR | 2 | 7.663 | 1.509 to 38.921 | 0.014 |
| Infusion reaction at 18 months | Demonstrated clearance: >=6 CL | RR | 2 | 7.663 | 1.509 to 38.921 | 0.014 |
| Infusion reaction at 18 months | Demonstrated clearance: >=8 CL | RR | 2 | 7.663 | 1.509 to 38.921 | 0.014 |
| Infusion reaction at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | RR | 2 | 7.663 | 1.509 to 38.921 | 0.014 |
| Infusion reaction at 24 months | Biomarker-confirmed | RR | 1 | 1.149 | 0.774 to 1.707 | 0.491 |
| Infusion reaction at 24 months | All antibodies | RR | 1 | 1.149 | 0.774 to 1.707 | 0.491 |
| Study discontinuation at 18 months | Biomarker-confirmed | RR | 6 | 1.191 | 0.996 to 1.423 | 0.054 |
| Study discontinuation at 18 months | Biomarker-confirmed, >=10 CL reduction | RR | 4 | 1.284 | 1.147 to 1.436 | 0.006 |
| Study discontinuation at 18 months | All antibodies | RR | 11 | 1.121 | 1.021 to 1.231 | 0.022 |
| Study discontinuation at 18 months | Currently active agents: lecanemab + donanemab | RR | 2 | 1.293 | 1.133 to 1.476 | 0.000 |
| Study discontinuation at 18 months | Demonstrated clearance: >=10 CL | RR | 4 | 1.284 | 1.147 to 1.436 | 0.006 |
| Study discontinuation at 18 months | Demonstrated clearance: >=12 CL | RR | 4 | 1.284 | 1.147 to 1.436 | 0.006 |
| Study discontinuation at 18 months | Demonstrated clearance: >=2 CL | RR | 6 | 1.228 | 1.115 to 1.353 | 0.003 |
| Study discontinuation at 18 months | Demonstrated clearance: >=4 CL | RR | 5 | 1.225 | 1.089 to 1.378 | 0.009 |
| Study discontinuation at 18 months | Demonstrated clearance: >=6 CL | RR | 5 | 1.225 | 1.089 to 1.378 | 0.009 |
| Study discontinuation at 18 months | Demonstrated clearance: >=8 CL | RR | 5 | 1.225 | 1.089 to 1.378 | 0.009 |
| Study discontinuation at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | RR | 4 | 1.284 | 1.147 to 1.436 | 0.006 |
| Study discontinuation at 24 months | Biomarker-confirmed | RR | 2 | 1.009 | 0.941 to 1.081 | 0.806 |
| Study discontinuation at 24 months | Biomarker-confirmed, >=10 CL reduction | RR | 1 | 1.054 | 0.789 to 1.407 | 0.724 |
| Study discontinuation at 24 months | All antibodies | RR | 2 | 1.009 | 0.941 to 1.081 | 0.806 |
| Study discontinuation at 24 months | Demonstrated clearance: >=10 CL | RR | 1 | 1.054 | 0.789 to 1.407 | 0.724 |
| Study discontinuation at 24 months | Demonstrated clearance: >=12 CL | RR | 1 | 1.054 | 0.789 to 1.407 | 0.724 |
| Study discontinuation at 24 months | Demonstrated clearance: >=2 CL | RR | 1 | 1.054 | 0.789 to 1.407 | 0.724 |
| Study discontinuation at 24 months | Demonstrated clearance: >=4 CL | RR | 1 | 1.054 | 0.789 to 1.407 | 0.724 |
| Study discontinuation at 24 months | Demonstrated clearance: >=6 CL | RR | 1 | 1.054 | 0.789 to 1.407 | 0.724 |
| Study discontinuation at 24 months | Demonstrated clearance: >=8 CL | RR | 1 | 1.054 | 0.789 to 1.407 | 0.724 |
| Study discontinuation above 24 months | Biomarker-confirmed | RR | 2 | 1.355 | 1.109 to 1.655 | 0.003 |
| Study discontinuation above 24 months | Biomarker-confirmed, >=10 CL reduction | RR | 2 | 1.355 | 1.109 to 1.655 | 0.003 |
| Study discontinuation above 24 months | All antibodies | RR | 2 | 1.355 | 1.109 to 1.655 | 0.003 |
| Study discontinuation above 24 months | Demonstrated clearance: >=10 CL | RR | 2 | 1.355 | 1.109 to 1.655 | 0.003 |
| Study discontinuation above 24 months | Demonstrated clearance: >=12 CL | RR | 2 | 1.355 | 1.109 to 1.655 | 0.003 |
| Study discontinuation above 24 months | Demonstrated clearance: >=2 CL | RR | 2 | 1.355 | 1.109 to 1.655 | 0.003 |
| Study discontinuation above 24 months | Demonstrated clearance: >=4 CL | RR | 2 | 1.355 | 1.109 to 1.655 | 0.003 |
| Study discontinuation above 24 months | Demonstrated clearance: >=6 CL | RR | 2 | 1.355 | 1.109 to 1.655 | 0.003 |
| Study discontinuation above 24 months | Demonstrated clearance: >=8 CL | RR | 2 | 1.355 | 1.109 to 1.655 | 0.003 |

### Complete raw mean differences

| Outcome | Condition | Measure | k | Estimate | 95% CI | P |
|---|---|---|---:|---:|---|---:|
| ADAS-Cog scale at 18 months | Biomarker-confirmed | MD | 7 | -1.245 | -1.607 to -0.884 | 0.000 |
| ADAS-Cog scale at 18 months | Biomarker-confirmed, >=10 CL reduction | MD | 4 | -1.312 | -1.773 to -0.850 | 0.003 |
| ADAS-Cog scale at 18 months | All antibodies | MD | 12 | -1.073 | -1.518 to -0.627 | 0.000 |
| ADAS-Cog scale at 18 months | Currently active agents: lecanemab + donanemab | MD | 2 | -1.396 | -1.988 to -0.803 | 0.000 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=10 CL | MD | 4 | -1.312 | -1.773 to -0.850 | 0.003 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=12 CL | MD | 4 | -1.312 | -1.773 to -0.850 | 0.003 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=2 CL | MD | 6 | -1.063 | -1.884 to -0.243 | 0.021 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=4 CL | MD | 5 | -1.026 | -2.040 to -0.011 | 0.049 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=6 CL | MD | 5 | -1.026 | -2.040 to -0.011 | 0.049 |
| ADAS-Cog scale at 18 months | Demonstrated clearance: >=8 CL | MD | 5 | -1.026 | -2.040 to -0.011 | 0.049 |
| ADAS-Cog scale at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | MD | 4 | -1.312 | -1.773 to -0.850 | 0.003 |
| ADAS-Cog scale at 24 months | Biomarker-confirmed | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog scale at 24 months | Biomarker-confirmed, >=10 CL reduction | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog scale at 24 months | All antibodies | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog scale at 24 months | Demonstrated clearance: >=10 CL | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog scale at 24 months | Demonstrated clearance: >=12 CL | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog scale at 24 months | Demonstrated clearance: >=2 CL | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog scale at 24 months | Demonstrated clearance: >=4 CL | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog scale at 24 months | Demonstrated clearance: >=6 CL | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog scale at 24 months | Demonstrated clearance: >=8 CL | MD | 1 | -0.270 | -2.235 to 1.695 | 0.788 |
| ADAS-Cog scale above 24 months | Biomarker-confirmed | MD | 2 | -1.267 | -2.220 to -0.314 | 0.009 |
| ADAS-Cog scale above 24 months | Biomarker-confirmed, >=10 CL reduction | MD | 2 | -1.267 | -2.220 to -0.314 | 0.009 |
| ADAS-Cog scale above 24 months | All antibodies | MD | 2 | -1.267 | -2.220 to -0.314 | 0.009 |
| ADAS-Cog scale above 24 months | Demonstrated clearance: >=10 CL | MD | 2 | -1.267 | -2.220 to -0.314 | 0.009 |
| ADAS-Cog scale above 24 months | Demonstrated clearance: >=12 CL | MD | 2 | -1.267 | -2.220 to -0.314 | 0.009 |
| ADAS-Cog scale above 24 months | Demonstrated clearance: >=2 CL | MD | 2 | -1.267 | -2.220 to -0.314 | 0.009 |
| ADAS-Cog scale above 24 months | Demonstrated clearance: >=4 CL | MD | 2 | -1.267 | -2.220 to -0.314 | 0.009 |
| ADAS-Cog scale above 24 months | Demonstrated clearance: >=6 CL | MD | 2 | -1.267 | -2.220 to -0.314 | 0.009 |
| ADAS-Cog scale above 24 months | Demonstrated clearance: >=8 CL | MD | 2 | -1.267 | -2.220 to -0.314 | 0.009 |
| MMSE scale at 18 months | Biomarker-confirmed | MD | 6 | 1.006 | -0.766 to 2.778 | 0.204 |
| MMSE scale at 18 months | Biomarker-confirmed, >=10 CL reduction | MD | 3 | 0.376 | -0.580 to 1.333 | 0.233 |
| MMSE scale at 18 months | All antibodies | MD | 7 | 0.963 | -0.417 to 2.344 | 0.139 |
| MMSE scale at 18 months | Currently active agents: lecanemab + donanemab | MD | 1 | 0.570 | 0.140 to 1.000 | 0.009 |
| MMSE scale at 18 months | Demonstrated clearance: >=10 CL | MD | 3 | 0.376 | -0.580 to 1.333 | 0.233 |
| MMSE scale at 18 months | Demonstrated clearance: >=12 CL | MD | 3 | 0.376 | -0.580 to 1.333 | 0.233 |
| MMSE scale at 18 months | Demonstrated clearance: >=2 CL | MD | 4 | 0.380 | -0.183 to 0.943 | 0.121 |
| MMSE scale at 18 months | Demonstrated clearance: >=4 CL | MD | 3 | 0.376 | -0.580 to 1.333 | 0.233 |
| MMSE scale at 18 months | Demonstrated clearance: >=6 CL | MD | 3 | 0.376 | -0.580 to 1.333 | 0.233 |
| MMSE scale at 18 months | Demonstrated clearance: >=8 CL | MD | 3 | 0.376 | -0.580 to 1.333 | 0.233 |
| MMSE scale at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | MD | 3 | 0.376 | -0.580 to 1.333 | 0.233 |
| MMSE scale at 24 months | Biomarker-confirmed | MD | 1 | 0.340 | -0.540 to 1.220 | 0.449 |
| MMSE scale at 24 months | Biomarker-confirmed, >=10 CL reduction | MD | 1 | 0.340 | -0.540 to 1.220 | 0.449 |
| MMSE scale at 24 months | All antibodies | MD | 1 | 0.340 | -0.540 to 1.220 | 0.449 |
| MMSE scale at 24 months | Demonstrated clearance: >=10 CL | MD | 1 | 0.340 | -0.540 to 1.220 | 0.449 |
| MMSE scale at 24 months | Demonstrated clearance: >=12 CL | MD | 1 | 0.340 | -0.540 to 1.220 | 0.449 |
| MMSE scale at 24 months | Demonstrated clearance: >=2 CL | MD | 1 | 0.340 | -0.540 to 1.220 | 0.449 |
| MMSE scale at 24 months | Demonstrated clearance: >=4 CL | MD | 1 | 0.340 | -0.540 to 1.220 | 0.449 |
| MMSE scale at 24 months | Demonstrated clearance: >=6 CL | MD | 1 | 0.340 | -0.540 to 1.220 | 0.449 |
| MMSE scale at 24 months | Demonstrated clearance: >=8 CL | MD | 1 | 0.340 | -0.540 to 1.220 | 0.449 |
| CDR-SB scale at 18 months | Biomarker-confirmed | MD | 7 | -0.365 | -0.728 to -0.001 | 0.049 |
| CDR-SB scale at 18 months | Biomarker-confirmed, >=10 CL reduction | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 18 months | All antibodies | MD | 8 | -0.339 | -0.639 to -0.039 | 0.032 |
| CDR-SB scale at 18 months | Currently active agents: lecanemab + donanemab | MD | 2 | -0.564 | -0.808 to -0.320 | 0.000 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=10 CL | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=12 CL | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=2 CL | MD | 5 | -0.431 | -0.878 to 0.017 | 0.056 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=4 CL | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=6 CL | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 18 months | Demonstrated clearance: >=8 CL | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | MD | 4 | -0.385 | -0.861 to 0.091 | 0.082 |
| CDR-SB scale at 24 months | Biomarker-confirmed | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB scale at 24 months | Biomarker-confirmed, >=10 CL reduction | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB scale at 24 months | All antibodies | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB scale at 24 months | Demonstrated clearance: >=10 CL | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB scale at 24 months | Demonstrated clearance: >=12 CL | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB scale at 24 months | Demonstrated clearance: >=2 CL | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB scale at 24 months | Demonstrated clearance: >=4 CL | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB scale at 24 months | Demonstrated clearance: >=6 CL | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB scale at 24 months | Demonstrated clearance: >=8 CL | MD | 1 | 0.180 | -0.275 to 0.635 | 0.438 |
| CDR-SB scale above 24 months | Biomarker-confirmed | MD | 2 | -0.228 | -0.517 to 0.062 | 0.123 |
| CDR-SB scale above 24 months | Biomarker-confirmed, >=10 CL reduction | MD | 2 | -0.228 | -0.517 to 0.062 | 0.123 |
| CDR-SB scale above 24 months | All antibodies | MD | 2 | -0.228 | -0.517 to 0.062 | 0.123 |
| CDR-SB scale above 24 months | Demonstrated clearance: >=10 CL | MD | 2 | -0.228 | -0.517 to 0.062 | 0.123 |
| CDR-SB scale above 24 months | Demonstrated clearance: >=12 CL | MD | 2 | -0.228 | -0.517 to 0.062 | 0.123 |
| CDR-SB scale above 24 months | Demonstrated clearance: >=2 CL | MD | 2 | -0.228 | -0.517 to 0.062 | 0.123 |
| CDR-SB scale above 24 months | Demonstrated clearance: >=4 CL | MD | 2 | -0.228 | -0.517 to 0.062 | 0.123 |
| CDR-SB scale above 24 months | Demonstrated clearance: >=6 CL | MD | 2 | -0.228 | -0.517 to 0.062 | 0.123 |
| CDR-SB scale above 24 months | Demonstrated clearance: >=8 CL | MD | 2 | -0.228 | -0.517 to 0.062 | 0.123 |
| DAD total score at 18 months | All antibodies | MD | 4 | 0.742 | -3.011 to 4.496 | 0.574 |
| DAD total score at 18 months | Demonstrated clearance: >=2 CL | MD | 1 | 0.600 | -2.670 to 3.870 | 0.719 |
| DAD total score at 18 months | Demonstrated clearance: >=4 CL | MD | 1 | 0.600 | -2.670 to 3.870 | 0.719 |
| DAD total score at 18 months | Demonstrated clearance: >=6 CL | MD | 1 | 0.600 | -2.670 to 3.870 | 0.719 |
| DAD total score at 18 months | Demonstrated clearance: >=8 CL | MD | 1 | 0.600 | -2.670 to 3.870 | 0.719 |
| ADCS-ADL score at 18 months | Biomarker-confirmed | MD | 2 | 1.387 | 0.384 to 2.391 | 0.007 |
| ADCS-ADL score at 18 months | All antibodies | MD | 3 | 1.397 | 0.869 to 1.924 | 0.008 |
| ADCS-ADL score at 18 months | Demonstrated clearance: >=2 CL | MD | 1 | 2.520 | -3.109 to 8.149 | 0.380 |
| ADCS-ADL score above 24 months | Biomarker-confirmed | MD | 2 | 0.954 | -0.265 to 2.174 | 0.125 |
| ADCS-ADL score above 24 months | Biomarker-confirmed, >=10 CL reduction | MD | 2 | 0.954 | -0.265 to 2.174 | 0.125 |
| ADCS-ADL score above 24 months | All antibodies | MD | 2 | 0.954 | -0.265 to 2.174 | 0.125 |
| ADCS-ADL score above 24 months | Demonstrated clearance: >=10 CL | MD | 2 | 0.954 | -0.265 to 2.174 | 0.125 |
| ADCS-ADL score above 24 months | Demonstrated clearance: >=12 CL | MD | 2 | 0.954 | -0.265 to 2.174 | 0.125 |
| ADCS-ADL score above 24 months | Demonstrated clearance: >=2 CL | MD | 2 | 0.954 | -0.265 to 2.174 | 0.125 |
| ADCS-ADL score above 24 months | Demonstrated clearance: >=4 CL | MD | 2 | 0.954 | -0.265 to 2.174 | 0.125 |
| ADCS-ADL score above 24 months | Demonstrated clearance: >=6 CL | MD | 2 | 0.954 | -0.265 to 2.174 | 0.125 |
| ADCS-ADL score above 24 months | Demonstrated clearance: >=8 CL | MD | 2 | 0.954 | -0.265 to 2.174 | 0.125 |
| ADCS-iADL score at 18 months | Biomarker-confirmed | MD | 1 | 1.750 | 0.821 to 2.679 | 0.000 |
| ADCS-iADL score at 18 months | Biomarker-confirmed, >=10 CL reduction | MD | 1 | 1.750 | 0.821 to 2.679 | 0.000 |
| ADCS-iADL score at 18 months | All antibodies | MD | 1 | 1.750 | 0.821 to 2.679 | 0.000 |
| ADCS-iADL score at 18 months | Currently active agents: lecanemab + donanemab | MD | 1 | 1.750 | 0.821 to 2.679 | 0.000 |
| ADCS-iADL score at 18 months | Demonstrated clearance: >=10 CL | MD | 1 | 1.750 | 0.821 to 2.679 | 0.000 |
| ADCS-iADL score at 18 months | Demonstrated clearance: >=12 CL | MD | 1 | 1.750 | 0.821 to 2.679 | 0.000 |
| ADCS-iADL score at 18 months | Demonstrated clearance: >=2 CL | MD | 1 | 1.750 | 0.821 to 2.679 | 0.000 |
| ADCS-iADL score at 18 months | Demonstrated clearance: >=4 CL | MD | 1 | 1.750 | 0.821 to 2.679 | 0.000 |
| ADCS-iADL score at 18 months | Demonstrated clearance: >=6 CL | MD | 1 | 1.750 | 0.821 to 2.679 | 0.000 |
| ADCS-iADL score at 18 months | Demonstrated clearance: >=8 CL | MD | 1 | 1.750 | 0.821 to 2.679 | 0.000 |
| ADCS-iADL score at 18 months | Biomarker-confirmed, approved agents, ≥10 CL reduction | MD | 1 | 1.750 | 0.821 to 2.679 | 0.000 |
| NPI-Q score at 12 months | Biomarker-confirmed | MD | 1 | 0.760 | -1.600 to 3.120 | 0.528 |
| NPI-Q score at 12 months | All antibodies | MD | 1 | 0.760 | -1.600 to 3.120 | 0.528 |
| NPI-Q score at 12 months | Demonstrated clearance: >=2 CL | MD | 1 | 0.760 | -1.600 to 3.120 | 0.528 |
| NPI-Q score at 18 months | Biomarker-confirmed | MD | 2 | 0.568 | -0.967 to 2.102 | 0.468 |
| NPI-Q score at 18 months | All antibodies | MD | 2 | 0.568 | -0.967 to 2.102 | 0.468 |

### Continuous-clearance models

The continuous explorer uses SMD outcomes at 18 months. Its all-PET specification includes every recorded numeric mapping for that endpoint, with no minimum-clearance or approval restriction. The timing sensitivity requires PET within 13 weeks of the verified clinical visit, with week 78 as the nominal fallback. PET dose, population and source values may still require verification. Models use REML, an estimated intercept and Hartung–Knapp inference with k − 2 degrees of freedom. Pointwise 95% confidence bands describe the fitted mean association within the observed PET range, not predictions for new trials or patients. Bubble areas reflect inverse (clinical sampling variance + residual heterogeneity) weights. Fewer than four trials or fewer than two distinct PET values are reported as not estimable; this computational minimum does not establish reliable inference. PET predictor uncertainty remains unmodelled.

| Outcome | PET scope | k | SMD slope per 10 CL | 95% CI | P | Status |
|---|---|---:|---:|---|---:|---|
| ADAS-Cog scale at 18 months | all_pet | 7 | -0.020 | -0.046 to 0.007 | 0.113 | estimated |
| ADAS-Cog scale at 18 months | time_screen | 4 | -0.011 | -0.084 to 0.061 | 0.565 | estimated |
| CDR-SB scale at 18 months | all_pet | 5 | -0.031 | -0.149 to 0.086 | 0.462 | estimated |
| CDR-SB scale at 18 months | time_screen | 4 | -0.051 | -0.157 to 0.055 | 0.174 | estimated |
| MMSE scale at 18 months | all_pet | 4 | 0.016 | -0.093 to 0.125 | 0.587 | estimated |
| MMSE scale at 18 months | time_screen | 3 | NA | NA to NA | NA | not_estimable |

Every trial and drug omission, including insufficient-data fits, is reported in results/audit/tables/continuous_clearance_sensitivity.csv. These exploratory analyses have no multiplicity adjustment and cannot establish individual-level mediation or clinical meaningfulness. Full inputs, decisions and curves are preserved in the companion CSV and JSON files.

### CDR-SB sensitivity analyses

The timing analysis retains the release SMD inputs and checks the CDR-SB visits against source reports. The clinical windows are weeks 76–80, 100–108, and 109 onward. Within each window we compare the full release cohort with eligibility by clinical week, PET availability, and an absolute PET-to-clinical gap of at most 13 or 4 weeks. The PET-based specifications are shown with and without the existing ≥10 Centiloid restriction. Timing eligibility uses the documented PET visit for the inherited mapping. It does not verify matching PET populations, regimens, or Centiloid estimates. The three windows are analyzed independently. The 24-month and later windows contain different trial sets from the 18-month window.

The two-trial analysis compares the reported adjusted change-from-baseline contrasts with the release's arm-based inputs for CLARITY AD and the combined population of TRAILBLAZER-ALZ 2. The adjusted standard errors come from the published 95% intervals. We use common-effect Wald, REML Wald, REML Hartung–Knapp, and modified Hartung–Knapp with the variance adjustment bounded below by one. We also report Wald intervals conditional on fixed heterogeneity standard deviations of 0.10, 0.25 and 0.50 CDR-SB points. Those values are sensitivity assumptions. Hartung–Knapp uses one residual degree of freedom for these two trials. The pooled estimate describes a summary of two placebo comparisons. [CLARITY AD](https://doi.org/10.1056/NEJMoa2212948) · [TRAILBLAZER-ALZ 2](https://doi.org/10.1001/jama.2023.13239) · [Cochrane guidance on pooling few studies](https://www.cochrane.org/authors/handbooks-and-manuals/handbook/current/chapter-10)

#### Clinical follow-up and PET timing

Negative SMDs favor antibody treatment. At 18 months, requiring recorded PET drops ENVISION and the two solanezumab analysis units. The timing restriction additionally drops CREAD 2 because its recorded PET visit is 24 weeks before its CDR-SB visit. The 13- and 4-week rules retain the same four trials, all above the clearance cutoff. These data therefore cannot distinguish the timing restriction from the clearance restriction at 18 months. At 24 months the joint restriction leaves only SCarlet RoAD. Beyond 24 months both GRADUATE comparisons remain eligible.

| Clinical window | Condition | k | SMD | 95% CI | Status |
|---|---|---:|---:|---:|---|
| 18 months | All release comparisons | 8 | -0.141 | -0.266 to -0.017 | Pooled |
| 18 months | Verified clinical window | 8 | -0.141 | -0.266 to -0.017 | Pooled |
| 18 months | Recorded PET | 5 | -0.191 | -0.390 to 0.008 | Pooled |
| 18 months | Recorded PET and ≥10 CL | 4 | -0.177 | -0.380 to 0.025 | Pooled |
| 18 months | PET within 13 weeks | 4 | -0.177 | -0.380 to 0.025 | Pooled |
| 18 months | PET within 13 weeks and ≥10 CL | 4 | -0.177 | -0.380 to 0.025 | Pooled |
| 18 months | PET within 4 weeks | 4 | -0.177 | -0.380 to 0.025 | Pooled |
| 18 months | PET within 4 weeks and ≥10 CL | 4 | -0.177 | -0.380 to 0.025 | Pooled |
| 24 months | All release comparisons | 3 | 0.043 | -0.107 to 0.193 | Pooled |
| 24 months | Verified clinical window | 3 | 0.043 | -0.107 to 0.193 | Pooled |
| 24 months | Recorded PET | 2 | 0.057 | -0.115 to 0.230 | Pooled |
| 24 months | Recorded PET and ≥10 CL | 1 | 0.051 | -0.161 to 0.263 | Single trial |
| 24 months | PET within 13 weeks | 2 | 0.057 | -0.115 to 0.230 | Pooled |
| 24 months | PET within 13 weeks and ≥10 CL | 1 | 0.051 | -0.161 to 0.263 | Single trial |
| 24 months | PET within 4 weeks | 2 | 0.057 | -0.115 to 0.230 | Pooled |
| 24 months | PET within 4 weeks and ≥10 CL | 1 | 0.051 | -0.161 to 0.263 | Single trial |
| Above 24 months | All release comparisons | 2 | -0.070 | -0.159 to 0.019 | Pooled |
| Above 24 months | Verified clinical window | 2 | -0.070 | -0.159 to 0.019 | Pooled |
| Above 24 months | Recorded PET | 2 | -0.070 | -0.159 to 0.019 | Pooled |
| Above 24 months | Recorded PET and ≥10 CL | 2 | -0.070 | -0.159 to 0.019 | Pooled |
| Above 24 months | PET within 13 weeks | 2 | -0.070 | -0.159 to 0.019 | Pooled |
| Above 24 months | PET within 13 weeks and ≥10 CL | 2 | -0.070 | -0.159 to 0.019 | Pooled |
| Above 24 months | PET within 4 weeks | 2 | -0.070 | -0.159 to 0.019 | Pooled |
| Above 24 months | PET within 4 weeks and ≥10 CL | 2 | -0.070 | -0.159 to 0.019 | Pooled |

#### Two-trial pooled estimates

| Placebo comparison | Visit week | Published adjusted CDR-SB MD | 95% CI |
|---|---:|---:|---:|
| [TRAILBLAZER-ALZ 2 2023](https://doi.org/10.1001/jama.2023.13239) | 76 | -0.700 | -0.950 to -0.450 |
| [CLARITY AD 2023](https://doi.org/10.1056/NEJMoa2212948) | 79 | -0.450 | -0.670 to -0.230 |

| Inputs | Method | CDR-SB MD | 95% CI |
|---|---|---:|---:|
| Published adjusted contrasts | Common-effect Wald | -0.559 | -0.724 to -0.394 |
| Published adjusted contrasts | REML Wald | -0.568 | -0.812 to -0.323 |
| Published adjusted contrasts | REML Hartung–Knapp | -0.568 | -2.153 to 1.018 |
| Published adjusted contrasts | REML modified Hartung–Knapp | -0.568 | -2.153 to 1.018 |
| Published adjusted contrasts | Wald at fixed τ = 0.10 | -0.566 | -0.782 to -0.350 |
| Published adjusted contrasts | Wald at fixed τ = 0.25 | -0.572 | -0.956 to -0.188 |
| Published adjusted contrasts | Wald at fixed τ = 0.50 | -0.574 | -1.287 to 0.139 |
| Release arm summaries | Common-effect Wald | -0.553 | -0.722 to -0.384 |
| Release arm summaries | REML Wald | -0.564 | -0.808 to -0.320 |
| Release arm summaries | REML Hartung–Knapp | -0.564 | -2.146 to 1.018 |
| Release arm summaries | REML modified Hartung–Knapp | -0.564 | -2.146 to 1.018 |
| Release arm summaries | Wald at fixed τ = 0.10 | -0.562 | -0.781 to -0.342 |
| Release arm summaries | Wald at fixed τ = 0.25 | -0.571 | -0.957 to -0.184 |
| Release arm summaries | Wald at fixed τ = 0.50 | -0.574 | -1.288 to 0.140 |

Using reported adjusted contrasts produces a similar pooled estimate to using the release inputs. The choice of interval method makes a much larger difference. The Hartung–Knapp and fixed τ = 0.50 intervals include zero for the pooled mean even though the published intervals for each pivotal trial favor treatment. With two distinct drugs represented by one trial each, heterogeneity is poorly estimated.

### Extended results

Every extended table is distributed in results/extended/tables. These include agent results, interaction tests, termination and target-class sensitivities, absolute safety, clinical-threshold compatibility, moderators, and influence analyses. Audit tables contain all independent-filter specifications, including empty sets, and the clearance influence results. These tables should be supplied as supplementary results without selecting only statistically significant findings.

## Interpretation for the Discussion

The analysis quantifies sensitivity to explicit evidence-selection choices. Selection by regulatory success or development outcome can itself favor successful agents and cannot validate a biological mechanism. Trial-level plaque reduction is not equivalent to individual-level mediation. Matching errors and missing PET estimates constrain clearance analyses. Within-person clinical-change thresholds cannot establish a universal minimum meaningful between-group treatment effect. The website should support examination of these uncertainties rather than adjudicate patient value from a P value or reference line.

## References

- Nonino et al. Cochrane review. https://doi.org/10.1002/14651858.CD016297
- Snyder et al. Perspective. https://doi.org/10.1002/alz.71696
- Neve et al. Marguerite RoAD. https://doi.org/10.3233/JAD-240221 (study design; PET extension and efficacy sections).
- Ostrowitzki et al. SCarlet RoAD, Table 2 and Figure 3. https://doi.org/10.1186/s13195-017-0318-y
- Honig et al. EXPEDITION 3, Table 2. https://doi.org/10.1056/NEJMoa1705971
- Vandenberghe et al. Bapineuzumab trials 3000 and 3001. https://doi.org/10.1186/s13195-016-0189-7
- Bateman et al. GRADUATE I/II. https://doi.org/10.1056/NEJMoa2304430
- Avgerinos et al. https://doi.org/10.1038/s41598-024-75204-8
- Lansdall et al. https://doi.org/10.14283/jpad.2022.102
