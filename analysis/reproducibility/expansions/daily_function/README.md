# Daily function in the same trials

**The daily-function point estimate favored treatment in all eight matched analysis units.** Cognition, CDR-SB, and daily function all favored treatment in six units. EMERGE, CLARITY AD, and TRAILBLAZER-ALZ 2 had favorable intervals on all three outcomes and passed the respective prespecified tests. EXPEDITION 3 also had a favorable nominal daily-function interval. Its primary cognition test missed the threshold, leaving that functional result descriptive.

## Matched results

The analysis starts with the eight units in the repo’s 76–80-week CDR-SB pool. We matched each result to the same randomized regimen, placebo comparison, visit, and target efficacy population across domains. EXPEDITION 1 + 2 is one pooled mild-dementia analysis unit. Outcome-specific availability can change the participants contributing data within a unit. The source extraction identifies the regimen, analysis population, endpoint role, model, and visit counts where recorded.

Effects below are treatment minus placebo in native points, with nominal 95% intervals. Negative values favor treatment on ADAS-Cog and CDR-SB, and positive values favor treatment on activities of daily living (ADL). The functional endpoint follows the version used in the corresponding Cochrane analysis. CLARITY AD calls the ADCS-ADL-MCI instrument ADCS-MCI-ADL.

| Trial | Visit | Cognition, ADAS-Cog | Global, CDR-SB | Daily function | Function test status |
| --- | ---: | --- | --- | --- | --- |
| EMERGE | 78 weeks | −1.40 (−2.46 to −0.34), 13-item | −0.39 (−0.69 to −0.09) | +1.70 (+0.70 to +2.70), ADCS-ADL-MCI | Prespecified test passed |
| ENGAGE | 78 weeks | −0.59 (−1.61 to +0.43), 13-item | +0.03 (−0.26 to +0.33) | +0.70 (−0.20 to +1.60), ADCS-ADL-MCI | Primary test closed the sequence |
| ENVISION | 78 weeks | −2.27 (−5.17 to +0.63), 13-item | +0.89 (−0.49 to +2.27) | +4.60 (−5.19 to +14.39), ADCS-ADL-MCI | Observed means after early termination |
| CREAD2 | 77 weeks | −1.74 (−5.89 to +2.40), 13-item | −1.30 (−2.60 to 0.00) | +2.52 (−3.70 to +8.74), ADCS-ADL | Sparse visit data after early termination |
| CLARITY AD | 79 weeks | −1.44 (−2.27 to −0.61), 14-item | −0.45 (−0.67 to −0.23) | +2.00 (+1.20 to +2.80), ADCS-ADL-MCI | Prespecified test passed |
| TRAILBLAZER-ALZ 2 | 76 weeks | −1.33 (−2.09 to −0.57), 13-item | −0.70 (−0.95 to −0.45) | +1.70 (+0.84 to +2.57), ADCS-iADL | Prespecified test passed |
| EXPEDITION 1 + 2 | 80 weeks | −2.13 (−3.40 to −0.86), 14-item | −0.16 (−0.49 to +0.17) | +1.42 (−0.04 to +2.88), ADCS-ADL | Secondary pooled analysis |
| EXPEDITION 3 | 80 weeks | −0.80 (−1.73 to +0.14), 14-item | −0.34 (−0.57 to −0.11) | +1.35 (+0.33 to +2.37), ADCS-ADL | Primary test closed the sequence |

