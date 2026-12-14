async function testH53090Pair2SyntheticIdentity(u,api,refs,options){
"use strict";options=options||{};
const f=options.fixture||api.make(refs,u),p=options.packed||api.pack(f,u);let s=options.streamed;
if(!s){const d=api.decode(p.log,u,api.makeSHA),plan=api.manifest(d,u,refs,f.observed);s=await api.stream(d,plan,u,api.makeSHA);}
const r=api.check(s,u,refs,f.observed);u.ok(r.status==="ACCEPT_COMPLETE_PRODUCER_H5_CONTROLLER"&&r.H5_roots===2&&r.X6_interfaces===230&&u.same(r.selected_X5,[30,90])&&u.same(r.selected_O5,[90,30])&&r.retimed_provider_starts===228&&r.ordinary_fixture_count===351&&r.default_input_count===436&&r.original_files===49,"Synthetic numeric identity complete pipeline");
const rows=[{name:"synthetic_numeric_identity_complete",pass:true}];
for(const key of ["job_id","head_sha"]){const changed={...f.observed,[key]:key==="job_id"?f.observed.job_id+1:(f.observed.head_sha==="0".repeat(40)?"1":"0").repeat(40)};let error=null;try{api.check(s,u,refs,changed);}catch(e){error=String(e.message||e);}u.ok(error!==null&&error.includes("Observed original "+key),"Mismatched observed source rejected");rows.push({name:"wrong_observed_"+key,pass:true,error});}
return{format:"H5-30-90-PAIR2-SYNTHETIC-IDENTITY-TESTS-V1",source_binding:u.rawMeta(u.bytes(refs.source_binding)),executed:3,passed:3,results:rows,actual_binding_owned_by_root:true,source_outputs_read:false,synthetic_metadata_only:true,Python_or_native_execution:false,source_completion_claimed:false};
}