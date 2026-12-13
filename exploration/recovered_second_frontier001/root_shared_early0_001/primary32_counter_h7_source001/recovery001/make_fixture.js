function makePrimary32Fixture(refs,u,data,options){
"use strict";options=options||{};
const a=u.parse(refs.authority),P=a.prefix,binding=u.parse(refs.source_binding),S=binding.source,OUT=binding.output;
const pin=raw=>u.rawMeta(u.bytes(raw)),part=p=>({bytes:p.bytes,sha256:p.sha256}),map=m=>Object.fromEntries(Object.entries(m).map(([n,p])=>[n,part(p)])),merge=(...maps)=>Object.assign({},...maps);
const A=pin(refs.authority),files={},put=(n,v)=>files[OUT+"/"+n]=u.encoded(v),meta=p=>pin(files[p]),scope=a.scope,statistics=a.statistics;
const initial=merge(map(a.files),{[P+"/authority.json"]:A}),loaded=Object.keys(initial).filter(p=>p.endsWith(".py")&&!p.startsWith(P+"/driver")&&!p.startsWith(P+"/delivery")).sort();
u.ok(Object.keys(initial).length===34&&data.bindings.length===53262&&data.fixtures.length===3761,"Synthetic exact input domain");
for(const[n,raw]of Object.entries(data.files)){u.ok(u.same(pin(raw),data.data[n]),"Exact data "+n);files[OUT+"/"+n]=raw;}
const dataPins=Object.fromEntries(Object.keys(data.files).map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])),prepared=merge(initial,dataPins);
const native=(selecting)=>({format:"PRIMARY32-COUNTER-NATIVE-V1",candidate_selection_only:selecting,complete_matching_binding_gate:!selecting,
 raw_positions:246905,selected_positions:53262,excluded_positions:193643,actual_X8_callbacks:5912082,actual_OWIN_deviations:5858820,forced_pure_handoffs:53262,
 fresh_actual_matchings:53262,unresolved:0,used_supports:3761,H7_live_max:[0,5461,44260,3541,0],H8_live_max:[0,4063,45548,3651,0],
 all_selected_X7_nonwinning:true,all_actual_X8_nonwinning:true,saved_candidate_selector_used:false,
 bindings:data.bindings.map(b=>({...b,token:selecting?data.candidate_tokens[b.token-1]:b.token}))});
const assembly={format:"PRIMARY32-COUNTER-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope,initial_inputs:initial,
 raw_candidate_rows:3800,locally_checked_rows:0,local_games_deferred_to_public_batches:true,native_selection:native(true),
 saved_candidate_selector_used:false,candidate_validity_inherited:false};
put("selection.json",assembly);put("assembly.json",{...assembly,data:dataPins,retained_supports:3761,unused_candidate_rows:39,retained_proposal_values_unchanged:true,counter_positions:53262,all_selected_roots_have_candidates:true});
put("native.json",{format:"PRIMARY32-COUNTER-NATIVE-RECEIPT-V1",scope,native:native(false),independent_Python:{scope,statistics,H7_live_max:[0,5461,44260,3541,0],H8_live_max:[0,4063,45548,3651,0],all_selected_X7_nonwinning:true,all_counter_endpoints_legal:true},proof_inputs:prepared});
const cache={authenticated_public_cache_phase_boundaries_checked:true,public_lookup_mode:"bounded_authenticated_cache",strict_original_public_at_phase_boundaries:true,all_callback_strict_rehash_claimed:false};
const plays=data.fixtures.map((f,i)=>({...f,virtual_result:"DRAW",ordinary_result:options.allDraw||i%2?"DRAW":"OWIN",ordinary_pure_steps:options.allDraw||i%2?55:2,virtual_steps_after_ordinary_terminal:options.allDraw||i%2?0:53}));
const publicHashes=[],runtimeHashes=[],results=["native.json"];
for(const b of data.public_batches){
 const rows=plays.slice(b.batch*128,b.batch*128+b.tokens.length),fixtureHash=u.sha(u.bytes(u.encoded(["synthetic-only-fixture-steps",b.batch]))),name="public-"+String(b.batch).padStart(3,"0")+".json";
 publicHashes.push([b.batch,b.certificate_transcript_sha256,fixtureHash]);results.push(name);
 put(name,{format:"PRIMARY32-COUNTER-PUBLIC-BATCH-V1",scope,...b,local_game_supports:b.tokens.length,
 virtual_full_board_plays:rows,fixture_step_sha256:fixtureHash,ordinary_terminal_kinds:[...new Set(rows.map(f=>f.ordinary_result))].sort(),
 opaque_public_payloads:rows.reduce((n,f)=>n+1+f.ordinary_pure_steps-(f.ordinary_result==="DRAW"),0),
 all_selected_supports_in_batch_public_checked:true,all_child_payload_identities_preserved:true,ordinary_OWIN_stops:true,
 full_board_DRAW_guard_checked:true,runtime_restored:true,...cache,candidate_validity_inherited:false,loaded_repository_python:loaded,proof_inputs:prepared});
}
for(const b of data.runtime_batches){
 const name="runtime-"+String(b.batch).padStart(3,"0")+".json";results.push(name);runtimeHashes.push([b.batch,b.binding_sha256,b.sample_callback_sha256]);
 put(name,{format:"PRIMARY32-COUNTER-RUNTIME-BATCH-V1",scope,...b,opaque_public_payloads:b.source_replies,sample_rule:"forced34_then_smallest_legal_non34",
 all_source_states_issued:true,all_child_payload_identities_preserved:true,all_forced_handoffs_replayed:true,
 all_sampled_OWIN_boards_actual:true,ordinary_OWIN_stops:true,runtime_restored:true,
 all110_deviations_per_root_checked_by_native:true,Python_all110_deviations_claimed:false,...cache,loaded_repository_python:loaded,proof_inputs:prepared});
}
results.push("guards.json");put("guards.json",{format:"PRIMARY32-COUNTER-GUARDS-COMPLETE-V1",scope,outside_domain_rejections:193643,mutations_rejected_before_public_access:5,
 issued_state_mutations_rejected:true,closed_foreign_and_fabricated_states_rejected:true,premature_DRAW_rejected:true,cached_public_unbound_module_rejected:true,
 authenticated_parent_hook_checked:true,runtime_restored_after_nested_exception:true,authenticated_cache_restored_after_nested_exception:true,
 strict_public_hook_exercised:true,loaded_repository_python:loaded,proof_inputs:prepared});