We used the published adjusted change contrasts and intervals where available. Siemers et al. tabulated adjusted arm changes and two-sided contrast p-values for pooled EXPEDITION. The intervals above use their difference and a normal approximation based on the printed p-values. ENVISION contributes descriptive arm means and Welch intervals from the registry’s week-78 data. Only five aducanumab and three placebo participants had daily-function scores at that visit. CREAD2 had 12 and 15, respectively. TRAILBLAZER-ALZ 2 uses the gated results in the combined tau population. The prespecified CDR-SB estimator was MMRM, and the cognition and daily-function estimators were natural cubic splines. [EMERGE and ENGAGE](https://doi.org/10.14283/jpad.2022.30) · [ENVISION registry](https://clinicaltrials.gov/study/NCT05310071?tab=results) · [CREAD2 registry](https://www.clinicaltrialsregister.eu/ctr-search/trial/2016-003288-20/results) · [CLARITY AD](https://doi.org/10.1056/NEJMoa2212948) · [TRAILBLAZER-ALZ 2](https://pmc.ncbi.nlm.nih.gov/articles/PMC10352931/) · [Pooled EXPEDITION](https://doi.org/10.1016/j.jalz.2015.06.1893) · [EXPEDITION 3](https://doi.org/10.1056/NEJMoa1705971)

## Dependence on the included trials and functional measure

| Analysis units | Function point estimate favors treatment | All three point estimates favor treatment | All three intervals favor treatment |
| --- | ---: | ---: | ---: |
| All eight | 8/8 | 6/8 | 3/8 |
| Exclude the sparse ENVISION and CREAD2 visits | 6/6 | 5/6 | 3/6 |
| Also exclude the pooled EXPEDITION subgroup | 5/5 | 4/5 | 3/5 |
| CLARITY AD and TRAILBLAZER-ALZ 2 | 2/2 | 2/2 | 2/2 |

The functional direction persists across these checks. ENGAGE and ENVISION account for the two cases where daily function favors treatment and CDR-SB favors placebo at the point-estimate level. Both CDR-SB intervals span zero. The counts describe marginal effects from overlapping groups of participants, and CDR-SB itself incorporates aspects of function.

For the [parallel estimates](results/matched_instrument_pools.csv), we pooled CDR-SB and daily function separately within each functional instrument’s exact set of trials after excluding the two sparse visits. The ADCS-ADL-MCI set gave **+1.48 points** on function (95% CI −0.26 to +3.21) and **−0.28 points** on CDR-SB (−0.92 to +0.37). There were three trials in that set. The two solanezumab units use total ADCS-ADL, and the single donanemab unit uses ADCS-iADL. Multi-trial models use REML with modified Hartung–Knapp intervals.

Where sources included both total and instrumental ADL, the instrumental subscale also favored treatment in CREAD2 and the two solanezumab units. In pooled EXPEDITION, the instrumental estimate was +1.21 points with an approximate interval of +0.03 to +2.39, compared with +1.42 points (−0.04 to +2.88) for the full scale. The threshold crossing depends on which measure is used in this secondary pooled analysis. [Instrumental ADL sensitivity](results/instrumental_adl_sensitivity.csv)

## ENGAGE source discrepancy

The Cochrane direct mean-difference export (analysis 3.8) lists a standard error of **5.74** for ENGAGE. Its trial report gives the same +0.70-point estimate with a 95% CI of −0.20 to +1.60, which implies an approximate standard error of **0.46**. Replaying the four-study repository model with that one input replaced moves the pooled estimate from **+1.90** (1.40 to 2.39) to **+1.51** (0.33 to 2.68) and raises ENGAGE’s model weight from **0.31% to 32.95%**. The replay holds the other inputs fixed and uses the current release’s REML and Hartung–Knapp interval method. The matched analysis uses the published interval directly. [Trial report, Table 2](https://discovery.ucl.ac.uk/id/eprint/10146033/1/BuddHaeberlein2022_Article_TwoRandomizedPhase3StudiesOfAd.pdf#page=8) · [Source discrepancy replay](results/engage_se_sensitivity.csv)

## Reproduce

Run from the repository root with R 4.4.2, metafor 4.8-0, and ggplot2 4.0.0 from the [main analysis environment](../../renv.lock).

```sh
cd analysis/reproducibility/expansions/daily_function
Rscript run.R
```

An optional output directory supports an independent rerun. The script checks trial membership and visit dates against the CDR-SB timing audit and reads the original Cochrane export for the ENGAGE replay. It runs offline.

- [Trial-level provenance](data/trials.csv) and [source contrasts](data/contrasts.csv)
- [Matched effect table](results/matched_effects.csv) and [direction summaries](results/direction_summary.csv)
- [Forest plot of the daily-function effects](results/daily_function.png)
