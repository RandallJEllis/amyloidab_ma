import test from 'node:test';
import assert from 'node:assert/strict';
import {readFileSync} from 'node:fs';
const data=JSON.parse(readFileSync(new URL('../public/evidence.json',import.meta.url)));
const extended=JSON.parse(readFileSync(new URL('../analysis/reproducibility/results/extended/tables/extended_results.json',import.meta.url)));
test('biomarker clearance includes gantenerumab without approval selection',()=>{
 const scenario='Biomarker-confirmed, >=10 CL reduction';
 const rows=data.conditionRegistry;
 for(const r of rows) assert.equal(r.biomarker_clearance,r.biomarker_confirmed && r.clearance_ge_10cl);
 for(const study of ['SCarlet RoAD 2017','GRADUATE I 2023','GRADUATE II 2023']) {
  assert.ok(rows.some(r=>r.study===study&&r.biomarker_clearance&&!r.response_primary));
 }
 const estimates=data.outcomeSensitivities.filter(r=>r.scenario===scenario);
 assert.equal(estimates.length,new Set(rows.filter(r=>r.biomarker_clearance).map(r=>r.analysis_id)).size);
 for(const r of estimates) {
  const x=data.filterSensitivities.find(x=>x.analysis_id===r.analysis_id&&x.biomarker==='TRUE'&&x.approved==='FALSE'&&x.cutoff_cl===10&&x.time_match==='FALSE');
  assert.equal(r.k,x.k);
  for(const key of ['estimate','ci_low','ci_high']) assert.ok(Math.abs(r[key]-x[key])<1e-8);
  const clearance=data.outcomeSensitivities.find(x=>x.analysis_id===r.analysis_id&&x.scenario==='Demonstrated clearance: >=10 CL');
  for(const key of ['k','estimate','ci_low','ci_high']) assert.equal(r[key],clearance[key]);
 }
});
test('CREAD and CREAD 2 require biomarker confirmation',()=>{
 for(const study of ['CREAD 2022','CREAD 2 2022']) {
  const rows=data.conditionRegistry.filter(r=>r.study===study); assert.ok(rows.length);
  assert.ok(rows.every(r=>r.biomarker_confirmed));
 }
});
test('public registry is exactly the verified release snapshot',()=>{
 const snapshot=JSON.parse(readFileSync(new URL('../analysis/reproducibility/site/evidence.json',import.meta.url)));
 assert.deepEqual(data,snapshot);
});
test('quarantined PET does not discard randomized clinical evidence',()=>{
 const rows=data.conditionRegistry.filter(r=>r.study==='Marguerite RoAD 2024');assert.ok(rows.length);
 assert.ok(rows.every(r=>r.amyloid_change_cl===null&&!r.demonstrated_clearance&&r.biomarker_confirmed));
 assert.ok(data.filterSensitivities.some(r=>r.cutoff_cl===null&&r.studies.includes('Marguerite RoAD')));
 assert.ok(data.filterSensitivities.filter(r=>r.cutoff_cl!==null).every(r=>!r.studies.includes('Marguerite RoAD')));
});
test('symptomatic ARIA-H remains distinct from any ARIA',()=>{
 const x=data.conditionRegistry.filter(r=>r.analysis_id==='4.10');assert.ok(x.length);
 assert.ok(x.every(r=>r.outcome.includes('Symptomatic ARIA H')));
});
test('independent filters reproduce retained condition estimates',()=>{
 for(const r of data.outcomeSensitivities) {
  if(r.scenario!=='Biomarker-confirmed')continue;
  const x=data.filterSensitivities.find(x=>x.analysis_id===r.analysis_id&&x.biomarker==='TRUE'&&x.approved==='FALSE'&&x.cutoff_cl===null&&x.time_match==='FALSE');
  assert.equal(x.k,r.k);assert.ok(Math.abs(x.estimate-r.estimate)<1e-8);
 }
});
test('empty conditions and source dates are explicit',()=>{
 assert.ok(data.filterSensitivities.some(r=>r.k===0&&r.estimate===null));
 assert.equal(data.searchThrough,'2025-08-07');assert.notEqual(data.generated,data.searchThrough);
 assert.equal(data.calculationInputs.length,data.conditionRegistry.length);
});
test('clearance threshold ladder is explicit',()=>{
 const thresholds=data.release.clearanceThresholds;
 assert.deepEqual(thresholds,[2,4,6,8,10,12]);
 const row=data.conditionRegistry.find(r=>r.study==='EMERGE 2022'); assert.ok(row);
 for(const threshold of thresholds) assert.equal(row[`clearance_ge_${threshold}cl`],true);
 for(const threshold of thresholds) assert.ok(data.outcomeSensitivities.some(r=>r.scenario===`Demonstrated clearance: >=${threshold} CL`));
});
test('all recorded Centiloid mappings are retained as numeric trial inputs',()=>{
 const mapped=data.amyloidMapping.filter(r=>typeof r.amyloid_change_cl==='number');
 assert.equal(mapped.length,9);
 assert.ok(mapped.some(r=>r.Study==='EMERGE 2022'&&r.amyloid_change_cl===-64.2));
 assert.ok(mapped.some(r=>r.Study==='ENGAGE 2022'&&r.amyloid_change_cl===-53.5));
 const bapi=data.amyloidMapping.filter(r=>/3000|3001|Bapineuzumab/.test(r.Study));
 assert.equal(bapi.length,4);
 assert.ok(bapi.every(r=>r.amyloid_change_cl===null));
});
test('SCarlet RoAD efficacy enters 24 months and retains its original export keys',()=>{
 const study = 'SCarlet RoAD 2017';
 const clinical = data.conditionRegistry.filter(r=>r.study===study&&/^(1|2)\./.test(r.analysis_id));
 assert.deepEqual(clinical.map(r=>[r.source_analysis_id,r.analysis_id]),[
  ['1.1','1.2'],['1.4','1.5'],['2.1','2.2'],['1.1','1.6'],['2.1','2.4'],
 ]);
 for (const contrast of clinical) {
  assert.match(contrast.outcome,/24 months/);
  const pair = data.pairingAudit.find(r=>r.Study===study&&r.analysis_id===contrast.analysis_id);
  assert.equal(pair.clinical_week,104);
  assert.equal(pair.pet_week,100);
  assert.match(pair.pairing_status,/^Time-compatible at verified clinical visit/);
 }
 const direct = clinical.find(r=>r.analysis_id==='2.4');
 assert.equal(direct.effect,.18);
 assert.equal(direct.ci_high,.63);
 assert.ok(data.filterSensitivities.some(r=>r.analysis_id==='2.2'&&r.time_match==='TRUE'&&r.studies.includes(study)));
 const slowing = extended.percent_slowing.filter(r=>r.Study===study);
 assert.equal(slowing.length,3);
 assert.ok(slowing.every(r=>r.percent_slowing===null));
});
test('EXPEDITION 3 uses adjusted contrasts for MD and verified placebo change for percent slowing',()=>{
 const inputs = data.calculationInputs.filter(r=>r.study==='EXPEDITION 3 2018'&&r.raw_md!==null);
 assert.deepEqual(inputs.map(r=>[r.analysis_id,r.raw_md,r.adjusted_control_change]),[
  ['1.1',-.80,7.44],['1.4',.49,-3.66],['2.1',-.34,2.21],['3.2',1.35,-8.77],
 ]);
 for (const row of inputs) {
  assert.equal(row.clinical_week,80);
  assert.equal(row.exported_arm_estimand,'Final score');
  assert.equal(row.raw_method,'Published adjusted change from baseline');
  const p = extended.percent_slowing.find(r=>r.Study===row.study&&r.analysis_id===row.analysis_id);
  assert.ok(Math.abs(p.percent_slowing-100*Math.abs(row.raw_md/row.adjusted_control_change))<1e-10);
 }
 const cdr = inputs.find(r=>r.analysis_id==='2.1');
 assert.equal(cdr.control_mean,6.02);
 assert.ok(Math.abs(cdr.raw_variance-(.46/(2*1.959963984540054))**2)<1e-10);
 assert.ok(extended.percent_slowing.filter(r=>r.percent_slowing!=null).every(r=>r.clinical_source&&r.placebo_decline>=.25));
 assert.ok(extended.percent_slowing.some(r=>r.clinical_source===null&&r.percent_slowing===null));
});
test('bapineuzumab annotations distinguish trial termination from dose-arm withdrawal',()=>{
 for (const study of ['3000 Non Carriers 2016','3001 Carriers 2016']) {
  const trial = data.trialAnnotations.find(r=>r.Study===study);
  assert.equal(trial.termination_status,'Early terminated');
  assert.equal(trial.termination_reason,'Lack of efficacy in companion studies 301 and 302');
 }
 const trial = data.trialAnnotations.find(r=>r.Study==='3000 Non Carriers 2016');
 assert.match(trial.status_source,/separate 2\.0 mg\/kg arm stopped for symptomatic ARIA-E/);
});

