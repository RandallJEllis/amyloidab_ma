import test from "node:test";
import assert from "node:assert/strict";
import { readFileSync } from "node:fs";

const evidence = JSON.parse(readFileSync(new URL("../public/evidence.json", import.meta.url)));
const { timing, timingInputs, intervals, intervalInputs } = evidence.cdrSbSensitivity;
const normal95 = 1.959963984540054;
const close = (actual, expected) => assert.ok(Math.abs(actual - expected) < 1e-8, `${actual} differs from ${expected}`);
const timingModel = (analysis_id, scope) => timing.find(row => row.analysis_id === analysis_id && row.scope === scope);

test("timing sensitivities use source weeks and keep unavailable PET outside PET conditions", () => {
  const find = study => timingInputs.find(row => row.study === study);
  assert.deepEqual([find("CLARITY AD 2023").clinical_week, find("CLARITY AD 2023").pet_week], [79, 79]);
  assert.deepEqual([find("CREAD 2 2022").clinical_week, find("CREAD 2 2022").pet_week], [77, 53]);
  assert.deepEqual([find("SCarlet RoAD 2017").clinical_week, find("SCarlet RoAD 2017").pet_week], [104, 100]);
  assert.equal(find("Marguerite RoAD 2024").clearance_cl, null);
  assert.equal(timing.length, 24);
  for (const row of timing) {
    const ids = timingInputs.filter(input => input.analysis_id === row.analysis_id);
    const actual = row.studies ? row.studies.split("; ") : [];
    assert.equal(row.k, actual.length);
    const eligible = ids.filter(input => {
      if (row.scope === "all") return true;
      if (input.within_clinical_window !== "TRUE") return false;
      if (row.scope === "clinical_window") return true;
      if (input.clearance_cl === null || (row.scope.endsWith("_10") && input.clearance_cl < 10)) return false;
      if (row.scope.startsWith("pet_recorded")) return true;
      const gap = Number(row.scope.split("_")[1]);
      return input.pet_week !== null && Math.abs(input.clinical_week - input.pet_week) <= gap;
    });
    assert.deepEqual(actual, eligible.map(input => input.study));
  }
  assert.equal(timingModel("2.1", "clinical_window").k, 8);
  assert.equal(timingModel("2.1", "pet_recorded").k, 5);
  const near = timingModel("2.1", "gap_13");
  assert.equal(near.k, 4);
  assert.equal(near.studies, timingModel("2.1", "gap_4_10").studies);
  assert.ok(near.ci_low < 0 && near.ci_high > 0);
  assert.equal(timingModel("2.2", "gap_4_10").studies, "SCarlet RoAD 2017");
  assert.equal(timingModel("2.2", "gap_4_10").status, "Single trial");
  assert.equal(timingModel("2.3", "gap_4_10").k, 2);
});

test("two-trial interval methods reproduce the release and the published trial contrasts", () => {
  const published = new Map(intervalInputs.map(row => [row.agent, [row.adjusted_md, row.adjusted_ci_low, row.adjusted_ci_high]]));
  assert.deepEqual(published.get("Lecanemab"), [-0.45, -0.67, -0.23]);
  assert.deepEqual(published.get("Donanemab"), [-0.70, -0.95, -0.45]);
  const previous = evidence.rawMeanDifferences.find(row =>
    row.analysis_id === "2.1" && row.scenario === "Currently active agents: lecanemab + donanemab");
  const current = intervals.find(row => row.input_set === "release_arm_summary" && row.method_id === "reml_wald");
  for (const field of ["estimate", "ci_low", "ci_high"]) close(current[field], previous[field]);
  assert.equal(intervals.length, 14);
  for (const row of intervals) {
    assert.equal(row.k, 2);
    if (row.assumed_tau_points !== null) close(row.tau2, row.assumed_tau_points ** 2);
    const adjusted = row.input_set === "reported_adjusted";
    const values = intervalInputs.map(input => adjusted ? input.adjusted_md : input.release_md);
    const weights = intervalInputs.map(input => {
      const se = adjusted ? (input.adjusted_ci_high - input.adjusted_ci_low) / (2 * normal95) : input.release_se;
      return 1 / (se ** 2 + row.tau2);
    });
    const sum = weights[0] + weights[1];
    const mean = (values[0] * weights[0] + values[1] * weights[1]) / sum;
    const hk = row.method_id.endsWith("_hk");
    assert.equal(row.df, hk ? 1 : null);
    const q = weights[0] * (values[0] - mean) ** 2 + weights[1] * (values[1] - mean) ** 2;
    const varianceMultiplier = row.method_id === "reml_modified_hk" ? Math.max(q, 1) : hk ? q : 1;
    const halfWidth = Math.sqrt(varianceMultiplier / sum) * (hk ? Math.tan(.475 * Math.PI) : normal95);
    close(row.estimate, mean);
    close(row.ci_low, mean - halfWidth);
    close(row.ci_high, mean + halfWidth);
  }
});

test("sensitivity downloads match the verified package tables", () => {
  for (const table of ["timing_sensitivity", "timing_inputs", "interval_sensitivity", "interval_inputs"]) {
    const download = new URL(`../public/downloads/cdr-sb-${table.replaceAll("_", "-")}.csv`, import.meta.url);
    const snapshot = new URL(`../analysis/reproducibility/results/audit/tables/cdr_sb_${table}.csv`, import.meta.url);
    assert.deepEqual(readFileSync(download), readFileSync(snapshot));
  }
});
