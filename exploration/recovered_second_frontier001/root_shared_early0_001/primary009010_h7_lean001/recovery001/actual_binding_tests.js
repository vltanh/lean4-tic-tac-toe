function checkPrimary009010LeanActualBinding(u,makeSHA,decode,check,makeFixture,makePacket,gzip,refs,staticSources){
"use strict";
const b=u.parse(refs.source_binding);
for(const k of["run_id","job_id","run_attempt"])u.ok(Number.isSafeInteger(b.source[k])&&b.source[k]>0,"Numeric externally supplied "+k);
u.ok(b.source_outputs_read===false,"Pre-output identity binding");
const fixture=makeFixture(u,refs,staticSources),packet=makePacket(fixture,u,refs,gzip),transport=decode(packet.log,u,makeSHA);
const accepted=check(transport,u,refs,fixture.observed);
u.ok(accepted.status==="ACCEPT_COMPILED_PRIMARY009010_LEAN_FAMILY"&&accepted.complete_exact_H7_domain_nonloss===true,"Complete exact-bound synthetic packet");
const tests=[{name:"complete_with_externally_bound_identity",passed:true}];
function reject(name,observed,rawRefs,needle){let error;try{check(transport,u,rawRefs,observed);}catch(e){error=String(e.message||e);}
u.ok(typeof error==="string"&&error.includes(needle),"Identity rejection at intended boundary: "+name);tests.push({name,passed:true,error});}
reject("wrong_observed_job_id",{...fixture.observed,job_id:b.source.job_id+1},refs,"Observed source job_id");
const bad={...b,output:b.output+"-wrong"};
reject("wrong_bound_output",fixture.observed,{...refs,source_binding:JSON.stringify(bad)+"\n"},"Bound original output");
return{format:"PRIMARY009010-LEAN-ACTUAL-BINDING-SYNTHETIC-TESTS-V1",synthetic_only:true,original_source_outputs_read:false,Lean_executed:false,
 source_binding:u.rawMeta(u.bytes(refs.source_binding)),source:b.source,passed:3,total:3,tests,
 packet_constructions:1,packet_decodes:1,identity_negatives_reuse_same_transport:true,
 original_log:u.rawMeta(u.bytes(packet.log)),gzip:packet.header.gzip,files:packet.header.raw_file_count,
 status:accepted.status};
}
