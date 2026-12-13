async function testRetiming44Recovery(u,api,refs,options){
"use strict";options=options||{};
const clone=v=>JSON.parse(JSON.stringify(v)),eq=(a,b,m)=>u.ok(u.same(a,b),m),a=u.parse(refs.authority),P=a.prefix,binding=u.parse(refs.source_binding),OUT=binding.output;
const fixture=options.fixture||api.make(refs,u),packed=options.packed||api.pack(fixture,u),base=packed.transport,observed=fixture.observed;
const passStatus="ACCEPT_COMPLETE_PRODUCER_RETIMING44_CONTROLLER",results=[];
function check(t=base,r=refs,o=observed){return api.check(t,u,r,o);}
async function reject(fn,needle){let error=null;try{await fn();}catch(e){error=String(e.message||e);}u.ok(error!==null,"Expected rejection");if(needle)u.ok(error.includes(needle),"Wrong rejection: "+error+" expected "+needle);return error;}
function mutate(name,change){const path=name==="complete.json"?P+"/complete.json":OUT+"/"+name,t={...base,captured:{...base.captured},filePins:{...base.filePins}},value=u.parse(t.captured[path]);change(value);const raw=u.encoded(value);t.captured[path]=raw;t.filePins[path]=u.rawMeta(u.bytes(raw));return t;}
function editRefs(change){const r={...refs,dependencies:{...refs.dependencies}};change(r);return r;}
async function pipeline(f=fixture,p=packed,o=observed){const d=api.decode(p.log,u,api.makeSHA),m=api.manifest(d,u,f.refs,o),s=await api.stream(d,m,u,api.makeSHA);return{decoded:d,plan:m,stream:s,result:api.check(s,u,f.refs,o)};}
const cases=[];
const add=(name,run)=>cases.push({name,run});
add("complete_original_shaped_transport",async()=>{const x=await pipeline();u.ok(x.result.status===passStatus,"Complete synthetic metadata");eq([x.result.original_files,x.result.initial_input_count,x.result.receipt_input_count,x.result.default_input_count],[10,1271,1273,1275],"Exact closures");eq(x.result,check(),"Independent stream and unit handoff");});
add("all_DRAW_fixture_metadata_is_honest",()=>{const f=api.make(refs,u,{allDraw:true}),p=api.pack(f,u);eq(check(p.transport).ordinary_terminal_kinds,["DRAW"],"No invented OWIN observation");});
add("zero_byte_process_logs",async()=>{const f=api.make(refs,u,{emptyLogs:true}),p=api.pack(f,u),x=await pipeline(f,p);u.ok(x.result.status===passStatus&&x.result.original_gzip_objects===8,"Zero files require no gzip part");});
add("wrong_observed_job",()=>reject(()=>check(base,refs,{...observed,job_id:observed.job_id+1}),"Observed original source job_id"));
add("wrong_observed_head",()=>reject(()=>check(base,refs,{...observed,head_sha:"0".repeat(40)}),"Observed original source head_sha"));
add("wrong_observed_attempt",()=>reject(()=>check(base,refs,{...observed,run_attempt:2}),"Observed original source run_attempt"));
add("wrong_workflow",()=>reject(()=>check(base,refs,{...observed,workflow_path:".github/workflows/other.yml"}),"Observed original source workflow_path"));
add("binding_authority_mutation",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.authority.sha256="0".repeat(64);r.source_binding=u.encoded(b);})),"Binding authority"));
add("binding_output_mutation",()=>reject(()=>check(base,editRefs(r=>{const b=u.parse(r.source_binding);b.output+="-copy";r.source_binding=u.encoded(b);})),"Original output directory"));
add("authority_bytes_mutation",()=>reject(()=>check(base,editRefs(r=>r.authority+=" ")),"Exact parent authority"));
add("dependency_bytes_mutation",()=>reject(()=>check(base,editRefs(r=>r.dependencies.finite22+=" ")),"Dependency bytes finite22"));
add("dependency_omitted",()=>reject(()=>check(base,editRefs(r=>delete r.dependencies.direct)),"Four exact raw dependency records"));
add("geometry_reference_mutation",()=>reject(()=>check(base,editRefs(r=>r.expected_geometry+=" ")),"Exact geometry reference"));
add("handoff_reference_mutation",()=>reject(()=>check(base,editRefs(r=>r.expected_handoffs+=" ")),"Exact indexed handoff reference"));
add("fixture_reference_mutation",()=>reject(()=>check(base,editRefs(r=>r.expected_fixture_plan+=" ")),"Exact88 fixture plan"));
add("peer_reference_mutation",()=>reject(()=>check(base,editRefs(r=>r.peer_geometry_report+=" ")),"Independent role geometry"));
add("failed_original_job_stays_diagnostic",()=>{const r=check({...base,sourceJobSuccess:false},refs,{...observed,job_conclusion:"failure"});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.sourceCompletionAccepted&&r.diagnostics.includes("original_job_not_success"),"Failed job cannot complete");});
add("missing_original_file",()=>{const t={...base,filePins:{...base.filePins}};delete t.filePins[OUT+"/runtime.json"];return reject(()=>check(t),"All ten exact original files");});
add("raw_capture_hash_mismatch",()=>{const t={...base,captured:{...base.captured}};t.captured[OUT+"/runtime.json"]+=" ";return reject(()=>check(t),"Original text pin");});
add("geometry_special_removed",()=>reject(()=>check(mutate("geometry.json",v=>v.exceptional.pop())),"Fresh exact geometry receipt"));
add("wrong_runtime_role_partition",()=>reject(()=>check(mutate("runtime.json",v=>v.role_handoffs.finite22--)),"All4972 role handoffs"));
add("wrong_runtime_depth_count",()=>reject(()=>check(mutate("runtime.json",v=>v.remaining_counts.main60["0"]++)),"Actual accepted child depths"));
add("wrong_nested_decrement",()=>reject(()=>check(mutate("runtime.json",v=>v.nested_decrements.finite22=[2,0])),"All nested decrement probes"));
add("wrong_handoff_digest",()=>reject(()=>check(mutate("runtime.json",v=>v.handoff_sha256="0".repeat(64))),"Exact actual child identity transcript"));
add("missing_descendant_mutation_probe",()=>reject(()=>check(mutate("runtime.json",v=>v.mutation_rejections.pop())),"All20 pre-public payload/state mutation probes"));
add("wrong_finite_mutation_probe_kind",()=>reject(()=>check(mutate("runtime.json",v=>v.mutation_rejections[6]="finite22:pure_mask_mutation")),"All20 pre-public payload/state mutation probes"));
add("cached_public_guard_missing",()=>reject(()=>check(mutate("runtime.json",v=>v.guard_rejections.pop())),"Exact input and cache guard probes"));
add("unbound_loaded_module",()=>reject(()=>check(mutate("runtime.json",v=>{v.loaded_repository_python.push(P+"/unbound.py");v.loaded_repository_python.sort();})),"Every loaded repository module bound"));
add("missing_actual_child_module",()=>reject(()=>check(mutate("runtime.json",v=>{v.loaded_repository_python=v.loaded_repository_python.filter(p=>p!==a.providers.finite22.prefix+"/source.py");})),"Actual verifier and all child entry modules loaded"));
add("runtime_input_pin_changed",()=>reject(()=>check(mutate("runtime.json",v=>v.proof_inputs[P+"/source.py"].sha256="0".repeat(64))),"Runtime exact original initial closure"));
add("special_fixture_role_changed",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_fixtures[1].role="main60")),"Actual planned start/orientation/role"));
add("premature_fixture_DRAW",()=>reject(()=>check(mutate("runtime.json",v=>{v.ordinary_fixtures[0].result="DRAW";v.ordinary_fixtures[0].calls=2;})),"Actual ordinary terminal timing"));
add("late_fixture_OWIN",()=>reject(()=>check(mutate("runtime.json",v=>{v.ordinary_fixtures[0].result="OWIN";v.ordinary_fixtures[0].calls=57;})),"Actual ordinary terminal timing"));
add("invented_observed_terminal_kind",()=>reject(()=>check(mutate("runtime.json",v=>v.ordinary_terminal_kinds=["DRAW"])),"Only observed terminal kinds"));
add("missing_completed_child_boundary",()=>reject(()=>check(mutate("verified.json",v=>delete v.completed_child_inputs.finite22)),"Exact complete original controller receipt"));
add("false_payload_identity_flag",()=>reject(()=>check(mutate("verified.json",v=>v.all_child_payload_identities_preserved=false)),"Exact complete original controller receipt"));
add("unearned_opening_claim",()=>reject(()=>check(mutate("verified.json",v=>v.ordinary_opening_complete=true)),"Exact complete original controller receipt"));
add("unearned_Lean_claim",()=>reject(()=>check(mutate("verified.json",v=>v.concrete_Lean_instance=true)),"Exact complete original controller receipt"));
add("wrong_original_default_root",()=>reject(()=>check(mutate("complete.json",v=>v.root+="-copy")),"Exact original default descriptor"));
add("default_boundary_missing_child_pin",()=>reject(()=>check(mutate("default_contract.json",v=>delete v.proof_inputs[a.providers.finite22.prefix+"/source.py"])),"Actual explicit and no-argument default boundary"));
add("no_argument_default_unchecked",()=>reject(()=>check(mutate("default_contract.json",v=>v.actual_no_argument_constructor_checked=false)),"Actual explicit and no-argument default boundary"));
add("resident_memory_cap",()=>reject(()=>check(mutate("performance.json",v=>v.rss_kib=245761)),"Resident-memory bound"));
add("performance_runtime_not_restored",()=>reject(()=>check(mutate("performance.json",v=>v.runtime_restored=false)),"Actual bounded gate/default checks"));
add("driver_failed_despite_complete_manifest",()=>reject(()=>check(mutate("driver_report.json",v=>v.failed=true)),"Successful original driver"));
add("unreaped_process",()=>reject(()=>check(mutate("driver_report.json",v=>v.unreaped_children=[123])),"No unreaped child"));
add("child_archive_restore_not_confirmed",()=>reject(()=>check(mutate("driver_report.json",v=>v.main60_archive_restored=false)),"Exact inherited restoration semantics"));
add("wrong_child_restore_manifest",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[0].argv[8]+="-copy")),"Exact completed main60 restoration"));
add("wrong_verifier_authority",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[1].argv[5]="0".repeat(64))),"Exact verifier authority/output"));
add("failed_phase",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[1].returncode=1)),"Original phase success"));
add("wrong_phase_log_pin",()=>reject(()=>check(mutate("driver_report.json",v=>v.phases[1].log.sha256="0".repeat(64))),"Exact original phase log"));
add("failed_signal_preflight",()=>reject(()=>check(mutate("termination_preflight.json",v=>v.all_children_reaped=false)),"Real-signal preflight"));
add("incomplete_export_retains_diagnostics",async()=>{const f={...fixture,files:{...fixture.files}};for(const n of [P+"/complete.json",OUT+"/verified.json",OUT+"/default_contract.json"])delete f.files[n];const p=api.pack(f,u,{complete:false}),x=await pipeline(f,p);u.ok(x.result.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!x.result.sourceCompletionAccepted,"Incomplete original diagnostics only");});
add("partial_manifest_cannot_carry_receipt",async()=>{const p=api.pack(fixture,u,{complete:false}),d=api.decode(p.log,u,api.makeSHA);return reject(()=>api.manifest(d,u,refs,observed),"Completed descriptor/receipt requires complete claim");});
add("missing_manifest_is_diagnostic",async()=>{const d=api.decode(packed.log,u,api.makeSHA);d.manifest=null;const m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA),r=check(s);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&r.diagnostics.includes("no_manifest"),"Manifest absent");});
add("missing_object_is_diagnostic",async()=>{const d=api.decode(packed.log,u,api.makeSHA);delete d.objects[Object.keys(d.objects)[0]];const m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA),r=check(s);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&r.diagnostics.includes("missing_original_files"),"Object absent");});
add("wrong_manifest_child_restore_pin",async()=>{const d=api.decode(packed.log,u,api.makeSHA);d.manifest.value.child_restore_manifest.sha256="0".repeat(64);d.manifest.rawText=u.encoded(d.manifest.value);d.manifest.pin=u.rawMeta(u.bytes(d.manifest.rawText));return reject(()=>api.manifest(d,u,refs,observed),"Exact permanent main60 restore premise");});
add("manifest_declared_total_over_cap",async()=>{const d=api.decode(packed.log,u,api.makeSHA);d.manifest.value.total_raw_bytes=32*1048576+1;d.manifest.rawText=u.encoded(d.manifest.value);d.manifest.pin=u.rawMeta(u.bytes(d.manifest.rawText));return reject(()=>api.manifest(d,u,refs,observed),"Totals");});
add("manifest_part_interval_overflow",async()=>{const d=api.decode(packed.log,u,api.makeSHA),record=Object.values(d.manifest.value.files).find(r=>r.parts.length);record.parts[0].raw.bytes++;d.manifest.rawText=u.encoded(d.manifest.value);d.manifest.pin=u.rawMeta(u.bytes(d.manifest.rawText));return reject(()=>api.manifest(d,u,refs,observed),"Exact part intervals");});
add("manifest_objects_count_mismatch",async()=>{const d=api.decode(packed.log,u,api.makeSHA);d.manifest.value.objects++;d.manifest.rawText=u.encoded(d.manifest.value);d.manifest.pin=u.rawMeta(u.bytes(d.manifest.rawText));return reject(()=>api.manifest(d,u,refs,observed),"Exact manifest totals");});
add("interrupted_envelope_is_not_accepted",async()=>{const lines=packed.log.split("\n"),firstEnd=lines.findIndex(l=>l.startsWith("RETIMING44_DURABLE_END "));const log=lines.slice(0,firstEnd).join("\n"),d=api.decode(log,u,api.makeSHA);u.ok(d.incomplete_envelopes===1&&!d.has_manifest,"Interrupted transport diagnostic");const m=api.manifest(d,u,refs,observed),s=await api.stream(d,m,u,api.makeSHA),r=check(s);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY","Interrupted metadata cannot complete");});
add("wrong_chunk_ordinal",()=>reject(()=>api.decode(packed.log.replace("RETIMING44_DURABLE_CHUNK 0 ","RETIMING44_DURABLE_CHUNK 1 "),u,api.makeSHA),"Exact durable chunk order"));
add("noncanonical_chunk_base64",()=>reject(()=>api.decode(packed.log.replace(/(RETIMING44_DURABLE_CHUNK 0 )([A-Za-z0-9+/])/, "$1!"),u,api.makeSHA),"Durable chunk shape"));
add("corrupted_gzip_bytes",()=>reject(()=>api.decode(packed.log.replace(/(RETIMING44_DURABLE_CHUNK 0 )H/,"$1A"),u,api.makeSHA)));
const start=options.start||0,count=options.count===undefined?cases.length:options.count;
u.ok(Number.isSafeInteger(start)&&start>=0&&start<=cases.length&&Number.isSafeInteger(count)&&count>=0,"Bounded test slice");
for(let i=start;i<Math.min(start+count,cases.length);i++){const c=cases[i],begin=Date.now();await c.run();results.push({index:i,name:c.name,pass:true,seconds:(Date.now()-begin)/1000});}
return{format:"RETIMING44-BLIND-RECOVERY-SYNTHETIC-TESTS-V2",total_cases:cases.length,start,executed:results.length,passed:results.length,results,
 synthetic_metadata_only:true,original_parent_outputs_read:false,source_or_native_execution:false};
}
