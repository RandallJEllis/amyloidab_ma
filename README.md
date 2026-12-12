# Living Amyloid Evidence

## Release 0.7.0

[Corrections and scientific impact](CORRECTIONS.md) · [Trial mapping audit](public/downloads/pet-reconciliation.csv) · [Calibration sensitivity](public/downloads/pet-calibration-sensitivity.csv) · [Exploratory analyses](analysis/reproducibility/expansions/README.md)

To verify from a clean copy, install R 4.4.2, Node 22 and unzip. Restore the locked dependencies once, then run the check from the repository root. The check validates the site, tests, checksums and downloadable archive, then rebuilds from the extracted ZIP in a fresh temporary directory. It prints the directory for inspection. If the locked packages are already installed, only the second command is needed.

```sh
(cd analysis/reproducibility && Rscript environment/restore.R)
sh scripts/reproduce.sh
```

The authoritative analysis source now lives in `analysis/reproducibility/`.
Read its [scientific audit](analysis/reproducibility/AUDIT.md) for corrections,
unresolved extraction questions and interpretation limits. Reproduce it with
`cd analysis/reproducibility && Rscript environment/restore.R && sh run_all.sh`.
Build the public site and single ZIP from those outputs with
`node scripts/release.mjs`. Accepting new numerical snapshots explicitly requires
`node scripts/release.mjs --accept-snapshots` after review of the difference ledger.

The current generated [Methods and Results](public/downloads/methods-results.md)
supersedes the earlier manually populated manuscript. The PDF reports and
workbooks remain historical v0.1.1 artifacts. The prior release is preserved at
commit cf474bf. The website exposes input effects, weights, exclusions and PET
pairing uncertainty, independent inclusion controls and versioned explorer URLs.
CI restores the pinned R environment and rebuilds all current tables and registry.

This repository contains the public, static release of an interactive living
meta-analysis of anti-amyloid antibody trials in Alzheimer's disease.

The site explores how endpoint definitions, biomarker confirmation, plaque
clearance, drug inclusion, target class, and trial status change estimated
benefits and harms. It does not require a database or application server.

## Exploratory scientific analyses

The [companion analysis](analysis/expansions/README.md) compares PET measures as predictors of CDR-SB outcomes for held-out antibodies and estimates clinical progression and symptomatic ARIA-E per 1,000 trial participants.

## Start here

- Visit the deployed evidence explorer: [Living Amyloid Evidence](https://amyloidab-ma.pages.dev/)
- Download the single [unified reproducibility package](public/downloads/reproducibility-package.zip).
- Read its comprehensive guide in the archive or as [REPRODUCIBILITY_PACKAGE.md](REPRODUCIBILITY_PACKAGE.md).
- Read the documented corrections and preventive audit checks in [CORRECTIONS.md](CORRECTIONS.md).
- Browse the [evidence-update workflow](UPDATE_GUIDE.md) before changing the evidence registry or publishing a new release.

The unified archive contains the complete supplied Cochrane CD016297 data
package, separate `results/primary/` and `results/extended/` snapshots, numbered
source scripts, environment records, file- and website-field provenance,
checksums, and automated verification. It therefore traces a runnable path from
the raw Cochrane inputs to the exact evidence registry displayed by the site.

## How the published artifacts are generated

```text
Complete Cochrane CD016297 data package
        │
        ▼
01_primary_reanalysis.R
  cleaning → Centiloid mapping → class, biomarker, active-agent, response, and clearance-threshold conditions
  → scenario meta-analyses → raw mean differences
  → continuous-clearance meta-regression → reproduction checks
        │
        ▼
02_extended_reanalysis.R
  agent, termination, target-class, safety, clinical-threshold,
  moderator, influence, benefit-harm, percent-slowing, and QC analyses
        │
        ▼
08/11/12 audits and 13_companions.sh → PET, function, dose and adversarial results
        │
        ▼
03_build_evidence_registry.mjs
  exact website evidence.json
        │
        ▼
04/05 verification scripts
  compare every generated CSV and the complete registry with published snapshots
```

Reports, workbooks, downloadable CSVs, and the website are presentation layers
over the generated result tables; they do not silently recalculate estimates
in the browser. Run `sh run_all.sh` in the extracted package to recreate the
results in `generated/` and verify them against the published snapshots.

## Repository structure

```text
public/                  Static assets deployed by Cloudflare Workers
  downloads/             Reports, workbooks, CSVs, and the unified package
  evidence.json          Machine-readable evidence registry
  evidence-inline.js     Offline-compatible copy of the registry
scripts/                 Registry build and no-dependency publication checks
  release.mjs Regenerates evidence data and downloadable artifacts
  verify.mjs             Validates the deployable static release
REPRODUCIBILITY_PACKAGE.md
                         Full documentation shipped inside the archive
wrangler.jsonc           Cloudflare Worker static-assets configuration
.github/workflows/       Automatic validation for pushes and pull requests
UPDATE_GUIDE.md          Evidence-update workflow
CLOUDFLARE_SETUP.md      One-time deployment instructions
PUBLICATION_CHECKLIST.md Checks required before public release
```

## Validate locally

Any recent Node.js installation can run the release check:

```bash
node scripts/verify.mjs
```

The evidence registry is embedded, so `public/index.html` can be opened
directly from disk and the interactive controls still work without a local
server.

## Scientific status

Evidence release: **0.7.0**

The biomarker-confirmed ≥10 CL condition includes antibodies regardless of approval. Approval selection in the separate comparison condition is an investigator choice, not a Snyder et al. criterion.

Release date: **2026-12-12**
Literature search through: **2025-08-07**

This is a research-synthesis resource, not individualized medical advice.
Subgroup and meta-regression results are aggregate-data analyses and should not
be interpreted as causal individual-level treatment-effect modifiers.
