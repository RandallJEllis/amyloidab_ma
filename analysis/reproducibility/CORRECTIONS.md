# Corrections in evidence release 0.5.1

Release date: 1 December 2026

- SCarlet RoAD's week-104 ADAS-Cog13, CDR-SB, and MMSE contrasts now contribute at 24 months. The randomized-phase PET measurement was at week 100. Original export membership is preserved in the Cochrane reproduction checks. [Ostrowitzki et al., Table 2 and Figure 3](https://doi.org/10.1186/s13195-017-0318-y)
- The point-scale models now use the trial-reported adjusted change-from-baseline contrasts for these three SCarlet RoAD endpoints and for EXPEDITION 3's ADAS-Cog14, CDR-SB, MMSE, and ADCS-ADL. EXPEDITION 3's original arm summaries are final scores. Percent slowing uses the verified adjusted contrast and placebo change and is missing where those inputs have not been verified. EXPEDITION 3's exported final-score SMDs are identified in the calculation inputs. [Honig et al., Table 2](https://doi.org/10.1056/NEJMoa1705971)
- Bapineuzumab studies 3000 and 3001 stopped after companion studies 301 and 302 lacked efficacy. The 2.0 mg/kg arm in study 3000 stopped separately for symptomatic ARIA-E. Both studies still qualify as early terminations, and the futility sensitivity still applies the recorded prespecified futility decisions. [Vandenberghe et al., Methods](https://doi.org/10.1186/s13195-016-0189-7)

The difference ledger at `manifest/release-differences.csv` in the reproducibility package compares the corrected analysis with v0.5.0. The literature search cutoff is 7 August 2025.

# Additions in evidence release 0.5.0

Added the continuous-clearance explorer, precomputed confidence bands, an approximate timing-screen sensitivity and complete trial/drug omission results. The three existing all-PET SMD models are reproduced numerically. Source PET values and clinical estimates are unchanged. Missing PET remains excluded rather than imputed as zero. Insufficient-data models are explicitly shown as not estimable. The matching uncertainties documented below remain unresolved; this update does not claim primary-source adjudication.

# Corrections in evidence release 0.4.0

Release date: 23 September 2026

Added “Biomarker-confirmed, ≥10 CL reduction” without an approval restriction alongside the retained approval-restricted sensitivity condition. Approval selection was introduced by this reanalysis, not requested by Snyder et al. The numerical 10 CL cutoff is also investigator-defined. There are now 11 conditions and 320 primary condition–outcome estimates. Existing estimates remain unchanged.

# Corrections in evidence release 0.3.0

Release date: 15 September 2026

This release adds investigator-defined Centiloid clearance sensitivities at ≥2, ≥4, ≥6, ≥8, and ≥12 CL alongside the existing ≥10-CL condition. These thresholds are not supplied by Snyder et al.; they are a ladder for showing how trial inclusion and pooled estimates change as the operational plaque-reduction rule varies. The ≥10-CL response condition and the Marguerite RoAD quarantine are unchanged.

# Corrections in evidence release 0.2.0

Release date: 11 September 2026

Marguerite RoAD's previously mapped −59.65 CL measurement came from a high-dose extension context; a compatible randomized-phase placebo-adjusted contrast was not established. The measurement is now quarantined as unknown. Clinical observations remain in conditions that do not require PET. Seven clearance-selected specifications become empty and other affected 24-month estimates change; see `public/downloads/release-differences.csv` for the numerical ledger. The 18-month headline estimates are unchanged.

The interface now identifies the investigator-defined ≥10-CL/biomarker/approval intersection explicitly. Snyder et al. did not supply this numerical definition. Independent filters, fresh-output audits, source pairing ledgers, reproducible manuscript generation and pinned dependencies are added. Exact instrument-version and clinical-estimand verification remains open; see `analysis/reproducibility/AUDIT.md`.

## Corrections in evidence release 0.1.1

Release date: 16 August 2026

This release corrects two errors found during a source-to-display numerical audit.

## Biomarker-confirmation classification

CREAD, GRADUATE I, GRADUATE II, and Marguerite RoAD required amyloid pathology at enrollment but were omitted from the primary script's biomarker-confirmed list. The corrected classification contains 12 trials and is now derived and checked against the Cochrane study-characteristics file. This changes 23 biomarker-confirmed result rows: six previously reported estimates and 17 newly estimable specifications. It does not change the Cochrane class pool, the >=10-CL condition, the response-criteria condition, the lecanemab-plus-donanemab condition, or continuous-clearance models.

## Analysis-identifier preservation

The extended script imported analysis identifiers using automatic numeric type inference, converting `4.10` to `4.1`. This mixed the single Symptomatic ARIA-H row with the two-study Any ARIA analysis in two condition-level extended sensitivity tables. Analysis IDs are now imported as character strings and explicitly validated. Trial-specific agent and absolute-safety values were numerically correct, but the identifier attached to the Symptomatic ARIA-H row was also corrected from `4.1` to `4.10`.

## Preventive checks

The pipeline now stops if biomarker flags disagree with the Cochrane study-characteristics source or extended annotations, if `4.10` is not preserved, if an analysis identifier is malformed, if confidence intervals or variances are invalid, or if reconstructed Cochrane point estimates differ by 0.00005 or more.
