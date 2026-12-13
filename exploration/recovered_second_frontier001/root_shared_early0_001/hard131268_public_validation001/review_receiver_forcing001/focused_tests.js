function testPublicValidationReceiverPeer(u,git,makeSHA,gzip,decode,check,makeFixture,makePacket,actualBinding,refs){
"use strict";
const baseline=makeFixture(u,refs),b=u.parse(refs.source_binding),OUT=b.output,cases=[];
const assertCase=(name,fn,reject=false)=>{let value,error;try{value=fn();}catch(e){error=String(e.message||e);}const passed=reject?!!error:!error;u.ok(passed,name+" "+(error||""));cases.push({name,passed,expected:reject?"reject":"synthetic acceptance",...(error?{error}:{})});return value;};
const sourceBinding={git_blob:git.gitBlob(u.bytes(refs.source_binding)),...u.rawMeta(u.bytes(refs.source_binding))};
const bound=assertCase("complete synthetic pipeline and two exact source-identity negatives",()=>actualBinding(u,git,makeSHA,decode,check,makeFixture,makePacket,gzip,refs,sourceBinding));
u.ok(bound.cases===3&&bound.passed===true,"Three binding helper cases");
const mutateReceipt=(fn)=>{const f=JSON.parse(JSON.stringify(baseline)),r=u.parse(f.files[OUT+"/run_receipt.json"]);fn(r);f.files[OUT+"/run_receipt.json"]=u.encoded(r);return f;};
const run=(f,r=refs)=>check(decode(makePacket(f,u,r,gzip).log,u,makeSHA),u,git,r,f.observed);
assertCase("rehashed reused-build claim rejected",()=>run(mutateReceipt(r=>{r.fresh_root_and_FiveCube_builds=false;})),true);
assertCase("rehashed changed accepted-source claim rejected",()=>run(mutateReceipt(r=>{r.accepted_sources_unchanged=false;})),true);
assertCase("rehashed missing public foundation olean rejected",()=>run(mutateReceipt(r=>{delete r.compiled_oleans[".lake/build/lib/lean/TicTacToe/Common/Misere.olean"];})),true);
assertCase("candidate-tree mismatch rejected",()=>{
 const r={...refs},binding=u.parse(r.source_binding);binding.candidate.tree_sha="0".repeat(40);r.source_binding=u.encoded(binding);
 return run(baseline,r);
},true);
const empty=assertCase("empty original stream remains diagnostic",()=>{
 const t=decode("",u,makeSHA),value=check(t,u,git,refs,baseline.observed);
 u.ok(value.status==="NO_COMPLETE_PUBLIC_LEAN_EVIDENCE"&&value.concrete_public_Lean_instance===false,"Diagnostic only");return value;
});
return{format:"HARD24-PUBLIC-VALIDATION-RECEIVER-PEER-FOCUSED-TESTS-V1",cases,binding_helper:bound,individual_cases:8,all_passed:true,complete_pipeline_synthetic:true,source_outputs_read:false,original_log_endpoint_accesses:0,Lean_or_Python_executed:false,public_ref_changed:false};
}
