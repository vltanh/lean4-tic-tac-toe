async function runIdentityBoundRecoveryTests(u,api,refs,test,indices){
"use strict";
const binding=u.parse(refs.source_binding);
u.ok(binding.source_outputs_read===false,"Frozen pre-output binding");
for(const key of ["run_id","job_id","run_attempt"])u.ok(Number.isSafeInteger(binding.source[key])&&binding.source[key]>0,"Actual numeric identity");
const fixture=api.make(refs,u),packed=api.pack(fixture,u),results=[];
for(const start of indices){const result=await test(u,api,refs,{fixture,packed,start,count:1});u.ok(result.executed===1&&result.passed===1,"Each frozen slice passes");results.push(result);}
return {format:"IDENTITY-BOUND-RECOVERY-TESTS-V1",source:binding.source,source_binding:u.rawMeta(u.bytes(refs.source_binding)),cases:indices,passed:results.length,results,synthetic_payload_only:true,original_outputs_read:false,actual_producer_execution_claimed:false};
}
