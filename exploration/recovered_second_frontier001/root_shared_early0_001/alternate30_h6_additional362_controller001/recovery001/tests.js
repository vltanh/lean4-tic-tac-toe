async function testH6362Recovery(u,api,refs,options){
"use strict";options=options||{};
const clone=v=>JSON.parse(JSON.stringify(v)),eq=(a,b,m)=>u.ok(u.same(a,b),m),a=u.parse(refs.authority),P=a.prefix,binding=u.parse(refs.source_binding),OUT=binding.output;
const fixture=options.fixture||api.make(refs,u),packed=options.packed||api.pack(fixture,u),base=packed.transport,observed=fixture.observed;
const passStatus="ACCEPT_COMPLETE_PRODUCER_H6362_CONTROLLER",results=[];
function check(t=base,r=refs,o=observed){return api.check(t,u,r,o);}
async function reject(fn,needle){let error=null;try{await fn();}catch(e){error=String(e.message||e);}u.ok(error!==null,"Expected rejection");if(needle)u.ok(error.includes(needle),"Wrong rejection: "+error+" expected "+needle);return error;}
function mutate(name,change){const path=name==="complete.json"?P+"/complete.json":OUT+"/"+name,t={...base,captured:{...base.captured},filePins:{...base.filePins}},value=u.parse(t.captured[path]);change(value);const raw=u.encoded(value);t.captured[path]=raw;t.filePins[path]=u.rawMeta(u.bytes(raw));return t;}
function editRefs(change){const r={...refs,dependencies:{...refs.dependencies}};change(r);return r;}
async function pipeline(f=fixture,p=packed,o=observed){const d=api.decode(p.log,u,api.makeSHA),m=api.manifest(d,u,f.refs,o),s=await api.stream(d,m,u,api.makeSHA);return{decoded:d,plan:m,stream:s,result:api.check(s,u,f.refs,o)};}
function changedManifest(change){const d=api.decode(packed.log,u,api.makeSHA);change(d.manifest.value);d.manifest.rawText=u.encoded(d.manifest.value);d.manifest.pin=u.rawMeta(u.bytes(d.manifest.rawText));return d;}
const cases=[],add=(name,run)=>cases.push({name,run});
add("complete_full19_file_pipeline",async()=>{const x=await pipeline();u.ok(x.result.status===passStatus,"Complete synthetic pipeline");eq([x.result.original_files,x.result.child_union_count,x.result.static_input_count,x.result.initial_input_count,x.result.receipt_input_count,x.result.explicit_input_count,x.result.default_input_count],[19,372,393,394,400,401,402],"Exact nine-child closures");eq(x.result,check(),"Stream and direct handoff agree");});
add("all_DRAW_is_reported_without_invented_OWIN",()=>{const f=api.make(refs,u,{allDraw:true}),p=api.pack(f,u);eq(check(p.transport).ordinary_terminal_kinds,["DRAW"],"Honest ordinary terminal report");});
add("zero_byte_seven_process_logs",async()=>{const f=api.make(refs,u,{emptyLogs:true}),p=api.pack(f,u),x=await pipeline(f,p);u.ok(x.result.status===passStatus&&x.result.original_gzip_objects===12,"No object allocated for empty logs");});
add("empty_original_log_diagnostic",async()=>{const d=api.decode("",u,api.makeSHA),m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA),r=check(s);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted&&r.original_log.bytes===0,"Empty output stays diagnostic");});
add("wrong_original_job",()=>reject(()=>check(base,refs,{...observed,job_id:observed.job_id+1}),"Observed original source job_id"));
add("wrong_original_head",()=>reject(()=>check(base,refs,{...observed,head_sha:"0".repeat(40)}),"Observed original source head_sha"));
add("wrong_original_attempt",()=>reject(()=>check(base,refs,{...observed,run_attempt:2}),"Observed original source run_attempt"));
add("wrong_workflow",()=>reject(()=>check(base,refs,{...observed,workflow_path:".github/workflows/other.yml"}),"Observed original source workflow_path"));
add("string_source_ID_rejected",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.source.run_id=String(b.source.run_id);r.source_binding=u.encoded(b);})),"Source integer"));
add("binding_wrong_authority",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.authority.sha256="0".repeat(64);r.source_binding=u.encoded(b);})),"Binding authority"));
add("binding_wrong_output",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.output+="-copy";r.source_binding=u.encoded(b);})),"Original output directory"));
add("authority_bytes_changed",()=>reject(()=>check(base,editRefs(r=>r.authority+=" ")),"Exact parent authority"));
add("completed_child_dependency_changed",()=>reject(()=>check(base,editRefs(r=>r.dependencies.primary+=" ")),"Dependency bytes primary"));
add("completed_child_dependency_missing",()=>reject(()=>check(base,editRefs(r=>delete r.dependencies.finite4)),"Nine exact raw dependency records"));
add("preoutput_geometry_changed",()=>reject(()=>check(base,editRefs(r=>r.expected_geometry+=" ")),"Exact pre-output reference expected_geometry"));
add("preoutput_interfaces_changed",()=>reject(()=>check(base,editRefs(r=>r.expected_interfaces+=" ")),"Exact pre-output reference expected_interfaces"));
add("preoutput_fixture_plan_changed",()=>reject(()=>check(base,editRefs(r=>r.expected_fixture_plan+=" ")),"Exact pre-output reference expected_fixture_plan"));
add("failed_original_is_diagnostic",()=>{const r=check({...base,sourceJobSuccess:false},refs,{...observed,job_conclusion:"failure"});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted&&r.diagnostics.includes("original_job_not_success"),"Failed source cannot complete");});
add("missing_normal_file",()=>{const t={...base,filePins:{...base.filePins}};delete t.filePins[OUT+"/runtime-002.json"];return reject(()=>check(t),"All19 original files");});
add("raw_text_hash_mismatch",()=>{const t={...base,captured:{...base.captured}};t.captured[OUT+"/runtime-000.json"]+=" ";return reject(()=>check(t),"Every complete original file hash");});
add("geometry_wrong_interface_count",()=>reject(()=>check(mutate("geometry.json",v=>v.runtime_X7_interfaces--)),"Exact independent geometry receipt"));
add("runtime_wrong_batch_count",()=>reject(()=>check(mutate("runtime-000.json",v=>v.interfaces--)),"Exact runtime batch"));
add("runtime_wrong_role_partition",()=>reject(()=>check(mutate("runtime-000.json",v=>v.role_handoffs.direct--)),"Exact runtime batch"));
add("runtime_wrong_handoff_digest",()=>reject(()=>check(mutate("runtime-001.json",v=>v.handoff_sha256="0".repeat(64))),"Exact runtime batch"));
add("runtime_wrong_child_depth",()=>reject(()=>check(mutate("runtime-000.json",v=>v.reply_remaining_counts["0"]++)),"Exact per-batch inherited remaining counts"));
add("runtime_changed_input_pin",()=>reject(()=>check(mutate("runtime-000.json",v=>v.proof_inputs[P+"/source.py"].sha256="0".repeat(64))),"Runtime initial closure"));
add("runtime_overclaims_per_callback_rehash",()=>reject(()=>check(mutate("runtime-000.json",v=>v.strict_rehash_at_every_runtime_callback=true)),"Honest cached/sampled runtime scope"));
add("runtime_overclaims110_ordinary_deviations",()=>reject(()=>check(mutate("runtime-000.json",v=>v.all110_counter_deviations_replayed_here=true)),"Honest cached/sampled runtime scope"));
add("runtime_boundary_authentication_missing",()=>reject(()=>check(mutate("runtime-000.json",v=>v.strict_public_and_input_checks_at_boundaries=false)),"Runtime flag strict_public_and_input_checks_at_boundaries"));
add("counter_callback_digest_malformed",()=>reject(()=>check(mutate("runtime-000.json",v=>v.counter_callback_sha256="bad")),"Producer counter callback digest"));
add("counter_callback_digest_unlinked",()=>reject(()=>check(mutate("runtime-000.json",v=>v.counter_callback_sha256="0".repeat(64))),"Exact complete original controller receipt"));
add("finite_callback_census_wrong",()=>reject(()=>check(mutate("fixtures.json",v=>v.finite_callbacks--)),"Exact exhaustive finite census/digest finite_callbacks"));
add("finite_terminal_digest_wrong",()=>reject(()=>check(mutate("fixtures.json",v=>v.finite_terminal_sha256="0".repeat(64))),"Exact exhaustive finite census/digest finite_terminal_sha256"));
add("reachable_finite_entry_omitted",()=>reject(()=>check(mutate("fixtures.json",v=>v.reachable_finite_entries.pop())),"All11 exact reachable finite entries"));
add("fixture_role_changed",()=>reject(()=>check(mutate("fixtures.json",v=>v.ordinary_fixtures[0].role="primary")),"Actual planned fixture role"));
add("premature_DRAW",()=>reject(()=>check(mutate("fixtures.json",v=>{v.ordinary_fixtures[0].result="DRAW";v.ordinary_fixtures[0].calls=2;})),"Actual ordinary terminal timing"));
add("late_OWIN",()=>reject(()=>check(mutate("fixtures.json",v=>{v.ordinary_fixtures[0].result="OWIN";v.ordinary_fixtures[0].calls=57;})),"Actual ordinary terminal timing"));
add("fixture_depth_increase",()=>reject(()=>check(mutate("fixtures.json",v=>v.ordinary_fixtures.find(f=>f.remaining_path[0]===2).remaining_path=[2,2,0])),"Strict finite handoff decrease"));
add("nested_finite_handoff_omitted",()=>reject(()=>check(mutate("fixtures.json",v=>v.nested_decrements.finite22.pop())),"Actual nested fixture accounting"));
add("invented_terminal_kind",()=>reject(()=>check(mutate("fixtures.json",v=>v.ordinary_terminal_kinds=["DRAW"])),"Only observed ordinary terminal kinds"));
add("mutation_guard_omitted",()=>reject(()=>check(mutate("guards.json",v=>v.mutation_rejections.pop())),"All35 pre-public mutation probes"));
add("wrong_finite_mutation_kind",()=>reject(()=>check(mutate("guards.json",v=>v.mutation_rejections[16]="finite26:pure_mask_mutation")),"All35 pre-public mutation probes"));
add("cache_boundary_guard_omitted",()=>reject(()=>check(mutate("guards.json",v=>v.guard_rejections.splice(12,1))),"Exact strict/cache rejection probes"));
add("unbound_loaded_module",()=>reject(()=>check(mutate("guards.json",v=>{v.loaded_repository_python.push(P+"/unbound.py");v.loaded_repository_python.sort();})),"All loaded Python modules bound"));
add("missing_actual_child_module",()=>reject(()=>check(mutate("guards.json",v=>{v.loaded_repository_python=v.loaded_repository_python.filter(p=>p!==a.providers.direct.prefix+"/source.py");})),"Every actual role entry module loaded"));
add("completed_child_map_omitted",()=>reject(()=>check(mutate("verified.json",v=>delete v.completed_child_inputs.finite4)),"Exact complete original controller receipt"));
add("receipt_closure_omits_gate_output",()=>reject(()=>check(mutate("verified.json",v=>delete v.proof_inputs[OUT+"/guards.json"])),"Exact complete original controller receipt"));
add("unearned_whole_H6_claim",()=>reject(()=>check(mutate("verified.json",v=>v.whole_H6_router_complete=true)),"Exact complete original controller receipt"));
add("unearned_Lean_claim",()=>reject(()=>check(mutate("verified.json",v=>v.concrete_Lean_instance=true)),"Exact complete original controller receipt"));
add("wrong_original_default_root",()=>reject(()=>check(mutate("complete.json",v=>v.root+="-copy")),"Exact original default descriptor"));
add("default_closure_missing_child_pin",()=>reject(()=>check(mutate("default_contract.json",v=>delete v.proof_inputs[a.providers.primary.prefix+"/source.py"])),"Actual strict explicit/no-argument default contract"));
add("default_strict_hook_not_checked",()=>reject(()=>check(mutate("default_contract.json",v=>v.strict_public_hook_exercised=false)),"Actual strict explicit/no-argument default contract"));
add("resident_memory_bound",()=>reject(()=>check(mutate("performance.json",v=>v.rss_kib=245761)),"Resident-memory cap"));
add("wrong_completed_input_counts",()=>reject(()=>check(mutate("performance.json",v=>v.default_proof_inputs=401)),"Exact completed input counts"));
add("driver_failed_despite_manifest",()=>reject(()=>check(mutate("driver_report.json",v=>v.failed=true)),"Successful original driver"));
add("unreaped_child_process",()=>reject(()=>check(mutate("driver_report.json",v=>v.unreaped_children=[123])),"No unreaped child"));
add("missing_runtime_process",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases.splice(2,1))),"All7 isolated successful phases"));
add("wrong_batch_process_argument",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[2].argv[11]="0")),"Exact phase authority/output/batch"));
add("wrong_process_authority",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[0].argv[5]="0".repeat(64))),"Exact phase authority/output/batch"));
add("wrong_process_log_pin",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[0].log.sha256="0".repeat(64))),"Exact original phase log"));
add("failed_process_returncode",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[1].returncode=1)),"Original phase success"));
add("failed_signal_preflight",()=>reject(()=>check(mutate("termination_preflight.json",v=>v.all_children_reaped=false)),"Real-signal preflight"));
add("partial_export_diagnostic_only",async()=>{const f={...fixture,files:{...fixture.files}};for(const n of [P+"/complete.json",OUT+"/verified.json",OUT+"/default_contract.json"])delete f.files[n];const p=api.pack(f,u,{complete:false}),x=await pipeline(f,p);u.ok(x.result.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!x.result.sourceCompletionAccepted,"Partial files cannot complete");});
add("partial_manifest_cannot_carry_default",async()=>{const p=api.pack(fixture,u,{complete:false}),d=api.decode(p.log,u,api.makeSHA);return reject(()=>api.manifest(d,u,refs,observed),"Completed descriptor/receipt requires complete claim");});
add("missing_object_diagnostic_only",async()=>{const d=api.decode(packed.log,u,api.makeSHA);delete d.objects[Object.keys(d.objects)[0]];const m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA),r=check(s);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&r.diagnostics.includes("missing_original_files"),"Missing object cannot complete");});
add("orphan_object_prevents_completion",()=>{const r=check({...base,unreferencedObjects:["objects/"+"0".repeat(64)+".gz"]});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted,"Orphan diagnostics cannot complete");});
add("manifest_completion_flags_disagree",()=>{const d=changedManifest(m=>m.complete_source=false);return reject(()=>api.manifest(d,u,refs,observed),"Joint local scope");});
add("manifest_raw_limit",()=>{const d=changedManifest(m=>m.total_raw_bytes=16*1048576+1);return reject(()=>api.manifest(d,u,refs,observed),"Totals");});
add("manifest_part_interval",()=>{const d=changedManifest(m=>Object.values(m.files).find(r=>r.parts.length).parts[0].raw.bytes++);return reject(()=>api.manifest(d,u,refs,observed),"Exact part intervals");});
add("manifest_object_count",()=>{const d=changedManifest(m=>m.objects++);return reject(()=>api.manifest(d,u,refs,observed),"Exact manifest totals");});
add("interrupted_envelope_diagnostic",async()=>{const lines=packed.log.split("\n"),end=lines.findIndex(l=>l.startsWith("O30_H6362_DURABLE_END ")),d=api.decode(lines.slice(0,end).join("\n"),u,api.makeSHA);u.ok(d.incomplete_envelopes===1&&!d.has_manifest,"Incomplete envelope");const m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA);u.ok(check(s).status==="RECOVERED_DIAGNOSTICS_ONLY","Interrupted stream cannot complete");});
add("wrong_chunk_ordinal",()=>reject(()=>api.decode(packed.log.replace("O30_H6362_DURABLE_CHUNK 0 ","O30_H6362_DURABLE_CHUNK 1 "),u,api.makeSHA),"Exact durable chunk order"));
add("noncanonical_base64",()=>reject(()=>api.decode(packed.log.replace(/(O30_H6362_DURABLE_CHUNK 0 )([A-Za-z0-9+/])/,"$1!"),u,api.makeSHA),"Durable chunk shape"));
add("inflation_ISIZE_checked_before_allocation",async()=>{const d=api.decode(packed.log,u,api.makeSHA),m=api.manifest(d,u,refs,observed),name=Object.keys(d.objects)[0],o=d.objects[name],z=u.b64decode(o.compressedBase64);z[z.length-4]=1;z[z.length-3]=0;z[z.length-2]=16;z[z.length-1]=0;o.compressedBase64=u.b64encode(z);o.gzip=u.rawMeta(z);let called=false;const limited={...u,gunzip64:()=>{called=true;throw Error("Unexpected allocation");}};await reject(()=>api.stream(d,m,limited,api.makeSHA),"Exact1MiB ISIZE before allocation");u.ok(!called,"Inflation prevented before allocating oversized output");});
add("new_primary002_dependency_omitted",()=>reject(()=>check(base,editRefs(r=>delete r.dependencies.primary002)),"Nine exact raw dependency records"));
add("new_primary002_module_missing",()=>reject(()=>check(mutate("guards.json",v=>{v.loaded_repository_python=v.loaded_repository_python.filter(p=>p!==a.providers.primary002.prefix+"/source.py");})),"Every actual role entry module loaded"));
add("final_batch_inherits_exact_finite_depths",()=>reject(()=>check(mutate("runtime-002.json",v=>{v.reply_remaining_counts["1"]++;v.reply_remaining_counts["2"]--;})),"Exact per-batch inherited remaining counts"));
add("finite26_spurious_nested_handoff",()=>reject(()=>check(mutate("fixtures.json",v=>v.nested_decrements.finite26=[104270])),"Actual nested fixture accounting"));
add("inactive_finite4_spurious_nested_handoff",()=>reject(()=>check(mutate("fixtures.json",v=>v.nested_decrements.finite4=[39460])),"Actual nested fixture accounting"));
add("new_primary004_mutation_mislabeled_as_finite",()=>reject(()=>check(mutate("guards.json",v=>{const k=v.mutation_rejections.indexOf("primary004:pure_mask_mutation");u.ok(k>=0,"Actual primary004 probe");v.mutation_rejections[k]="primary004:finite_reply_mutation";})),"All35 pre-public mutation probes"));
add("new_primary004_dependency_omitted",()=>reject(()=>check(base,editRefs(r=>delete r.dependencies.primary004)),"Nine exact raw dependency records"));
add("new_primary004_module_missing",()=>reject(()=>check(mutate("guards.json",v=>{v.loaded_repository_python=v.loaded_repository_python.filter(p=>p!==a.providers.primary004.prefix+"/source.py");})),"Every actual role entry module loaded"));
add("prior3100_root_scope_rejected",()=>reject(()=>check(mutate("geometry.json",v=>v.frame.selected_H6_roots=3100)),"Exact independent geometry receipt"));
add("old20_runtime_batches_rejected",()=>reject(()=>check(mutate("verified.json",v=>v.runtime_batches=20)),"Exact complete original controller receipt"));
const start=options.start||0,count=options.count===undefined?cases.length:options.count;
u.ok(Number.isSafeInteger(start)&&start>=0&&start<=cases.length&&Number.isSafeInteger(count)&&count>=0,"Bounded test slice");
for(let i=start;i<Math.min(start+count,cases.length);i++){const c=cases[i],begin=Date.now();await c.run();const row={index:i,name:c.name,pass:true,seconds:(Date.now()-begin)/1000};results.push(row);if(options.progress)await options.progress(row);}
return{format:"O30-H6362-BLIND-RECOVERY-SYNTHETIC-TESTS-V1",total_cases:cases.length,start,executed:results.length,passed:results.length,results,
synthetic_metadata_only:true,original_parent_outputs_read:false,source_or_native_execution:false};
}
