async function runPrimary32ActualIdentityCases(u,refs,auditRefs,materialize,makeFixture,pack,gzip,consume){
"use strict";
const data=materialize(auditRefs,u),fixture=makeFixture(refs,u,data,{}),packet=pack(fixture.files,u,refs,gzip,{});
const positive=consume(packet.transport,u,refs,fixture.observed);u.ok(positive.sourceCompletionAccepted===true,"Synthetic actual-ID positive");
function reject(name,fn,expected){let message=null;try{fn();}catch(e){message=String(e.message);}u.ok(message&&message.includes(expected),"Identity regression "+name+": "+message);return{name,outcome:"REJECTED_AT_IDENTITY_BOUNDARY",message};}
const wrongJob=reject("wrong_observed_job_id",()=>consume(packet.transport,u,refs,{...fixture.observed,job_id:fixture.observed.job_id+1}),"Observed original source job_id");
const binding=u.parse(refs.source_binding);binding.output+="-wrong";
const wrongOutput=reject("wrong_binding_output",()=>consume(packet.transport,u,{...refs,source_binding:u.encoded(binding)},fixture.observed),"Fixed original output");
return{format:"PRIMARY32-ACTUAL-ID-SYNTHETIC-REGRESSIONS-V1",synthetic_only:true,original_outputs_read:false,actual_original_job_result_adopted:false,original_source_binding:u.rawMeta(u.bytes(refs.source_binding)),
 source:u.parse(refs.source_binding).source,packet_constructions:1,fixture_files:Object.keys(fixture.files).length,packet_log:packet.transport.original_log,
 cases:[{name:"complete_synthetic_metadata_with_frozen_actual_IDs",outcome:"ACCEPTED_SYNTHETIC_METADATA"},wrongJob,wrongOutput],passed:3};
}