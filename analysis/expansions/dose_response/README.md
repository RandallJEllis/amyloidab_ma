# Plaque clearance and clinical outcomes by assigned dose

**Higher dose or more frequent dosing consistently removed more plaque in these trials. The estimated effects on clinical decline varied.** At roughly 18 months, every more intensive regimen removed an additional 15 to 26 Centiloids. The CDR-SB estimates favored the higher regimen in five comparisons and the lower regimen in two. Every nominal 95% CDR-SB interval included zero across the correlation assumptions tested.

## Active-arm comparisons at roughly 18 months

Each row compares two arms of the same trial. The PET column shows additional removal by the higher regimen. CDR-SB is the higher-minus-lower difference in change from baseline. Negative CDR-SB values indicate slower decline with the higher regimen. Parentheses give approximate 95% intervals.

| Study | Lower to higher regimen | Extra plaque removed, Centiloids | CDR-SB, points |
| --- | --- | ---: | ---: |
| EMERGE | Low to high aducanumab | 22.9 (16.5 to 29.3) | −0.13 (−0.45 to +0.19) |
| ENGAGE | Low to high aducanumab | 15.0 (9.6 to 20.4) | +0.21 (−0.09 to +0.51) |
| Study 201 | Lecanemab 2.5 to 5 mg/kg every 2 weeks | 23.8 (10.4 to 37.3) | +0.24 (−0.59 to +1.06) |
| Study 201 | Lecanemab 5 to 10 mg/kg every 4 weeks | 22.2 (11.2 to 33.3) | −0.47 (−1.20 to +0.27) |
| Study 201 | Lecanemab 5 to 10 mg/kg every 2 weeks* | 26.3 (14.1 to 38.5) | −0.36 (−1.00 to +0.28) |
| Study 201 | Lecanemab 5 mg/kg every 4 to every 2 weeks | 15.0 (1.6 to 28.5) | −0.25 (−1.07 to +0.57) |
| Study 201 | Lecanemab 10 mg/kg every 4 to every 2 weeks* | 19.1 (9.6 to 28.5) | −0.15 (−0.68 to +0.39) |

