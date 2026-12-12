import { createHash } from "node:crypto";
import { readdir, readFile, writeFile } from "node:fs/promises";
import { dirname, relative, resolve } from "node:path";
import { fileURLToPath } from "node:url";

const root = resolve(dirname(fileURLToPath(import.meta.url)), "..");

async function walk(directory) {
  const entries = await readdir(directory, { withFileTypes: true });
  const paths = [];
  for (const entry of entries) {
    if (entry.name.startsWith(".") || ["work", "generated", "library", "staging", "renv-cache"].includes(entry.name)) continue;
    const path = resolve(directory, entry.name);
    if (entry.isDirectory()) paths.push(...await walk(path));
    else paths.push(path);
  }
  return paths;
}

const describe = path => {
  if (path.startsWith("expansions/")) {
    if (path.includes("/results/")) return ["exploratory result", path.split("/results/")[0]+"/run.R", "Companion snapshot"];
    if (path.includes("/data/")) return ["curated input", "Trial and regulatory reports", "See source locators in companion data and README"];
    if (path.endsWith("run.R")) return ["analysis code", "authored source", "Companion analysis"];
  }
  if (/^results\/audit\/tables\/pet_(reconciliation|calibration_sensitivity)/.test(path)) return ["PET audit", "code/01_primary_reanalysis.R", "Trial mapping and calibration sensitivity"];
  if (path.startsWith("results/audit/tables/continuous_clearance_")) return ["published continuous-clearance result", "code/11_continuous_clearance.R", "Precomputed regressions, confidence bands, trial inputs and omission sensitivities"];
  if (path.startsWith("results/audit/tables/cdr_sb_")) return ["published CDR-SB sensitivity result", "code/12_cdr_sb_sensitivities.R", "Trial visit and two-trial interval sensitivities and their inputs"];
  if (path.startsWith("results/audit/")) return ["published audit result", "code/08_traceability.R", "PET pairings, calculation inputs and exploratory sensitivities"];
  if (path.startsWith("manuscript/")) return ["generated manuscript", "code/09_manuscript.mjs", "Methods, Results and numerical supplement generated from release outputs"];
  if (path === "renv.lock") return ["environment lock", "renv snapshot", "Pinned R and dependency versions"];
  if (path.startsWith("data/raw/cochrane/")) return ["raw input", "Cochrane CD016297 data package", "Unmodified source file supplied with the review data package"];
  if (path.startsWith("data/curated/")) return ["trial-report adjudications", "Published primary trial reports", "Verified outcome visits, estimands and adjusted clinical contrasts"];
  if (path.startsWith("results/primary/")) return ["published primary result", "code/01_primary_reanalysis.R", "Versioned primary analysis snapshot"];
  if (path.startsWith("results/extended/")) return ["published extended result", "code/02_extended_reanalysis.R", "Versioned extended analysis snapshot"];
  if (path.startsWith("results/reports/")) return ["presentation artifact", "original project report/workbook builders", "Human-readable report or workbook; not an analysis input"];
  if (path === "site/evidence.json") return ["website registry", "code/03_build_evidence_registry.mjs", "Exact machine-readable evidence registry used by the website"];
  if (path.startsWith("code/")) return ["analysis code", "authored source", "Executable pipeline or verification source"];
  if (path.startsWith("environment/")) return ["environment metadata", "published analysis environment", "Dependency installation or version record"];
  if (path.startsWith("manifest/")) return ["provenance metadata", "package assembly", "File-level or field-level provenance record"];
  return ["documentation", "package authors", "Package documentation or citation metadata"];
};

const csv = value => `"${String(value).replaceAll('"', '""')}"`;
const checksumPath = "manifest/SHA256SUMS.txt";
const provenancePath = "manifest/file-provenance.csv";
const files = (await walk(root)).map(path => ({ absolute: path, path: relative(root, path) }))
  .filter(file => file.path !== checksumPath && file.path !== provenancePath)
  .sort((a, b) => a.path.localeCompare(b.path));
// The R integrity audit is intentionally regenerated during reproduction;
// its CSV formatting can vary across supported R/readr platforms. Keep it in
// the package and provenance inventory, but do not make the checksum ledger
// depend on platform-specific serialization.
const checksummedFiles = files.filter(file => file.path !== "manifest/integrity-audit.csv");
const checksums = [];
const rows = ["path,category,generated_by,description"];
for (const file of checksummedFiles) {
  const bytes = await readFile(file.absolute);
  checksums.push(`${createHash("sha256").update(bytes).digest("hex")}  ${file.path}`);
}
for (const file of files) {
  rows.push([file.path, ...describe(file.path)].map(csv).join(","));
}
await writeFile(resolve(root, checksumPath), `${checksums.join("\n")}\n`);
await writeFile(resolve(root, provenancePath), `${rows.join("\n")}\n`);
console.log(`Indexed ${files.length} distributed files.`);
