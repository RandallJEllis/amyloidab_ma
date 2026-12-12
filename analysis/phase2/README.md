# Phase 2 evidence update · first search pass, 12 December 2026

The reference is [v0.7.0](https://github.com/RandallJEllis/amyloidab_ma/tree/v0.7.0) at cf69f0e. Keep its 17 units, publication cutoff and results unchanged. This directory is a candidate database. No new estimate has entered the public analysis.

## Search and eligibility

[search.py](search.py) records the terms, filters and paging. The [Europe PMC snapshot](data/literature.csv) includes 246 records with first publication or indexing from 8 August 2025 through 12 December 2026. The [ClinicalTrials.gov snapshot](data/registry.csv) includes 83 randomized interventional records across all dates to catch older dose trials and late postings. These counts include overlapping reports, protocols and out-of-scope interventions. Registry completion dates may be projections. A missing results posting date says nothing about published evidence.

[Initial decisions](data/decisions.csv) cover the six ongoing and two awaiting records in the Cochrane export, plus selected expansion leads. [CLARITY AD](https://clinicaltrials.gov/study/NCT03887455) includes EudraCT 2018-004739-58. The Joseph-Mathurin report belongs to DIAN-TU-001. [JapicCTI-163210](https://jrct.mhlw.go.jp/latest-detail/jRCT2080223155) is a phase 1 study. Keep these links when reconciling the [screening queue](screening.csv). Each literature row still needs eligibility review and linkage to a trial, cohort, regimen and randomized period.

For the expanded efficacy set, seek randomized placebo comparisons in early symptomatic disease with a clinical outcome. Retain null and terminated studies. Missing PET limits biomarker analyses only. Separate active comparisons, prevention, inherited disease, extensions and mechanistic substudies. Match visits and regimens before modeling. Include a trial only once per independent comparison or model its covariance. Group all doses, trials and publications of a drug together when evaluating held-out prediction.

## First extractions

[Registry cells](data/outcomes.csv) contain selected endpoints matched by title in four studies. The outcome number is the one-based position in the dated registry record. Group IDs are local to outcomes. Group denominators are outcome-level and can differ from observed visit counts. Five unposted outcomes remain explicitly flagged. This table retains extension rows for audit.

[Paired estimates](paired.csv) use placebo minus active changes at a common visit. Positive means greater plaque removal or less CDR-SB worsening. They are differences of displayed arm estimates, without reconstructed confidence intervals. The PET and clinical populations may differ.

- [TRAILBLAZER-ALZ](https://clinicaltrials.gov/study/NCT03367403?tab=results) outcomes 6 and 3 give 85.06 CL and 0.36 CDR-SB points at week 76. The PET difference agrees with [Mintun et al.](https://pubmed.ncbi.nlm.nih.gov/33720637/). This trial is distinct from TRAILBLAZER-ALZ 2.
- [Study 201](https://clinicaltrials.gov/study/NCT01767311?tab=results) outcomes 3 and 5 yield five dose contrasts at each of two visits in the randomized core. The same placebo is reused. Restrict the 10 mg/kg biweekly interpretation for the APOE eligibility change described in the [dose companion](../reproducibility/expansions/dose_response/README.md).
- [TRAILBLAZER-ALZ 4](https://pubmed.ncbi.nlm.nih.gov/40390253/) is an open-label active comparison. [TRAILBLAZER-ALZ 6](https://pubmed.ncbi.nlm.nih.gov/40172303/) randomizes dosing strategies. The registry's 24-week ARIA-E percentages round to 23.7% standard and 13.7% modified titration. Review these separately from placebo efficacy.

## Reproduce

From this directory run `python3 build.py --check` offline to verify input hashes, record linkage and derived outputs. Run `python3 build.py` to regenerate after reviewing changes. Use Python 3 and curl for a new search with new file names. Live sources can change.

```sh
python3 search.py registry registry-refresh.csv
python3 search.py literature literature-refresh.csv
python3 outcomes.py outcomes-refresh.csv NCT05738486 NCT03367403 NCT01767311 NCT05108922
```

## Remaining work

Broaden drug aliases including SHR-1707, search additional bibliographic and trial databases, trace references and check the earlier excluded studies. Link reports and extensions to their parent trials before eligibility decisions. Obtain independent extraction, trial-reported adjusted intervals, randomized denominators and bias assessments before pooling. This targeted pass does not establish systematic search completeness.
