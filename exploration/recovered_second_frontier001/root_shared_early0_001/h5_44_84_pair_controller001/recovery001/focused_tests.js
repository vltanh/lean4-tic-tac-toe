async function testH54484PairRecovery(u,api,refs,options){
"use strict";options=options||{};
const eq=(a,b,m)=>u.ok(u.same(a,b),m),authority=u.parse(refs.authority),P=authority.prefix,OUT=u.parse(refs.source_binding).output,plan=u.parse(refs.fixture_plan);
const fixture=options.fixture||api.make(refs,u),packed=options.packed||api.pack(fixture,u),base=packed.transport,observed=fixture.observed,cases=[],results=[],accepted="ACCEPT_COMPLETE_PRODUCER_H5_CONTROLLER";
const check=(t=base,r=refs,o=observed)=>api.check(t,u,r,o),add=(name,run)=>cases.push({name,run});
async function reject(fn,needle){let error=null;try{await fn();}catch(e){error=String(e.message||e);}u.ok(error!==null,"Expected focused rejection");if(needle)u.ok(error.includes(needle),"Wrong rejection: "+error+" expected "+needle);return error;}
function mutate(name,change){const n=name==="complete.json"?P+"/complete.json":OUT+"/"+name,t={...base,captured:{...base.captured},filePins:{...base.filePins}},v=u.parse(t.captured[n]),before=u.encoded(v);change(v);const raw=u.encoded(v);u.ok(raw!==before,"Substantive mutation");t.captured[n]=raw;t.filePins[n]=u.rawMeta(u.bytes(raw));return t;}
function fixtureMutation(id,change){const batch=plan.fixture_batches.find(b=>b.row_ids.includes(id));u.ok(batch,"Exact planned fixture ID");return mutate(batch.phase+".json",v=>{const row=v.ordinary_fixtures.find(p=>p.id===id);u.ok(row,"Fixture exists");change(row);});}
async function pipeline(f=fixture,p=packed,o=f.observed){const d=api.decode(p.log,u,api.makeSHA),m=api.manifest(d,u,f.refs,o),s=await api.stream(d,m,u,api.makeSHA);const r=api.check(s,u,f.refs,o);if(options.onPipeline)await options.onPipeline(r,f,p,s);return r;}
function compact(r){return{status:r.status,original_files:r.original_files,original_raw_bytes:r.original_raw_bytes,original_gzip_bytes:r.original_gzip_bytes,original_gzip_objects:r.original_gzip_objects,fixture_results:r.ordinary_fixture_results,default_inputs:r.default_input_count,X_callbacks:r.ordinary_fixture_X_callbacks,O_replies:r.ordinary_fixture_O_replies};}
add("complete_compressed21_file8_phase_pipeline",async()=>{
 const r=await pipeline();u.ok(r.status===accepted,"Complete compressed synthetic pipeline");eq([r.original_files,r.H5_roots,r.X6_interfaces,r.geometric_X7_interfaces,r.ordinary_fixture_count,r.fixture_batches],[21,2,230,25990,50,4],"Exact local scope");eq([r.static_input_count,r.initial_input_count,r.receipt_input_count,r.explicit_input_count,r.default_input_count],[520,521,528,529,530],"Exact closure");eq([r.max_start_remaining,r.rank_after_first_O6],[115,113],"Actual outer ranks");eq(r,check(),"Full streamed and direct consumers agree");return compact(r);
});
add("36_DRAW_and14_fixed_OWIN_compressed_pipeline",async()=>{
 const f=api.make(refs,u,{fixture_mode:"DRAW",emptyLogs:true}),p=api.pack(f,u),r=await pipeline(f,p);
 eq(r.ordinary_fixture_results,{DRAW:36,OWIN:14},"All eligible full-board DRAWs and fixed prefix wins");eq(r.ordinary_fixture_X_callbacks-r.ordinary_fixture_O_replies,36,"Exactly one final X-only call per DRAW");
 u.ok(r.original_files===21&&r.original_gzip_objects===13&&r.original_gzip_bytes<=4194304,"Empty phase logs remain complete files");return compact(r);
});
add("no_manifest_remains_diagnostic",async()=>{const d=api.decode("",u,api.makeSHA),m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA),r=check(s);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted,"No-manifest diagnostic");});
add("failed_original_job_remains_diagnostic",()=>{const r=check({...base,sourceJobSuccess:false},refs,{...observed,job_conclusion:"failure"});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.complete_source,"Failed source diagnostic");});
add("incomplete_manifest_remains_diagnostic",()=>{const r=check({...base,manifestClaimsComplete:false});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.complete_source,"Incomplete source diagnostic");});
add("missing_file_transport_remains_diagnostic",()=>{const r=check({...base,allFilesHashChecked:false,missingFiles:[OUT+"/guards.json"]});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.complete_source,"Missing source diagnostic");});
add("unreferenced_original_object_remains_diagnostic",()=>{const r=check({...base,unreferencedObjects:["objects/"+"0".repeat(64)+".gz"]});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.complete_source,"Unreferenced source diagnostic");});
for(const role of ["shared9","family44"])for(const [suffix,needle]of [["dependency","Exact dependency raw bytes"],["receipt","Exact accepted child receipt raw bytes"],["default","Accepted descriptor raw bytes"]]){const key=role+"_"+suffix;add(key+"_bytes_changed",()=>reject(()=>check(base,{...refs,[key]:refs[key]+" "}),needle));}
for(const role of ["shared9","family44"]){
 add(role+"_module_missing",()=>reject(()=>check(mutate("runtime.json",v=>v.loaded_repository_python=v.loaded_repository_python.filter(n=>n!==authority.providers[role].prefix+"/source.py"))),"Actual completed child module loaded"));
 add(role+"_child_rank_changed_to_finite",()=>reject(()=>check(mutate("runtime.json",v=>v.child_rank_semantics[role]="finite_stage_then_pure")),"Exact230 actual runtime handoffs"));
 add(role+"_handoff_count_missing_one",()=>reject(()=>check(mutate("runtime.json",v=>{v.role_handoffs[role]--;v.role_handoffs.o30++;})),"Exact230 actual runtime handoffs"));
}
add("family44_dependency_substituted_by_shared9",()=>reject(()=>check(base,{...refs,family44_dependency:refs.shared9_dependency}),"Exact dependency raw bytes"));
add("shared9_dependency_substituted_by_family44",()=>reject(()=>check(base,{...refs,shared9_dependency:refs.family44_dependency}),"Exact dependency raw bytes"));
add("old_four_stage_outer_rank_rejected",()=>reject(()=>check(mutate("runtime.json",v=>v.max_start_remaining=4)),"Exact230 actual runtime handoffs"));
add("child_rank_substituted_for_outer_rank",()=>reject(()=>check(mutate("runtime.json",v=>v.rank_after_first_O6=3)),"Exact230 actual runtime handoffs"));
add("fixed_child_rank_changed_to_actual",()=>reject(()=>check(mutate("runtime.json",v=>v.child_rank_semantics.o30="actual_free_cells")),"Exact230 actual runtime handoffs"));
add("unselected_H5_root_substituted",()=>reject(()=>check(mutate("geometry.json",v=>v.frame.selected_X5[1]=79)),"Exact independently derived geometry output"));
add("family44_acceptance_marked_pending",()=>reject(()=>check(mutate("geometry.json",v=>v.family44_acceptance_pending=true)),"Exact independently derived geometry output"));
add("excluded_provider_admitted",()=>reject(()=>check(mutate("geometry.json",v=>v.no_362_184_52_or_34_provider=false)),"Exact independently derived geometry output"));
add("batch003_H5_scope_changed",()=>reject(()=>check(mutate("fixtures003.json",v=>v.fixture_H5_move=44)),"Fixture batch H5 move"));
add("batch003_last_early_row_omitted",()=>reject(()=>check(mutate("fixtures003.json",v=>v.ordinary_fixtures.pop())),"Exact fixtures per process"));
add("same_root_second_batch_IDs_duplicated",()=>reject(()=>check(mutate("fixtures001.json",v=>v.fixture_ids=[0,1,2,3,4])),"Exact fixture batch IDs"));
for(const root of [44,84])for(const move of [20,100]){
 const pick=scenario=>{const p=plan.rows.find(p=>p.H5_move===root&&p.X6_move===move&&p.scenario===scenario);u.ok(p,"Exact early fixture selected");return p.id;},id=pick("early_direct"),p=plan.rows[id],tag=p.role+"_"+root+"_"+move;
 add(tag+"_wrong_provider_family",()=>reject(()=>check(fixtureMutation(id,v=>v.early_prefix_contract.family_value=p.role==="family44"?84:44)),"Exact planned fixture early_prefix_contract"));
 add(tag+"_projection_swapped",()=>reject(()=>check(fixtureMutation(id,v=>v.early_prefix_contract.projection=move===20?"xy":"canonical")),"Exact planned fixture early_prefix_contract"));
 add(tag+"_role_substituted",()=>reject(()=>check(fixtureMutation(id,v=>v.role=p.role==="family44"?"shared9":"family44")),"Exact planned fixture role"));
 add(tag+"_pending_child_kind_spliced",()=>reject(()=>check(fixtureMutation(pick("early_pending_forced"),v=>v.observed_prefix_child_kinds[2]="counter")),"Exact observed early child kinds"));
 add(tag+"_virtual_reply_substituted_for_actual",()=>reject(()=>check(fixtureMutation(pick("early_pending_forced"),v=>v.observed_prefix_O_replies[3]=(v.observed_prefix_O_replies[3]+1)%125)),"Exact observed early O replies"));
 add(tag+"_pending_OWIN_stops_early",()=>reject(()=>check(fixtureMutation(pick("early_pending_OWIN"),v=>v.X_callbacks=3)),"All pinned prefix calls occurred"));
 add(tag+"_actual_rank_semantics_replaced",()=>reject(()=>check(fixtureMutation(id,v=>v.child_rank_semantics="finite_stage_then_pure")),"Outer and child rank semantics stay separate"));
}
add("fixture_outer_rank_semantics_legacy",()=>reject(()=>check(fixtureMutation(0,v=>v.rank_semantics="finite_stage_then_pure")),"Outer and child rank semantics stay separate"));
add("unreachable_finite26_role_injected",()=>reject(()=>check(fixtureMutation(0,v=>v.H7_role="finite26")),"Exact planned fixture H7_role"));
add("unreachable_finite_entry_pin_injected",()=>reject(()=>check(fixtureMutation(0,v=>v.finite_entry_pin={bytes:1,sha256:"0".repeat(64)})),"Exact planned fixture finite_entry_pin"));
add("unreachable_finite_rank_injected",()=>reject(()=>check(fixtureMutation(0,v=>v.finite_remaining_path=[2,1,0])),"Exact finite depth path"));
add("unreachable_finite_O_reply_injected",()=>reject(()=>check(fixtureMutation(0,v=>v.finite_O_replies=[32])),"Exact issued finite O replies"));
add("finite_route_count_injected",()=>reject(()=>check(mutate("verified.json",v=>v.finite_route_instances=1)),"Exact complete ordinary H5 receipt"));
add("finite_H7_index_injected",()=>reject(()=>check(mutate("verified.json",v=>v.finite_H7_indices.push(240463))),"Exact complete ordinary H5 receipt"));
add("two_H5_completion_scope_reduced",()=>reject(()=>check(mutate("verified.json",v=>v.runtime_H5_starts=1)),"Exact complete ordinary H5 receipt"));
add("whole_router_scope_overclaimed",()=>reject(()=>check(mutate("verified.json",v=>v.whole_H5_router_complete=true)),"Exact complete ordinary H5 receipt"));
add("mutation107_guard_reduced",()=>reject(()=>check(mutate("guards.json",v=>v.mutations_rejected_before_public_access=106)),"Exact107 pre-public mutations"));
add("early_projection_guard_reduced",()=>reject(()=>check(mutate("guards.json",v=>v.early_state_projections_checked=3)),"Exact107 pre-public mutations"));
add("finite_payload_state_injected",()=>reject(()=>check(mutate("guards.json",v=>v.finite_payload_states_checked=1)),"Exact107 pre-public mutations"));
add("family44_premature_DRAW_role_omitted",()=>reject(()=>check(mutate("guards.json",v=>v.premature_DRAW_child_roles.pop())),"Exact107 pre-public mutations"));
add("premature_DRAW_projection_omitted",()=>reject(()=>check(mutate("guards.json",v=>v.premature_DRAW_projections_checked=4)),"Exact107 pre-public mutations"));
const flags=["all_start_boards_and_O5_legal","all_legal_X6_interfaces_checked","all_earlier_terminals_checked","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception","completed_children_required_in_verifier","ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected","all_role_hooks_authenticated","full_board_DRAW_guard_checked","fresh_explicit_and_default_constructors_checked","actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked","early_virtual_descendant_seals_checked","shared_family_identity_checked","all_reachable_finite_prefixes_checked","sequential_closed_family_disposal_checked","failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"];
for(const flag of flags)for(const mode of ["missing","false"])add("verified_"+flag+"_"+mode,()=>reject(()=>check(mutate("verified.json",v=>{if(mode==="missing")delete v[flag];else v[flag]=false;})),"Exact complete ordinary H5 receipt"));
for(const flag of ["failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"])for(const mode of ["missing","false"])add("default_contract_"+flag+"_"+mode,()=>reject(()=>check(mutate("default_contract.json",v=>{if(mode==="missing")delete v[flag];else v[flag]=false;})),"Fresh actual explicit and default constructors"));
add("real_no_argument_default_not_checked",()=>reject(()=>check(mutate("default_contract.json",v=>v.real_no_argument_constructor_passed=false)),"Fresh actual explicit and default constructors"));
add("real_explicit_constructor_not_checked",()=>reject(()=>check(mutate("default_contract.json",v=>v.real_explicit_constructor_passed=false)),"Fresh actual explicit and default constructors"));
add("five_role_constructor_scope_flag_missing",()=>reject(()=>check(mutate("default_contract.json",v=>delete v.all_H5_roots_and_child_roles_checked)),"Fresh actual explicit and default constructors"));
add("default530_boundary_premise_omitted",()=>reject(()=>check(mutate("default_contract.json",v=>delete v.proof_inputs[P+"/complete.json"])),"Fresh actual explicit and default constructors"));
add("aggregate_RSS_cap_still245760",()=>reject(()=>check(mutate("performance.json",v=>v.rss_kib=245761)),"Observed RSS bound"));
add("strict_outer_hook_cache_cannot_be_enabled",()=>reject(()=>check(mutate("runtime.json",v=>v.verifier_public_cache_used=true)),"Exact230 actual runtime handoffs"));
add("managed_eighth_phase_missing",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases.pop())),"Eight successful isolated phases"));
add("failed_driver_claims_complete",()=>reject(()=>check(mutate("driver_report.json",v=>v.failed=true)),"Successful original driver"));
add("failed_later_aggregate_phase_claims_complete",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases.at(-1).returncode=1)),"Original phase succeeded"));
add("unreaped_child_cannot_complete",()=>reject(()=>check(mutate("driver_report.json",v=>v.unreaped_children=[7])),"No unreaped children"));
add("default_descriptor_points_elsewhere",()=>reject(()=>check(mutate("complete.json",v=>v.root+="-other")),"Original no-argument default descriptor"));
for(const key of ["run_id","job_id","run_attempt"])for(const mode of ["string","zero","unsafe"]){
 add("binding_"+key+"_"+mode,()=>{const b=u.parse(refs.source_binding);b.source[key]=mode==="string"?String(b.source[key]):mode==="zero"?0:Number.MAX_SAFE_INTEGER+1;return reject(()=>check(base,{...refs,source_binding:u.encoded(b)}),"Numeric original source ID");});
}
for(const key of ["run_id","job_id","run_attempt","head_sha","workflow_path"])add("observed_"+key+"_mismatch",()=>{const value=typeof observed[key]==="number"?observed[key]+1:observed[key]+"x";return reject(()=>check(base,refs,{...observed,[key]:value}),"Observed original "+key);});
add("missing_completed_file_rejected",()=>{const t={...base,captured:{...base.captured},filePins:{...base.filePins}};delete t.captured[OUT+"/verified.json"];delete t.filePins[OUT+"/verified.json"];return reject(()=>check(t),"All21 original files");});
add("unbound_extra_original_file_rejected",()=>{const t={...base,captured:{...base.captured,[OUT+"/extra.json"]:"{}\n"},filePins:{...base.filePins,[OUT+"/extra.json"]:u.rawMeta(u.bytes("{}\n"))}};return reject(()=>check(t),"All21 original files");});
add("binary_output_rejected",()=>reject(()=>check({...base,binaryBase64:{"unexpected.bin":"AA=="}}),"No binary outputs"));
add("durable_chunk_order_rejected",()=>reject(()=>api.decode(packed.log.replace("H5_44_84_PAIR_DURABLE_CHUNK 0 ","H5_44_84_PAIR_DURABLE_CHUNK 1 "),u,api.makeSHA),"Exact durable chunk order"));
add("durable_raw_part_bound_before_inflate",()=>{const at=packed.log.indexOf("\n"),header=u.parse(packed.log.slice("H5_44_84_PAIR_DURABLE_BEGIN ".length,at));header.raw.bytes=1048577;return reject(()=>api.decode("H5_44_84_PAIR_DURABLE_BEGIN "+u.encoded(header).trim()+"\n"+packed.log.slice(at+1),u,api.makeSHA));});
const begin=options.start===undefined?0:options.start,end=options.end===undefined?cases.length:options.end;
u.ok(Number.isInteger(begin)&&Number.isInteger(end)&&begin>=0&&end<=cases.length&&begin<end,"Exact selected test interval");
for(let i=begin;i<end;i++){const c=cases[i],detail=await c.run();results.push({number:i,name:c.name,pass:true,...(detail===undefined?{}:{detail})});if(options.progress)await options.progress(results.at(-1));}
return{format:"H5-44-84-PAIR-FOCUSED-TESTS-V1",total_cases:cases.length,range:[begin,end],executed:results.length,passed:results.length,results,source_outputs_read:false,synthetic_metadata_only:true,fullplay_paths_executed:false,Python_or_native_execution:false,source_completion_claimed:false};
}