\* The 10 mg/kg every-two-weeks comparisons have an additional design limitation. Study 201 began response-adaptive randomization after the first 196 participants. During enrollment, a protocol change stopped assigning APOE ε4 carriers to 10 mg/kg every two weeks and discontinued carriers on that regimen with less than six months of exposure. The FDA reports 30.3% carriers on 10 mg/kg every two weeks and 88.6% on 10 mg/kg every four weeks in the full analysis set. Study 201 also missed its 12-month ADCOMS primary success criterion. The 18-month clinical contrasts are exploratory. [Study 201 registry results](https://clinicaltrials.gov/study/NCT01767311?tab=results) · [FDA statistical review](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2023/761269Orig1s000StatR.pdf#page=23) · [Trial report](https://pubmed.ncbi.nlm.nih.gov/33865446/)

EMERGE and ENGAGE compared titrated regimens given every four weeks. The low-dose target was 3 mg/kg for APOE ε4 carriers and 6 mg/kg for noncarriers. The high-dose target for carriers was initially 6 mg/kg and increased to 10 mg/kg under a protocol amendment. The noncarrier high-dose target was 10 mg/kg throughout. The estimates describe assignment to the regimens as implemented. The trials stopped early for futility, and the week-78 analyses relied on a repeated-measures model. [Trial report](https://doi.org/10.14283/jpad.2022.30) · [FDA clinical review, EMERGE](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2021/761178Orig1s000MedR_Redacted.pdf#page=56) · [FDA clinical review, ENGAGE](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2021/761178Orig1s000MedR_Redacted.pdf#page=73) · [Sponsor PET figure](https://www.ema.europa.eu/en/documents/other/final-briefing-book-submitted-qualification-opinion-centiloid-measure-amyloid-pet-quantify-brain-amyloid-deposition_en.pdf#page=21)

### Cognition and daily function

ADAS-Cog point estimates favored the higher regimen in all seven comparisons, with a difference of only 0.01 points in ENGAGE. Every nominal interval included zero under the primary variance assumption. EMERGE showed a 1.00-point difference in ADCS-ADL-MCI favoring higher dose (−0.05 to +2.05). ENGAGE showed a difference of 0.00 points (−0.97 to +0.97). The EMERGE ADL interval excludes zero at the two positive correlation values tested. On ADAS-Cog14, nominal intervals exclude zero for some contrasts involving the eligibility-restricted lecanemab regimen under positive correlations. These secondary estimates depend on the covariance assumption and use no multiplicity adjustment. [All clinical contrasts](results/dose_contrasts.csv) · [Correlation sensitivity](results/correlation_sensitivity.csv)

### Concurrent comparison in PRIME

The first PRIME cohort concurrently assigned participants to 1 mg/kg, 3 mg/kg, or placebo every four weeks. At week 54, the 3 mg/kg arm had a further 0.083 reduction in composite PET SUVR and a −0.36-point CDR-SB difference (−1.54 to +0.82). CDR-SB uses the trial's adjusted ANCOVA result, and PET uses the FDA's repeated-measures estimate. The PET table gives point estimates, so the PRIME PET contrast is shown without an interval. The 6 and 10 mg/kg cohorts enrolled in later stages, each with its own placebo randomization. [FDA statistical review, cohort design](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2021/761178Orig1s000StatR.pdf#page=73) · [FDA clinical review, Table 25](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2021/761178Orig1s000MedR_Redacted.pdf#page=96) · [FDA clinical review, Table 31](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2021/761178Orig1s000MedR_Redacted.pdf#page=104)

## Estimation and interpretation

This targeted analysis covers the two pivotal aducanumab dose comparisons and all adjacent same-frequency dose steps in lecanemab Study 201, with two separate frequency contrasts and the shorter PRIME comparison. PET and clinical visits are matched within comparisons. PET generally came from a subset of the clinical analysis population. The input data record endpoint-specific visit counts, adjusted arm changes or placebo contrasts, and source locations.

For the ENGAGE low-dose CDR-SB contrast against placebo, the FDA review and trial report give −0.18 points (95% CI −0.469 to +0.110 in the FDA review). The registry's contrast field lists +0.110 despite displaying adjusted changes of 1.38 in the low-dose arm and 1.56 on placebo. The analysis uses the FDA and trial report value. [FDA clinical review, Table 15](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2021/761178Orig1s000MedR_Redacted.pdf#page=73) · [ENGAGE registry, outcome 1](https://clinicaltrials.gov/study/NCT02477800?tab=results)

Subtracting the lower-arm placebo contrast from the higher-arm placebo contrast cancels the common placebo term. Where the source reports adjusted arm changes, their difference gives the same comparison up to rounding. For uncertainty, we use the adjusted active-arm standard errors. If those errors are `s_H` and `s_L`, the contrast variance is `s_H² + s_L² − 2ρ s_H s_L`. The covariance of the fitted active-arm means is unpublished. The displayed intervals use `ρ = 0` and the sensitivity grid runs from `−0.25` to `+0.50`. For aducanumab PET, the standard errors come from the cap positions of the plotted ±1 SE bars on the sponsor figure's Centiloid axis. The numerical placebo contrasts printed on the figure supply the point estimates. The sensitivity grid retains intervals favoring more plaque removal for all five same-frequency dose comparisons. At 5 mg/kg, the lecanemab frequency contrast reaches zero at `ρ = −0.25`.

EMERGE and ENGAGE both show incremental plaque clearance with higher assignment, with CDR-SB point estimates in opposite directions. The 5-to-10 mg/kg every-four-weeks lecanemab contrast shows the largest estimated CDR-SB improvement, with substantial uncertainty. Among the four same-frequency comparisons without Study 201's highest-arm eligibility restriction, two CDR-SB estimates favor each dose. Each interval is marginal, and some lecanemab comparisons reuse arms. Trial and regimen comparisons are presented individually.

Dose assignment can affect clinical outcomes through multiple pathways, including treatment exposure and amyloid-related imaging abnormalities. Plaque clearance itself is a postrandomization measure. These group-level results show a consistent PET dose response for the studied regimens and leave the size and consistency of the clinical dose response uncertain.

## Reproduce

Run with R 4.4.2 and ggplot2 4.0.0 from the [main analysis environment](../../reproducibility/renv.lock).

```sh
cd analysis/expansions/dose_response
Rscript run.R
```

An optional output directory supports an independent rerun. The script runs offline. The figure readings use zero-indexed pixels in the 1,364 × 698 embedded raster on page 21 of the sponsor briefing.

- [Arm inputs](data/arms.csv), [assigned regimen comparisons](data/comparisons.csv), and [PET error bar coordinates](data/pet_error_bars.csv)
- [Dose contrast estimates](results/dose_contrasts.csv) and [correlation sensitivity](results/correlation_sensitivity.csv)
- [Figure of the 18-month comparisons](results/dose_response.png)
