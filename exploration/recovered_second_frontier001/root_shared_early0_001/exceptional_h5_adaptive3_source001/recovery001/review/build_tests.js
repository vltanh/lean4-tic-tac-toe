function buildExceptional3Tests(baseline){
 let out=baseline;const edits=[];
 function replace(from,to,count){const n=out.split(from).length-1;if(n!==count)throw Error("Test occurrence "+n+" "+count+" "+from.slice(0,60));out=out.split(from).join(to);edits.push({file:"tests",kind:"literal",from,to,count});}
 function one(from,to){replace(from,to,1);}
 function line(name,to){const start=out.indexOf('add("'+name+'",');if(start<0)throw Error("Missing test "+name);const end=out.indexOf("\n",start);one(out.slice(start,end),to);}
 for(const[from,to]of[["Hard24","Exceptional3"],["HARD131268-EARLY24","EXCEPTIONAL-H5-ADAPTIVE3"],["HARD131268_EARLY24","EXCEPTIONAL_H5_ADAPTIVE3"],["ACCEPT_COMPLETE_PRODUCER_HARD24_CONTROLLER","ACCEPT_COMPLETE_PRODUCER_EXCEPTIONAL3_CONTROLLER"],["Frozen105-row candidates","Frozen112-row candidates"],["Exact435 fresh public certificate checks","Exact451 fresh public certificate checks"],["Exact ordinary general-counter runtime fields","Exact three-book runtime fields"],["All105 virtual and111 ordinary fixtures","All112 virtual and339 ordinary fixtures"],["Exact21 state/terminal/cache guards","Exact21 state/terminal/cache/lifetime guards"],["Exact ordinary general-counter completion receipt","Exact three direct-book completion receipt"],["Actual explicit/default rank/counter contract","Actual explicit/default rank and lifetime contract"],["ordinary_counter_fixtures","ordinary_root_fixtures"],["Actual final board extends the fixed nonwinning history","Actual final board extends its exact first history"],["Every initial counter move fixture","Every exact direct-book first move"]]){
  const count=out.split(from).length-1;replace(from,to,count);
 }
 one("{DRAW:1,OWIN:110}","{DRAW:1,OWIN:338}");
 one("v.pure_full_board_fixtures[34].virtual_steps=56","v.pure_full_board_fixtures[34].virtual_steps=55");
 one("v.ordinary_root_fixtures[0].initial_X8++","v.ordinary_root_fixtures[0].initial_X7++");
 one('add("old_selector_counter_counts"','add("obsolete_counter_case_fields_rejected"');
 one('add("wrong_safeNext_digest"','add("obsolete_counter_safeNext_fields_rejected"');
 one('add("wrong_pending_OWIN_count"','add("obsolete_counter_pending_fields_rejected"');
 line("common_reply_not_exercised",'add("third_direct_book_cannot_be_relabelled",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[226].frame=1)),"Every exact direct-book first move"));');
 line("invented_finite_book_adoption",'add("counter_adoption_metadata_rejected",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[0].finite_book_adoptions=1)),"Exact ordinary fixture fields"));');
 line("ordinary_final_X_win",'add("ordinary_final_X_win",()=>reject(()=>check(mutate("runtime.json",v=>{const f=v.ordinary_root_fixtures[0];u.ok([0,25,50,75,100].every(p=>!f.final_o.includes(p)),"Disjoint X-line mutation");f.final_x=[...new Set([...f.final_x,0,25,50,75,100])].sort((a,b)=>a-b);})),"Actual final board extends its exact first history"));');
 line("ordinary_final_missing_first_O_reply",'add("ordinary_final_missing_first_O_reply",()=>reject(()=>check(mutate("runtime.json",v=>{const f=v.ordinary_root_fixtures[0],q=v.initial_H7_records[0][2];f.final_o=f.final_o.filter(p=>p!==q);} )),"Actual final board extends its exact first history"));');
 const extras=String.raw`add("exact_three_book_scope_and_counts",()=>{const r=check();eq([r.H6_roots,r.H7_interfaces,r.pure_bindings,r.support_rows,r.used_supports,r.planar_local_games,r.public_certificate_checks],[3,339,339,112,112,560,451],"Three-book receipt domain");eq(r.book_ids,["H5_30_X6_91","H5_91_X6_32","H5_91_X6_34"],"Three literal IDs");eq(r.book_runtime_summary.map(v=>[v.ordinary_fixtures,v.pure_rows,v.pure_steps]),[[113,35,1960],[113,37,2072],[113,40,2240]],"Every direct book complete");u.ok(r.reply_O6===20&&r.all_first_choices_enter_pure&&r.complete_H5_controller===false&&!r.whole_H6_router_complete&&!r.ordinary_opening_complete&&!r.concrete_Lean_instance,"Exact limited scope");});
add("wrong_original_run",()=>reject(()=>check(base,refs,{...observed,run_id:observed.run_id+1}),"Observed original run_id"));
add("wrong_original_workflow",()=>reject(()=>check(base,refs,{...observed,workflow_path:".github/workflows/other.yml"}),"Observed original workflow_path"));
for(const key of ["job_id","run_attempt"])add("string_binding_"+key,()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source[key]=String(b.source[key]);r.source_binding=u.encoded(b);})),"Numeric source ID"));
for(const key of ["run_id","job_id","run_attempt"])add("unsafe_binding_"+key,()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source[key]=Number.MAX_SAFE_INTEGER+1;r.source_binding=u.encoded(b);})),"Numeric source ID"));
add("binding_cannot_be_frozen_after_outputs",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source_outputs_read=true;r.source_binding=u.encoded(b);})),"External pre-output metadata binding"));
for(const frame of [0,1,2]){
 add("book_"+frame+"_reply_O6_fixed",()=>reject(()=>check(mutate("runtime.json",v=>v.scope.roots[frame].reply_O6=21)),"Exact three-book runtime fields"));
 add("book_"+frame+"_initial_callback_complete",()=>reject(()=>check(mutate("runtime.json",v=>v.initial_H7_records.splice(frame*113,1))),"Exact three-book runtime fields"));
 add("book_"+frame+"_support_witness_required",()=>reject(()=>check(mutate("runtime.json",v=>v.pure_full_board_fixtures.find(w=>w.frame===frame).token=0)),"Exact row fixture domain token"));
}
add("last_selected_binding_pinned",()=>reject(()=>check(mutate("index.json",v=>v.bindings[338].reply++)),"Independent prepared data index.json"));
add("last_native_row_witness_pinned",()=>reject(()=>check(mutate("native.json",v=>v.native.row_witnesses[111].index++)),"Exact fresh native and Python geometry receipt"));
add("all_112_public_witnesses_required",()=>reject(()=>check(mutate("certificates.json",v=>v.row_witness_records.pop())),"Exact451 fresh public certificate checks"));
add("public_witnesses_in_exact_support_order",()=>reject(()=>check(mutate("certificates.json",v=>v.row_witness_records.reverse())),"Exact451 fresh public certificate checks"));
add("runtime_first_reply_exact",()=>reject(()=>check(mutate("runtime.json",v=>v.initial_H7_records[338][2]++)),"Exact three-book runtime fields"));
add("runtime_alias_count_required",()=>reject(()=>check(mutate("runtime.json",v=>v.pure_policy_aliases_checked=111)),"Exact three-book runtime fields"));
add("missing_last_direct_ordinary_fixture",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures.pop())),"All112 virtual and339 ordinary fixtures"));
add("ordinary_root_order_exact",()=>reject(()=>check(mutate("runtime.json",v=>{const a=v.ordinary_root_fixtures[0];v.ordinary_root_fixtures[0]=v.ordinary_root_fixtures[113];v.ordinary_root_fixtures[113]=a;})),"Every exact direct-book first move"));
add("ordinary_first_O7_cannot_be_terminal",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[0].ordinary_steps=1)),"Actual113-free-cell fixture bound"));
add("virtual_OWIN_cannot_replace_DRAW_sentinel",()=>reject(()=>check(mutate("runtime.json",v=>v.pure_full_board_fixtures[0].virtual_result="OWIN")),"Pure virtual full-board sentinel"));
add("ordinary_OWIN_requires_real_line",()=>reject(()=>check(mutate("runtime.json",v=>{const p=v.ordinary_root_fixtures[0];p.final_o=[...new Set([...a.scope.frames[0].before_o,v.initial_H7_records[0][2]])].sort((a,b)=>a-b);} )),"Actual ordinary OWIN geometry"));
add("ordinary_step_total_bound",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_fixture_steps++)),"Exact ordinary fixture step total"));
add("all_first_choices_pure_flag_required",()=>reject(()=>check(mutate("runtime.json",v=>v.all_three_H6_starts_checked=false)),"Exact three-book runtime fields"));
for(const key of ["failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"]){
 add("completion_lifetime_"+key,()=>reject(()=>check(mutate("verified.json",v=>v[key]=false)),"Exact three direct-book completion receipt"));
 add("default_lifetime_"+key,()=>reject(()=>check(mutate("default_contract.json",v=>v[key]=false)),"Actual explicit/default rank and lifetime contract"));
}
add("guard_failed_probe_disposal_required",()=>reject(()=>check(mutate("guards.json",v=>v.failed_constructor_probe_disposal_checked=false)),"Exact21 state/terminal/cache/lifetime guards"));
add("guard_virtual_weak_key_collection_required",()=>reject(()=>check(mutate("guards.json",v=>v.checks=v.checks.filter(n=>n!=="virtual_weak_key_has_no_self_retention"))),"Exact21 state/terminal/cache/lifetime guards"));
add("default_all_three_pure_branches_required",()=>reject(()=>check(mutate("default_contract.json",v=>v.all_three_pure_branches_checked=false)),"Actual explicit/default rank and lifetime contract"));
add("default_constructor_exact43_premises",()=>reject(()=>check(mutate("default_contract.json",v=>delete v.proof_inputs[OUT+"/runtime.json"])),"Actual explicit/default rank and lifetime contract"));
add("complete_receipt_rejects_unsupported_fourth_book",()=>reject(()=>check(mutate("verified.json",v=>v.scope.book_ids.push("H5_91_X6_90"))),"Exact three direct-book completion receipt"));
add("driver_after_aggregate_failure_cannot_complete",()=>reject(()=>check(mutate("driver_report.json",v=>{v.failed=true;v.complete_source=false;v.complete_local_H6_controller=false;v.phases[5].returncode=1;})),"Successful original driver"));
add("failed_source_with_provisional_descriptors_is_diagnostic",()=>{const r=check({...base,sourceJobSuccess:false},refs,{...observed,job_status:"completed",job_conclusion:"failure"});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted&&!r.complete_local_H6_controller,"Provisional metadata cannot admit failed source");});
add("aggregate_phase_failure_rejected",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[5].returncode=1)),"Original phase succeeded"));
add("driver_stopped_children_flag_required",()=>reject(()=>check(mutate("driver_report.json",v=>v.all_managed_children_stopped_before_export=false)),"All managed children stopped"));
add("compressed_pipeline_real_DRAW_each_book",async()=>{const f=api.make(refs,u,{drawFixtures:[0,113,226]}),p=api.pack(f,u),x=await pipeline(f,p);eq(x.result.ordinary_fixture_results,{DRAW:3,OWIN:336},"One real nonwinning final board per book");u.ok(x.result.ordinary_root_fixtures===339&&x.result.pure_full_board_fixtures===112,"No reduced roster");});
add("manifest_cross_book_scope_mutation",()=>{const d=changedManifest(m=>m.scope.roots[2].X6=90);return reject(()=>api.manifest(d,u,refs,observed),"Manifest authority/frames");});
add("manifest_cross_source_attempt",()=>{const d=changedManifest(m=>m.source_attempt=String(observed.run_attempt+1));return reject(()=>api.manifest(d,u,refs,observed),"Manifest exact source");});
add("manifest_foreign_output_path",()=>{const d=changedManifest(m=>{const n=Object.keys(m.files)[0];m.files[n+"/../foreign"]=m.files[n];delete m.files[n];});return reject(()=>api.manifest(d,u,refs,observed),"Allowed exact output path");});
add("duplicate_JSON_key_rejected",()=>reject(()=>check(base,editRefs(r=>r.source_binding=r.source_binding.replace('{"authority":','{"source_outputs_read":false,"authority":'))),"Duplicate JSON key"));
add("exact_old_Hard24_tag_is_not_accepted",async()=>{const log=packed.log.split("EXCEPTIONAL_H5_ADAPTIVE3_DURABLE").join("HARD131268_EARLY24_DURABLE"),d=api.decode(log,u,api.makeSHA),m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA);u.ok(check(s).status==="RECOVERED_DIAGNOSTICS_ONLY"&&!d.has_manifest,"Other source framing remains diagnostic");});
`;
 one("const start=options.start||0,count=",extras+"const start=options.start||0,count=");
 eval("("+out+")");
 return{raw:out,edits};
}