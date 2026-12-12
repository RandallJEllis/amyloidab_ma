# Evidence 0.7.0 · 12 December 2026

This reanalysis retains the 17 review units and the 7 August 2025 literature cutoff. The unmodified Cochrane replay and the corrected exploratory models are separate. The original trial export, checksums and eligibility decisions are available in the package.

## Corrections and effect on estimates

- **ENGAGE daily function.** Analysis 3.8 exports SE 5.74 for a 0.70-point ADCS-ADL-MCI contrast. [Budd Haeberlein et al., Table 2](https://doi.org/10.14283/jpad.2022.30) reports −0.20 to 1.60. We derived an approximate SE of 0.459 from the rounded interval. In the corrected four-study model the estimate changes from 1.90 (1.40 to 2.39) to 1.51 (0.33 to 2.68). Among biomarker-confirmed trials clearing ≥10 CL, the three-study interval now crosses zero, 1.48 (−0.23 to 3.19). The trial's standardized analysis 3.5 stays unchanged. The matched function companion separately uses modified Hartung–Knapp inference and trial-report precision throughout.
- **Aducanumab.** The [label, Tables 6 and 8](https://www.accessdata.fda.gov/drugsatfda_docs/label/2023/761178s007lbl.pdf) and [sponsor presentation, page 21](https://www.ema.europa.eu/en/documents/other/final-briefing-book-submitted-qualification-opinion-centiloid-measure-amyloid-pet-quantify-brain-amyloid-deposition_en.pdf#page=21) support placebo-adjusted high-dose reductions of 64.2 and 53.5 CL in EMERGE and ENGAGE. These replace 48.74 and 42.24 from [Imbimbo et al., Table 1](https://academic.oup.com/view-large/485087886). The published trial estimates take precedence over secondary conversions.
- **Lecanemab and donanemab.** CLARITY AD uses 59.118 CL at week 79 throughout, from [Table 4-49](https://www.g-ba.de/downloads/92-975-9109/2025_08_26_Modul4A_Lecanemab.pdf#page=172). TRAILBLAZER-ALZ 2 uses the combined population at week 76, 86.4 CL from [FDA Table 12](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2024/761248Orig1s000MedR.pdf#page=58). The biomarker table retains the registry's 86.37 at its reported precision. Subtracting rounded published arm means previously gave 86.33.
- **Bapineuzumab.** [Table 1](https://academic.oup.com/view-large/485087886) lists 493/307 and 432/658 placebo/active participants for +6.52 and −9.60 CL. These match the modified intention-to-treat groups in [Salloway et al.](https://doi.org/10.1056/NEJMoa1304839). [Vandenberghe et al.](https://doi.org/10.1186/s13195-016-0189-7) distinguish 301/302 from 3000/3001. We removed both assignments to 3000/3001. We also withheld them from 301/302 because the Cochrane efficacy rows use mild subgroups and the underlying PET comparison is broader. Study 301 also has multiple active regimens. All four clinical records remain eligible outside PET filters. Four low-threshold DAD pools now have no eligible trial, reducing the number of populated specifications from 355 to 351.
- **Clinical interpretation.** The five-study 18-month CDR-SB slope per 10 CL moves from −0.031 (−0.149 to 0.086) to +0.0003 (−0.171 to 0.172) standardized units. Restricting to four direct PET contrasts gives −0.067 (−0.218 to 0.084). All intervals span zero. The unrestricted CDR-SB treatment estimates are unchanged. The slope describes an association between trials.

## Scope of verification

The calibration table separates previous assignments, updated calibration alone, current mappings and direct contrasts only. The first two scenarios deliberately replay the earlier bapineuzumab error for comparison. CREAD and CREAD 2 retain secondary conversions with incomplete population verification. SCarlet RoAD retains a secondary magnitude and verified week-100 visit. These three are excluded from the direct-only sensitivity. Its MMSE model falls below the four-trial minimum. Marguerite RoAD extension PET remains excluded.

Independent duplicate extraction of figures and verification of remaining arm-based estimands are outstanding. The source papers do not supply every visit covariance, patient-level link or early functional estimate. Rerunning the analysis verifies calculations from curated values. It cannot verify a reader's interpretation of a plotted marker. Historical PDF and spreadsheet presentations are outside this statistical rebuild.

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