test('reanalysis uses the ENGAGE trial interval and preserves its direct mean difference',()=>{
 const rows=data.conditionRegistry.filter(r=>r.study==='ENGAGE 2022'&&r.analysis_id==='3.8');
 assert.equal(rows.length,1);
 const [r]=rows;
 assert.deepEqual([r.effect,r.ci_low,r.ci_high],[.7,-.2,1.6]);
 assert.ok(Math.abs(r.variance-(1.8/(2*1.959963984540054))**2)<1e-10);
 assert.match(r.source,/Table 2/);
 const pools=data.outcomeSensitivities.filter(x=>x.analysis_id==='3.8');
 const full=pools.find(x=>x.scenario==='Cochrane class pool');
 assert.equal(full.k,4);
 assert.ok(Math.abs(full.estimate-1.507458948)<1e-8);
 const selected=pools.find(x=>x.scenario==='Biomarker-confirmed, >=10 CL reduction');
 assert.equal(selected.k,3);
 assert.ok(selected.ci_low<0 && selected.ci_high>0);
});
test('shared PET visits and changes agree across the website and timing analysis',()=>{
 for(const r of data.cdrSbSensitivity.timingInputs){
  const p=data.pairingAudit.find(x=>x.Study===r.study&&x.analysis_id===r.analysis_id);
  assert.equal(p.pet_week,r.pet_week);
  assert.equal(p.amyloid_change_cl,r.clearance_cl===null?null:-r.clearance_cl);
 }
});
