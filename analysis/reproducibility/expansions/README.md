# Exploratory analyses of amyloid PET and clinical outcomes

The [matched daily-function analysis](daily_function/README.md) compares cognition, CDR-SB, and daily function at the same visits in the 18-month trial set.

The [randomized dose-regimen analysis](dose_response/README.md) compares plaque clearance and clinical outcomes between active arms assigned to different doses or dosing frequencies.

The [adversarial collaboration protocol](adversarial_protocol.md) sets out the predictions that an amyloid supporter and critic agreed to test, the data each test requires, and the findings that would change their views.

The [adversarial analysis results](adversarial/README.md) report the timing, dose, baseline-stage, and downstream biomarker checks with reproducible code and a trial coverage ledger.

## Predicting CDR-SB for a held-out antibody

The pilot uses six pivotal trials of four antibodies in early symptomatic Alzheimer’s disease, with one dose regimen compared with placebo in each trial. The primary cohort uses clinical and PET endpoints at weeks 76–80. A sensitivity analysis adds the week-116 GRADUATE trials. The outcome is the treatment-minus-placebo difference in Clinical Dementia Rating–Sum of Boxes (CDR-SB) change. Negative values indicate less worsening on treatment.

Each fold removes every comparison for one antibody. The training data fit an intercept-only random-effects model and separate one-predictor PET models using REML and modified Hartung–Knapp inference. The predictors are placebo-adjusted removal at weeks 24–27, placebo-adjusted removal at the terminal visit, and the active arm’s mean residual Centiloids at that visit. The terminal measures are available near the clinical endpoint. The early measure tests whether PET collected before the outcome helps forecast it.

| Clinical visits | Antibodies scored | No PET | Early removal | Terminal removal | Residual amyloid |
| --- | ---: | ---: | ---: | ---: | ---: |
| Weeks 76–80 | 2 of 3 | 0.256 | 0.139 | 0.488 | 0.032 |
| Add week 116 | 4 of 4 | 0.237 | — | 0.193 | 0.249 |

Entries are mean absolute errors in CDR-SB points. Each scored antibody gets equal weight. Removing aducanumab from the 76–80-week cohort leaves two training contrasts, below the minimum of three used for paired scoring. The other two folds hold out lecanemab and donanemab. The four trials in the first cohort contribute early PET. The GRADUATE trials contribute terminal PET.

Residual amyloid had the lowest error in the two comparable-duration folds. The residual lead disappeared with the addition of GRADUATE. In those folds both gantenerumab residual values exceeded the training range. The early model predicted a −0.93-point CDR-SB difference for donanemab, compared with −0.70 observed, with a nominal prediction interval of −9.29 to +7.45. Its PET value also exceeded the training range. Every scored interval included zero and the observed contrast. The small number of drugs, extrapolation, and wide intervals limit what this pilot establishes about prediction in a new trial.

The nominal 95% intervals use a Student t critical value with training contrasts minus fitted coefficients as degrees of freedom. Prediction variance combines uncertainty in the fitted mean, estimated residual heterogeneity, and the sampling variance of the observed held-out clinical difference. Additional intervals propagate the reported held-out PET standard error where available and use hypothetical 5- and 10-Centiloid standard errors for all PET predictors. The fits condition on the training PET values and assume independent trial contrasts given the model. The additional intervals capture held-out measurement error and leave training measurement error and within-trial PET/clinical covariance unmodeled.

### PET provenance

