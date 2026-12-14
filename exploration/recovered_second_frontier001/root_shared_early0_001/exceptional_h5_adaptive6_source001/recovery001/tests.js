async function testExceptional6Recovery(u,api,refs,options){
"use strict";options=options||{};
const eq=(a,b,m)=>u.ok(u.same(a,b),m),a=u.parse(refs.authority),e=u.parse(refs.expected_data),P=a.prefix,OUT=u.parse(refs.source_binding).output;
const fixture=options.fixture||api.make(refs,u),packed=options.packed||api.pack(fixture,u),base=packed.transport,observed=fixture.observed,results=[];
const accepted="ACCEPT_COMPLETE_PRODUCER_EXCEPTIONAL6_CONTROLLER",check=(t=base,r=refs,o=observed)=>api.check(t,u,r,o);
async function reject(fn,needle){let error=null;try{await fn();}catch(e){error=String(e.message||e);}u.ok(error!==null,"Expected rejection");if(needle)u.ok(error.includes(needle),"Wrong rejection: "+error+" expected "+needle);return error;}
function editRefs(change){const r={...refs};change(r);return r;}
function mutate(name,change){const n=name==="complete.json"?P+"/complete.json":OUT+"/"+name,t={...base,captured:{...base.captured},filePins:{...base.filePins}},v=u.parse(t.captured[n]);change(v);const raw=u.encoded(v);t.captured[n]=raw;t.filePins[n]=u.rawMeta(u.bytes(raw));return t;}
async function pipeline(f=fixture,p=packed,o=observed){const d=api.decode(p.log,u,api.makeSHA),m=api.manifest(d,u,f.refs,o),s=await api.stream(d,m,u,api.makeSHA);return{decoded:d,plan:m,stream:s,result:api.check(s,u,f.refs,o)};}
function changedManifest(change){const d=api.decode(packed.log,u,api.makeSHA);change(d.manifest.value);d.manifest.rawText=u.encoded(d.manifest.value);d.manifest.pin=u.rawMeta(u.bytes(d.manifest.rawText));return d;}
const allLines=[];for(let p=0;p<125;p++)for(let q=p+1;q<125;q++){const a=[p/25|0,(p/5|0)%5,p%5],b=[q/25|0,(q/5|0)%5,q%5],d=b.map((v,i)=>(v-a[i])/4);if(d.every(v=>Number.isInteger(v)&&Math.abs(v)<=1))allLines.push(Array.from({length:5},(_,k)=>25*(a[0]+k*d[0])+5*(a[1]+k*d[1])+a[2]+k*d[2]));}u.ok(allLines.length===109,"Independent test geometry");
const cases=[],add=(name,run)=>cases.push({name,run});
add("complete22_file_pipeline",async()=>{const x=await pipeline();u.ok(x.result.status===accepted,"Complete original-shaped metadata");eq([x.result.original_files,x.result.static_input_count,x.result.initial_input_count,x.result.prepared_input_count,x.result.receipt_input_count,x.result.explicit_input_count,x.result.default_input_count],[22,32,33,37,41,42,43],"Exact closure");eq(x.result,check(),"Independent stream/direct handoff");});
add("valid_actual_full_board_DRAW",()=>{const f=options.drawFixture||api.make(refs,u,{drawFixture:0}),p=options.drawPacked||api.pack(f,u),r=check(p.transport);eq(r.ordinary_fixture_results,{DRAW:1,OWIN:772},"Real nonwinning full-board geometry allowed");});
add("zero_byte_six_process_logs",async()=>{const f=api.make(refs,u,{emptyLogs:true}),p=api.pack(f,u),x=await pipeline(f,p);u.ok(x.result.status===accepted&&x.result.original_gzip_objects===16,"Empty logs consume no object");});
add("empty_original_log_diagnostic",async()=>{const d=api.decode("",u,api.makeSHA),m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA);u.ok(check(s).status==="RECOVERED_DIAGNOSTICS_ONLY","No-manifest diagnostic");});
add("wrong_original_job",()=>reject(()=>check(base,refs,{...observed,job_id:observed.job_id+1}),"Observed original job_id"));
add("wrong_original_head",()=>reject(()=>check(base,refs,{...observed,head_sha:"0".repeat(40)}),"Observed original head_sha"));
add("wrong_original_attempt",()=>reject(()=>check(base,refs,{...observed,run_attempt:2}),"Observed original run_attempt"));
add("string_source_ID",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source.run_id=String(b.source.run_id);r.source_binding=u.encoded(b);})),"Numeric source ID"));
add("binding_authority_changed",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.authority.sha256="0".repeat(64);r.source_binding=u.encoded(b);})),"Binding authority"));
add("binding_output_changed",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.output+="-copy";r.source_binding=u.encoded(b);})),"Original output directory"));
add("authority_bytes_changed",()=>reject(()=>check(base,editRefs(r=>r.authority+=" ")),"Frozen authority"));
add("candidate_bytes_changed",()=>reject(()=>check(base,editRefs(r=>r.candidates+=" ")),"Frozen37-row candidates"));
add("expected_data_changed",()=>reject(()=>check(base,editRefs(r=>r.expected_data+=" ")),"Frozen independently derived data"));
add("failed_original_remains_diagnostic",()=>{const r=check({...base,sourceJobSuccess:false},refs,{...observed,job_conclusion:"failure"});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted,"Failed job cannot complete");});
add("missing_original_file",()=>{const t={...base,filePins:{...base.filePins}};delete t.filePins[OUT+"/source.txt"];return reject(()=>check(t),"All22 exact original files");});
add("unhashed_original_text_change",()=>{const t={...base,captured:{...base.captured}};t.captured[OUT+"/runtime.json"]+=" ";return reject(()=>check(t),"Every complete original file hash");});
add("rehash_changed_selected_binding",()=>reject(()=>check(mutate("index.json",v=>v.bindings[0].token++)),"Independent prepared data index.json"));
add("rehash_changed_policy_row",()=>{const n=OUT+"/policies.jsonl",t={...base,captured:{...base.captured},filePins:{...base.filePins}};t.captured[n]+="\n";t.filePins[n]=u.rawMeta(u.bytes(t.captured[n]));return reject(()=>check(t),"Independent prepared data policies.jsonl");});
add("candidate_selection_false_completion",()=>reject(()=>check(mutate("selection.json",v=>v.complete_source=true)),"Exact candidate-selection report"));
add("assembly_uses_saved_selector",()=>reject(()=>check(mutate("assembly.json",v=>v.saved_candidate_selector_used=true)),"Exact fresh assembly report"));
add("native_wrong_forced_reply",()=>reject(()=>check(mutate("native.json",v=>v.native.bindings.find(r=>r.frame===3&&r.cell===34).reply=40)),"Exact fresh native and Python geometry receipt"));
add("native_not_fresh",()=>reject(()=>check(mutate("native.json",v=>v.native.complete_matching_binding_gate=false)),"Exact fresh native and Python geometry receipt"));
add("public_wrong_certificate_count",()=>reject(()=>check(mutate("certificates.json",v=>v.actual_certificate_checks=660)),"Exact150 fresh public certificate checks"));
add("public_wrong_local_game_count",()=>reject(()=>check(mutate("certificates.json",v=>v.planar_local_games=520)),"Exact150 fresh public certificate checks"));
add("public_wrong_binding_digest",()=>reject(()=>check(mutate("certificates.json",v=>v.binding_sha256="0".repeat(64))),"Exact150 fresh public certificate checks"));
add("virtual_policies_stop_at_Owin",()=>reject(()=>check(mutate("certificates.json",v=>v.virtual_policies_stop_at_O_wins=true)),"Exact150 fresh public certificate checks"));
add("obsolete_counter_case_fields_rejected",()=>reject(()=>check(mutate("runtime.json",v=>v.initial_counter_cases={endpoint:2,equal:73,unequal:36,full_pass:0})),"Exact mixed-book runtime fields"));
add("shallow_handoff_rank_claim",()=>reject(()=>check(mutate("runtime.json",v=>{v.rank_semantics="finite_book_depth";v.max_start_remaining=2;})),"Exact mixed-book runtime fields"));
add("obsolete_counter_safeNext_fields_rejected",()=>reject(()=>check(mutate("runtime.json",v=>v.safeNext_sha256="0".repeat(64))),"Exact mixed-book runtime fields"));
add("obsolete_counter_pending_fields_rejected",()=>reject(()=>check(mutate("runtime.json",v=>v.pending_actual_OWIN=3270)),"Exact mixed-book runtime fields"));
add("overclaimed_per_callback_rehash",()=>reject(()=>check(mutate("runtime.json",v=>v.strict_rehash_at_every_runtime_callback=true)),"Exact mixed-book runtime fields"));
add("missing_pure_row_fixture",()=>reject(()=>check(mutate("runtime.json",v=>v.pure_full_board_fixtures.pop())),"All37 virtual and773 ordinary fixtures"));
add("wrong_virtual_full_board_length",()=>reject(()=>check(mutate("runtime.json",v=>v.pure_full_board_fixtures[0].virtual_steps=55)),"Exact row fixture domain virtual_steps"));
add("premature_pure_fixture_DRAW",()=>reject(()=>check(mutate("runtime.json",v=>{v.pure_full_board_fixtures[0].ordinary_result="DRAW";})),"Actual full-board DRAW timing"));
add("late_pure_fixture_OWIN",()=>reject(()=>check(mutate("runtime.json",v=>{const f=v.pure_full_board_fixtures[1];f.ordinary_result="OWIN";})),"Actual OWIN then virtual continuation"));
add("virtual_after_terminal_count_wrong",()=>reject(()=>check(mutate("runtime.json",v=>v.pure_full_board_fixtures[0].virtual_steps_after_actual_terminal--)),"Pure virtual fullplay accounting"));
add("no_virtual_Owin_continuation_exercised",()=>reject(()=>check(mutate("runtime.json",v=>{for(const f of v.pure_full_board_fixtures){f.ordinary_result="DRAW";f.ordinary_steps=f.virtual_steps;f.virtual_steps_after_actual_terminal=0;}})),"Virtual O wins do not truncate full plays"));
add("ordinary_fixture_first_move_wrong",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[0].initial_X7++)),"Every exact mixed-book opening"));
add("counter_frame_cannot_be_relabelled",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[111].frame=1)),"Every exact mixed-book opening"));
add("counter_adoption_metadata_rejected",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[0].finite_book_adoptions=1)),"Exact ordinary fixture fields"));
add("ordinary_final_X_duplicate",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[0].final_x.push(0))),"Sorted unique final X"));
add("ordinary_final_mark_overlap",()=>reject(()=>check(mutate("runtime.json",v=>{const f=v.ordinary_root_fixtures[0];f.final_o.push(f.final_x[0]);f.final_o.sort((a,b)=>a-b);})),"Actual final board extends its exact opening"));
add("ordinary_final_X_win",()=>reject(()=>check(mutate("runtime.json",v=>{const f=v.ordinary_root_fixtures[0],line=allLines.find(l=>l.every(p=>!f.final_o.includes(p)));u.ok(line,"Unblocked X-line exists");f.final_x=[...new Set([...f.final_x,...line])].sort((a,b)=>a-b);})),"Actual final board extends its exact opening"));
add("ordinary_final_missing_first_O_reply",()=>reject(()=>check(mutate("runtime.json",v=>{const f=v.ordinary_root_fixtures[0],q=v.initial_H7_records[0][2];f.final_o=f.final_o.filter(p=>p!==q);} )),"Actual final board extends its exact opening"));
add("ordinary_premature_DRAW",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[0].result="DRAW")),"Full ordinary DRAW geometry"));
add("ordinary_wrong_step_rank",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[0].ordinary_steps++)),"One actual X mark per ordinary step"));
add("invented_ordinary_terminal_kind",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_terminal_kinds=["OWIN"])),"Only actual observed ordinary terminal kinds"));
add("unbound_loaded_module",()=>reject(()=>check(mutate("runtime.json",v=>{v.loaded_repository_python.push(P+"/unbound.py");v.loaded_repository_python.sort();})),"All loaded repository modules pinned"));
add("missing_public_runtime_module",()=>reject(()=>check(mutate("runtime.json",v=>v.loaded_repository_python=v.loaded_repository_python.filter(p=>p!=="ordinary-5x5x5/three_round/verify.py"))),"Actual public primitive module loaded"));
add("missing_mutation_probe",()=>reject(()=>check(mutate("guards.json",v=>v.checks.splice(2,1))),"Exact33 state/terminal/cache/lifetime guards"));
add("synthetic_guards_promoted_to_premises",()=>reject(()=>check(mutate("guards.json",v=>v.synthetic_transition_guards_are_not_certificate_premises=false)),"Exact33 state/terminal/cache/lifetime guards"));
add("full_pass_rank_wrong",()=>reject(()=>check(mutate("guards.json",v=>v.synthetic_full_pass_rank=[3,2,0])),"Exact33 state/terminal/cache/lifetime guards"));
add("fullplay_digest_unlinked_to_aggregate",()=>reject(()=>check(mutate("runtime.json",v=>v.pure_fixture_sha256="0".repeat(64))),"Exact mixed-book completion receipt"));
add("receipt_input_omitted",()=>reject(()=>check(mutate("verified.json",v=>delete v.proof_inputs[OUT+"/guards.json"])),"Exact mixed-book completion receipt"));
add("unearned_Lean_book_claim",()=>reject(()=>check(mutate("verified.json",v=>v.concrete_Lean_LocalBooks_generated_by_this_gate=true)),"Exact mixed-book completion receipt"));
add("unearned_whole_H6_claim",()=>reject(()=>check(mutate("verified.json",v=>v.whole_H6_router_complete=true)),"Exact mixed-book completion receipt"));
add("default_wrong_original_root",()=>reject(()=>check(mutate("complete.json",v=>v.root+="-copy")),"Original no-argument default descriptor"));
add("default_boundary_missing_source_pin",()=>reject(()=>check(mutate("default_contract.json",v=>delete v.proof_inputs[P+"/source.py"])),"Actual explicit/default rank and lifetime contract"));
add("default_constructor_not_checked",()=>reject(()=>check(mutate("default_contract.json",v=>v.real_no_argument_constructor_passed=false)),"Actual explicit/default rank and lifetime contract"));
add("resident_memory_cap",()=>reject(()=>check(mutate("performance.json",v=>v.rss_kib=245761)),"Resident-memory cap"));
add("wrong_default_input_count",()=>reject(()=>check(mutate("performance.json",v=>v.default_proof_inputs=42)),"Fresh actual default boundaries"));
add("failed_driver_complete_manifest",()=>reject(()=>check(mutate("driver_report.json",v=>v.failed=true)),"Successful original driver"));
add("unreaped_child",()=>reject(()=>check(mutate("driver_report.json",v=>v.unreaped_children=[123])),"All managed children reaped"));
add("missing_public_phase",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases.splice(2,1))),"All six isolated phases"));
add("wrong_phase_authority",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[0].argv[5]="0".repeat(64))),"Exact phase authority/output"));
add("wrong_runtime_budget",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[3].limit_seconds=1831)),"Exact process budget"));
add("wrong_phase_log_pin",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[0].log.sha256="0".repeat(64))),"Exact original phase log"));
add("failed_signal_preflight",()=>reject(()=>check(mutate("termination_preflight.json",v=>v.all_children_reaped=false)),"Real-signal process preflight"));
add("partial_export_diagnostic_only",async()=>{const f={...fixture,files:{...fixture.files}};for(const n of [P+"/complete.json",OUT+"/verified.json",OUT+"/default_contract.json"])delete f.files[n];const p=api.pack(f,u,{complete:false}),x=await pipeline(f,p);u.ok(x.result.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!x.result.sourceCompletionAccepted,"Partial metadata cannot complete");});
add("partial_manifest_cannot_carry_verified",async()=>{const p=api.pack(fixture,u,{complete:false}),d=api.decode(p.log,u,api.makeSHA);return reject(()=>api.manifest(d,u,refs,observed),"Completed descriptor/receipt requires complete claim");});
add("missing_gzip_object_diagnostic",async()=>{const d=api.decode(packed.log,u,api.makeSHA);delete d.objects[Object.keys(d.objects)[0]];const m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA);u.ok(check(s).status==="RECOVERED_DIAGNOSTICS_ONLY","Missing object cannot complete");});
add("orphan_object_diagnostic",()=>{u.ok(check({...base,unreferencedObjects:["objects/"+"0".repeat(64)+".gz"]}).status==="RECOVERED_DIAGNOSTICS_ONLY","Orphan prevents completion");});
add("manifest_completion_flags_disagree",()=>{const d=changedManifest(m=>m.complete_source=false);return reject(()=>api.manifest(d,u,refs,observed),"Joint local scope");});
add("manifest_raw_total_cap",()=>{const d=changedManifest(m=>m.total_raw_bytes=16*1048576+1);return reject(()=>api.manifest(d,u,refs,observed),"Totals");});
add("manifest_part_interval",()=>{const d=changedManifest(m=>Object.values(m.files).find(r=>r.parts.length).parts[0].raw.bytes++);return reject(()=>api.manifest(d,u,refs,observed),"Exact part intervals");});
add("manifest_object_total",()=>{const d=changedManifest(m=>m.objects++);return reject(()=>api.manifest(d,u,refs,observed),"Exact manifest totals");});
add("interrupted_envelope_diagnostic",async()=>{const lines=packed.log.split("\n"),end=lines.findIndex(l=>l.startsWith("EXCEPTIONAL_H5_ADAPTIVE6_DURABLE_END ")),d=api.decode(lines.slice(0,end).join("\n"),u,api.makeSHA);u.ok(d.incomplete_envelopes===1&&!d.has_manifest,"Interrupted envelope");const m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA);u.ok(check(s).status==="RECOVERED_DIAGNOSTICS_ONLY","No incomplete envelope acceptance");});
add("wrong_chunk_ordinal",()=>reject(()=>api.decode(packed.log.replace("EXCEPTIONAL_H5_ADAPTIVE6_DURABLE_CHUNK 0 ","EXCEPTIONAL_H5_ADAPTIVE6_DURABLE_CHUNK 1 "),u,api.makeSHA),"Exact durable chunk order"));
add("noncanonical_base64",()=>reject(()=>api.decode(packed.log.replace(/(EXCEPTIONAL_H5_ADAPTIVE6_DURABLE_CHUNK 0 )([A-Za-z0-9+/])/,"$1!"),u,api.makeSHA),"Durable chunk shape"));
add("inflation_ISIZE_bound_before_allocation",async()=>{const d=api.decode(packed.log,u,api.makeSHA),m=api.manifest(d,u,refs,observed),o=d.objects[Object.keys(d.objects)[0]],z=u.b64decode(o.compressedBase64);z[z.length-4]=1;z[z.length-3]=0;z[z.length-2]=16;z[z.length-1]=0;o.compressedBase64=u.b64encode(z);o.gzip=u.rawMeta(z);let called=false;await reject(()=>api.stream(d,m,{...u,gunzip64:()=>{called=true;throw Error("Unexpected allocation");}},api.makeSHA),"Exact1MiB ISIZE before allocation");u.ok(!called,"Reject before allocating oversized raw part");});
add("exact_mixed_book_scope_and_counts",()=>{const r=check();eq([r.H6_roots,r.H7_interfaces,r.counter_H8_interfaces,r.pure_bindings,r.support_rows,r.used_supports,r.planar_local_games,r.public_certificate_checks],[1,113,666,113,37,37,185,150],"Mixed-book receipt domain");eq(r.book_ids,["H5_91_X6_109"],"One literal ID");eq(r.frame_runtime_summary,[31,1,1,1,1,1,1].map((n,frame)=>({frame,pure_rows:n,pure_steps:n*(frame<1?56:55)})),"Every direct and forced row");u.ok(r.reply_O6===20&&!r.all_first_choices_enter_pure&&r.complete_H5_controller===false&&!r.whole_H6_router_complete&&!r.ordinary_opening_complete&&!r.concrete_Lean_instance,"Exact limited scope");eq([r.direct_pure_callbacks,r.counter_callbacks,r.counter_actual_OWIN,r.forced_pure_handoffs,r.ordinary_direct_fixtures,r.ordinary_counter_fixtures],[107,6,660,6,107,666],"Exact mixed coverage");});
add("wrong_original_run",()=>reject(()=>check(base,refs,{...observed,run_id:observed.run_id+1}),"Observed original run_id"));
add("wrong_original_workflow",()=>reject(()=>check(base,refs,{...observed,workflow_path:".github/workflows/other.yml"}),"Observed original workflow_path"));
for(const key of ["job_id","run_attempt"])add("string_binding_"+key,()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source[key]=String(b.source[key]);r.source_binding=u.encoded(b);})),"Numeric source ID"));
for(const key of ["run_id","job_id","run_attempt"])add("unsafe_binding_"+key,()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source[key]=Number.MAX_SAFE_INTEGER+1;r.source_binding=u.encoded(b);})),"Numeric source ID"));
add("binding_cannot_be_frozen_after_outputs",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source_outputs_read=true;r.source_binding=u.encoded(b);})),"External pre-output metadata binding"));
add("literal_root_reply_O6_fixed",()=>reject(()=>check(mutate("runtime.json",v=>v.scope.roots[0].reply_O6=21)),"Exact mixed-book runtime fields"));
for(const frame of [0,1,2,3,4,5,6])add("frame_"+frame+"_support_witness_required",()=>reject(()=>check(mutate("runtime.json",v=>v.pure_full_board_fixtures.find(w=>w.frame===frame).token=0)),"Exact row fixture domain token"));
add("initial_H7_callback_roster_complete",()=>reject(()=>check(mutate("runtime.json",v=>v.initial_H7_records.splice(82,1))),"Exact mixed-book runtime fields"));
add("counter_H8_callback_roster_complete",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records.splice(26,1))),"Exact mixed-book runtime fields"));
add("last_selected_binding_pinned",()=>reject(()=>check(mutate("index.json",v=>v.bindings[112].reply++)),"Independent prepared data index.json"));
add("last_native_row_witness_pinned",()=>reject(()=>check(mutate("native.json",v=>v.native.row_witnesses[36].index++)),"Exact fresh native and Python geometry receipt"));
add("all_37_public_witnesses_required",()=>reject(()=>check(mutate("certificates.json",v=>v.row_witness_records.pop())),"Exact150 fresh public certificate checks"));
add("public_witnesses_in_exact_support_order",()=>reject(()=>check(mutate("certificates.json",v=>v.row_witness_records.reverse())),"Exact150 fresh public certificate checks"));
add("runtime_first_reply_exact",()=>reject(()=>check(mutate("runtime.json",v=>v.initial_H7_records[112][2]++)),"Exact mixed-book runtime fields"));
add("runtime_alias_count_required",()=>reject(()=>check(mutate("runtime.json",v=>v.pure_policy_aliases_checked=40)),"Exact mixed-book runtime fields"));
add("missing_last_direct_ordinary_fixture",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures.pop())),"All37 virtual and773 ordinary fixtures"));
add("ordinary_root_order_exact",()=>reject(()=>check(mutate("runtime.json",v=>{const a=v.ordinary_root_fixtures[0];v.ordinary_root_fixtures[0]=v.ordinary_root_fixtures[113];v.ordinary_root_fixtures[113]=a;})),"Every exact mixed-book opening"));
add("ordinary_first_O7_cannot_be_terminal",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[0].ordinary_steps=1)),"Actual113-free-cell fixture bound"));
add("virtual_OWIN_cannot_replace_DRAW_sentinel",()=>reject(()=>check(mutate("runtime.json",v=>v.pure_full_board_fixtures[0].virtual_result="OWIN")),"Pure virtual full-board sentinel"));
add("ordinary_OWIN_requires_real_line",()=>reject(()=>check(mutate("runtime.json",v=>{const p=v.ordinary_root_fixtures[0];p.final_o=[...new Set([...a.scope.frames[0].before_o,v.initial_H7_records[0][2]])].sort((a,b)=>a-b);} )),"Actual ordinary OWIN geometry"));
add("ordinary_step_total_bound",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_fixture_steps++)),"Exact ordinary fixture step total"));
add("literal_H6_start_flag_required",()=>reject(()=>check(mutate("runtime.json",v=>v.literal_H6_start_checked=false)),"Exact mixed-book runtime fields"));
for(const key of ["failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"]){
 add("completion_lifetime_"+key,()=>reject(()=>check(mutate("verified.json",v=>v[key]=false)),"Exact mixed-book completion receipt"));
 add("default_lifetime_"+key,()=>reject(()=>check(mutate("default_contract.json",v=>v[key]=false)),"Actual explicit/default rank and lifetime contract"));
}
add("guard_failed_probe_disposal_required",()=>reject(()=>check(mutate("guards.json",v=>v.failed_constructor_probe_disposal_checked=false)),"Exact33 state/terminal/cache/lifetime guards"));
add("guard_virtual_weak_key_collection_required",()=>reject(()=>check(mutate("guards.json",v=>v.checks=v.checks.filter(n=>n!=="virtual_weak_key_has_no_self_retention"))),"Exact33 state/terminal/cache/lifetime guards"));
add("default_mixed_branches_required",()=>reject(()=>check(mutate("default_contract.json",v=>v.all_direct_and_counter_branches_checked=false)),"Actual explicit/default rank and lifetime contract"));
add("default_constructor_exact43_premises",()=>reject(()=>check(mutate("default_contract.json",v=>delete v.proof_inputs[OUT+"/runtime.json"])),"Actual explicit/default rank and lifetime contract"));
add("complete_receipt_rejects_unsupported_other_book",()=>reject(()=>check(mutate("verified.json",v=>v.scope.book_ids.push("H5_91_X6_90"))),"Exact mixed-book completion receipt"));
add("driver_after_aggregate_failure_cannot_complete",()=>reject(()=>check(mutate("driver_report.json",v=>{v.failed=true;v.complete_source=false;v.complete_local_H6_controller=false;v.phases[5].returncode=1;})),"Successful original driver"));
add("failed_source_with_provisional_descriptors_is_diagnostic",()=>{const r=check({...base,sourceJobSuccess:false},refs,{...observed,job_status:"completed",job_conclusion:"failure"});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted&&!r.complete_local_H6_controller,"Provisional metadata cannot admit failed source");});
add("aggregate_phase_failure_rejected",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[5].returncode=1)),"Original phase succeeded"));
add("driver_stopped_children_flag_required",()=>reject(()=>check(mutate("driver_report.json",v=>v.all_managed_children_stopped_before_export=false)),"All managed children stopped"));
add("compressed_pipeline_real_DRAW_direct_and_forced",async()=>{const f=api.make(refs,u,{drawFixtures:[0,132,244,355,466,577,688]}),p=api.pack(f,u),x=await pipeline(f,p);eq(x.result.ordinary_fixture_results,{DRAW:7,OWIN:766},"Real nonwinning full board in direct and all six forced fixtures");u.ok(x.result.ordinary_root_fixtures===773&&x.result.pure_full_board_fixtures===37,"No reduced roster");});
add("manifest_cross_book_scope_mutation",()=>{const d=changedManifest(m=>m.scope.roots[0].X6=90);return reject(()=>api.manifest(d,u,refs,observed),"Manifest authority/frames");});
add("manifest_cross_source_attempt",()=>{const d=changedManifest(m=>m.source_attempt=String(observed.run_attempt+1));return reject(()=>api.manifest(d,u,refs,observed),"Manifest exact source");});
add("manifest_foreign_output_path",()=>{const d=changedManifest(m=>{const n=Object.keys(m.files)[0];m.files[n+"/../foreign"]=m.files[n];delete m.files[n];});return reject(()=>api.manifest(d,u,refs,observed),"Allowed exact output path");});
add("duplicate_JSON_key_rejected",()=>reject(()=>check(base,editRefs(r=>r.source_binding=r.source_binding.replace('{"authority":','{"source_outputs_read":false,"authority":'))),"Duplicate JSON key"));
add("exact_old_Hard24_tag_is_not_accepted",async()=>{const log=packed.log.split("EXCEPTIONAL_H5_ADAPTIVE6_DURABLE").join("HARD131268_EARLY24_DURABLE"),d=api.decode(log,u,api.makeSHA),m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA);u.ok(check(s).status==="RECOVERED_DIAGNOSTICS_ONLY"&&!d.has_manifest,"Other source framing remains diagnostic");});
add("counter_initial_reply_exact",()=>reject(()=>check(mutate("runtime.json",v=>v.initial_H7_records.find(r=>r[1]===27)[2]=34)),"Exact mixed-book runtime fields"));
add("pending_rank_is111",()=>reject(()=>check(mutate("runtime.json",v=>v.initial_H7_records.find(r=>r[1]===27)[4]=109)),"Exact mixed-book runtime fields"));
add("pending_metadata_has_no_direct_token",()=>reject(()=>check(mutate("runtime.json",v=>v.initial_H7_records.find(r=>r[1]===27)[5]=32)),"Exact mixed-book runtime fields"));
add("forced_handoff_reply_is41",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records[25][3]=34)),"Exact mixed-book runtime fields"));
add("forced_handoff_kind_is_single",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records[25][4]="pending")),"Exact mixed-book runtime fields"));
add("forced_handoff_rank_is109",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records[25][5]=111)),"Exact mixed-book runtime fields"));
add("forced_handoff_token_is32",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records[25][6]=33)),"Exact mixed-book runtime fields"));
add("counter_OWIN_rank_is0",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records[0][5]=109)),"Exact mixed-book runtime fields"));
add("all660_actual_counter_wins_required",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records[332][4]="single")),"Exact mixed-book runtime fields"));
add("counter_order_exact",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records.reverse())),"Exact mixed-book runtime fields"));
add("native_counter_win_count_exact",()=>reject(()=>check(mutate("native.json",v=>v.native.counter_immediate_OWIN=659)),"Exact fresh native and Python geometry receipt"));
add("native_counter_X_before_O_checked",()=>reject(()=>check(mutate("native.json",v=>v.native.all_counter_X8_nonwinning=false)),"Exact fresh native and Python geometry receipt"));
add("native_forced_handoff_count_exact",()=>reject(()=>check(mutate("native.json",v=>v.native.forced_handoffs=0)),"Exact fresh native and Python geometry receipt"));
add("native_counter_census_exact",()=>reject(()=>check(mutate("native.json",v=>v.independent_Python.counter_interfaces[25][4]="OWIN")),"Exact fresh native and Python geometry receipt"));
add("forced_virtual_board_length_is55",()=>reject(()=>check(mutate("runtime.json",v=>v.pure_full_board_fixtures[31].virtual_steps=56)),"Exact row fixture domain virtual_steps"));
add("direct_support_cannot_replace_forced_row",()=>reject(()=>check(mutate("runtime.json",v=>v.pure_full_board_fixtures[31].frame=0)),"Exact row fixture domain frame"));
add("ordinary_forced_handoff_not_terminal_at_O8",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[132].ordinary_steps=2)),"Actual113-free-cell fixture bound"));
add("ordinary_forced_reply_history_required",()=>reject(()=>check(mutate("runtime.json",v=>{const p=v.ordinary_root_fixtures[132];p.final_o=p.final_o.filter(x=>x!==41);})),"Counter-specific forced O8 handoff history"));
add("ordinary_counter_second_move_exact",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[111].initial_X8=3)),"Every exact mixed-book opening"));
add("ordinary_counter_cannot_disguise_as_direct",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[111].initial_X8=null)),"Every exact mixed-book opening"));
add("ordinary_immediate_OWIN_stops_at_second_reply",()=>reject(()=>check(mutate("runtime.json",v=>{const p=v.ordinary_root_fixtures[111],used=new Set([...p.final_x,...p.final_o]),xp=Array.from({length:125},(_,i)=>i).find(q=>!used.has(q)&&!allLines.some(l=>l.every(c=>c===q||p.final_x.includes(c))));u.ok(xp!==undefined,"Legal nonwinning X extension");used.add(xp);const op=Array.from({length:125},(_,i)=>i).find(q=>!used.has(q));p.final_x=[...p.final_x,xp].sort((a,b)=>a-b);p.final_o=[...p.final_o,op].sort((a,b)=>a-b);p.ordinary_steps=3;})),"Exact immediate counter OWIN board and timing"));
for(const key of ["all_counter_H8_interfaces_replayed","forced_handoff_identity_preserved","actual_counter_OWIN_checked"]){
 add("runtime_mixed_flag_"+key,()=>reject(()=>check(mutate("runtime.json",v=>v[key]=false)),"Exact mixed-book runtime fields"));
 add("completion_mixed_flag_"+key,()=>reject(()=>check(mutate("verified.json",v=>v[key]=false)),"Exact mixed-book completion receipt"));
}
for(const key of ["forced_handoff_identity_preserved","actual_counter_OWIN_checked"]){
 add("default_mixed_flag_"+key,()=>reject(()=>check(mutate("default_contract.json",v=>v[key]=false)),"Actual explicit/default rank and lifetime contract"));
 add("guard_mixed_flag_"+key,()=>reject(()=>check(mutate("guards.json",v=>v[key]=false)),"Exact33 state/terminal/cache/lifetime guards"));
}
for(const name of ["single_hole_counter_issued_state_and_identity","counter_specific_forced_reply_checked","counter_OWIN_stops","pending_unissued_future_replacement","pending_other_counter_issued_future_replacement","pending_future_certificate_bit_change","pending_rank_change"])add("required_guard_"+name,()=>reject(()=>check(mutate("guards.json",v=>v.checks=v.checks.filter(s=>s!==name))),"Exact33 state/terminal/cache/lifetime guards"));
add("counter_digest_unlinked_to_aggregate",()=>reject(()=>check(mutate("verified.json",v=>v.counter_H8_sha256="0".repeat(64))),"Exact mixed-book completion receipt"));
add("aggregate_mixed_semantics_exact",()=>reject(()=>check(mutate("verified.json",v=>v.controller_semantics="three_complete_literal_books_with_pure_children")),"Exact mixed-book completion receipt"));
for(const [root,firstOrdinal]of [[0,0]]){
 add("book_"+root+"_canonical_O5_is30",()=>reject(()=>check(mutate("runtime.json",v=>v.scope.roots[root].O5=20)),"Exact mixed-book runtime fields"));
 add("book_"+root+"_actual_O6_is20",()=>reject(()=>check(mutate("runtime.json",v=>v.scope.roots[root].reply_O6=30)),"Exact mixed-book runtime fields"));
 add("book_"+root+"_ordinary_root_identity",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[firstOrdinal].frame=root+1)),"Every exact mixed-book opening"));
}
for(const [n,root,first,counterOrdinal,ordinaryForced,forcedReply]of [[0,0,27,25,132,41],[1,0,53,137,244,43],[2,0,93,248,355,41],[3,0,105,359,466,41],[4,0,106,470,577,41],[5,0,108,581,688,41]]){
 add("counter_"+n+"_root_identity",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records[counterOrdinal][0]=root+1)),"Exact mixed-book runtime fields"));
 add("counter_"+n+"_initial_X7_identity",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records[counterOrdinal][1]=first===27?53:27)),"Exact mixed-book runtime fields"));
 add("counter_"+n+"_forced_token_identity",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records[counterOrdinal][6]=32+(n+1)%6)),"Exact mixed-book runtime fields"));
 add("counter_"+n+"_forced_handoff_is_live",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_root_fixtures[ordinaryForced].ordinary_steps=2)),"Actual113-free-cell fixture bound"));
 add("counter_"+n+"_forced_reply_history",()=>reject(()=>check(mutate("runtime.json",v=>{const q=v.ordinary_root_fixtures[ordinaryForced];q.final_o=q.final_o.filter(x=>x!==forcedReply);})),"Counter-specific forced O8 handoff history"));
}
add("special_counter53_cannot_reply41",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records.find(r=>r[1]===53&&r[2]===34)[3]=41)),"Exact mixed-book runtime fields"));
add("other_counter27_cannot_reply43",()=>reject(()=>check(mutate("runtime.json",v=>v.counter_H8_records.find(r=>r[1]===27&&r[2]===34)[3]=43)),"Exact mixed-book runtime fields"));
for(const key of ["run_id","job_id","run_attempt"]){
 for(const [label,value]of [["boolean",true],["zero",0],["negative",-1],["fraction",1.5]])add(label+"_literal_"+key,()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source[key]=value;r.source_binding=u.encoded(b);})),"Numeric source ID"));
 add("observed_string_"+key,()=>reject(()=>check(base,refs,{...observed,[key]:String(observed[key])}),"Observed original "+key));
}
const start=options.start||0,count=options.count===undefined?cases.length:options.count;
u.ok(Number.isSafeInteger(start)&&start>=0&&start<=cases.length&&Number.isSafeInteger(count)&&count>=0,"Bounded test slice");
for(let i=start;i<Math.min(start+count,cases.length);i++){const c=cases[i],begin=Date.now();await c.run();const row={index:i,name:c.name,pass:true,seconds:(Date.now()-begin)/1000};results.push(row);if(options.progress)await options.progress(row);}
return{format:"EXCEPTIONAL-H5-ADAPTIVE6-BLIND-SYNTHETIC-TESTS-V1",total_cases:cases.length,start,executed:results.length,passed:results.length,results,synthetic_metadata_only:true,original_parent_outputs_read:false,source_or_native_execution:false};
}