const proof=merge(prepared,Object.fromEntries(results.map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])));
u.ok(Object.keys(prepared).length===38&&Object.keys(proof).length===97&&results.length===59,"Synthetic prepared/receipt closure");
const yes=["all_native_interfaces_fresh","all_native_matchings_fresh","all_selected_supports_public_checked","all_OWIN_deviations_actual","all_runtime_forced_handoffs_replayed","all_runtime_OWIN_samples_actual",
 "all_child_payload_identities_preserved","ordinary_OWIN_stops","full_board_DRAW_guard_checked","runtime_restored_after_nested_exception","issued_state_mutations_rejected","all_required_batches_complete",
 "fresh_explicit_and_no_argument_defaults_checked","bounded_authenticated_public_cache_used","production_public_hook_unchanged","retained_proposal_values_unchanged"];
put("verified.json",{format:"PRIMARY32-COUNTER-COMPLETE-V1",complete_source:true,complete_declared_domain:true,complete_ordinary_H7:true,scope,statistics,
 selected_supports:3761,raw_candidate_rows:3800,unused_candidate_rows:39,public_batches:30,runtime_batches:27,public_certificate_witnesses:3761,
 native_counter_callbacks:5912082,native_actual_OWIN_deviations:5858820,runtime_source_replies:53262,runtime_counter_callbacks:106524,
 runtime_actual_OWIN_samples:53262,runtime_pure_handoffs:53262,runtime_outside_domain_rejections:193643,max_reply_remaining:1,...Object.fromEntries(yes.map(f=>[f,true])),
 Python_all110_deviations_per_root_claimed:false,cached_phases:["public","runtime"],strict_phases:["guards","aggregate"],all_runtime_callback_strict_rehash_claimed:false,
 candidate_validity_inherited:false,saved_candidate_selector_used:false,binding_sha256:data.binding_sha256,
 public_batch_transcript_sha256:u.sha(u.bytes(publicHashes.map(u.encoded).join(""))),runtime_batch_transcript_sha256:u.sha(u.bytes(runtimeHashes.map(u.encoded).join(""))),
 virtual_full_board_plays:plays,ordinary_terminal_kinds:[...new Set(plays.map(f=>f.ordinary_result))].sort(),
 whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:proof});
files[P+"/complete.json"]=u.encoded({format:"PRIMARY32-COUNTER-DEFAULT-V1",root:OUT,authority:A,verified:meta(OUT+"/verified.json")});
const defaults=merge(proof,{[OUT+"/verified.json"]:meta(OUT+"/verified.json"),[P+"/complete.json"]:meta(P+"/complete.json")});
u.ok(Object.keys(defaults).length===99,"Synthetic default closure");
put("default_contract.json",{format:"PRIMARY32-COUNTER-DEFAULT-CONTRACT-V1",scope,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,
 max_reply_remaining:1,forced_pure_and_actual_OWIN_branches_checked:true,strict_public_hook_exercised:true,proof_inputs:defaults});
put("performance.json",{rss_kib:65536,fresh_explicit_and_no_argument_defaults_passed:true,prepared_proof_inputs:38,proof_inputs:97,explicit_proof_inputs:98,default_proof_inputs:99});
put("termination_preflight.json",{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
const cwd="/synthetic/primary32/",python="/usr/bin/python3";
const names=["assemble","native",...Array.from({length:30},(_,i)=>"public-"+String(i).padStart(3,"0")),...Array.from({length:27},(_,i)=>"runtime-"+String(i).padStart(3,"0")),"guards","aggregate"];
const phases=names.map(name=>{const kind=name.split("-")[0],argv=[python,"-B","-u",cwd+P+"/"+(name==="assemble"?"assemble.py":"verify.py"),"--authority-sha256",A.sha256,"--output",cwd+OUT];
 if(name!=="assemble")argv.push("--phase",kind);if(kind==="public"||kind==="runtime")argv.push("--batch",String(Number(name.split("-")[1])));
 files[OUT+"/"+name+".log"]=options.emptyLogs?"":u.encoded({phase:name,synthetic_metadata_only:true});
 return{name,argv,limit_seconds:kind==="runtime"||kind==="guards"?330:630,returncode:0,seconds:0.01,log:meta(OUT+"/"+name+".log")};});
put("driver_report.json",{format:"PRIMARY32-COUNTER-DRIVER-V1",frame:scope.frame,scope,complete_source:true,complete_ordinary_H7:true,
 whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 phases,artifact_downloads:0,candidate_validity_inherited:false,failed:false,seconds:1,all_managed_children_stopped_before_export:true,unreaped_children:[]});
u.ok(Object.keys(files).length===132,"Synthetic complete export roster");
return{files,refs,observed:{...S,job_status:"completed",job_conclusion:"success"},synthetic_only:true,source_or_native_execution:false};
}
