async function testParent116ActualBinding(u,api,refs){
const f=api.make(refs,u),p=api.pack(f,u),d=api.decode(p.log,u,api.makeSHA),plan=api.manifest(d,u,refs,f.observed),s=await api.stream(d,plan,u,api.makeSHA),r=api.check(s,u,refs,f.observed);
u.ok(r.status==="ACCEPT_COMPLETE_PRODUCER_PARENT116_CONTROLLER"&&r.H6_roots===2&&r.H7_interfaces===226&&r.default_input_count===43&&r.original_files===22,"Actual-ID-shaped complete synthetic pipeline");
const rows=[{name:"actual_ID_complete_synthetic_pipeline",pass:true}];
for(const key of ["job_id","head_sha"]){const changed={...f.observed,[key]:key==="job_id"?f.observed.job_id+1:(f.observed.head_sha==="0".repeat(40)?"1":"0").repeat(40)};let error=null;try{api.check(s,u,refs,changed);}catch(e){error=String(e.message||e);}u.ok(error!==null&&error.includes("Observed original "+key),"Mismatched observed original rejected");rows.push({name:"wrong_observed_"+key,pass:true});}
return u.encoded({format:"EARLIER-PARENT116-EARLY104-ACTUAL-BINDING-SYNTHETIC-TESTS-V1",source_binding:u.rawMeta(u.bytes(refs.source_binding)),executed:3,passed:3,results:rows,actual_source_outputs_read:false,synthetic_metadata_only:true,Python_or_native_execution:false});}
