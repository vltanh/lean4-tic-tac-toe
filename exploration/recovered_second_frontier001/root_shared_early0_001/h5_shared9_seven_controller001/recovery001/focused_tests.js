async function testH5Shared9SevenRecovery(u,api,refs,options){
"use strict";options=options||{};
const eq=(a,b,m)=>u.ok(u.same(a,b),m),authority=u.parse(refs.authority),P=authority.prefix,OUT=u.parse(refs.source_binding).output,plan=u.parse(refs.fixture_plan);
const fixture=options.fixture||api.make(refs,u),packed=options.packed||api.pack(fixture,u),base=packed.transport,observed=fixture.observed,cases=[],results=[],accepted="ACCEPT_COMPLETE_PRODUCER_H5_CONTROLLER";
const check=(t=base,r=refs,o=observed)=>api.check(t,u,r,o),add=(name,run)=>cases.push({name,run});
async function reject(fn,needle){let error=null;try{await fn();}catch(e){error=String(e.message||e);}u.ok(error!==null,"Expected focused rejection");if(needle)u.ok(error.includes(needle),"Wrong rejection: "+error+" expected "+needle);return error;}
function mutate(name,change){const n=name==="complete.json"?P+"/complete.json":OUT+"/"+name,t={...base,captured:{...base.captured},filePins:{...base.filePins}},v=u.parse(t.captured[n]),before=u.encoded(v);change(v);const raw=u.encoded(v);u.ok(raw!==before,"Substantive mutation");t.captured[n]=raw;t.filePins[n]=u.rawMeta(u.bytes(raw));return t;}
function fixtureMutation(id,change){const batch=plan.fixture_batches.find(b=>b.row_ids.includes(id));u.ok(batch,"Exact planned fixture ID");return mutate(batch.phase+".json",v=>{const row=v.ordinary_fixtures.find(p=>p.id===id);u.ok(row,"Fixture exists");change(row);});}
async function pipeline(f=fixture,p=packed,o=f.observed){const d=api.decode(p.log,u,api.makeSHA),m=api.manifest(d,u,f.refs,o),s=await api.stream(d,m,u,api.makeSHA);return api.check(s,u,f.refs,o);}
function compact(r){return{status:r.status,original_files:r.original_files,original_raw_bytes:r.original_raw_bytes,original_gzip_bytes:r.original_gzip_bytes,original_gzip_objects:r.original_gzip_objects,fixture_results:r.ordinary_fixture_results,default_inputs:r.default_input_count,X_callbacks:r.ordinary_fixture_X_callbacks,O_replies:r.ordinary_fixture_O_replies};}
add("complete_compressed45_file20_phase_pipeline",async()=>{
 const r=await pipeline();u.ok(r.status===accepted,"Complete compressed synthetic pipeline");eq([r.original_files,r.H5_roots,r.X6_interfaces,r.geometric_X7_interfaces,r.ordinary_fixture_count,r.fixture_batches],[45,7,805,90965,213,16],"Exact local scope");eq([r.static_input_count,r.initial_input_count,r.receipt_input_count,r.explicit_input_count,r.default_input_count],[555,556,575,576,577],"Exact closure");eq([r.max_start_remaining,r.rank_after_first_O6],[115,113],"Actual outer ranks");eq(r,check(),"Full streamed and direct consumers agree");return compact(r);
});
add("156_DRAW_and57_fixed_OWIN_compressed_pipeline",async()=>{
 const f=api.make(refs,u,{fixture_mode:"DRAW",emptyLogs:true}),p=api.pack(f,u),r=await pipeline(f,p);
 eq(r.ordinary_fixture_results,{DRAW:156,OWIN:57},"All eligible full-board DRAWs and fixed prefix wins");
 eq(r.ordinary_fixture_X_callbacks-r.ordinary_fixture_O_replies,156,"Exactly one final X-only call per DRAW");
 u.ok(r.original_files===45&&r.original_gzip_objects===25&&r.original_gzip_bytes<=4194304,"Empty phase logs remain complete files");
 return compact(r);
});
add("no_manifest_remains_diagnostic",async()=>{const d=api.decode("",u,api.makeSHA),m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA),r=check(s);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted,"No-manifest diagnostic");});
add("failed_original_job_remains_diagnostic",()=>{const r=check({...base,sourceJobSuccess:false},refs,{...observed,job_conclusion:"failure"});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.complete_source,"Failed source diagnostic");});
add("incomplete_manifest_remains_diagnostic",()=>{const r=check({...base,manifestClaimsComplete:false});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.complete_source,"Incomplete source diagnostic");});
for(const [key,needle]of [["shared9_dependency","Exact dependency raw bytes"],["shared9_receipt","Exact accepted child receipt raw bytes"],["shared9_default","Accepted descriptor raw bytes"]])add(key+"_bytes_changed",()=>reject(()=>check(base,{...refs,[key]:refs[key]+" "}),needle));
add("shared9_module_missing",()=>reject(()=>check(mutate("runtime.json",v=>v.loaded_repository_python=v.loaded_repository_python.filter(n=>n!==authority.providers.shared9.prefix+"/source.py"))),"Actual completed child module loaded"));
add("old_four_stage_outer_rank_rejected",()=>reject(()=>check(mutate("runtime.json",v=>v.max_start_remaining=4)),"Exact805 actual runtime handoffs"));
add("child_rank_substituted_for_outer_rank",()=>reject(()=>check(mutate("runtime.json",v=>v.rank_after_first_O6=3)),"Exact805 actual runtime handoffs"));
add("shared9_child_rank_changed_to_finite",()=>reject(()=>check(mutate("runtime.json",v=>v.child_rank_semantics.shared9="finite_stage_then_pure")),"Exact805 actual runtime handoffs"));
add("fixed_child_rank_changed_to_actual",()=>reject(()=>check(mutate("runtime.json",v=>v.child_rank_semantics.o30="actual_free_cells")),"Exact805 actual runtime handoffs"));
add("shared9_handoff_count_missing_one",()=>reject(()=>check(mutate("runtime.json",v=>{v.role_handoffs.shared9--;v.role_handoffs.o30++;})),"Exact805 actual runtime handoffs"));
add("unselected79_root_substituted_for81",()=>reject(()=>check(mutate("geometry.json",v=>v.frame.selected_X5[3]=79)),"Exact independently derived geometry output"));
add("batch015_H5_scope_changed",()=>reject(()=>check(mutate("fixtures015.json",v=>v.fixture_H5_move=121)),"Fixture batch H5 move"));
add("batch015_last_finite_row_omitted",()=>reject(()=>check(mutate("fixtures015.json",v=>v.ordinary_fixtures.pop())),"Exact fixtures per process"));
add("same_root_second_batch_IDs_duplicated",()=>reject(()=>check(mutate("fixtures001.json",v=>v.fixture_ids=[0,1,2,3,4])),"Exact fixture batch IDs"));
add("41_XY_wrongly_tagged_as_family41",()=>reject(()=>check(fixtureMutation(19,v=>v.early_prefix_contract.family_value=41)),"Exact planned fixture early_prefix_contract"));
add("81_XY_wrongly_tagged_as_family81",()=>{const id=plan.rows.find(p=>p.H5_move===81&&p.X6_move===100&&p.scenario==="early_direct").id;return reject(()=>check(fixtureMutation(id,v=>v.early_prefix_contract.family_value=81)),"Exact planned fixture early_prefix_contract");});
add("canonical_shared_state_retagged_XY",()=>reject(()=>check(fixtureMutation(13,v=>v.early_prefix_contract.projection="xy")),"Exact planned fixture early_prefix_contract"));
add("shared_pending_child_kind_spliced",()=>reject(()=>check(fixtureMutation(17,v=>v.observed_prefix_child_kinds[2]="counter")),"Exact observed early child kinds"));
add("shared_virtual_reply_substituted_for_actual",()=>reject(()=>check(fixtureMutation(18,v=>v.observed_prefix_O_replies[3]=24)),"Exact observed early O replies"));
add("shared_pending_OWIN_stops_one_callback_early",()=>reject(()=>check(fixtureMutation(18,v=>v.X_callbacks=3)),"All pinned prefix calls occurred"));
add("fixture_outer_rank_semantics_legacy",()=>reject(()=>check(fixtureMutation(0,v=>v.rank_semantics="finite_stage_then_pure")),"Outer and child rank semantics stay separate"));
add("finite26_mislabeled_finite22",()=>reject(()=>check(fixtureMutation(153,v=>v.H7_role="finite22")),"Exact planned fixture H7_role"));
add("finite_child_entry_pin_changed",()=>reject(()=>check(fixtureMutation(153,v=>v.finite_entry_pin.sha256="0".repeat(64))),"Exact planned fixture finite_entry_pin"));
add("finite_child_index_changed",()=>reject(()=>check(fixtureMutation(155,v=>v.child_H7_index=246904)),"Exact planned fixture child_H7_index"));
add("finite_rank_does_not_decrease",()=>reject(()=>check(fixtureMutation(155,v=>v.finite_remaining_path=[2,2,0])),"Exact finite depth path"));
add("finite_issued_O_reply_changed",()=>reject(()=>check(fixtureMutation(153,v=>v.finite_O_replies[1]=24)),"Exact issued finite O replies"));
add("finite_OWIN_mislabeled_DRAW",()=>reject(()=>check(fixtureMutation(157,v=>v.result="DRAW")),"Exact finite OWIN callback"));
add("finite_route_count_reduced",()=>reject(()=>check(mutate("verified.json",v=>v.finite_route_instances=11)),"Exact complete ordinary H5 receipt"));
add("finite_H7_index_omitted",()=>reject(()=>check(mutate("verified.json",v=>v.finite_H7_indices.pop())),"Exact complete ordinary H5 receipt"));
add("seven_H5_completion_scope_reduced",()=>reject(()=>check(mutate("verified.json",v=>v.runtime_H5_starts=6)),"Exact complete ordinary H5 receipt"));
add("whole_router_scope_overclaimed",()=>reject(()=>check(mutate("verified.json",v=>v.whole_H5_router_complete=true)),"Exact complete ordinary H5 receipt"));
add("mutation324_guard_reduced",()=>reject(()=>check(mutate("guards.json",v=>v.mutations_rejected_before_public_access=323)),"Exact324 pre-public mutations"));
add("shared_family_projection_guard_reduced",()=>reject(()=>check(mutate("guards.json",v=>v.early_state_projections_checked=7)),"Exact324 pre-public mutations"));
add("finite_payload_guard_reduced",()=>reject(()=>check(mutate("guards.json",v=>v.finite_payload_states_checked=15)),"Exact324 pre-public mutations"));
for(const file of ["verified.json","default_contract.json"])for(const flag of ["failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"])for(const mode of ["missing","false"]){
 add(file+"_"+flag+"_"+mode,()=>reject(()=>check(mutate(file,v=>{if(mode==="missing")delete v[flag];else v[flag]=false;})),file==="verified.json"?"Exact complete ordinary H5 receipt":"Fresh actual explicit and default constructors"));
}
add("real_no_argument_default_not_checked",()=>reject(()=>check(mutate("default_contract.json",v=>v.real_no_argument_constructor_passed=false)),"Fresh actual explicit and default constructors"));
add("real_explicit_constructor_not_checked",()=>reject(()=>check(mutate("default_contract.json",v=>v.real_explicit_constructor_passed=false)),"Fresh actual explicit and default constructors"));
add("five_role_constructor_scope_flag_missing",()=>reject(()=>check(mutate("default_contract.json",v=>delete v.all_H5_roots_and_child_roles_checked)),"Fresh actual explicit and default constructors"));
add("default577_boundary_premise_omitted",()=>reject(()=>check(mutate("default_contract.json",v=>delete v.proof_inputs[P+"/complete.json"])),"Fresh actual explicit and default constructors"));
add("aggregate_RSS_cap_still245760",()=>reject(()=>check(mutate("performance.json",v=>v.rss_kib=245761)),"Observed RSS bound"));
add("strict_outer_hook_cache_cannot_be_enabled",()=>reject(()=>check(mutate("runtime.json",v=>v.verifier_public_cache_used=true)),"Exact805 actual runtime handoffs"));
add("managed_twentieth_phase_missing",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases.pop())),"Twenty successful isolated phases"));
add("default_descriptor_points_elsewhere",()=>reject(()=>check(mutate("complete.json",v=>v.root+="-other")),"Original no-argument default descriptor"));
const begin=options.start===undefined?0:options.start,end=options.end===undefined?cases.length:options.end;
u.ok(Number.isInteger(begin)&&Number.isInteger(end)&&begin>=0&&end<=cases.length&&begin<end,"Exact selected test interval");
for(let i=begin;i<end;i++){const c=cases[i],detail=await c.run();results.push({number:i,name:c.name,pass:true,...(detail===undefined?{}:{detail})});if(options.progress)await options.progress(results.at(-1));}
return{format:"H5-SHARED9-SEVEN-FOCUSED-TESTS-V1",total_cases:cases.length,range:[begin,end],executed:results.length,passed:results.length,results,source_outputs_read:false,synthetic_metadata_only:true,fullplay_paths_executed:false,Python_or_native_execution:false,source_completion_claimed:false};
}