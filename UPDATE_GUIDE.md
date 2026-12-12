# Updating the living meta-analysis

## Evidence update

1. Preserve the prior evidence in Git. Set the baseline commit, date, version and rationale in `analysis/reproducibility/config/release.json`. Update the visible version, citation, documentation and tests.
2. Review changed extractions and record decisions in CORRECTIONS.md. Preserve the supplied Cochrane files.
3. From the package directory run `Rscript environment/restore.R` once and `sh run_all.sh`. For an intentional change the snapshot comparison may stop. Resolve execution errors and review generated tables, membership and registry differences before acceptance.
4. From the repository root run `node scripts/release.mjs --accept-snapshots` only for reviewed changes. Use `node scripts/release.mjs` for normal packaging. Both need the configured Git baseline available locally.
5. Review the numerical ledger and run `sh scripts/reproduce.sh`. Review the publication checklist before external distribution.

## Release discipline

- Preserve a tagged GitHub release for every substantive evidence update.
- Record added, removed, or corrected studies and every changed adjudication.
- Distinguish corrections from new-evidence updates.
- Reassess risk of bias, certainty, and interpretation when new trials enter.
- Keep canonical analyses locked; label new sensitivity analyses prospectively.
- Archive publication-grade releases with a permanent DOI when possible.

## Changelog

### 0.1.0 — 2026-08-15

- Initial interactive release based on the Cochrane evidence package.
- Added response-conforming plaque-clearance restrictions.
- Added continuous Centiloid meta-regression.
- Added agent, target-class, termination, MID, and absolute-safety sensitivities.

