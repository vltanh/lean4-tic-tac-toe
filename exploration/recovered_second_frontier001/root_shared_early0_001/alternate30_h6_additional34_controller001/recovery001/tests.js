async function testH634Recovery(u,api,refs,options){
"use strict";options=options||{};
const eq=(a,b,m)=>u.ok(u.same(a,b),m),a=u.parse(refs.authority),P=a.prefix,binding=u.parse(refs.source_binding),OUT=binding.output;
const fixture=options.fixture||api.make(refs,u),packed=options.packed||api.pack(fixture,u),base=packed.transport,observed=fixture.observed;
const STATUS="ACCEPT_COMPLETE_PRODUCER_H634_CONTROLLER",cases=[],add=(name,run)=>cases.push({name,run});
function check(t=base,r=refs,o=observed){return api.check(t,u,r,o);}
async function reject(fn,needle){let error=null;try{await fn();}catch(e){error=String(e.message||e);}u.ok(error!==null,"Expected rejection");if(needle)u.ok(error.includes(needle),"Wrong rejection: "+error+" expected "+needle);return error;}
function mutate(name,change){const path=name==="complete.json"?P+"/complete.json":OUT+"/"+name,t={...base,captured:{...base.captured},filePins:{...base.filePins}},value=u.parse(t.captured[path]);change(value);const raw=u.encoded(value);t.captured[path]=raw;t.filePins[path]=u.rawMeta(u.bytes(raw));return t;}
function editRefs(change){const r={...refs,dependencies:{...refs.dependencies}};change(r);return r;}
async function pipeline(f=fixture,p=packed){const d=api.decode(p.log,u,api.makeSHA),m=api.manifest(d,u,f.refs,f.observed),s=await api.stream(d,m,u,api.makeSHA);return api.check(s,u,f.refs,f.observed);}
add("complete_15_file_compressed_pipeline",async()=>{const r=await pipeline();u.ok(r.status===STATUS,"Complete synthetic pipeline");eq([r.roots,r.interfaces,r.original_files,r.child_union_count,r.static_input_count,r.initial_input_count,r.receipt_input_count,r.explicit_input_count,r.default_input_count],[34,3842,15,468,493,494,498,499,500],"Exact scope and thirteen-child closures");eq(r,check(),"Stream and metadata consumer agree");eq([r.finite_nodes,r.finite_callbacks,r.finite_terminals,r.finite_pure_terminals,r.finite_OWIN_terminals],[4,444,444,444,0],"Exact finite census");});
add("all_DRAW_fullplays_remain_honest",()=>{const f=api.make(refs,u,{allDraw:true}),p=api.pack(f,u),r=check(p.transport);eq(r.ordinary_terminal_counts,{DRAW:24},"No invented fixture OWIN");});
add("zero_byte_five_logs_complete_pipeline",async()=>{const f=api.make(refs,u,{emptyLogs:true}),p=api.pack(f,u),r=await pipeline(f,p);u.ok(r.status===STATUS&&r.original_gzip_objects===10,"Ten nonempty text objects with five empty logs");});
add("empty_log_diagnostic",async()=>{const d=api.decode("",u,api.makeSHA),m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA),r=check(s);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted&&r.original_log.bytes===0,"No-output diagnostics");});
add("accepted_Source008_dependency_bytes_changed",()=>reject(()=>check(base,editRefs(r=>r.dependencies.primary008+=" ")),"Dependency bytes primary008"));
add("accepted_Source008_dependency_missing",()=>reject(()=>check(base,editRefs(r=>delete r.dependencies.primary008)),"Thirteen exact raw dependency records"));
add("missing_only_runtime_batch",()=>{const t={...base,filePins:{...base.filePins}};delete t.filePins[OUT+"/runtime-000.json"];return reject(()=>check(t),"All15 original files");});
add("wrong_runtime_Source008_handoffs",()=>reject(()=>check(mutate("runtime-000.json",v=>v.role_handoffs.primary008--)),"Exact runtime batch"));
add("wrong_runtime_counter_count",()=>reject(()=>check(mutate("runtime-000.json",v=>v.forced_counter_handoffs--)),"Exact runtime batch"));
add("wrong_runtime_depth_histogram",()=>reject(()=>check(mutate("runtime-000.json",v=>{v.reply_remaining_counts["0"]--;v.reply_remaining_counts["1"]++;})),"Exact per-batch inherited"));
add("cache_scope_overclaim",()=>reject(()=>check(mutate("runtime-000.json",v=>v.strict_rehash_at_every_runtime_callback=true)),"Honest cached/sampled"));
add("invented_primary005_interface",()=>reject(()=>check(mutate("runtime-000.json",v=>v.role_handoffs.primary005=1)),"Exact runtime batch"));
add("missing_finite26_entry",()=>reject(()=>check(mutate("fixtures.json",v=>v.reachable_finite_entries=v.reachable_finite_entries.filter(e=>e.H7_index!==317))),"All4 exact reachable"));
add("wrong_finite_callback_count",()=>reject(()=>check(mutate("fixtures.json",v=>v.finite_callbacks--)),"Exact exhaustive finite census"));
add("invented_depth2_runtime_count",()=>reject(()=>check(mutate("runtime-000.json",v=>v.reply_remaining_counts["2"]=1)),"Exact per-batch inherited"));
add("wrong_finite26_fixture_index",()=>reject(()=>check(mutate("fixtures.json",v=>{const f=v.ordinary_fixtures.find(f=>f.H7_index===317);u.ok(f,"Finite26 fixture");f.H7_index=847;})),"Actual planned fixture"));
add("wrong_fixture_initial_rank",()=>reject(()=>check(mutate("fixtures.json",v=>{const f=v.ordinary_fixtures.find(f=>f.remaining_path.length===2);f.remaining_path=[0];})),"Fixture initial depth"));
add("premature_DRAW",()=>reject(()=>check(mutate("fixtures.json",v=>{v.ordinary_fixtures[0].result="DRAW";v.ordinary_fixtures[0].calls=56;})),"Actual ordinary terminal timing"));
add("OWIN_after_board_full",()=>reject(()=>check(mutate("fixtures.json",v=>{v.ordinary_fixtures[0].result="OWIN";v.ordinary_fixtures[0].calls=57;})),"Actual ordinary terminal timing"));
add("fixture_payload_identity_unchecked",()=>reject(()=>check(mutate("fixtures.json",v=>v.all_child_payload_identities_preserved=false)),"Fixture guard"));
add("wrong_mutation_count",()=>reject(()=>check(mutate("guards.json",v=>v.mutation_rejection_count--)),"Guard exact counts"));
add("unreached_role_substituted_for_Source008_guards",()=>reject(()=>check(mutate("guards.json",v=>{u.ok(v.mutation_rejections.some(s=>s.startsWith("primary008:")),"Reached Source008 guard");v.mutation_rejections=v.mutation_rejections.map(s=>s.replace(/^primary008:/,"primary005:"));})),"All40 pre-public"));
add("Source008_loaded_module_omitted",()=>reject(()=>check(mutate("guards.json",v=>{const p=a.providers.primary008.prefix+"/"+a.providers.primary008.module+".py";u.ok(v.loaded_repository_python.includes(p),"Loaded Source008 module");v.loaded_repository_python=v.loaded_repository_python.filter(x=>x!==p);})),"Every actual role entry module loaded"));
add("Source008_boundary_omitted_from_complete_receipt",()=>reject(()=>check(mutate("verified.json",v=>delete v.completed_child_inputs.primary008)),"Exact complete original controller receipt"));
add("default_closure_missing_Source008_file",()=>reject(()=>check(mutate("default_contract.json",v=>{const p=a.providers.primary008.prefix+"/"+a.providers.primary008.module+".py";u.ok(Object.hasOwn(v.proof_inputs,p),"Default includes Source008");delete v.proof_inputs[p];})),"Actual strict explicit/no-argument default contract"));
add("fresh_default_constructor_unchecked",()=>reject(()=>check(mutate("default_contract.json",v=>v.actual_no_argument_constructor_checked=false)),"Actual strict explicit/no-argument default contract"));
add("RSS_cap_exceeded",()=>reject(()=>check(mutate("performance.json",v=>v.rss_kib=245761)),"Resident-memory cap"));
add("failed_process_rejected",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[1].returncode=1)),"Original phase success"));
add("missing_isolated_phase",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases.splice(1,1))),"All5 isolated"));
add("unreaped_child_rejected",()=>reject(()=>check(mutate("driver_report.json",v=>v.unreaped_children=[123])),"No unreaped child"));
add("failed_observed_source_diagnostic",()=>{const r=check({...base,sourceJobSuccess:false},refs,{...observed,job_conclusion:"failure"});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted&&r.diagnostics.includes("original_job_not_success"),"A failed source cannot complete");});
add("manifest_incomplete_diagnostic",()=>{const r=check({...base,manifestClaimsComplete:false});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted,"Incomplete transport cannot complete");});
add("strict_stderr_interleaving_rejected",()=>{const at=packed.log.indexOf("\n")+1;return reject(()=>api.decode(packed.log.slice(0,at)+"Traceback: synthetic interleaving\n"+packed.log.slice(at),u,api.makeSHA));});
add("raw_file_hash_mismatch",()=>{const t={...base,captured:{...base.captured}};t.captured[OUT+"/runtime-000.json"]+=" ";return reject(()=>check(t),"Every complete original file hash");});
add("source_binding_string_ID_rejected",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source.run_id=String(b.source.run_id);r.source_binding=u.encoded(b);})),"Source integer"));
add("zero_depth2_key_rejected",()=>reject(()=>check(mutate("runtime-000.json",v=>v.reply_remaining_counts["2"]=0)),"Exact per-batch inherited"));
add("unreached_Source007_interface_rejected",()=>reject(()=>check(mutate("runtime-000.json",v=>v.role_handoffs.primary007=1)),"Exact runtime batch"));
add("same_size_wrong_Source008_dependency_rejected",()=>reject(()=>check(base,editRefs(r=>r.dependencies.primary008=r.dependencies.primary007)),"Dependency bytes primary008"));
add("old_52_workflow_binding_rejected",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source.workflow_path=".github/workflows/alternate30_h6_additional52_controller001.yml";r.source_binding=u.encoded(b);})),"Source workflow/head"));
const start=options.start||0,count=options.count===undefined?cases.length-start:options.count;u.ok(Number.isInteger(start)&&Number.isInteger(count)&&start>=0&&count>=0&&start+count<=cases.length,"Test slice");
if(options.catalog)return cases.map((c,i)=>({number:i,name:c.name}));
const results=[];for(let i=start;i<start+count;i++){await cases[i].run();results.push({number:i,name:cases[i].name,pass:true});}
return u.encoded({format:"O30-H634-FOCUSED-SYNTHETIC-TESTS-V1",source_binding:u.rawMeta(u.bytes(refs.source_binding)),catalog_count:cases.length,start,executed:results.length,passed:results.length,results,synthetic_metadata_only:true,actual_source_outputs_read:false,Python_or_native_execution:false,child_certificates_replayed:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false});
}