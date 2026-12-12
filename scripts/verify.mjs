import { readFile, readdir, stat } from "node:fs/promises";
import { extname, join, resolve } from "node:path";

const root = resolve(import.meta.dirname, "../public");
const required = [
  "index.html",
  "styles.css",
  "app.js",
  "evidence.json",
  "evidence-inline.js",
  "traceability.js",
  "clearance.js",
  "clearance.css",
  "downloads/continuous-clearance-models.csv",
  "downloads/continuous-clearance-sensitivity.csv",
  "downloads/continuous-clearance-inputs.csv",
  "downloads/cdr-sb-timing-sensitivity.csv",
  "downloads/cdr-sb-timing-inputs.csv",
  "downloads/cdr-sb-interval-sensitivity.csv",
  "downloads/cdr-sb-interval-inputs.csv",
  "downloads/calculation-inputs.csv",
  "downloads/pet-clinical-pairings.csv",
  "downloads/amyloid-clearance-mapping.csv",
  "downloads/pet-reconciliation.csv",
  "downloads/pet-calibration-sensitivity.csv",
  "downloads/independent-filter-sensitivities.csv",
  "downloads/release-differences.csv",
  "downloads/methods-results.md",
  "favicon.png",
  "og.png",
  "downloads/primary-reanalysis-report.pdf",
  "downloads/extended-reanalysis-report.pdf",
  "downloads/outcome-sensitivities.csv",
  "downloads/reproducibility-package.zip",
];

for (const relative of required) {
  const info = await stat(join(root, relative));
  if (!info.isFile() || info.size === 0) throw new Error(`Missing or empty: public/${relative}`);
}

const html = await readFile(join(root, "index.html"), "utf8");
const app = await readFile(join(root, "app.js"), "utf8");
const data = JSON.parse(await readFile(join(root, "evidence.json"), "utf8"));

if (!html.includes("Living Amyloid Evidence")) throw new Error("Site title is missing");
if (!html.includes("not individualized medical advice")) throw new Error("Medical disclaimer is missing");
if (!html.includes("downloads/reproducibility-package.zip")) throw new Error("Unified reproducibility-package link is missing");
if (!app.includes("renderExplorer")) throw new Error("Interactive explorer code is missing");
if (!app.includes("conditionTrialsAcrossAllEndpoints")) throw new Error("Condition-wide trial reference registry is missing");
if (!html.includes("Recorded placebo-adjusted PET changes") || !app.includes("clearanceThresholds")) throw new Error("Quantitative Centiloid mapping table is missing");
if (!app.includes("Key references for all trials included in this condition, across all endpoints")) throw new Error("Condition-wide reference scope is not explained");
if (!app.includes("clinicalThresholds")) throw new Error("Clinical-threshold registry is missing");
if (!app.includes('value: -4, label: "4pt"')) throw new Error("ADAS-Cog dementia threshold is missing");
if (!app.includes('value: -2, label: "2pt"')) throw new Error("CDR-SB dementia threshold is missing");
if (!app.includes('value: 2, label: "2pt"')) throw new Error("MMSE threshold is missing");
if (!app.includes("rawMeanDifferences") || !app.includes("rawAgentResults")) throw new Error("Raw-scale threshold plotting is missing");
if (!app.includes("What the red dashed lines mean")) throw new Error("Threshold interpretation guardrail is missing");
if (!app.includes("no SMD back-conversion or cross-scale standardization is used")) throw new Error("Threshold scale explanation is missing");
if (!app.includes('class="threshold-tooltip"') || !app.includes('tabindex="0"')) throw new Error("Accessible threshold tooltips are missing");
const release = JSON.parse(await readFile(resolve(root, '../analysis/reproducibility/config/release.json'), 'utf8'));
if (data.evidenceVersion !== release.version) throw new Error("Unexpected evidence version");
const requiredScenarios = [
  "Cochrane class pool",
  "Biomarker-confirmed",
  "Biomarker-confirmed, >=10 CL reduction",
  ...(release.clearanceThresholds || []).map(threshold => `Demonstrated clearance: >=${threshold} CL`),
  "Response primary: clearing approved-generation trials",
  "Currently active agents: lecanemab + donanemab",
];
for (const scenario of requiredScenarios) if (!data.outcomeSensitivities.some(row => row.scenario === scenario)) throw new Error(`Missing scenario: ${scenario}`);
if (data.outcomeSensitivities.length !== 351) throw new Error(`Unexpected outcome sensitivity count: ${data.outcomeSensitivities.length}`);
if (data.trialAnnotations.length < 17) throw new Error("Trial ledger is unexpectedly small");

async function walk(directory) {
  const entries = await readdir(directory, { withFileTypes: true });
  return (await Promise.all(entries.map(async entry => {
    const path = join(directory, entry.name);
    return entry.isDirectory() ? walk(path) : [path];
  }))).flat();
}

const files = await walk(root);
if (files.length > 1000) throw new Error("Direct-upload file count exceeds the conservative limit");
for (const file of files) {
  const info = await stat(file);
  if (info.size > 25 * 1024 * 1024) throw new Error(`Asset exceeds 25 MiB: ${file}`);
  if ([".html", ".css", ".js", ".json", ".csv"].includes(extname(file))) {
    const text = await readFile(file, "utf8");
    if (text.includes("/Users/") || text.includes("file://")) throw new Error(`Local filesystem path leaked into ${file}`);
  }
}

console.log(`Validated evidence ${data.evidenceVersion}: ${data.trialAnnotations.length} trials, ${data.outcomeSensitivities.length} outcome specifications, ${files.length} public files.`);
