async function testH5Eight20LazySyntheticIdentity(u,api,refs,options){
"use strict";options=options||{};
const f=options.fixture||api.make(refs,u),p=options.packed||api.pack(f,u);let s=options.streamed;
if(!s){const d=api.decode(p.log,u,api.makeSHA),plan=api.manifest(d,u,refs,f.observed);s=await api.stream(d,plan,u,api.makeSHA);}
const r=api.check(s,u,refs,f.observed);u.ok(r.status==="ACCEPT_COMPLETE_PRODUCER_H5_CONTROLLER"&&r.H5_roots===8&&r.X6_interfaces===920&&u.same(r.selected_X5,[14,19,54,69,74,79,89,114])&&r.ordinary_fixture_count===392&&r.default_input_count===861&&r.original_files===57,"Synthetic numeric identity complete pipeline");
const rows=[{name:"synthetic_numeric_identity_complete",pass:true}];
for(const key of ["job_id","head_sha"]){const changed={...f.observed,[key]:key==="job_id"?f.observed.job_id+1:(f.observed.head_sha==="0".repeat(40)?"1":"0").repeat(40)};let error=null;try{api.check(s,u,refs,changed);}catch(e){error=String(e.message||e);}u.ok(error!==null&&error.includes("Observed original "+key),"Mismatched observed source rejected");rows.push({name:"wrong_observed_"+key,pass:true,error});}
return{format:"H5-EIGHT20-LAZY-SYNTHETIC-IDENTITY-TESTS-V1",source_binding:u.rawMeta(u.bytes(refs.source_binding)),executed:3,passed:3,results:rows,actual_binding_owned_by_root:true,source_outputs_read:false,synthetic_metadata_only:true,Python_or_native_execution:false,source_completion_claimed:false};
}