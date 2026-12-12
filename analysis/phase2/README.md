# Phase 2 expanded evidence database · 12 December 2026

[SQLite database](evidence.sqlite) · [Study families](families.csv) · [Screening ledger](screening.csv) · [Counts](flow.csv) · [Paired effects](effect_pairs.csv) · [Design considerations](inputs/design_notes.csv)

This is a single-reviewer expansion of the [frozen v0.7.0 analysis](https://github.com/RandallJEllis/amyloidab_ma/tree/v0.7.0). The cutoff for that analysis remains 7 August 2025. The new searches and extracted results are stored separately. No new treatment effect has entered the public analysis.

## Findings and scope

The 17 original analysis units correspond to 18 registrations because EXPEDITION 1 and 2 share a pooled mild-dementia estimate. The six trials with directly reported terminal Centiloid and CDR-SB contrasts in the original prediction pilot now have two additional placebo-controlled phase 2 comparisons. The resulting 17 rows represent **eight trials of four antibodies**. Study 201 contributes ten rows across two visits. The two new trials involve antibodies already in the pilot. They improve within-antibody comparisons but provide no independent fifth antibody for validation.

| Study | Contribution | Important limitation |
|---|---|---|
| [TRAILBLAZER-ALZ](https://clinicaltrials.gov/study/NCT03367403?tab=results) | 85.06 CL greater removal at week 76. CDR-SB benefit 0.36 points (95% CI −0.12 to 0.83). Primary iADRS difference +3.20 (0.12 to 6.27). | [257 randomized to monotherapy or placebo](https://doi.org/10.1056/NEJMoa2100708) plus 15 in a separate combination arm. CDR-SB was secondary. |
| [Lecanemab Study 201](https://clinicaltrials.gov/study/NCT01767311?tab=results) | Five doses at 12 and 18 months. The 10 mg/kg biweekly regimen at 18 months shows 73.499 CL extra removal and 0.397 points less CDR-SB worsening. | Repeated visits and common placebo. [FDA review](https://www.accessdata.fda.gov/drugsatfda_docs/nda/2023/761269Orig1s000StatR.pdf#page=7) describes adaptive allocation and the APOE eligibility imbalance. |
| [TRAILBLAZER-ALZ 4](https://pubmed.ncbi.nlm.nih.gov/40390253/) | Donanemab removed 45.69 CL more than aducanumab at six months and 12.04 more at 18 months. | Active comparator and open-label design. PET differences alone cannot establish clinical superiority. |
| [TRAILBLAZER-ALZ 6](https://doi.org/10.1016/j.tjpad.2025.100266) | Modified versus standard titration at week 76 yielded ARIA-E rates of 15.6% versus 24.2% and PET changes of −70.9 versus −72.1 CL. | The [registration](https://clinicaltrials.gov/study/NCT05738486) includes addenda. The four-arm comparison enrolled 843, of whom 842 received treatment. Similar plaque changes do not establish clinical equivalence. |
| [ALTITUDE-AD](https://acumenpharm.gcs-web.com/news-releases/news-release-details/acumen-pharmaceuticals-announces-topline-results-phase-2) | Sponsor reported both sabirnetug doses missed the primary iADRS endpoint. | Qualitative evidence only. A nonsignificant result supplies neither a zero effect nor an interval. |
| [EXPEDITION PRO](https://clinicaltrials.gov/study/NCT02760602?tab=results) | Terminated prodromal trial with zero participants analyzed on the primary endpoint. | Retained in the ledger, excluded from estimation. |

## Search and screening

The [initial query](search.py) and [broadened queries](broaden.py) preserve search strings and filters. The dated snapshots are the reproducible inputs. Live databases can change retrospectively.

| Search stream | Records | Scope |
|---|---:|---|
| ClinicalTrials.gov | 111 | All dates. Interventional randomized studies with named agents, development codes or antibody terms. Includes all 83 pilot records. |
| Europe PMC update | 246 | First publication or indexing from 8 August 2025 through 12 December 2026. Includes all pilot literature records. |
| Europe PMC expanded | 239 | All years through 12 December 2026. Drug aliases and class terms with trial design terms. |
| PubMed | 155 | All years through 12 December 2026. Trial publication types. 25 additional PMIDs retrieved through Europe PMC. |

The 640 literature hits collapse to 464 unique source and record identifiers. All PubMed IDs resolve to MED records. Nonempty DOI keys were checked for collisions. Abstracts were available for 450 records. The [record decisions](inputs/report_review.csv) use titles, metadata, targeted abstract review and selected primary reports. Broad background records without a new randomized estimate are grouped together. Multiple publications, corrections, preprints and extensions may describe the same study. Registry and literature counts are separate. No estimate treats the number of reports as the number of trials.

The [historical ledger](historical.csv) retains the reasons for all 114 Cochrane exclusions and links matching DOIs. A related study may contribute to a different question without changing the original exclusion. The [carryover review](data/decisions.csv) resolves the original six ongoing and two awaiting entries. The European CLARITY AD registration is a duplicate, and the Joseph-Mathurin report belongs to DIAN-TU-001. The [Japanese crenezumab record](https://jrct.mhlw.go.jp/latest-detail/jRCT2080223155) is phase 1.

### Eligibility and decisions

The expansion seeks concurrent randomized placebo comparisons of passive anti-amyloid antibodies with clinical outcomes in early symptomatic Alzheimer disease. Keep the trial when PET is missing. For the paired table require matching regimens and clinical and PET visits with interpretable Centiloid changes. Separate active comparators, inherited disease, prevention, combination therapy, mixed severity, early safety studies and open-label periods. Preserve negative and terminated trials. The phase 1 PRIME comparison remains in the frozen dose companion on its native SUVR scale.

The registry decisions distinguish frozen studies, new placebo comparisons, separate active comparisons, early-phase and mechanistic studies, and designs outside the primary question. Follow-up flags indicate the need to recheck for data. Secondary reports and extensions supply context only. A trial link identifies a related study, not necessarily every study cited. Automated NCT mentions in the literature metadata are distinct from curated links. An empty link indicates no curated match. Registration status can reflect follow-up after a randomized core ends.

This screen is complete for the retrieved records at the **initial eligibility level**. The workflow did not include independent duplicate screening, full-text adjudication of every potential subgroup, a formal RoB 2 assessment, exhaustive citation chasing or searches of Embase and CENTRAL. This is an exploratory evidence update. The counts do not establish complete coverage of all eligible trials. Reassess [ABBV-916](https://pubmed.ncbi.nlm.nih.gov/42565245/), SHR-1707, remternetug and trontinemab for new comparable clinical results before external validation.

## Using the tables

- [Reported contrasts](contrasts.csv) use active minus comparator in native units. The registry analyses supply 95% intervals, nominal p-values, outcome-specific participant counts and methods. For example, the reported ADCS-iADL effect is 1.21, although subtracting rounded TRAILBLAZER arm means yields 1.22. Prefer the reported contrast.
- [Paired effects](effect_pairs.csv) orient both columns as placebo minus active. Positive values mean greater removal or less worsening. Missing intervals stay blank. [Study 201 sensitivity](study201_uncertainty.csv) uses the square root of the sum of arm SEs squared minus twice their product times the assumed correlation. Normal intervals at −1, 0, 0.5 and 1 are scenarios, not published intervals. Use at most one regimen and visit per independent trial in a simple regression. Keep all trials of a given antibody together in prediction folds.
- [Dosing outcomes](regimens.csv) show alternative minus standard treatment. Subtracting percentages gives percentage points. Week 24 comes from the registry and [week 76](inputs/regimen76.csv) from the article. The dosing study has no placebo efficacy comparison here.
- [Allocation](inputs/allocation.csv) separates starting and treated counts. The registry snapshot includes 636 outcome definitions across 36 studies with results. The [title filter](normalize.py) selected 272 endpoints for detailed extraction with 2,017 measurement rows and 210 analysis rows. These are source records, including extensions and unavailable values. Never coerce NA to zero. Join by registration and outcome number within this snapshot. Arm IDs are local to outcomes. Preserve block and category, especially for repeated visits. Outcome totals can exceed visit-specific counts. A PET subset need not match the clinical population.
- The SQLite file includes the above tables, report metadata, original eligibility decisions, trial sources and four frozen tables including 151 clinical and safety inputs. Views include linked_reports, paired_trials and registry_arms. Raw registry fields remain text to preserve qualifiers. The curated effect fields are numeric. The table named "update" requires SQL quoting. [Pilot rows](paired.csv) serve as an independent arithmetic check and should never be appended to the current table.

```sql
SELECT study, regimen, visit, extra_removal_cl, less_cdr_sb_worsening,
       cdr_lower, cdr_upper
FROM paired_trials ORDER BY drug, study, visit, regimen;
```

## Reproduce offline

From this directory with Python 3.10+ and SQLite support, run the following commands. No third-party Python dependencies are needed.

```sh
python3 build.py --check
python3 -m unittest test_phase2
```

Run `python3 build.py` to regenerate the derived CSVs, checksums and database after reviewing inputs. Verification compares CSV bytes and SQLite rows, including multiplicity. For a live update run `broaden.py NEW_DIRECTORY TEMPORARY_ABSTRACT_CACHE` separately with each of the final arguments ct, pub, wide, update and extra in that order. Review the revised search hits before replacing snapshots or updating assertions. From the directory with the updated inputs, run `collect_results.py NEW_BATCH_DIRECTORY`, then `normalize.py NEW_BATCH_DIRECTORY NEW_OUTPUT_DIRECTORY` and `flow_extract.py NEW_ALLOCATION_CSV`. Use new paths to avoid reusing an old batch. Registry retrieval uses curl. Preserve the independent report and registry review files, append new decisions and document changes before refreshing the checksums.
