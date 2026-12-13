function testHard24PublicValidationActualBinding(u,git,makeSHA,decode,check,makeFixture,makePacket,gzip,refs,expectedBindingPin){
"use strict";
u.ok(u.same(u.rawMeta(u.bytes(refs.source_binding)),{bytes:expectedBindingPin.bytes,sha256:expectedBindingPin.sha256}),"Caller-pinned original binding");
if(expectedBindingPin.git_blob)u.ok(git.gitBlob(u.bytes(refs.source_binding))===expectedBindingPin.git_blob,"Caller-pinned binding Git blob");
const f=makeFixture(u,refs),p=makePacket(f,u,refs,gzip),t=decode(p.log,u,makeSHA);
const good=check(t,u,git,refs,f.observed);u.ok(good.status==="ACCEPT_COMPILED_PUBLIC_HARD24_LEAN_INSTANCE","Synthetic packet with exact external binding");
let wrongJob=false,wrongHead=false;
try{check(t,u,git,refs,{...f.observed,job_id:f.observed.job_id+1});}catch{wrongJob=true;}
try{check(t,u,git,refs,{...f.observed,head_sha:f.observed.head_sha==="0".repeat(40)?"1".repeat(40):"0".repeat(40)});}catch{wrongHead=true;}
u.ok(wrongJob&&wrongHead,"Exact original numeric source identity");
return{format:"HARD24-PUBLIC-VALIDATION-ACTUAL-BINDING-TESTS-V1",binding:u.rawMeta(u.bytes(refs.source_binding)),source:u.parse(refs.source_binding).source,
synthetic_only:true,original_outputs_read:false,Lean_or_Python_executed:false,public_ref_changed:false,cases:3,passed:true};
}