- EMERGE and ENGAGE use the high-dose label or sponsor-reported terminal differences of 64.2 and 53.5 Centiloids. The trial-specific terminal Centiloid-to-SUVR contrast ratio rescales the FDA’s rounded week-26 SUVR contrast, yielding early estimates of 18.9 and 15.2 Centiloids. Release 0.7.0 shares the trial calibrations with this pilot. The earlier secondary estimates of 48.74 and 42.24 are retained in the [calibration comparison](../results/audit/tables/pet_calibration_sensitivity.csv). [EMERGE/ENGAGE trial report](https://doi.org/10.14283/jpad.2022.30) · [Sponsor PET figure](https://www.ema.europa.eu/en/documents/other/final-briefing-book-submitted-qualification-opinion-centiloid-measure-amyloid-pet-quantify-brain-amyloid-deposition_en.pdf#page=21) · [FDA EMERGE review](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2021/Aducanumab_BLA761178_Dunn_2021_06_07.pdf#page=40) · [FDA ENGAGE review](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2021/Aducanumab_BLA761178_Dunn_2021_06_07.pdf#page=33)
- CLARITY AD uses tabulated week-27 and week-79 contrasts of 36.214 and 59.118 Centiloids. TRAILBLAZER-ALZ 2 uses approximately 63 Centiloids read from the combined population’s week-24 markers and 86.4 Centiloids from the FDA’s week-76 contrast. The GRADUATE contrasts are 66.44 and 56.46 Centiloids at 116 weeks. [CLARITY AD dossier, Table 4-49](https://www.g-ba.de/downloads/92-975-9109/2025_08_26_Modul4A_Lecanemab.pdf#page=172) · [TRAILBLAZER-ALZ 2, Figure 3A](https://pmc.ncbi.nlm.nih.gov/articles/PMC10352931/) · [FDA review, Table 12](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2024/761248Orig1s000MedR.pdf#page=58) · [GRADUATE trial report](https://doi.org/10.1056/NEJMoa2304430)
- The lecanemab and gantenerumab residuals are reported group means. The aducanumab and donanemab residuals add the adjusted active-arm change to the active-arm baseline mean. That approximation can differ from the observed terminal mean. These predictors describe trial arms and are sensitive to differences in baseline burden and PET sampling. Estimating time spent below a common plaque threshold would require longitudinal crossing and follow-up data. [Aducanumab label, Tables 6 and 8](https://www.accessdata.fda.gov/drugsatfda_docs/label/2023/761178s007lbl.pdf) · [CLARITY AD sponsor results](https://www.eisai.com/news/2022/pdf/enews202285pdf.pdf#page=3) · [Donanemab FDA review, Table 12](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2024/761248Orig1s000MedR.pdf#page=58) · [GRADUATE trial report](https://doi.org/10.1056/NEJMoa2304430)

## Absolute progression and symptomatic ARIA-E

The comparisons below use each trial’s placebo arm. Progression estimates are read from published Kaplan–Meier curves or standardized from the published stage-specific curves. Symptomatic amyloid-related imaging abnormalities with edema or effusion (ARIA-E) use the observed safety-arm counts and unadjusted Newcombe–Wilson 95% intervals for the risk difference. The efficacy and safety populations have different denominators, and eligibility, dosing, and progression definitions vary across trials.

| Trial and horizon | Estimated progressions per 1,000, active vs placebo | Progression difference per 1,000 | Published progression HR (95% CI) | Symptomatic ARIA-E difference per 1,000 (95% CI) |
| --- | ---: | ---: | ---: | ---: |
| CLARITY AD, 18 months | 155 vs 211 | −56 | 0.704 (0.558 to 0.887) | +28 (18 to 41) |
| TRAILBLAZER-ALZ 2, 76 weeks | 256 vs 364 | −108 | 0.63 (0.51 to 0.77) | +61 (46 to 79) |

The curves give point estimates under each source’s censoring assumptions. The published 95% intervals apply to the hazard ratios. The corresponding recorded progression counts were 123/859 vs 173/875 in CLARITY AD and 186/805 vs 288/844 in TRAILBLAZER-ALZ 2. Symptomatic ARIA-E counts were 25/898 vs 0/897 and 52/853 vs 0/874, respectively. Including one donanemab-trial placebo recipient whose MRI finding began in the blinded period and symptoms began in the extension gives +60 per 1,000 (95% CI 45 to 78). [CLARITY AD dossier, Table 4-24](https://www.g-ba.de/downloads/92-975-9109/2025_08_26_Modul4A_Lecanemab.pdf#page=133) · [CLARITY AD FDA safety review, Table 6](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2024/761269Orig1s001.pdf#page=438) · [TRAILBLAZER-ALZ 2, Figure 3 and Table 3](https://pmc.ncbi.nlm.nih.gov/articles/PMC10352931/)

CLARITY AD’s dossier used confirmed increases of at least 0.5 global CDR points for baseline mild cognitive impairment and at least 1 point for baseline mild dementia. The estimate of 56 fewer progressions weights both arms’ stage-specific curves by the pooled baseline stage mix. The dossier’s overall Figure 4-3 has the same curves and risk sets as the FDA briefing’s broader analysis of a confirmed 0.5-point increase at either stage. That definition gives 86 fewer per 1,000 and HR 0.69 (95% CI 0.572 to 0.833). TRAILBLAZER-ALZ 2 used any global CDR increase from baseline at two consecutive visits. [CLARITY AD stage curves](https://www.g-ba.de/downloads/92-975-9110/2025_08_26_Modul4A_Lecanemab_Anhang4_G.pdf#page=38) · [Dossier Figure 4-3](https://www.g-ba.de/downloads/92-975-9109/2025_08_26_Modul4A_Lecanemab.pdf#page=134) · [FDA sponsor briefing, Figure 8](https://www.fda.gov/media/169264/download#page=27) · [TRAILBLAZER-ALZ 2 methods](https://pmc.ncbi.nlm.nih.gov/articles/PMC10352931/)

### APOE ε4 genotype

| Genotype | CLARITY AD progression difference per 1,000 | CLARITY AD progression HR (95% CI) | CLARITY AD symptomatic ARIA-E difference per 1,000 (95% CI) | TRAILBLAZER-ALZ 2 symptomatic ARIA-E difference per 1,000 (95% CI) |
| --- | ---: | ---: | ---: | ---: |
| Noncarrier | −86 | 0.56 (0.37 to 0.85) | +14 (−2 to 36) | +39 (16 to 71) |
| Heterozygote | −49 | 0.74 (0.54 to 1.02) | +17 (5 to 33) | +66 (45 to 93) |
| Homozygote | −21 | 0.94 (0.51 to 1.73) | +92 (45 to 151) | +84 (40 to 141) |

Symptomatic ARIA-E was most frequent in homozygotes within both trials. CLARITY AD had a wide homozygote confidence interval for progression and an interaction p-value of 0.4896 across the three genotypes. The observed benefit gradient is imprecise. The extracted TRAILBLAZER-ALZ 2 progression data cover the combined and low/medium tau populations. A matching progression analysis for each of the three genotypes would complete the donanemab comparison. [CLARITY AD efficacy appendix](https://www.g-ba.de/downloads/92-975-9110/2025_08_26_Modul4A_Lecanemab_Anhang4_G.pdf#page=10) · [CLARITY AD FDA safety review, Table 6](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2024/761269Orig1s001.pdf#page=438) · [TRAILBLAZER-ALZ 2 FDA safety review, Table 123](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2024/761248Orig1s000MedR.pdf#page=326)

### Baseline stage and medication

CLARITY AD’s curves gave 56 fewer progressions per 1,000 for baseline mild cognitive impairment and 55 fewer for mild dementia. The stage comparison uses different progression thresholds and the interaction p-value was 0.4709. Stage-specific safety counts in the appendix include asymptomatic ARIA-E. The corresponding excesses for any ARIA-E were 112 (95% CI 84 to 144) and 104 (67 to 144) per 1,000. [CLARITY AD efficacy appendix](https://www.g-ba.de/downloads/92-975-9110/2025_08_26_Modul4A_Lecanemab_Anhang4_G.pdf#page=11) · [CLARITY AD safety appendix](https://www.g-ba.de/downloads/92-975-9110/2025_08_26_Modul4A_Lecanemab_Anhang4_G.pdf#page=145)

The donanemab dossier excluded APOE ε4 homozygotes and baseline memantine users. Without a baseline acetylcholinesterase inhibitor, the observed difference was 92 fewer recorded progressions and 60 more symptomatic ARIA-E cases per 1,000. With an inhibitor, the respective differences were 168 fewer and 51 more per 1,000. The progression endpoint required movement to a higher global CDR category without subsequent improvement. Stratification was by baseline medication and clinical stage remained uncertain. [Donanemab dossier population definition](https://www.g-ba.de/downloads/92-975-9289/2025_10_20_Modul4A_Donanemab.pdf#page=128) · [Progression tables 4-110 and 4-112](https://www.g-ba.de/downloads/92-975-9289/2025_10_20_Modul4A_Donanemab.pdf#page=275) · [ARIA-E tables 4-139 and 4-141](https://www.g-ba.de/downloads/92-975-9289/2025_10_20_Modul4A_Donanemab.pdf#page=335) · [IQWiG assessment of stage classification](https://www.g-ba.de/downloads/92-975-9291/2026-02-02_Nutzenbewertung-IQWiG_Donanemab_D-1254.pdf#page=48)

## Reproduce

From the repository root, run the companion analysis with R 4.4.2 and metafor 4.8-0, also pinned in the [main analysis lockfile](../renv.lock).

```sh
cd analysis/reproducibility/expansions
Rscript run.R
```

An optional output directory argument supports an independent rerun. Source tables, original counts, and figure calibration coordinates are in [data](data/). The figure inputs record axis anchors and arm-specific marker or curve positions. Reproduction uses their linear transformation to convert coordinates to Centiloids or progression proportions and runs offline.

- [PET model inputs](results/pet_model_inputs.csv), [individual predictions and intervals](results/pet_predictions.csv), and [model scores](results/pet_prediction_summary.csv)
- [Observed progression and ARIA-E counts, differences, and intervals](results/absolute_outcomes.csv)
- [Approximate fixed-horizon progression estimates](results/fixed_horizon_progression.csv)
