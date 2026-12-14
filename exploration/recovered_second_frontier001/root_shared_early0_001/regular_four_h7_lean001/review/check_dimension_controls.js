function checkRegularFourDimensionControls(u,generator,runner){
"use strict";const ok=u.ok;
function line(raw,text){const rows=raw.split("\n").filter(x=>x.trim()===text);ok(rows.length===1,"single source guard "+text);return rows[0].trim().slice(7);}
const gAuthority=line(generator,'assert spec["expected"]["max_local_cells"]==17');
const gReport=line(generator,'assert report["maximum_local_cells"]==17');
const rReport=line(runner,'assert 1<=report["local_proofs"]<=10000 and report["maximum_local_cells"]==17');
const m=runner.match(/assert spec\["expected"\]==(\{[\s\S]*?\})/);
ok(m,"authoritative expected dictionary");
const expected=u.parse(m[1]);ok(expected.max_local_cells===17,"authoritative family census17");
function numeric(o,k){if(!Object.hasOwn(o,k))throw Error("missing "+k);const v=o[k];if(typeof v!=="number"||!Number.isFinite(v))throw Error("nonnumeric "+k);return v;}
function reportPredicate(source,report){
 for(const clause of source.split(" and ")){
  let m=clause.match(/^report\["([a-z_]+)"\]==([0-9]+)$/);
  if(m){if(numeric(report,m[1])!==Number(m[2]))throw Error("dimension mismatch");continue;}
  m=clause.match(/^([0-9]+)<=report\["([a-z_]+)"\]<=([0-9]+)$/);
  ok(m,"restricted source predicate grammar");
  const n=numeric(report,m[2]);if(!(Number(m[1])<=n&&n<=Number(m[3])))throw Error("node budget mismatch");
 }
 return true;
}
function check(spec,report){
 const m=gAuthority.match(/^spec\["expected"\]\["max_local_cells"\]==([0-9]+)$/);ok(m,"generator authority predicate");
 if(numeric(spec,"max_local_cells")!==Number(m[1]))throw Error("authority dimension mismatch");
 if(!u.same(spec,expected))throw Error("authoritative census mismatch");
 reportPredicate(gReport,report);reportPredicate(rReport,report);return true;
}
const cases=[
 ["actual17",17,17,1,true],
 ["stale16_report",17,16,1,false],
 ["inflated18_report",17,18,1,false],
 ["missing_report_dimension",17,undefined,1,false],
 ["string_report_dimension",17,"17",1,false],
 ["stale16_authority",16,17,1,false],
 ["inflated18_authority",18,17,1,false],
 ["missing_authority_dimension",undefined,17,1,false],
 ["zero_local_proofs",17,17,0,false],
 ["over_node_cap",17,17,10001,false],
 ["upper_node_cap",17,17,10000,true]
].map(([name,auth,dim,n,want])=>{
 const spec={...expected},report={local_proofs:n};
 if(auth===undefined)delete spec.max_local_cells;else spec.max_local_cells=auth;
 if(dim!==undefined)report.maximum_local_cells=dim;
 let accepted=false,error=null;try{accepted=check(spec,report);}catch(e){error=String(e.message);}
 ok(accepted===want,"control result "+name);return{name,accepted,expected_accepted:want,error};
});
const mutations=[
 ["generator_stale16",generator.replace('assert report["maximum_local_cells"]==17','assert report["maximum_local_cells"]==16'),runner],
 ["runner_inflated18",generator,runner.replace('report["maximum_local_cells"]==17','report["maximum_local_cells"]==18')],
 ["runner_relaxed_upper_bound",generator,runner.replace('report["maximum_local_cells"]==17','report["maximum_local_cells"]<=17')]
].map(([name,g,r])=>{
 const exact=g.includes('    assert report["maximum_local_cells"]==17\n')&&r.includes('    assert 1<=report["local_proofs"]<=10000 and report["maximum_local_cells"]==17\n');
 ok(!exact,"source mutant rejected "+name);return{name,exact_source_gate_accepts:exact};
});
return{format:"REGULAR-FOUR-H7-DIMENSION-CONTROLS-V1",status:"PASS_SYNTHETIC_SOURCE_PREDICATE_CONTROLS",candidate_only:true,
 max_local_cells:17,prior_family_upper_bound:17,dimension_bound_changed:false,dimension_is_family_census:true,
 source_guard_fragments:{generator_authority:gAuthority,generator_report:gReport,runner_report:rReport},
 actual_scope:expected,cases,source_mutations:mutations,
 evidence_method:"V8 evaluates a restricted grammar extracted from exact Python assert lines; source equality and dictionary equality are checked. This is not Python, native source, or Lean execution.",
 Python_execution:false,native_source_execution:false,Lean_kernel_execution:false,source_admission:false,production_freeze_created:false};
}