function testPrimary005RepairBatchContract(u,check,refs){
"use strict";const pass=[];function yes(name,f){f();pass.push({name,pass:true});}function no(name,f){let rejected=false;try{f();}catch(e){rejected=true;}u.ok(rejected,"Expected rejection: "+name);pass.push({name,pass:true});}
const run=(files,authority=refs.authority)=>check(u,files,authority,refs.phase_plan);
const positive=run(refs.files);pass.push({name:"repaired_driver_and_exporter",pass:true});
no("original_stale_numeric_driver",()=>run(refs.base_files));
for(const name of ["driver.py","delivery.py"])no("stale_"+name,()=>run({...refs.files,[name]:refs.base_files[name]}));
const a=u.parse(refs.authority);a.resource_plan.public_batches=4;no("stale_authority_batch_count",()=>run(refs.files,u.encoded(a)));
return{...positive,focused_cases:pass,all_cases_passed:pass.every(x=>x.pass)};
}