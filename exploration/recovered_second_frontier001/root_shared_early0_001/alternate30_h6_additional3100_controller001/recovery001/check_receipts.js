function checkH63100Recovery(t,u,refs,observed){
"use strict";
const M=1024*1024,P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional3100_controller001";
const A={"bytes":177330,"sha256":"95fb35149693e259af51b3f680ed686154f21337a3df80a7e0cf96a20611b94a"};
const {ok,same,parse,bytes,rawMeta,encoded}=u,eq=(a,b,m)=>ok(same(a,b),m);
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m),pin=s=>rawMeta(bytes(s));
const integer=(x,lo,hi,m)=>ok(Number.isSafeInteger(x)&&x>=lo&&x<=hi,m),finite=(x,lo,hi,m)=>ok(typeof x==="number"&&Number.isFinite(x)&&x>=lo&&x<=hi,m);
const part=p=>({bytes:p.bytes,sha256:p.sha256}),sha=(s,m)=>ok(typeof s==="string"&&/^[0-9a-f]{64}$/.test(s),m);
function map(raw){ok(u.object(raw),"Pin map");const out={};for(const[name,p]of Object.entries(raw)){ok(name&&!name.startsWith("/")&&!name.includes("\\")&&!name.split("/").some(x=>!x||x==="."||x===".."),"Safe input path");u.pinShape(p,512*M);out[name]=part(p);}return out;}
function merge(...maps){const out={};for(const m of maps)for(const[name,p]of Object.entries(m)){if(Object.hasOwn(out,name))eq(out[name],part(p),"Conflicting input pin");out[name]=part(p);}return out;}
const roles=["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002"],counts={direct:45,primary:99,alternate:41,finite26:65,finite22:63,finite4:50,narrow:47,primary002:69};
const roleCounts={direct:248981,primary:90026,alternate:664,finite26:37,finite22:17,finite4:6,narrow:0,primary002:10569};
const domains={direct:186095,primary:53262,alternate:362,finite26:26,finite22:22,finite4:4,narrow:1,primary002:6188};
const PHASES=["geometry",...Array.from({length:20},(_,i)=>"runtime-"+String(i).padStart(3,"0")),"fixtures","guards","aggregate"];
const OUTPUTS=["geometry.json",...PHASES.filter(n=>n.startsWith("runtime-")).map(n=>n+".json"),"fixtures.json","guards.json"];
const flags=["all_start_boards_and_O6_legal","all_legal_X7_interfaces_checked","all_earlier_terminals_checked","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception","completed_children_required_in_verifier","ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected","all_role_hooks_authenticated","cached_public_phase_boundaries_recheck_loaded_modules","all_runtime_batches_complete","all_reachable_finite_entries_wrapped","nested_finite_decrements_checked","fresh_explicit_and_default_constructors_checked"];
keys(refs,["authority","dependencies","expected_geometry","expected_interfaces","expected_fixture_plan","source_binding"],"Frozen reference set");
eq(pin(refs.authority),A,"Exact parent authority");
const a=parse(refs.authority);
ok(a.format==="O30-H6-3100-AUTHORITY-V1"&&a.prefix===P&&a.bound_completed_children===true,"Completed eight-child authority");
eq(a.basis,"699c77506d2437713c6b3a61291c99ccec4dee97","Immutable authority basis");
for(const flag of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[flag]===false,"Authority local scope");
ok(a.all_logical_inputs_present_before_execution===true,"No implicit restoration");
const referencePins={"expected_geometry":{"bytes":2276,"sha256":"a551c52ed769267ae309ece7e98d81b5d21cb106e94c8d28eae23c7a1bb99603"},"expected_interfaces":{"bytes":24306,"sha256":"d6dca4436fb9b470e60c36f49e300637557cdec5b0ce4d2606860523c1c98f0d"},"expected_fixture_plan":{"bytes":19082,"sha256":"57dc321ccdf8acba405bbc975e5fa72a6ec330e74a48c0e160d8e6a06690806b"}};
for(const[k,p]of Object.entries(referencePins)){eq(pin(refs[k]),p,"Exact pre-output reference "+k);eq(part(a[k]),p,"Authority reference pin");eq(part(a.files[a[k].path]),p,"Reference is an initial input");}
const geometry=parse(refs.expected_geometry),expected=parse(refs.expected_interfaces),plan=parse(refs.expected_fixture_plan).fixtures;
const frame={base_x:[0,1,60,120],before_o5:[4,31,33,62,91],selected_O6:30,global_base_x:[0,1,120],global_raw_positions:260130,local_pair_positions:6555,selected_H6_roots:3100};
eq(a.frame,frame,"Exact3100 frame");eq(geometry.frame,frame,"Geometry frame");
ok(expected.format==="O30-H6-3100-INTERFACE-EXPECTATIONS-V1"&&expected.runtime_H6_starts===3100&&expected.runtime_X7_interfaces===350300,"Expected scope");
eq(expected.fixture_plan,referencePins.expected_fixture_plan,"Exact fixture plan binding");
eq(expected.role_handoffs,roleCounts,"Expected role counts");eq(expected.reply_remaining_counts,{"0":248981,"1":101300,"2":19},"Expected child depths");
ok(expected.runtime_batches.length===20&&expected.reachable_finite_entries.length===34&&plan.length===82,"Expected finite/batch/fixture shapes");
ok(typeof refs.source_binding==="string"&&bytes(refs.source_binding).length<=4096,"Frozen source binding bound");
const binding=parse(refs.source_binding);
keys(binding,["format","source","authority","output","source_outputs_read"],"Exact binding fields");
ok(binding.format==="O30-H6-3100-SOURCE-BINDING-V1"&&binding.source_outputs_read===false,"Pre-output binding");eq(binding.authority,A,"Binding authority");
const S=binding.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Exact source fields");
for(const k of ["run_id","job_id","run_attempt"])integer(S[k],1,Number.MAX_SAFE_INTEGER,"Source integer");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===".github/workflows/alternate30_h6_additional3100_controller001.yml","Source workflow/head");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(binding.output,OUT,"Original output directory");
for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed original source "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="O30-H63100-STREAMED-FILES-V1"&&t.sourceCompletionAccepted===false,"Transport-only input");
eq(t.source,S,"Original transport identity");eq(t.sourceBinding,pin(refs.source_binding),"Frozen source binding");eq(t.sourceJobSuccess,success,"Observed source success");
u.pinShape(t.original_log,16*M);integer(t.original_log.bytes,0,16*M,"Original log bounds");
const boundaries={},deps={};keys(refs.dependencies,roles,"Eight exact raw dependency records");keys(a.providers,roles,"Eight authority providers");
for(const role of roles){const raw=refs.dependencies[role],p=a.providers[role].dependency,d=parse(raw);
eq(pin(raw),part(p),"Dependency bytes "+role);eq(part(a.files[p.path]),part(p),"Dependency is an initial input");ok(p.path===P+"/dependencies/"+role+".json","Exact dependency location");
keys(d,["format","role","prefix","module","accepted_completed_source","authority","default_descriptor","receipt","proof_inputs"],"Dependency shape");
ok(d.format==="O30-H6-3100-COMPLETED-H7-PREMISE-V1"&&d.role===role&&d.accepted_completed_source===true,"Completed dependency");eq([d.prefix,d.module],[a.providers[role].prefix,a.providers[role].module],"Exact provider entry");
const child=map(d.proof_inputs);ok(Object.keys(child).length===counts[role],"Complete child boundary count");
for(const[name,pin0]of Object.entries(a.providers[role].code))eq(child[name],part(pin0),"Exact inherited code");
for(const field of ["authority","default_descriptor","receipt"])eq(child[d[field].path],part(d[field]),"Child metadata self binding");boundaries[role]=child;deps[role]=d;}
const childUnion=merge(...roles.map(role=>boundaries[role]));ok(Object.keys(childUnion).length===345,"Exact child union");
const statics=map(a.files);ok(Object.keys(statics).length===365,"Exact static file count");eq(merge(statics,childUnion),statics,"All child logical files present initially");
const initial=merge(statics,{[P+"/authority.json"]:A});ok(Object.keys(initial).length===366,"Exact initial union");
const baseline={format:"O30-H63100-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),authority:A,source_job_success:success,sourceCompletionAccepted:false,complete_source:false,complete_local_H6_controller:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,child_certificates_replayed:false,python_or_native_execution:false,original_log:part(t.original_log)};
const diagnostics=[];if(!success)diagnostics.push("original_job_not_success");if(!t.hasManifest)diagnostics.push("no_manifest");if(!t.manifestClaimsComplete)diagnostics.push("manifest_not_complete");if(!t.allFilesHashChecked)diagnostics.push("original_files_incomplete");if(t.missingFiles.length)diagnostics.push("missing_original_files");if(t.unreferencedObjects.length)diagnostics.push("unreferenced_original_objects");
if(diagnostics.length)return{...baseline,status:"RECOVERED_DIAGNOSTICS_ONLY",diagnostics,verified_files:Object.keys(t.filePins).length};
const runNames=[...OUTPUTS,...PHASES.map(n=>n+".log"),"verified.json","default_contract.json","performance.json","driver_report.json","termination_preflight.json"];
const expectedNames=[P+"/complete.json",...runNames.map(n=>OUT+"/"+n)].sort();ok(expectedNames.length===53,"Exact successful export shape");
eq(Object.keys(t.filePins).sort(),expectedNames,"All53 original files");eq(Object.keys(t.captured).sort(),expectedNames,"All53 UTF8 original files");eq(t.binaryBase64,{},"No binary outputs");eq(t.binarySummaries,{},"No binary summaries");
for(const name of expectedNames){ok(typeof t.captured[name]==="string","Captured original UTF8");eq(pin(t.captured[name]),t.filePins[name],"Every complete original file hash");}
function read(name){return parse(t.captured[name==="complete.json"?P+"/complete.json":OUT+"/"+name]);}
eq(t.manifest.value.authority,A,"Manifest authority after streaming");eq(t.manifest.value.frame,frame,"Manifest frame");ok(t.manifest.value.complete_source===true&&t.manifest.value.complete_local_H6_controller===true&&t.manifest.value.validation_error===null,"Complete manifest after streaming");
const stopped=read("driver_report.json"),phases=stopped.phases;
keys(stopped,["format","frame","complete_source","complete_local_H6_controller","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","phases","artifact_downloads","candidate_validity_inherited","child_validity_inherited_from_completed_receipts","failed","seconds","all_managed_children_stopped_before_export","unreaped_children"],"Exact successful driver fields");
ok(stopped.format==="O30-H63100-DRIVER-V1"&&stopped.failed===false&&stopped.complete_source===true&&stopped.complete_local_H6_controller===true,"Successful original driver");
eq(stopped.frame,frame,"Driver frame");ok(stopped.all_managed_children_stopped_before_export===true,"All managed children stopped");eq(stopped.unreaped_children,[],"No unreaped child");
ok(stopped.artifact_downloads===0&&stopped.candidate_validity_inherited===false&&stopped.child_validity_inherited_from_completed_receipts===true,"Exact completed-child composition semantics");
for(const f of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(stopped[f]===false,"Driver local scope");
eq(phases.map(p=>p.name),PHASES,"All24 isolated successful phases");finite(stopped.seconds,0,7500,"Driver time bound");
let cwd=null,python=null,phaseSeconds=0;
for(let i=0;i<phases.length;i++){
const p=phases[i];keys(p,["name","argv","limit_seconds","returncode","seconds","log"],"Exact normal phase fields");ok(p.returncode===0,"Original phase success");finite(p.seconds,0,660,"Phase elapsed bound");finite(p.limit_seconds,Number.MIN_VALUE,630,"Phase process budget");phaseSeconds+=p.seconds;
eq(p.log,t.filePins[OUT+"/"+p.name+".log"],"Exact original phase log");ok(Array.isArray(p.argv)&&p.argv.every(x=>typeof x==="string"),"Recorded process argv");
const kind=p.name.split("-")[0],runtime=kind==="runtime";ok(p.argv.length===(runtime?12:10)&&p.argv[1]==="-B"&&p.argv[2]==="-u"&&p.argv[3].endsWith("/"+P+"/verify.py"),"Exact isolated verifier entry");
const here=p.argv[3].slice(0,-(P+"/verify.py").length);ok(here.startsWith("/")&&here.endsWith("/")&&p.argv[0].startsWith("/"),"Absolute private interpreter and checkout");
if(cwd===null){cwd=here;python=p.argv[0];}eq(here,cwd,"One checkout");eq(p.argv[0],python,"One private interpreter");
eq(p.argv.slice(4),["--authority-sha256",A.sha256,"--output",cwd+OUT,"--phase",kind,...(runtime?["--batch",String(Number(p.name.slice(8)))]:[])],"Exact phase authority/output/batch");
}
ok(phaseSeconds<=stopped.seconds+0.5,"Phase times fit original driver interval");
eq(read("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real-signal preflight");
const geometricFields=["runtime_H6_starts","runtime_X7_interfaces","role_handoffs","distinct_H7_children","H6_after_O6_live_max","H7_live_max","forced_O6_starts","forced_X7_children","first_interface_by_role","root_transcript_sha256","interface_transcript_sha256"];
const actualGeometry=read("geometry.json");
eq(actualGeometry,{format:"O30-H6-3100-GEOMETRY-RECEIPT-V1",frame,...Object.fromEntries(geometricFields.map(k=>[k,geometry[k]])),independent_direction_lines_match:true,all_earlier_terminals_checked:true,all_legal_children_present:true,outside_selected_pair_frame:3455,hard_alternative_disjoint:true,proof_inputs:initial},"Exact independent geometry receipt");
const DEPTHS=[[12783,5294,3],[12761,5319,0],[13466,4611,3],[12844,5236,0],[12700,5379,1],[11792,6287,1],[13159,4921,0],[13417,4662,1],[12129,5950,1],[12506,5574,0],[13685,4395,0],[12566,5514,0],[12883,5194,3],[14712,3368,0],[11940,6137,3],[12525,5555,0],[13818,4262,0],[12360,5720,0],[12337,5742,1],[4598,2180,2]];
// Frozen by independent deriveH63100ReceiptDepths: 69c2096c10590fbc05371190f973271b5ffd5ff0.
eq(u.sha(bytes(encoded(DEPTHS))),"e1e4aed65a40a7192daf4a176c962bc6b7795b8448670ee12a2f8e8eff9e5b01","Frozen per-batch depth table");
const batches=[],batchRows=[],depthTotals={"0":0,"1":0,"2":0};
for(let i=0;i<20;i++){
const e=expected.runtime_batches[i],r=read("runtime-"+String(i).padStart(3,"0")+".json");
keys(r,["format","frame",...Object.keys(e),"reply_remaining_counts","counter_callback_sha256","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","ordinary_terminal_timing_checked","runtime_restored","runtime_access_scope","strict_rehash_at_every_runtime_callback","strict_public_and_input_checks_at_boundaries","all110_counter_deviations_replayed_here","proof_inputs"],"Exact runtime batch fields");
ok(r.format==="O30-H6-3100-RUNTIME-BATCH-V1","Runtime batch format");eq(r.frame,frame,"Runtime frame");eq(r.proof_inputs,initial,"Runtime initial closure");
for(const[k,v]of Object.entries(e))eq(r[k],v,"Exact runtime batch "+i+" "+k);
for(const f of ["all_child_payload_identities_preserved","inherited_policy_methods_unchanged","ordinary_terminal_timing_checked","runtime_restored","strict_public_and_input_checks_at_boundaries"])ok(r[f]===true,"Runtime flag "+f);
ok(r.runtime_access_scope==="authenticated_cache_inside_bounded_batches"&&r.strict_rehash_at_every_runtime_callback===false&&r.all110_counter_deviations_replayed_here===false,"Honest cached/sampled runtime scope");
const want=Object.fromEntries(DEPTHS[i].map((v,k)=>[String(k),v]));
const sparse=Object.fromEntries(Object.entries(want).filter(([k,v])=>v));eq(r.reply_remaining_counts,sparse,"Exact per-batch inherited remaining counts");
for(const[k,v]of Object.entries(want))depthTotals[k]+=v;sha(r.counter_callback_sha256,"Producer counter callback digest");
batchRows.push([i,r.first_root,r.last_root,r.interface_sha256,r.handoff_sha256,r.counter_callback_sha256]);batches.push(r);
}
eq(depthTotals,expected.reply_remaining_counts,"Global inherited child depths");
const plays=read("fixtures.json"),guard=read("guards.json");
const finiteKeys=["finite_nodes","finite_callbacks","finite_pure_terminals","finite_OWIN_terminals","finite_terminals","finite_callback_sha256","finite_terminal_sha256"];
keys(plays,["format","frame","reachable_finite_entries",...finiteKeys,"ordinary_fixtures","ordinary_fixture_count","ordinary_terminal_kinds","nested_decrements","all_child_payload_identities_preserved","all_reachable_finite_entries_wrapped","ordinary_terminal_timing_checked","runtime_restored","runtime_access_scope","strict_rehash_at_every_runtime_callback","strict_public_and_input_checks_at_boundaries","proof_inputs"],"Exact finite/fullplay fields");
ok(plays.format==="O30-H6-3100-FIXTURES-V1"&&plays.ordinary_fixture_count===82,"Finite/fullplay receipt format");eq(plays.frame,frame,"Fixture frame");eq(plays.proof_inputs,initial,"Fixture initial closure");
for(const key of finiteKeys)eq(plays[key],expected[key],"Exact exhaustive finite census/digest "+key);
eq(plays.reachable_finite_entries,expected.reachable_finite_entries.map(r=>({role:r.role,H7_index:r.H7_index,statistics:r.statistics})),"All34 exact reachable finite entries");
for(const f of ["all_child_payload_identities_preserved","all_reachable_finite_entries_wrapped","ordinary_terminal_timing_checked","runtime_restored","strict_public_and_input_checks_at_boundaries"])ok(plays[f]===true,"Fixture guard "+f);
ok(plays.runtime_access_scope==="authenticated_cache_inside_bounded_batches"&&plays.strict_rehash_at_every_runtime_callback===false,"Honest fixture cache scope");
const fixtures=plays.ordinary_fixtures,terminalCounts={},nested={};ok(Array.isArray(fixtures)&&fixtures.length===82,"All82 ordinary fixtures");
for(let i=0;i<fixtures.length;i++){
const f=fixtures[i],p=plan[i];keys(f,["id","H6_index","X7_move","role","H7_index","calls","result","remaining_path","step_sha256"],"Exact fixture record");
for(const k of ["id","H6_index","X7_move","role","H7_index"])eq(f[k],p[k],"Actual planned fixture "+k);
integer(f.calls,1,57,"Ordinary fixture call bound");ok((f.result==="DRAW"&&f.calls===57)||(f.result==="OWIN"&&f.calls<=56),"Actual ordinary terminal timing");
ok(Array.isArray(f.remaining_path)&&f.remaining_path.length>=1&&f.remaining_path.length<=3,"Fixture remaining path");eq(f.remaining_path[0],p.expected_remaining,"Fixture initial depth");eq(f.remaining_path.at(-1),0,"Fixture completed depth");
for(let j=0;j<f.remaining_path.length;j++){integer(f.remaining_path[j],0,2,"Fixture remaining bound");if(j)ok(f.remaining_path[j]<f.remaining_path[j-1],"Strict finite handoff decrease");}
if(same(f.remaining_path,[2,1,0]))(nested[f.role]??=[]).push(f.H7_index);sha(f.step_sha256,"Actual fullplay transcript pin");
terminalCounts[f.result]=(terminalCounts[f.result]||0)+1;
}
const normalizedNested=Object.fromEntries(Object.entries(nested).map(([role,list])=>[role,[...new Set(list)].sort((a,b)=>a-b)]));
eq(plays.nested_decrements,normalizedNested,"Actual nested fixture accounting");
eq(normalizedNested,{"finite22":[1444,42546,106877,140876,181797,203431,246791,246904],"finite26":[703,122453],"finite4":[39460,122063,124058,169583]},"Every reachable depth2 finite fixture");
const terminalKinds=Object.keys(terminalCounts).sort();eq(plays.ordinary_terminal_kinds,terminalKinds,"Only observed ordinary terminal kinds");
keys(guard,["format","frame","mutation_rejections","mutation_rejection_count","guard_rejections","outside_pair_roots_rejected","issued_mutations_and_invalid_start_X_calls_rejected_before_public","inherited_policy_methods_unchanged","runtime_restored_after_nested_exception","premature_DRAW_rejected","cached_phase_boundary_module_rejection_checked","all_role_hooks_authenticated","loaded_repository_python","proof_inputs"],"Exact strict guard receipt fields");
ok(guard.format==="O30-H6-3100-GUARDS-V1"&&guard.mutation_rejection_count===35&&guard.outside_pair_roots_rejected===3455,"Guard exact counts");eq(guard.frame,frame,"Guard frame");eq(guard.proof_inputs,initial,"Guard initial closure");
const mutationRoles=[...new Set(plan.map(r=>r.role))],mutations=[];
for(const role of mutationRoles)for(const label of ["equal_value_policy_replacement",["finite26","finite22","finite4","narrow"].includes(role)?"finite_reply_mutation":"pure_mask_mutation","nested_container_identity","outer_field_mutation","child_field_mutation"])mutations.push(role+":"+label);
eq(mutationRoles,roles.filter(r=>r!=="narrow"),"All seven actually reached guard roles");eq(guard.mutation_rejections,mutations,"All35 pre-public mutation probes");
eq(guard.guard_rejections,["foreign_owner","fabricated_issued_owner","wrong_state_type","illegal_X_move","malformed_start","all3455_outside_pair_roots","actual_foreign_family_state","premature_DRAW","foreign_public_child","strict_public_unbound_module","cache_and_nested_runtime_exception_restored","cached_pure_primitive_identity","cached_phase_boundary_unbound_module","closed_family"],"Exact strict/cache rejection probes");
for(const f of ["issued_mutations_and_invalid_start_X_calls_rejected_before_public","inherited_policy_methods_unchanged","runtime_restored_after_nested_exception","premature_DRAW_rejected","cached_phase_boundary_module_rejection_checked","all_role_hooks_authenticated"])ok(guard[f]===true,"Guard flag "+f);
const loaded=guard.loaded_repository_python;ok(Array.isArray(loaded)&&loaded.length>0&&loaded.every(n=>typeof n==="string"&&n.endsWith(".py")&&Object.hasOwn(initial,n)),"All loaded Python modules bound");eq(loaded,[...new Set(loaded)].sort(),"Unique loaded module paths");
for(const n of [P+"/verify.py",P+"/source.py",P+"/common.py",P+"/domains.py",...roles.map(r=>a.providers[r].prefix+"/"+a.providers[r].module+".py"),a.providers.direct.prefix+"/source.py"])ok(loaded.includes(n),"Every actual role entry module loaded");
const gateOutputs=Object.fromEntries(OUTPUTS.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])),receiptInputs=merge(initial,gateOutputs);ok(Object.keys(receiptInputs).length===389,"Exact389 receipt closure");
const batchDigest=u.sha(bytes(batchRows.map(encoded).join("")));
const expectedReceipt={format:"O30-H6-3100-COMPLETE-V1",complete_source:true,complete_local_H6_controller:true,frame,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
runtime_H6_starts:3100,runtime_X7_interfaces:350300,runtime_batches:20,role_handoffs:roleCounts,provider_domain_sizes:domains,reply_remaining_counts:expected.reply_remaining_counts,max_start_remaining:3,
forced_counter_handoffs:101259,actual_counter_OWIN_samples:101259,all110_counter_deviations_replayed_here:false,reachable_finite_entries:34,
...Object.fromEntries(finiteKeys.map(k=>[k,expected[k]])),completed_child_inputs:boundaries,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,gate_outputs:gateOutputs,
interface_sha256:expected.interface_sha256,handoff_sha256:expected.handoff_sha256,global_transcript_bound_by_exact_batch_digests:true,runtime_batch_transcript_sha256:batchDigest,
ordinary_fixture_count:82,ordinary_fixtures:fixtures,ordinary_terminal_kinds:terminalKinds,mutation_rejection_count:35,
runtime_access_scope:"authenticated_cache_inside_bounded_batches",strict_rehash_at_every_runtime_callback:false,cached_phases:["runtime","fixtures"],strict_phases:["geometry","guards","aggregate"],
...Object.fromEntries(flags.map(f=>[f,true])),proof_inputs:receiptInputs};
const verified=read("verified.json");eq(verified,expectedReceipt,"Exact complete original controller receipt");
const verifiedPin=t.filePins[OUT+"/verified.json"],explicit=merge(receiptInputs,{[OUT+"/verified.json"]:verifiedPin});ok(Object.keys(explicit).length===390,"Exact390 explicit boundary");
eq(read("complete.json"),{format:"O30-H6-3100-DEFAULT-V1",root:OUT,authority:A,verified:verifiedPin},"Exact original default descriptor");
const defaults=merge(explicit,{[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===391,"Exact391 default closure");
eq(read("default_contract.json"),{format:"O30-H6-3100-DEFAULT-CHECK-V1",actual_explicit_constructor_checked:true,actual_no_argument_constructor_checked:true,strict_public_hook_exercised:true,initial_handoffs_checked:82,counter_pure_and_actual_OWIN_branches_checked:true,selected_finite_prefixes_checked:true,receipt:verifiedPin,proof_inputs:defaults,ordinary_opening_complete:false,concrete_Lean_instance:false},"Actual strict explicit/no-argument default contract");
const performance=read("performance.json");keys(performance,["format","rss_kib","initial_proof_inputs","receipt_proof_inputs","explicit_proof_inputs","default_proof_inputs","fresh_explicit_default_passed","fresh_no_argument_default_passed","runtime_restored","child_certificates_replayed"],"Exact performance fields");
ok(performance.format==="O30-H6-3100-PERFORMANCE-V1"&&performance.fresh_explicit_default_passed===true&&performance.fresh_no_argument_default_passed===true&&performance.runtime_restored===true&&performance.child_certificates_replayed===false,"Actual default/performance checks");
eq([performance.initial_proof_inputs,performance.receipt_proof_inputs,performance.explicit_proof_inputs,performance.default_proof_inputs],[366,389,390,391],"Exact completed input counts");integer(performance.rss_kib,1,245760,"Resident-memory cap");
const summary=t.objectSummary;integer(summary.unique_objects,1,96,"Exact object count bound");integer(summary.unique_gzip_bytes,1,8*M,"Compressed archive bound");
eq(summary.raw_objects_checked,summary.unique_objects,"Every original gzip object checked");eq(summary.verified_raw_file_bytes,expectedNames.reduce((n,p)=>n+t.filePins[p].bytes,0),"Every original raw byte checked");ok(summary.verified_raw_file_bytes<=16*M,"Whole raw output bound");eq(summary.captured_metadata_bytes,summary.verified_raw_file_bytes,"All text bytes retained");eq(summary.captured_binary_bytes,0,"No binary bytes");
eq(summary.unique_objects,t.manifest.value.objects,"Exact manifest object count");eq(Object.keys(t.filePins).length,t.manifest.value.raw_file_count,"Exact manifest file count");
return{...baseline,status:"ACCEPT_COMPLETE_PRODUCER_H63100_CONTROLLER",sourceCompletionAccepted:true,complete_source:true,complete_local_H6_controller:true,
roots:3100,interfaces:350300,role_handoffs:roleCounts,remaining_counts:expected.reply_remaining_counts,forced_counter_handoffs:101259,actual_counter_OWIN_samples:101259,all110_counter_deviations_replayed_here:false,
reachable_finite_entries:34,finite_nodes:107,finite_callbacks:11731,finite_terminals:11658,finite_pure_terminals:3774,finite_OWIN_terminals:7884,
interface_sha256:expected.interface_sha256,handoff_sha256:expected.handoff_sha256,runtime_batch_transcript_sha256:batchDigest,counter_callback_hashes:"producer_checked_and_cross_receipt_bound",ordinary_fixture_count:82,ordinary_terminal_kinds:terminalKinds,ordinary_terminal_counts:terminalCounts,mutation_rejection_count:35,
runtime_access_scope:"authenticated_cache_inside_bounded_batches",strict_rehash_at_every_runtime_callback:false,strict_boundaries_checked:true,
child_input_counts:counts,child_union_count:345,static_input_count:365,initial_input_count:366,receipt_input_count:389,explicit_input_count:390,default_input_count:391,default_inputs:defaults,
all_current_input_pins_bound:true,child_policy_methods_inherited:true,original_files:53,original_raw_bytes:summary.verified_raw_file_bytes,original_gzip_objects:summary.unique_objects,original_gzip_bytes:summary.unique_gzip_bytes,
restoration_manifest:part(t.manifest.pin),phase_receipts:24,all_managed_children_stopped:true,seconds:stopped.seconds,rss_kib:performance.rss_kib};
}
