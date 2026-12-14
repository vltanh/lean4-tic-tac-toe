async function testH5Quad39_47_59_107Recovery(u,api,refs,options){
"use strict";options=options||{};
const eq=(a,b,m)=>u.ok(u.same(a,b),m),a=u.parse(refs.authority),P=a.prefix,OUT=u.parse(refs.source_binding).output;
const fixture=options.fixture||api.make(refs,u),packed=options.packed||api.pack(fixture,u),base=packed.transport,observed=fixture.observed,results=[];
const accepted="ACCEPT_COMPLETE_PRODUCER_H5_CONTROLLER",check=(t=base,r=refs,o=observed)=>api.check(t,u,r,o);
async function reject(fn,needle){let error=null;try{await fn();}catch(e){error=String(e.message||e);}u.ok(error!==null,"Expected rejection");if(needle)u.ok(error.includes(needle),"Wrong rejection: "+error+" expected "+needle);return error;}
function editRefs(change){const r={...refs};change(r);return r;}
function mutate(name,change){const n=name==="complete.json"?P+"/complete.json":OUT+"/"+name,t={...base,captured:{...base.captured},filePins:{...base.filePins}},v=u.parse(t.captured[n]),before=u.encoded(v);change(v);const raw=u.encoded(v);u.ok(raw!==before,"Substantive mutation required");t.captured[n]=raw;t.filePins[n]=u.rawMeta(u.bytes(raw));return t;}
async function pipeline(f=fixture,p=packed,o=observed){const d=api.decode(p.log,u,api.makeSHA),m=api.manifest(d,u,f.refs,o),s=await api.stream(d,m,u,api.makeSHA);return{decoded:d,plan:m,stream:s,result:api.check(s,u,f.refs,o)};}
const cases=[],add=(name,run)=>cases.push({name,run});
add("complete21_file_four_batch_pipeline",async()=>{const x=await pipeline();u.ok(x.result.status===accepted,"Complete synthetic metadata");eq([x.result.original_files,x.result.static_input_count,x.result.initial_input_count,x.result.receipt_input_count,x.result.explicit_input_count,x.result.default_input_count],[21,599,600,607,608,609],"Exact quad closure");eq([x.result.H5_roots,x.result.X6_interfaces,x.result.geometric_X7_interfaces,x.result.ordinary_fixture_count,x.result.fixture_batches],[4,460,51980,112,4],"Exact quad scope");eq(x.result.fixture_batch_H5_moves,[39,47,59,107],"Ordered four batches");eq(x.result,check(),"Independent stream/direct handoff");});
add("sixty_six_DRAW_plus_forty_six_fixed_OWIN",()=>{const f=api.make(refs,u,{fixture_mode:"DRAW",emptyLogs:true}),p=api.pack(f,u),r=check(p.transport);eq(r.ordinary_fixture_results,{DRAW:66,OWIN:46},"Actual-shaped terminal geometry");eq([r.ordinary_fixture_X_callbacks,r.ordinary_fixture_O_replies],[3966,3900],"Maximum ordinary timing");eq(r.original_files,21,"All files remain with empty logs");});
add("mixed_ordinary_terminal_kinds",()=>{const f=api.make(refs,u,{fixture_mode:"mixed"}),p=api.pack(f,u),r=check(p.transport);eq(r.ordinary_fixture_results,{DRAW:1,OWIN:111},"Both terminal kinds");});
add("empty_log_diagnostic",async()=>{const d=api.decode("",u,api.makeSHA),m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA),r=check(s);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted,"No-manifest diagnostic");});
add("failed_job_never_completes",()=>{const r=check({...base,sourceJobSuccess:false},refs,{...observed,job_conclusion:"failure"});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.complete_source,"Failed original remains diagnostic");});
add("partial_export_never_completes",async()=>{const f={...fixture,files:{...fixture.files}};for(const n of [OUT+"/verified.json",OUT+"/default_contract.json",P+"/complete.json"])delete f.files[n];const p=api.pack(f,u,{complete:false}),x=await pipeline(f,p);u.ok(x.result.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!x.result.complete_local_H5_controller,"Partial output boundary");});
for(const move of [39,47,59,107])add("wrong_fixture_batch_H5_"+move,()=>reject(()=>check(mutate("fixtures"+move+".json",v=>v.fixture_H5_move=move===39?47:39)),"Fixture batch H5 move"));
add("omitted_final_fixture_batch",()=>{const t={...base,filePins:{...base.filePins},captured:{...base.captured}};delete t.filePins[OUT+"/fixtures107.json"];delete t.captured[OUT+"/fixtures107.json"];return reject(()=>check(t),"All21 original files");});
add("legacy_single_fixture_file_rejected",()=>{const t={...base,filePins:{...base.filePins,[OUT+"/fixtures.json"]:u.rawMeta(u.bytes("{}\n"))}};return reject(()=>check(t),"All21 original files");});
add("reordered_batch_ids_rejected",()=>reject(()=>check(mutate("fixtures47.json",v=>v.fixture_ids.reverse())),"Exact fixture batch IDs"));
add("duplicate_batch_record_rejected",()=>reject(()=>check(mutate("fixtures59.json",v=>v.ordinary_fixtures[1]=v.ordinary_fixtures[0])),"Batch fixture record order"));
add("missing_batch_record_rejected",()=>reject(()=>check(mutate("fixtures107.json",v=>v.ordinary_fixtures.pop())),"Exact per-root fixture count"));
add("batch_local_digest_rejected",()=>reject(()=>check(mutate("fixtures39.json",v=>v.fixture_transcript_sha256="0".repeat(64))),"Exact ordinary fixture batch accounting"));
add("batch_aggregate_digest_link_rejected",()=>reject(()=>check(mutate("verified.json",v=>v.fixture_batch_sha256.reverse())),"Exact complete ordinary H5 receipt"));
add("batch_aggregate_count_rejected",()=>reject(()=>check(mutate("verified.json",v=>v.fixture_batches=3)),"Exact complete ordinary H5 receipt"));
add("batch_aggregate_order_rejected",()=>reject(()=>check(mutate("verified.json",v=>v.fixture_batch_H5_moves.reverse())),"Exact complete ordinary H5 receipt"));
add("new184_dependency_raw_changed",()=>reject(()=>check(base,editRefs(r=>r.o30_184_dependency+=" ")),"Exact dependency raw bytes"));
add("new184_receipt_raw_changed",()=>reject(()=>check(base,editRefs(r=>r.o30_184_receipt+=" ")),"Exact accepted child receipt raw bytes"));
add("new184_default_raw_changed",()=>reject(()=>check(base,editRefs(r=>r.o30_184_default+=" ")),"Accepted O30 descriptor raw bytes"));
add("new184_module_missing_from_loaded_union",()=>reject(()=>check(mutate("runtime.json",v=>v.loaded_repository_python=v.loaded_repository_python.filter(n=>n!==a.providers.o30_184.prefix+"/source.py"))),"Actual completed child module loaded"));
add("new184_first_role_count_changed",()=>reject(()=>check(mutate("runtime.json",v=>{v.role_handoffs.o30_184--;v.role_handoffs.o30++;})),"Exact460 actual runtime handoffs"));
add("new184_completed_boundary_drop",()=>reject(()=>check(mutate("verified.json",v=>delete v.completed_child_inputs.o30_184[Object.keys(v.completed_child_inputs.o30_184)[0]])),"Exact complete ordinary H5 receipt"));
add("new_primary006_next_count_changed",()=>reject(()=>check(mutate("geometry.json",v=>v.next_roles.primary006--)),"Exact independently derived geometry output"));
add("runtime_cache_claim_rejected",()=>reject(()=>check(mutate("runtime.json",v=>v.verifier_public_cache_used=true)),"Exact460 actual runtime handoffs"));
add("runtime_strict_hook_false_rejected",()=>reject(()=>check(mutate("runtime.json",v=>v.strict_public_hook_for_each_valid_callback=false)),"Exact460 actual runtime handoffs"));
add("new184_fixture_payload_plan_changed",()=>reject(()=>check(mutate("fixtures39.json",v=>v.ordinary_fixtures.find(p=>p.role==="o30_184").first_child_index++)),"Exact planned fixture first_child_index"));
add("fixed_OWIN_cannot_be_DRAW",()=>reject(()=>check(mutate("fixtures47.json",v=>v.ordinary_fixtures.find(p=>p.counter_case==="OWIN").result="DRAW")),"Actual three-callback counter OWIN"));
add("final_X_win_rejected",()=>reject(()=>check(mutate("fixtures59.json",v=>v.ordinary_fixtures[0].final_x=[0,25,50,75,100])),"Disjoint nonwinning final X"));
add("fixture_adoption_count_rejected",()=>reject(()=>check(mutate("fixtures107.json",v=>v.ordinary_fixtures[0].opaque_child_adoptions++)),"Every actual O reply adopts exact child"));
add("forty_mutation_probes_required",()=>reject(()=>check(mutate("guards.json",v=>v.mutations_rejected_before_public_access=39)),"Exact40 pre-public mutations and ordinary guards"));
add("finite_stage_rank_preserved",()=>reject(()=>check(mutate("verified.json",v=>v.max_start_remaining=115)),"Exact complete ordinary H5 receipt"));
add("all_four_constructor_roots_required",()=>reject(()=>check(mutate("default_contract.json",v=>v.all_H5_roots_and_child_roles_checked=false)),"Fresh actual explicit and default constructors"));
add("default_union_cannot_drop184_input",()=>reject(()=>check(mutate("default_contract.json",v=>delete v.proof_inputs[a.providers.o30_184.prefix+"/complete.json"])),"Fresh actual explicit and default constructors"));
add("phase_name_or_count_rejected",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases.pop())),"Eight successful isolated phases"));
add("fixture_process_deadline_capped",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases.find(p=>p.name==="fixtures107").limit_seconds=631)),"Exact process deadline"));
add("aggregate_RSS_cap_unchanged",()=>reject(()=>check(mutate("performance.json",v=>v.rss_kib=245761)),"Observed RSS bound"));
add("whole_router_claim_rejected",()=>reject(()=>check(mutate("verified.json",v=>v.whole_H5_router_complete=true)),"Exact complete ordinary H5 receipt"));
add("integer_binding_required",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source.run_id=String(b.source.run_id);r.source_binding=u.encoded(b);})),"Numeric original source ID"));
add("pre_output_binding_required",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source_outputs_read=true;r.source_binding=u.encoded(b);})),"Metadata frozen before outputs"));
add("raw_original_text_hash_required",()=>{const t={...base,captured:{...base.captured}};t.captured[OUT+"/fixtures39.json"]+=" ";return reject(()=>check(t),"Every original complete-file hash");});
add("binary_transport_not_permitted",()=>reject(()=>check({...base,binaryBase64:{unexpected:"AA=="}}),"No binary outputs"));
const start=options.start||0,count=options.count===undefined?cases.length-start:options.count;
u.ok(Number.isSafeInteger(start)&&Number.isSafeInteger(count)&&start>=0&&count>=0&&start+count<=cases.length,"Case range");
for(let i=start;i<start+count;i++){const value=await cases[i].run();results.push({index:i,name:cases[i].name,pass:true,...typeof value==="string"?{rejection:value}:{}});}
return u.encoded({format:"H5-QUAD-FOCUSED-SYNTHETIC-TESTS-V1",total_cases:cases.length,selected:results.map(r=>r.index),executed:results.length,passed:results.length,results,source_binding:u.rawMeta(u.bytes(refs.source_binding)),inherited_full_suite_not_rerun:true,accepted_baseline_receiver:"e1b7a0e2124fa5c45f55c977c9cbdcad0ee31235",actual_source_outputs_read:false,synthetic_metadata_only:true,Python_or_native_execution:false});
}