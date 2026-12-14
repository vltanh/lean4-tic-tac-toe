async function auditRegularH7ControlEvidence(u,git,r){
"use strict";const ok=u.ok,parse=u.parse,eq=(a,b,m)=>ok(u.same(a,b),m),meta=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)});
function exact(raw,p,label){ok(typeof raw==="string"&&p&&typeof p.git_blob==="string",label+" raw/pin");const m=meta(raw);ok(m.bytes===p.bytes&&m.sha256===p.sha256&&m.git_blob===p.git_blob,label+" exact bytes/SHA/Git");}
const m=parse(r.manifest),pf=parse(r.production_freeze),h1=parse(r.helper_freeze1),h2=parse(r.helper_freeze2),q1=parse(r.requirements1),q2=parse(r.requirements2),delta=parse(r.delta),failure=parse(r.failure),numeric=parse(r.numeric);
ok(m.format==="REGULAR-H7-RECEIVER-CONTROL-EVIDENCE-MANIFEST-V1","Evidence manifest");
for(const k of ["production_freeze","helper_freeze1","helper_freeze2","requirements1","requirements2","delta","failure","raw_reference_map","numeric","own_summary","peer_summary","root_summary"])exact(r[k],m[k],k);
ok(meta(r.production_freeze).git_blob==="06bf9cac766c8c783296641881a5ea1273b1d3de"&&pf.matched_tests_started===false&&pf.original_endpoints_read===0&&pf.source_admission===false,"Original pretest production");
ok(meta(r.helper_freeze1).git_blob==="bb756a02b22ec8c9d473523d1ca6cedccaebb29a"&&h1.matched_tests_started===false&&h1.original_endpoints_read===0,"Original pretest helpers");
ok(meta(r.helper_freeze2).git_blob==="8885078886d497459989f930debaa1b9eeddabf2"&&h2.revision===2&&h2.matched_tests_started===true&&h2.original_endpoints_read===0,"Explicit helper revision2");
exact(r.production_freeze,q1.production_freeze,"Prior requirements production");exact(r.production_freeze,q2.production_freeze,"Current requirements production");
exact(r.helper_freeze1,q1.helper_freeze,"Prior requirements helper");exact(r.helper_freeze2,q2.helper_freeze,"Current requirements helper");
exact(r.helper_freeze1,h2.previous_freeze,"Helper previous freeze");exact(r.delta,h2.exact_test_delta,"Helper exact delta");exact(r.delta,q2.helper_delta,"Current requirements delta");
eq(q1.modules,h1.modules,"Prior frozen module map");eq(q2.modules,h2.modules,"Current frozen module map");
eq(Object.keys(q1.modules).sort(),Object.keys(q2.modules).sort(),"Identical module names");
eq(Object.keys(r.modules).sort(),Object.keys(q2.modules).sort(),"All current21 modules supplied");ok(Object.keys(r.modules).length===21,"21 modules");
for(const[name,p]of Object.entries(q2.modules))exact(r.modules[name],p,"Current module "+name);
exact(r.old_test,q1.modules["tests.js"],"Old test code");exact(r.old_test,delta.old_test,"Delta old test");exact(r.modules["tests.js"],delta.new_test,"Delta new test");
eq(delta.edits,[{case:57,from:"x.support_rows[0][2][0]^=1",occurrences:1,to:"x.support_rows[0][2][4]^=1"}],"Only selected mutation slot changed");
const e=delta.edits[0];ok(r.old_test.split(e.from).length-1===1&&r.old_test.split(e.from).join(e.to)===r.modules["tests.js"],"All other test bytes identical");
for(const[name,p]of Object.entries(q1.modules))if(name!=="tests.js")eq(p,q2.modules[name],"All other helper identities "+name);
for(const[name,p]of Object.entries(pf.production_modules)){exact(r.modules[name],p,"Frozen production module "+name);eq(h1.modules[name],h2.modules[name],"Production untouched by helper correction "+name);}
const rawMap=parse(r.raw_reference_map);eq(rawMap,q1.raw_refs,"Prior raw references");eq(rawMap,q2.raw_refs,"Current raw references");eq(Object.keys(r.raw_refs).sort(),Object.keys(rawMap).sort(),"All7 references supplied");ok(Object.keys(rawMap).length===7,"7 raw references");
for(const[name,p]of Object.entries(rawMap))exact(r.raw_refs[name],p,"Reference "+name);
exact(r.raw_reference_map,pf.raw_references,"Production raw map");exact(r.raw_reference_map,h1.raw_references,"Prior helper raw map");exact(r.raw_reference_map,h2.raw_references,"Current helper raw map");
eq(delta.failed_setup,{expected_stage:"support token matches actual selected row",index:57,name:"provenance_changed_selected_mask",observed_stage:"numeric sorted actual support tokens",receiver_rejected:true,source_execution:false},"Historical helper setup failure retained");
ok(failure.format==="REGULAR-H7-HELPER1-CASE57-FAILURE-REPRODUCTION-V1"&&failure.reproduced_after_resume===true&&failure.historical_original_failure_is_structured_only===true,"Failure chronology explicit");
eq(failure.historical_failure_record,delta.failed_setup,"Historical failure exactly retained");
eq(failure.verbatim_observed_error,"Invalid test setup/stage: provenance_changed_selected_mask; TEST_WRONG_FAILURE_STAGE: numeric sorted actual support tokens","Exact reproduced failure");
ok(failure.source_execution===false&&failure.source_admission===false&&failure.original_endpoints_read===0,"No failure source admission");
const make=eval("("+r.modules["instantiate_tests.js"]+")"),api=make(u,r.modules),fixture=api.make(r.raw_refs,u),packed=api.pack(fixture,u);
const catalogOnly=await api.test(api,r.raw_refs,u,api.makeSHA,0,0,{fixture,packed});ok(catalogOnly.results.length===0&&catalogOnly.total_cases===121,"Catalog derivation without control execution");
const catalog=catalogOnly.catalog;eq(catalog.map(x=>x.index),Array.from({length:121},(_,i)=>i),"Exact catalog ordinal census");ok(new Set(catalog.map(x=>x.name)).size===121,"Unique named cases");
eq(Object.keys(r.reports).sort(),Object.keys(m.reports).sort(),"All saved reports supplied");
const byIndex=new Map(),byGit=new Map();let reportCount=0;
for(const key of Object.keys(r.reports).sort()){
 const raw=r.reports[key],p=m.reports[key];exact(raw,p,"Unchanged report "+key);const z=parse(raw),[start,end]=z.range;
 ok(z.format==="REGULAR-H7-FINITE-SYNTHETIC-TESTS-V1"&&z.total_cases===121&&z.all_passed===true&&z.synthetic_only===true&&z.original_producer_outputs_read===false&&z.python_or_native_execution===false,"Synthetic report boundary "+key);
 ok(Number.isSafeInteger(start)&&Number.isSafeInteger(end)&&start>=0&&end<=121&&end>start&&end-start<=5&&z.results.length===end-start,"Bounded report "+key);
 eq(z.catalog,catalog,"Exact frozen121 catalog "+key);
 for(let j=0;j<z.results.length;j++){
  const x=z.results[j],i=start+j;eq({index:x.index,name:x.name,expected:x.expected},catalog[i],"Named case "+i);ok(x.passed===true&&!byIndex.has(i),"Case passed exactly once "+i);
  if(x.expected==="reject")ok(typeof x.error==="string"&&x.error.length>0&&!x.error.startsWith("TEST_")&&x.status===null,"Targeted rejection "+i);
  else{ok(x.error===null,"Positive no error "+i);eq(x.status,x.expected==="accept"?"ACCEPT_COMPLETE_PRODUCER_REGULAR_H7_SOURCE":"RECOVERED_DIAGNOSTICS_ONLY","Positive status "+i);}
  byIndex.set(i,x);
 }
 byGit.set(p.git_blob,{pin:p,report:z});reportCount++;
}
ok(reportCount===26&&byIndex.size===121,"26 bounded reports cover121 exactly");eq([...byIndex.keys()].sort((a,b)=>a-b),Array.from({length:121},(_,i)=>i),"No missing controls");
eq(byIndex.get(57).error,"support token matches actual selected row","Corrected57 targeted rejection");
for(const p of delta.previous_unaffected_reports_retained){ok(byGit.has(p.git_blob),"Previously completed report retained");const z=byGit.get(p.git_blob);eq(z.pin,p,"Unchanged prior report pin");ok(!z.report.results.some(x=>x.index===57),"Failed57 not admitted as prior pass");}
for(const item of [["own",r.own_summary],["peer",r.peer_summary],["root",r.root_summary]]){
 const[name,raw]=item,s=parse(raw),pins=s.chunks||s.reports||s.returned_reports;ok(Array.isArray(pins),"Shard report list "+name);let rows=[];
 for(const p of pins){ok(byGit.has(p.git_blob),"Shard saved report "+name);const z=byGit.get(p.git_blob);eq(p,z.pin,"Shard exact report pin "+name);rows.push(...z.report.results);}
 rows.sort((a,b)=>a.index-b.index);eq(rows,s.results,"Exact shard result reconstruction "+name);
 const wanted=name==="own"?[...Array.from({length:58},(_,i)=>i),...Array.from({length:12},(_,i)=>i+109)]:Array.from({length:name==="peer"?31:20},(_,i)=>i+(name==="peer"?58:89));
 eq(rows.map(x=>x.index),wanted,"Exact shard coverage "+name);
 if(name==="root")ok(s.synthetic_only===true&&s.Python_or_native_execution===false&&s.source_outputs_read===false&&s.source_completion_claimed===false,"Root synthetic boundary");else ok(s.source_execution===false&&s.source_admission===false&&s.original_endpoints_read===0,"Shard synthetic boundary "+name);
}
ok(numeric.format==="REGULAR-H7-ACTUAL-BINDING-SYNTHETIC-TESTS-V1"&&numeric.executed===3&&numeric.passed===3&&numeric.results.length===3&&numeric.actual_source_outputs_read===false&&numeric.synthetic_metadata_only===true&&numeric.Python_or_native_execution===false,"Numeric3 synthetic evidence");
eq(numeric.source_binding,u.rawMeta(u.bytes(r.raw_refs.source_binding)),"Numeric original frozen reference");
eq(numeric.results,[{name:"actual_ID_complete_synthetic_pipeline",pass:true},{name:"wrong_observed_job_id",pass:true},{name:"wrong_observed_head_sha",pass:true}],"Three exact binding cases");
return{format:"REGULAR-H7-RECEIVER-CONTROL-EVIDENCE-AUDIT-V1",status:"PASS_PREOUTPUT_SYNTHETIC_CONTROLS",production_freeze:m.production_freeze,original_helper_freeze:m.helper_freeze1,current_helper_freeze:m.helper_freeze2,helper_delta:m.delta,failed_setup_preserved:m.failure,current_requirements:m.requirements2,focused:121,numeric:3,executed:124,passed:124,unchanged_bounded_reports:reportCount,shards:[{name:"own",focused:70},{name:"peer",focused:31},{name:"root",focused:20}],all21_module_identities_exact:true,all7_reference_identities_exact:true,all121_named_cases_exact_once:true,all_shard_results_reconstructed_exactly:true,only_changed_case57_reexecuted:true,unreturned55_56_reexecuted_and_now_archived:true,failed_helper_setup_not_counted_as_pass:true,production_unchanged:true,numeric_results:numeric.results,focused_results:Array.from({length:121},(_,i)=>byIndex.get(i)),original_outputs_read:false,Python_or_native_execution:false,source_admission:false};
}