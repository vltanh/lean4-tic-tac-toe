function runHard24LeanIdentityTests(u,makeSHA,decode,check,makeFixture,makePacket,gzip,refs,auditRaw){
"use strict";
const fixture=makeFixture(u,refs,auditRaw),packet=makePacket(fixture,u,refs,gzip),t=decode(packet.log,u,makeSHA),binding=u.parse(refs.source_binding),out=binding.output,results=[];
u.ok(binding.source_outputs_read===false,"Frozen before original output");for(const k of ["run_id","job_id","run_attempt"])u.ok(Number.isSafeInteger(binding.source[k])&&binding.source[k]>0,"Actual numeric source");
const positive=check(t,u,refs,fixture.observed);u.ok(positive.status==="ACCEPT_COMPILED_HARD24_LEAN_INSTANCE","Complete synthetic compressed pipeline");results.push({name:"complete_pipeline_actual_numeric_binding",passed:true});
for(const key of ["job_id","head_sha"]){let rejected=false;try{check(t,u,refs,{...fixture.observed,[key]:key==="job_id"?fixture.observed.job_id+1:"0".repeat(40)});}catch(e){rejected=String(e.message||e).includes("Observed source "+key);}u.ok(rejected,"Wrong observed identity rejected");results.push({name:"wrong_"+key,passed:true});}
const partial=JSON.parse(JSON.stringify(fixture)),r=u.parse(partial.files[out+"/run_receipt.json"]);r.concrete_Lean_instance=false;r.complete_singleton_H6_nonloss=false;r.failed=true;r.phases=r.phases.slice(0,2);r.phases[1].failed=true;r.phases[1].returncode=1;partial.files[out+"/run_receipt.json"]=JSON.stringify(r)+"\n";partial.files[out+"/failure.txt"]="Synthetic failure.\n";
const q=makePacket(partial,u,refs,gzip),d=decode(q.log,u,makeSHA),diagnostic=check(d,u,refs,{...fixture.observed,job_conclusion:"failure"});
u.ok(diagnostic.status==="RECOVERED_LEAN_DIAGNOSTICS_ONLY"&&diagnostic.concrete_Lean_instance===false,"Failed pipeline cannot complete");results.push({name:"failed_original_shape_diagnostics_only",passed:true});
return {format:"HARD24-LEAN-ACTUAL-IDENTITY-SYNTHETIC-TESTS-V1",source:binding.source,source_binding:u.rawMeta(u.bytes(refs.source_binding)),passed:4,results,synthetic_payload_only:true,original_source_outputs_read:false,Lean_executed:false,positive_fixture_files:Object.keys(fixture.files).length};
}
