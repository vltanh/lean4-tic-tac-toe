async function testH54080MemoryRepairRecovery(u,api,refs,legacy,options){
"use strict";options=options||{};
const FLAGS=["failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"],a=u.parse(refs.authority),binding=u.parse(refs.source_binding),P=a.prefix,OUT=binding.output;
const fixture=options.fixture||api.make(refs,u),packed=options.packed||api.pack(fixture,u),base=packed.transport,observed=fixture.observed,cases=[],results=[];
const add=(name,run)=>cases.push({name,run}),check=(t=base,r=refs,o=observed)=>api.check(t,u,r,o),eq=(a,b,m)=>u.ok(u.same(a,b),m);
async function reject(run,needle){let error=null;try{await run();}catch(e){error=String(e.message||e);}u.ok(error!==null,"Expected focused rejection");u.ok(error.includes(needle),"Focused rejection reason "+error+" expected "+needle);return error;}
function mutate(name,edit){
 const path=OUT+"/"+name,t={...base,captured:{...base.captured},filePins:{...base.filePins}},value=u.parse(t.captured[path]),before=u.encoded(value);edit(value);
 const raw=u.encoded(value);u.ok(raw!==before,"Substantive focused mutation");t.captured[path]=raw;t.filePins[path]=u.rawMeta(u.bytes(raw));return t;
}
async function pipeline(f=fixture,p=packed,r=refs,o=f.observed){
 const d=api.decode(p.log,u,api.makeSHA),plan=api.manifest(d,u,r,o),s=await api.stream(d,plan,u,api.makeSHA);return api.check(s,u,r,o);
}
add("complete_new_authority_21_file_pipeline",async()=>{
 const r=await pipeline();u.ok(r.status==="ACCEPT_COMPLETE_PRODUCER_H5_CONTROLLER","Complete synthetic metadata");
 eq([r.H5_roots,r.X6_interfaces,r.geometric_X7_interfaces,r.ordinary_fixture_count,r.fixture_batches,r.original_files],[2,230,25990,92,4,21],"Unchanged complete local scope");
 eq([r.static_input_count,r.initial_input_count,r.receipt_input_count,r.explicit_input_count,r.default_input_count],[655,656,663,664,665],"Unchanged closure");
 for(const flag of FLAGS)u.ok(r[flag]===true,"Checked lifetime flag "+flag);
 eq(r,check(),"Full streamed/direct consumers agree");
});
for(const file of ["verified.json","default_contract.json"])for(const flag of FLAGS)for(const kind of ["missing","false"]){
 add(file+"_"+flag+"_"+kind,()=>reject(()=>check(mutate(file,v=>{if(kind==="missing")delete v[flag];else v[flag]=false;})),file==="verified.json"?"Exact complete ordinary H5 receipt":"Fresh actual explicit and default constructors"));
}
add("old_authority_rejected",()=>reject(()=>check(base,{...refs,authority:legacy.authority}),"Frozen H5 authority"));
add("old_workflow_rejected",()=>{const b=u.parse(refs.source_binding);b.source.workflow_path=".github/workflows/h5_pair40_80_controller001.yml";return reject(()=>check(base,{...refs,source_binding:u.encoded(b)}),"Original workflow/head");});
add("old_output_namespace_rejected",()=>{const b=u.parse(refs.source_binding);b.output=b.output.replace("h5_pair40_80_controller002","h5_pair40_80_controller001");return reject(()=>check(base,{...refs,source_binding:u.encoded(b)}),"Exact output directory");});
add("old_manifest_authority_rejected",()=>{const d=api.decode(packed.log,u,api.makeSHA),b=u.parse(refs.source_binding);b.authority=u.rawMeta(u.bytes(legacy.authority));return reject(()=>api.manifest(d,u,{...refs,authority:legacy.authority,source_binding:u.encoded(b)},observed),"Exact frozen authority pin");});
add("late_aggregate_failure_18_file_pipeline_diagnostic",async()=>{
 const f={...fixture,files:{...fixture.files},observed:{...observed,job_conclusion:"failure"}};
 for(const name of [OUT+"/verified.json",OUT+"/default_contract.json",P+"/complete.json"])delete f.files[name];
 const path=OUT+"/driver_report.json",driver=u.parse(f.files[path]);
 driver.complete_source=false;driver.complete_local_H5_controller=false;driver.failed=true;driver.phases[7].returncode=1;f.files[path]=u.encoded(driver);
 const p=api.pack(f,u,{complete:false}),r=await pipeline(f,p,refs,f.observed);
 u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&r.sourceCompletionAccepted===false&&r.complete_source===false&&r.complete_local_H5_controller===false,"Late failure cannot complete");
 eq(r.verified_files,18,"All surviving synthetic originals recovered");
 u.ok(r.diagnostics.includes("original_job_not_success")&&r.diagnostics.includes("manifest_not_complete"),"Failed aggregate diagnostics retained");
});
add("no_whole_router_claim",()=>reject(()=>check(mutate("verified.json",v=>v.whole_H5_router_complete=true)),"Exact complete ordinary H5 receipt"));
add("RSS_cap_still_245760",()=>reject(()=>check(mutate("performance.json",v=>v.rss_kib=245761)),"Observed RSS bound"));
add("strict_public_cache_policy_unchanged",()=>reject(()=>check(mutate("runtime.json",v=>v.verifier_public_cache_used=true)),"Exact230 actual runtime handoffs"));
add("new_lifetime_flag_cannot_hide_missing_child_default",()=>reject(()=>check(mutate("default_contract.json",v=>delete v.proof_inputs[a.providers.o30_52.prefix+"/complete.json"])),"Fresh actual explicit and default constructors"));
const selected=options.indices||Array.from({length:cases.length},(_,i)=>i);
u.ok(selected.every(i=>Number.isSafeInteger(i)&&i>=0&&i<cases.length)&&new Set(selected).size===selected.length,"Distinct bounded focused case selection");
if(options.list)return cases.map((v,index)=>({index,name:v.name}));
for(const index of selected){const value=await cases[index].run();results.push({index,name:cases[index].name,pass:true,...typeof value==="string"?{rejection:value}:{}});}
return u.encoded({format:"H5-PAIR40-80-CONTROLLER002-LIFETIME-FOCUSED-TESTS-V1",total_cases:cases.length,selected,executed:results.length,passed:results.length,results,source_binding:u.rawMeta(u.bytes(refs.source_binding)),required_lifetime_flags:FLAGS,source_outputs_read:false,synthetic_metadata_only:true,ordinary_paths_executed:false,Python_or_native_execution:false,inherited_full_suite_not_rerun:true});
}
