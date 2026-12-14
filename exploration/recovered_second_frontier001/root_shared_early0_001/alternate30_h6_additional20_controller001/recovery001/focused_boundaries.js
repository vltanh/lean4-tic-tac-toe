async function testH620FocusedBoundaries(u,api,refs,options){
"use strict";options=options||{};
const fixture=options.fixture||api.make(refs,u),packed=options.packed||api.pack(fixture,u),base=packed.transport,observed=fixture.observed,a=u.parse(refs.authority),P=a.prefix,B=u.parse(refs.source_binding),OUT=B.output,cases=[],add=(name,run)=>cases.push({name,run});
const eq=(x,y,m)=>u.ok(u.same(x,y),m);
async function reject(fn,needle){let error=null;try{await fn();}catch(e){error=String(e.message||e);}u.ok(error!==null,"Expected rejection");if(needle)u.ok(error.includes(needle),"Wrong rejection: "+error+" wanted "+needle);return error;}
function changed(name,fn){const path=name==="complete.json"?P+"/complete.json":OUT+"/"+name,value=u.parse(base.captured[path]),t={...base,captured:{...base.captured},filePins:{...base.filePins}};fn(value);t.captured[path]=u.encoded(value);t.filePins[path]=u.rawMeta(u.bytes(t.captured[path]));return t;}
function check(t=base,r=refs,o=observed){return api.check(t,u,r,o);}
async function pipeline(f,p){const d=api.decode(p.log,u,api.makeSHA),m=api.manifest(d,u,f.refs,f.observed),s=await api.stream(d,m,u,api.makeSHA);return api.check(s,u,f.refs,f.observed);}
for(const key of ["run_id","job_id","run_attempt"])for(const [label,value] of [["string",String(B.source[key])],["boolean",true],["zero",0],["negative",-1],["fractional",1.5],["unsafe",9007199254740992]]){
add("reject_"+key+"_"+label,async()=>{const b=u.parse(refs.source_binding);b.source[key]=value;const r={...refs,source_binding:u.encoded(b)};await reject(()=>check(base,r),"Source integer");const d=api.decode("",u,api.makeSHA);await reject(()=>api.manifest(d,u,r,observed),"Source integer");});
}
for(const key of ["run_id","job_id","run_attempt"])add("reject_observed_"+key+"_string",()=>reject(()=>check(base,refs,{...observed,[key]:String(observed[key])}),"Observed original source "+key));
add("failed_driver_compressed_diagnostic",async()=>{
 const f={...fixture,files:{...fixture.files},observed:{...observed,job_conclusion:"failure"}};
 for(const n of [P+"/complete.json",OUT+"/verified.json",OUT+"/default_contract.json"])delete f.files[n];
 const driver=u.parse(f.files[OUT+"/driver_report.json"]);driver.failed=true;driver.complete_source=false;driver.complete_local_H6_controller=false;driver.phases[4].returncode=1;f.files[OUT+"/driver_report.json"]=u.encoded(driver);f.files[OUT+"/failure.txt"]="Synthetic aggregate failure after provisional local descriptors.\n";
 const p=api.pack(f,u,{complete:false}),r=await pipeline(f,p);
 u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&r.sourceCompletionAccepted===false&&r.complete_source===false&&r.complete_local_H6_controller===false,"Failed source cannot admit parent");
 eq(Object.keys(p.transport.filePins).filter(n=>n===P+"/complete.json"||n===OUT+"/verified.json"||n===OUT+"/default_contract.json"),[],"No completed failure exports");
});
add("incomplete_manifest_with_completion_descriptor_rejected",async()=>{const p=api.pack(fixture,u,{complete:false}),d=api.decode(p.log,u,api.makeSHA);await reject(()=>api.manifest(d,u,refs,observed),"Completed descriptor/receipt requires complete claim");});
add("outer_rank_confused_with_free_cells",()=>reject(()=>check(changed("verified.json",v=>v.max_start_remaining=113)),"Exact complete original controller receipt"));
add("pure_rank_confused_with_free_cells",()=>reject(()=>check(changed("fixtures.json",v=>{const f=v.ordinary_fixtures.find(f=>f.role==="direct");u.ok(f,"Direct fixture");f.remaining_path=[109,0];})),"Fixture initial depth"));
add("counter_rank_zero_before_forced_handoff",()=>reject(()=>check(changed("fixtures.json",v=>{const f=v.ordinary_fixtures.find(f=>f.role==="primary009");u.ok(f,"Source009 fixture");f.remaining_path=[0];})),"Fixture initial depth"));
add("Source009_fixture_rebound_to_Source010",()=>reject(()=>check(changed("fixtures.json",v=>{const f=v.ordinary_fixtures.find(f=>f.role==="primary009");u.ok(f,"Source009 fixture");f.role="primary010";})),"Actual planned fixture"));
add("Source010_counter_handoff_omitted",()=>reject(()=>check(changed("fixtures.json",v=>{const f=v.ordinary_fixtures.find(f=>f.role==="primary010");u.ok(f,"Source010 fixture");f.remaining_path=[1];})),"Fixture completed depth"));
add("closed_foreign_fabricated_guard_not_checked",()=>reject(()=>check(changed("verified.json",v=>v.closed_foreign_and_fabricated_states_rejected=false)),"Exact complete original controller receipt"));
add("loaded_module_boundary_not_rechecked",()=>reject(()=>check(changed("verified.json",v=>v.cached_public_phase_boundaries_recheck_loaded_modules=false)),"Exact complete original controller receipt"));
add("nested_exception_runtime_not_restored",()=>reject(()=>check(changed("guards.json",v=>v.runtime_restored_after_nested_exception=false)),"Guard flag"));
add("completed_child_validity_not_required",()=>reject(()=>check(changed("verified.json",v=>v.completed_children_required_in_verifier=false)),"Exact complete original controller receipt"));
add("fresh_explicit_constructor_unchecked",()=>reject(()=>check(changed("default_contract.json",v=>v.actual_explicit_constructor_checked=false)),"Actual strict explicit/no-argument default contract"));
add("missing_original_object_is_diagnostic",()=>{const r=check({...base,allFilesHashChecked:false,missingFiles:[OUT+"/runtime-000.json"]});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted,"Incomplete archive diagnostic only");});
add("unreferenced_original_object_is_diagnostic",()=>{const r=check({...base,unreferencedObjects:["objects/"+"f".repeat(64)+".gz"]});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted,"Unreferenced archive diagnostic only");});
const start=options.start||0,count=options.count===undefined?cases.length-start:options.count;
u.ok(Number.isSafeInteger(start)&&Number.isSafeInteger(count)&&start>=0&&count>=0&&start+count<=cases.length,"Test slice");
if(options.catalog)return cases.map((c,i)=>({number:i,name:c.name}));
const results=[];for(let i=start;i<start+count;i++){await cases[i].run();results.push({number:i,name:cases[i].name,pass:true});}
return u.encoded({format:"O30-H620-FOCUSED-BOUNDARY-TESTS-V1",catalog_count:cases.length,start,executed:results.length,passed:results.length,results,synthetic_only:true,source_outputs_read:false,source_execution_claimed:false,source_completion_claimed:false});
}