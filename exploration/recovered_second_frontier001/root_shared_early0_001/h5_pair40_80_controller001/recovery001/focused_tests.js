async function testH5Pair4080Recovery(u,api,refs,options){
"use strict";options=options||{};
const eq=(a,b,m)=>u.ok(u.same(a,b),m),a=u.parse(refs.authority),P=a.prefix,OUT=u.parse(refs.source_binding).output;
const fixture=options.fixture||api.make(refs,u),packed=options.packed||api.pack(fixture,u),base=packed.transport,observed=fixture.observed,results=[],cases=[];
const accepted="ACCEPT_COMPLETE_PRODUCER_H5_CONTROLLER",check=(t=base,r=refs,o=observed)=>api.check(t,u,r,o),add=(name,run)=>cases.push({name,run});
async function reject(fn,needle){let error=null;try{await fn();}catch(e){error=String(e.message||e);}u.ok(error!==null,"Expected rejection");if(needle)u.ok(error.includes(needle),"Wrong rejection: "+error+" expected "+needle);return error;}
function editRefs(change){const r={...refs};change(r);return r;}
function mutate(name,change){const n=name==="complete.json"?P+"/complete.json":OUT+"/"+name,t={...base,captured:{...base.captured},filePins:{...base.filePins}},v=u.parse(t.captured[n]),before=u.encoded(v);change(v);const raw=u.encoded(v);u.ok(raw!==before,"Substantive mutation required");t.captured[n]=raw;t.filePins[n]=u.rawMeta(u.bytes(raw));return t;}
function fixtureMutation(id,change){return mutate("fixtures"+String(Math.floor(id/23)).padStart(3,"0")+".json",v=>{const p=v.ordinary_fixtures.find(p=>p.id===id);u.ok(p,"Exact fixture ID");change(p);});}
async function pipeline(f=fixture,p=packed,o=observed){const d=api.decode(p.log,u,api.makeSHA),m=api.manifest(d,u,f.refs,o),s=await api.stream(d,m,u,api.makeSHA);return api.check(s,u,f.refs,o);}
add("complete21_file_four23_batch_pipeline",async()=>{const r=await pipeline();u.ok(r.status===accepted,"Complete synthetic metadata");eq([r.original_files,r.H5_roots,r.X6_interfaces,r.geometric_X7_interfaces,r.ordinary_fixture_count],[21,2,230,25990,92],"Exact local scope");eq([r.static_input_count,r.initial_input_count,r.receipt_input_count,r.explicit_input_count,r.default_input_count],[655,656,663,664,665],"Exact closure");eq(r.fixture_batch_H5_moves,[40,40,80,80],"Four ordered process batches");eq(r,check(),"Streamed and direct consumers agree");});
add("fifty_four_DRAW_plus_thirty_eight_fixed_OWIN",()=>{const f=api.make(refs,u,{fixture_mode:"DRAW",emptyLogs:true}),p=api.pack(f,u),r=check(p.transport);eq(r.ordinary_fixture_results,{DRAW:54,OWIN:38},"Only eligible paths draw");eq([r.ordinary_fixture_X_callbacks,r.ordinary_fixture_O_replies,r.original_gzip_objects],[3250,3196,13],"Full-board timing and eight empty logs");});
add("mixed_ordinary_terminal_kinds",()=>{const f=api.make(refs,u,{fixture_mode:"mixed"}),p=api.pack(f,u),r=check(p.transport);eq(r.ordinary_fixture_results,{DRAW:1,OWIN:91},"One eligible DRAW");});
add("empty_log_diagnostic",async()=>{const d=api.decode("",u,api.makeSHA),m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA),r=check(s);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted,"No-manifest diagnostic");});
add("failed_original_job_never_completes",()=>{const r=check({...base,sourceJobSuccess:false},refs,{...observed,job_conclusion:"failure"});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.complete_source,"Failed source remains diagnostic");});
add("partial_manifest_never_completes",()=>{const r=check({...base,manifestClaimsComplete:false});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.complete_source,"Partial source remains diagnostic");});
add("accepted52_dependency_raw_change",()=>reject(()=>check(base,editRefs(r=>r.o30_52_dependency+=" ")),"Exact dependency raw bytes"));
add("accepted52_receipt_raw_change",()=>reject(()=>check(base,editRefs(r=>r.o30_52_receipt+=" ")),"Exact accepted child receipt raw bytes"));
add("accepted52_default_raw_change",()=>reject(()=>check(base,editRefs(r=>r.o30_52_default+=" ")),"Accepted O30 descriptor raw bytes"));
add("accepted52_module_missing",()=>reject(()=>check(mutate("runtime.json",v=>v.loaded_repository_python=v.loaded_repository_python.filter(n=>n!==a.providers.o30_52.prefix+"/source.py"))),"Actual completed child module loaded"));
add("accepted52_role_misrouted",()=>reject(()=>check(mutate("runtime.json",v=>{v.role_handoffs.o30_52--;v.role_handoffs.o30_3100++;})),"Exact230 actual runtime handoffs"));
add("same_root_second_batch_number_wrong",()=>reject(()=>check(mutate("fixtures001.json",v=>v.fixture_batch_number=0)),"Fixture batch number"));
add("second_root_batch_move_wrong",()=>reject(()=>check(mutate("fixtures002.json",v=>v.fixture_H5_move=40)),"Fixture batch H5 move"));
add("duplicate_batch_ID_range",()=>reject(()=>check(mutate("fixtures001.json",v=>v.fixture_ids=v.fixture_ids.map(n=>n-23))),"Exact fixture batch IDs"));
add("omitted_nested_fixture_row",()=>reject(()=>check(mutate("fixtures003.json",v=>v.ordinary_fixtures.pop())),"Exactly23 fixtures per process"));
add("nested_finite_reply_changed",()=>reject(()=>check(fixtureMutation(10,v=>v.finite_O_replies[2]=100)),"Exact issued finite O replies"));
add("nested_finite_depth_does_not_decrease",()=>reject(()=>check(fixtureMutation(42,v=>v.finite_remaining_path=[2,2,0])),"Exact finite depth path"));
add("nested_finite_reply_omitted",()=>reject(()=>check(fixtureMutation(56,v=>v.finite_O_replies.pop())),"Exact issued finite O replies"));
add("nested_finite_prefix_spliced",()=>reject(()=>check(fixtureMutation(88,v=>v.prefix_X_moves[2]=10)),"Exact planned fixture prefix_X_moves"));
add("finite_OWIN_cannot_be_DRAW",()=>reject(()=>check(fixtureMutation(12,v=>v.result="DRAW")),"Four-callback finite OWIN"));
add("finite_OWIN_cannot_stop_after_three_callbacks",()=>reject(()=>check(fixtureMutation(44,v=>v.X_callbacks=3)),"All pinned prefix calls occurred"));
add("final_O_must_keep_nested_reply",()=>reject(()=>check(fixtureMutation(10,v=>v.final_o=v.final_o.filter(q=>q!==v.finite_O_replies[2]))),"Final O extends every finite reply"));
add("ordinary_state_cannot_carry_finite_observations",()=>reject(()=>check(fixtureMutation(0,v=>v.finite_remaining_path=[2,1,0])),"Exact finite depth path"));
add("all_four_finite_routes_required",()=>reject(()=>check(mutate("verified.json",v=>v.nested_finite_route_instances=3)),"Exact complete ordinary H5 receipt"));
add("finite_transcript_must_match_all_twelve_records",()=>reject(()=>check(mutate("verified.json",v=>v.finite_fixture_transcript_sha256="0".repeat(64))),"Exact complete ordinary H5 receipt"));
add("nested_prefix_completion_flag_required",()=>reject(()=>check(mutate("verified.json",v=>v.all_nested_finite_prefixes_checked=false)),"Exact complete ordinary H5 receipt"));
add("foreign_wait_must_not_retain_family",()=>reject(()=>check(mutate("guards.json",v=>v.foreign_wait_has_no_family_reference=false)),"Exact64 pre-public mutations and ordinary guards"));
add("foreign_constructor_must_be_released_first",()=>reject(()=>check(mutate("guards.json",v=>v.foreign_constructor_sequenced_before_active=false)),"Exact64 pre-public mutations and ordinary guards"));
add("all_sixty_four_mutations_required",()=>reject(()=>check(mutate("guards.json",v=>v.mutations_rejected_before_public_access=48)),"Exact64 pre-public mutations and ordinary guards"));
add("strict_hook_cannot_be_relabelled_cached",()=>reject(()=>check(mutate("runtime.json",v=>v.verifier_public_cache_used=true)),"Exact230 actual runtime handoffs"));
add("RSS_cap_unchanged",()=>reject(()=>check(mutate("performance.json",v=>v.rss_kib=245761)),"Observed RSS bound"));
add("late_aggregate_failure_rejected",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[7].returncode=1)),"Original phase succeeded"));
add("unreaped_process_rejected",()=>reject(()=>check(mutate("driver_report.json",v=>v.unreaped_children=[123])),"No unreaped children"));
add("last_fixture_file_required",()=>{const t={...base,filePins:{...base.filePins},captured:{...base.captured}};delete t.filePins[OUT+"/fixtures003.json"];delete t.captured[OUT+"/fixtures003.json"];return reject(()=>check(t),"All21 original files");});
add("default_cannot_drop_new52_input",()=>reject(()=>check(mutate("default_contract.json",v=>delete v.proof_inputs[a.providers.o30_52.prefix+"/complete.json"])),"Fresh actual explicit and default constructors"));
add("default_cannot_use_old609_count",()=>reject(()=>check(mutate("performance.json",v=>v.default_proof_inputs=609)),"Fresh default boundary performance"));
add("pre_output_binding_required",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source_outputs_read=true;r.source_binding=u.encoded(b);})),"Metadata frozen before outputs"));
add("numeric_source_identity_required",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source.run_id=String(b.source.run_id);r.source_binding=u.encoded(b);})),"Numeric original source ID"));
add("stderr_interleaving_still_rejected",()=>{const n=packed.log.indexOf("\n");const interrupted=packed.log.slice(0,n+1)+"Traceback: synthetic interruption\n"+packed.log.slice(n+1);return reject(()=>api.decode(interrupted,u,api.makeSHA),"Chunk outside durable envelope");});
add("chunk_outside_envelope_rejected",()=>reject(()=>api.decode("H5_PAIR40_80_DURABLE_CHUNK 0 QQ==\n",u,api.makeSHA),"Chunk outside durable envelope"));
add("raw_file_text_hash_required",()=>{const t={...base,captured:{...base.captured}};t.captured[OUT+"/fixtures003.json"]+=" ";return reject(()=>check(t),"Every original complete-file hash");});
add("no_whole_router_or_opening_claim",()=>reject(()=>check(mutate("verified.json",v=>v.whole_H5_router_complete=true)),"Exact complete ordinary H5 receipt"));
const selected=options.indices||Array.from({length:options.count===undefined?cases.length-(options.start||0):options.count},(_,i)=>(options.start||0)+i);
u.ok(selected.every(i=>Number.isSafeInteger(i)&&i>=0&&i<cases.length)&&new Set(selected).size===selected.length,"Distinct bounded case selection");
if(options.list)return cases.map((v,i)=>({index:i,name:v.name}));
for(const i of selected){const value=await cases[i].run();results.push({index:i,name:cases[i].name,pass:true,...typeof value==="string"?{rejection:value}:{}});}
return u.encoded({format:"H5-PAIR40-80-FOCUSED-SYNTHETIC-TESTS-V1",total_cases:cases.length,selected,executed:results.length,passed:results.length,results,source_binding:u.rawMeta(u.bytes(refs.source_binding)),source_outputs_read:false,synthetic_metadata_only:true,ordinary_paths_executed:false,Python_or_native_execution:false,inherited_full_suite_not_rerun:true});
}