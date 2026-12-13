function checkForce30FreeO7Recovery(transport,u,refs,observed) {
"use strict";
const {ok}=u,M=1024*1024,P="exploration/recovered_second_frontier001/root_shared_early0_001/force30_free_o7_source001";
const eq=(a,b,label)=>ok(u.same(a,b),label);
const keys=(o,n,label)=>ok(u.object(o)&&u.same(Object.keys(o).sort(),n.slice().sort()),label);
const int=(v,a,b,label)=>ok(Number.isSafeInteger(v)&&v>=a&&v<=b,label);
const safe=p=>ok(typeof p==="string"&&p.length>0&&!p.startsWith("/")&&!p.includes("\\")&&!p.split("/").some(v=>!v||v==="."||v===".."),"Safe repository path");
const pin=p=>{u.pinShape(p,128*M);return{bytes:p.bytes,sha256:p.sha256};};
const map=p=>{ok(u.object(p),"Pin map");const r={};for(const[n,v]of Object.entries(p)){safe(n);r[n]=pin(v);}return r;};
const merge=(...maps)=>{const out={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(Object.hasOwn(out,n))eq(out[n],p,"Consistent pin union");out[n]=p;}return out;};
const encoded=value=>{let nodes=0;function visit(v,depth){ok(depth<=128&&++nodes<=1000000,"Canonical JSON bound");if(v===null)return"null";if(typeof v==="string")return JSON.stringify(v);if(typeof v==="boolean")return String(v);if(typeof v==="number"){ok(Number.isFinite(v),"Finite canonical number");return JSON.stringify(v);}if(Array.isArray(v))return"["+v.map(x=>visit(x,depth+1)).join(",")+"]";ok(u.object(v),"Canonical JSON value");return"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+visit(v[k],depth+1)).join(",")+"}";}return visit(value,0)+"\n";};
const pu={...u,encoded};
const objectHash=x=>u.sha(u.bytes(encoded(x)));
const AUTH={bytes:29638,sha256:"e13f060bf77240ba6830fb8614c0b502530821f98127199a8355ee356538358b"};
const CAND={bytes:50177,sha256:"027a65450a0fe493bd1a97cd68461633263f5be5c70067d5283a598c9775e024"};
const FIN={bytes:9302,sha256:"62d24584212dc5353195eed8eeb6967643992b14707b3e9c63c1536da9a23e44"};
const CP="exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery003/recovery001/pure_union_candidates.json";
const FP="exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery004/runs/actions-49073125370-1/finite_candidates.json";
keys(refs,["authority","candidates","finite","source_binding"],"Frozen external reference set");
for(const [name,p]of [["authority",AUTH],["candidates",CAND],["finite",FIN]]){ok(typeof refs[name]==="string","Reference UTF8");eq(u.rawMeta(u.bytes(refs[name])),p,"Exact frozen reference "+name);}
ok(typeof refs.source_binding==="string"&&u.bytes(refs.source_binding).length<=4096,"Bounded source metadata binding");
const launch=u.parse(refs.source_binding);
keys(launch,["format","source","authority","output"],"Metadata-only binding fields");
ok(launch.format==="FORCE30-FREE-O7-RECOVERY-SOURCE-BINDING-V1","Binding format");eq(launch.authority,AUTH,"Binding authority");
const S=launch.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Bound source identity");
int(S.run_id,1,Number.MAX_SAFE_INTEGER,"Run ID");int(S.job_id,1,Number.MAX_SAFE_INTEGER,"Job ID");int(S.run_attempt,1,1000,"Run attempt");
ok(typeof S.head_sha==="string"&&/^[a-f0-9]{40}$/.test(S.head_sha),"Source head");
ok(S.workflow_path===".github/workflows/force30_free_o7_source001.yml","Exact source workflow");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;
eq(launch.output,OUT,"Bound output");for(const[n,v]of Object.entries(S))eq(observed[n],v,"Observed source "+n);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
eq(transport.source,S,"Transport bound source");eq(transport.sourceBinding,u.rawMeta(u.bytes(refs.source_binding)),"Transport launch binding");eq(transport.sourceJobSuccess,success,"Observed transport status");
ok(transport.sourceCompletionAccepted===false,"Transport never adopts source validity");
const authority=u.parse(refs.authority),candidate=u.parse(refs.candidates),finite=u.parse(refs.finite);
ok(authority.format==="FORCE30-FREE-O7-AUTHORITY-V1"&&authority.prefix===P,"Authority");
eq([authority.basis,authority.basis_tree],["24a0c0265b58faa7d43b71a909c8327db5ce2daf","954a36d689f1230bc37950743211fd93d4877938"],"Frozen basis");
ok(authority.candidate_inputs_supply_no_validity===true,"No candidate validity inheritance");
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(authority[k]===false,k);
const statics=map(authority.files);eq(Object.keys(statics).length,33,"33 static inputs");
eq(objectHash(statics),"5ea037b04fba947268df5cd8f50ab96ea828efadaf382280af8fb4ed029fcdc1","Exact33-input union");
eq(objectHash(map(authority.code)),"27c89b2ac6667d2cbd35f189746ddbae7b28e554250c53dc0ba64c037cdebe3e","Exact11 executable inputs");
eq(objectHash(map(authority.runtime_inputs)),"93e9ce0e4ca3e23a3cf2d18bf20b1457b7528f65fd22286fabfb84b09c0e689d","Exact18 public runtime inputs");
eq(objectHash(map(authority.native_inputs)),"c42034ccb20d27192e6aa74e7cbb811a472ed0e1c4952181da4cf34a796c7b5d","Exact2 native headers");
eq(objectHash(authority.absent_initializers),"86ed9302e3aeea7043e2e261a1b953782562aab1e7b0fb9e3c714fd4e0142ccb","Absent initializer contract");
eq(authority.candidate_inputs.map(x=>({path:x.path,...pin(x)})),[{path:CP,...CAND}],"One exact pure input");
eq(authority.finite_inputs.map(x=>({path:x.path,...pin(x)})),[{path:FP,...FIN}],"One exact finite input");
const initial=merge(statics,{[P+"/authority.json"]:AUTH});eq(Object.keys(initial).length,34,"34 initial inputs");
const baseline={format:"FORCE30-FREE-O7-INDEPENDENT-RECOVERY-V1",source:S,source_binding:u.rawMeta(u.bytes(refs.source_binding)),authority:AUTH,source_job_success:success,sourceCompletionAccepted:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,native_or_public_certificate_replay:false,original_log:pin(transport.original_log)};
if(!transport.hasManifest||!transport.manifest)return {...baseline,status:"DIAGNOSTIC_NO_MANIFEST"};
if(!transport.allFilesHashChecked||(transport.missingFiles||[]).length)return {...baseline,status:"DIAGNOSTIC_INCOMPLETE_TRANSPORT",missing_files:transport.missingFiles||[]};
if(!transport.manifestClaimsComplete)return {...baseline,status:"DIAGNOSTIC_PARTIAL_PRODUCER",manifest:pin(transport.manifest.pin)};
ok(success,"Completed successful original producer");
ok(transport.allFilesHashChecked===true&&transport.hasManifest===true,"Complete transport");
eq(transport.missingFiles,[],"No missing files");eq(transport.unreferencedObjects,[],"No orphan objects");
const manifest=transport.manifest.value;
eq(u.rawMeta(u.bytes(transport.manifest.rawText)),pin(transport.manifest.pin),"Exact manifest bytes");
eq(u.parse(transport.manifest.rawText),manifest,"Exact manifest parse");
keys(manifest,["format","authority","source_run","source_attempt","source_head","output","frame","controller_frame","complete_source","complete_local_H6_controller","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","validation_error","raw_file_count","total_raw_bytes","objects","files","limits","artifact_required_for_restoration","restore_recipe","emission"],"Manifest fields");
ok(manifest.format==="FORCE30-FREE-O7-DURABLE-RESTORE-V1","Manifest format");
eq([manifest.authority,manifest.source_run,manifest.source_attempt,manifest.source_head,manifest.output],[AUTH,String(S.run_id),String(S.run_attempt),S.head_sha,OUT],"Manifest source");
ok(manifest.complete_source===true&&manifest.complete_local_H6_controller===true&&manifest.validation_error===null,"Completed source manifest");
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","artifact_required_for_restoration"])ok(manifest[k]===false,k);
eq(manifest.limits,{max_files:24,max_file_bytes:64*M,max_raw_bytes:128*M,max_objects:192,max_gzip_bytes:32*M,max_stdout_bytes:48*M},"Frozen export bounds");
eq(manifest.restore_recipe,{module:P+"/delivery.py",module_pin:statics[P+"/delivery.py"],mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},"Frozen permanent restoration recipe");
int(manifest.objects,1,192,"Bounded permanent objects");
keys(manifest.emission,["gzip_bytes","object_stdout_bytes","manifest_stdout_bytes","total_application_stdout_bytes"],"Export emission fields");
int(manifest.emission.gzip_bytes,1,32*M,"Compressed export bound");for(const k of ["object_stdout_bytes","manifest_stdout_bytes","total_application_stdout_bytes"])int(manifest.emission[k],1,48*M,"Emission bound");
eq(manifest.emission.object_stdout_bytes+manifest.emission.manifest_stdout_bytes,manifest.emission.total_application_stdout_bytes,"Emission accounting");
const DATA=["source.json","source.coverage","finite.index.json","finite.policies.jsonl","source.txt"];
const RESULTS=["native.json","flags.bin","multiplicity.bin","certificates.json","runtime.json","h6.json"];
const OTHER=["verified.json","performance.json","driver_report.json","assemble.log","verify.log","termination_preflight.json","selection.json","assembly.json"];
const binaryNames=["source.coverage","flags.bin","multiplicity.bin"].map(n=>OUT+"/"+n);
const allNames=DATA.concat(RESULTS,OTHER).map(n=>OUT+"/"+n).concat(P+"/complete.json").sort(),textNames=allNames.filter(n=>!binaryNames.includes(n));
keys(transport.filePins,allNames,"Exact20 export files");keys(manifest.files,allNames,"Exact20 manifest files");keys(transport.captured,textNames,"All17 exact text files");keys(transport.binaryBase64,binaryNames,"Exact3 binary files");keys(transport.binarySummaries,binaryNames,"Exact3 binary summaries");
const files=map(transport.filePins);
for(const n of allNames)eq(manifest.files[n].raw,files[n],"Transport raw file pin");
eq(manifest.raw_file_count,20,"20 files");eq(manifest.total_raw_bytes,Object.values(files).reduce((n,p)=>n+p.bytes,0),"Complete raw bytes");
const rawFile=n=>{const p=allNames.includes(n)?n:OUT+"/"+n;ok(Object.hasOwn(transport.captured,p),"Captured text file");const s=transport.captured[p];ok(typeof s==="string"&&u.bytes(s).length<=8*M,"Bounded exact UTF8");eq(u.rawMeta(u.bytes(s)),files[p],"Text file hash");return s;};
const read=n=>u.parse(rawFile(n)),fp=n=>files[allNames.includes(n)?n:OUT+"/"+n];
const binary={};for(const n of binaryNames){const encoded=transport.binaryBase64[n];ok(typeof encoded==="string","Binary base64");const bytes=u.b64decode(encoded);eq(u.b64encode(bytes),encoded,"Canonical binary");eq(u.rawMeta(bytes),files[n],"Binary file hash");binary[n.split("/").pop()]=bytes;}
const coverage=binary["source.coverage"],flags=binary["flags.bin"],mult=binary["multiplicity.bin"];
eq([coverage.length,flags.length,mult.length],[25764,6441,6441],"Tiny binary lengths");
ok(flags.every(v=>v===0)&&mult.every(v=>v===2),"Exact flags and multiplicity");
eq(transport.binarySummaries[OUT+"/source.coverage"],{bytes:25764,encoding:"uint32-le",entries:6441},"Selector summary");
eq(transport.binarySummaries[OUT+"/flags.bin"],{bytes:6441,encoding:"u8",entries:6441,counts:[6441,0,0,0],sum:0},"Flags summary");
eq(transport.binarySummaries[OUT+"/multiplicity.bin"],{bytes:6441,encoding:"u8",entries:6441,counts:[0,0,6441],sum:12882},"Multiplicity summary");
const makeSHA=()=>{let pieces=[],size=0,done=false;return{update(b){ok(!done&&b instanceof Uint8Array,"Bounded digest input");size+=b.length;ok(size<=4*M,"Bounded transcript size");pieces.push(b.slice());},digest(){ok(!done,"Single digest");done=true;const b=new Uint8Array(size);let at=0;for(const p of pieces){b.set(p,at);at+=p.length;}pieces=[];return u.sha(b);}};};
const direct=read("source.json"),index=read("finite.index.json"),policyRaw=rawFile("finite.policies.jsonl");
const binding=deriveFreeO7Bindings({direct:rawFile("source.json"),finite_index:rawFile("finite.index.json"),coverage_base64:transport.binaryBase64[OUT+"/source.coverage"],policies:policyRaw,normalized:rawFile("source.txt")},pu,makeSHA);
const FRAME=binding.geometry.frame,CONTROLLER=binding.geometry.controller_frame,STATS=binding.finite_statistics,K=binding.original_supports;
eq(authority.frame,FRAME,"Authority H7 frame");eq(authority.controller_frame,CONTROLLER,"Authority H6 frame");
eq(manifest.frame,FRAME,"Manifest H7 frame");eq(manifest.controller_frame,CONTROLLER,"Manifest H6 frame");
keys(direct,["format","candidate_only","complete_source","frame","proof_inputs","supports"],"Direct data fields");
eq(direct.proof_inputs,initial,"Source initial34-input closure");
keys(index,["format","candidate_only","complete_source","frame","root_count","statistics","policies","entries"],"Index fields");
keys(index.entries[0],["index","reply","remaining","offset","bytes","sha256","statistics","terminal_sha256","input"],"Indexed policy fields");
eq(index.entries[0].input,FP,"Exact finite candidate input");
ok(candidate.format==="COMPANION-PURE-CANDIDATES-V1"&&candidate.candidate_only===true&&candidate.complete_source===false&&candidate.fixed_reply===null,"Pure proposal boundary");
eq(candidate.frame,FRAME,"Pure input frame");eq(candidate.supports.length,693,"693 original proposals");
const originalRows=new Map(candidate.supports.map((r,i)=>[encoded(r),i]));eq(originalRows.size,693,"Unique input proposal rows");
let previous=-1;for(const r of direct.supports){const i=originalRows.get(encoded(r));ok(i!==undefined&&i>previous,"Selected rows form an ordered original subset");previous=i;}
ok(finite.format==="FORCE30-FREE-O7-FINITE-CANDIDATES-V1"&&finite.candidate_only===true&&finite.complete_source===false,"Finite proposal boundary");
eq(finite.frame,FRAME,"Finite input frame");eq([finite.target_indices,finite.unknown_indices,finite.unknown_X9_cells],[[4022],[],[]],"Complete candidate index4022");
eq(finite.entries.length,1,"One finite input root");eq(policyRaw,encoded(finite.entries[0]),"Exact original finite policy bytes");
const dataPins=Object.fromEntries(DATA.map(n=>[OUT+"/"+n,fp(n)])),prepared=merge(initial,dataPins),resultPins=Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,fp(n)])),receiptInputs=merge(prepared,resultPins),defaultInputs=merge(receiptInputs,{[OUT+"/verified.json"]:fp("verified.json"),[P+"/complete.json"]:fp(P+"/complete.json")});
eq([Object.keys(prepared).length,Object.keys(receiptInputs).length,Object.keys(defaultInputs).length],[39,45,47],"Exact39/45/47 closures");
function nativeExpected(selecting){return {format:"FORCE30-FREE-O7-NATIVE-V1",complete_matching_binding_gate:!selecting,candidate_selection_only:selecting,uncovered:selecting?1:0,geometry_only:false,raw_positions:6441,nonwinning_positions:6441,quiet_positions:6441,current_fours:0,quiet_forks:0,excluded_X_wins:0,direct_positions:6440,finite_positions:selecting?0:1,used_originals:K,fresh_actual_matchings:6440,H6_starts:114,H6_X7_interfaces:12882,H7_predecessor_multiplicity:2,actual_X7_nonwinning:true,finite_policy_validity_checked_elsewhere:true,saved_matching_truth_used:false};}
const selection=read("selection.json"),assembly=read("assembly.json");
const assemblyKeys=["format","candidate_only","complete_source","frame","initial_inputs","raw_candidate_rows","unique_candidate_rows","locally_rejected_rows","locally_checked_rows","native_selection","candidate_direct_positions","finite_candidates_seen","selected_finite_roots","unresolved_indices"];
keys(selection,assemblyKeys,"Selection receipt fields");ok(selection.format==="FORCE30-FREE-O7-ASSEMBLY-V1"&&selection.candidate_only===true&&selection.complete_source===false,"Candidate assembly boundary");
eq(selection.frame,FRAME,"Assembly frame");eq(selection.initial_inputs,initial,"Assembly34 inputs");
eq([selection.raw_candidate_rows,selection.unique_candidate_rows,selection.candidate_direct_positions,selection.finite_candidates_seen,selection.selected_finite_roots],[693,693,6440,1,1],"Assembly domain census");
int(selection.locally_rejected_rows,0,693-K,"Locally rejected proposal rows");eq(selection.locally_checked_rows,693-selection.locally_rejected_rows,"Locally checked proposal rows");
eq(selection.unresolved_indices,[],"No unresolved assembly roots");eq(selection.native_selection,nativeExpected(true),"Fresh native selection report");
keys(assembly,assemblyKeys.concat(["data","retained_supports","direct_positions","finite_positions","finite_statistics","all_roots_have_candidates"]),"Assembly report fields");
eq(assembly,{...selection,data:dataPins,retained_supports:K,direct_positions:6440,finite_positions:1,finite_statistics:STATS,all_roots_have_candidates:true},"Exact prepared assembly report");
const native=read("native.json");keys(native,["native","independent_Python","flags","multiplicity"],"Native receipt fields");
eq(native.native,nativeExpected(false),"Fresh native matching gate");
const python={...binding.geometry};delete python.flags;delete python.multiplicity_file;
eq(native.independent_Python,python,"Independent Python geometry report");eq(native.flags,fp("flags.bin"),"Geometry flags pin");eq(native.multiplicity,fp("multiplicity.bin"),"Multiplicity pin");
const certs=read("certificates.json");
eq(certs,{format:"FORCE30-FREE-O7-CERTIFICATES-COMPLETE-V1",frame:FRAME,direct_actual_checks:6440,finite_statistics:STATS,finite_actual_leaf_checks:219,direct_binding_sha256:binding.direct_binding_sha256,terminal_sha256:binding.terminal_sha256,original_local_games:K,candidate_validity_inherited:false},"Fresh public certificate report");
const runtime=read("runtime.json");
keys(runtime,["format","frame","source_replies","direct_certificates","finite_callbacks","finite_terminals","public_finite_leaf_checks","public_pure_leaf_checks","public_OWIN_leaf_checks","source_opaque_public_payloads","max_reply_remaining","finite_statistics","all_finite_callback_payloads_preserved","all_source_states_issued","parent_policies_unmodified","closed_and_foreign_states_rejected","runtime_restored_after_nested_exception","loaded_repository_python","proof_inputs"],"Runtime fields");
ok(runtime.format==="FORCE30-FREE-O7-RUNTIME-COMPLETE-V1","Runtime format");eq(runtime.frame,FRAME,"Runtime frame");
eq([runtime.source_replies,runtime.direct_certificates,runtime.finite_callbacks,runtime.finite_terminals,runtime.public_finite_leaf_checks,runtime.public_pure_leaf_checks,runtime.public_OWIN_leaf_checks,runtime.source_opaque_public_payloads,runtime.max_reply_remaining],[6441,6440,220,219,219,109,110,6549,2],"Exact source runtime census");
eq(runtime.finite_statistics,STATS,"Runtime finite statistics");eq(runtime.proof_inputs,prepared,"Runtime39 prepared inputs");
for(const k of ["all_finite_callback_payloads_preserved","all_source_states_issued","parent_policies_unmodified","closed_and_foreign_states_rejected","runtime_restored_after_nested_exception"])ok(runtime[k]===true,k);
const loaded=runtime.loaded_repository_python;ok(Array.isArray(loaded),"Loaded module list");eq(loaded,[...new Set(loaded)].sort(),"Sorted unique loaded modules");
for(const n of loaded){safe(n);ok(n.endsWith(".py")&&Object.hasOwn(prepared,n),"Loaded Python module has exact input pin");}
for(const n of ["verify.py","common.py","domains.py","policy.py","source.py","h6.py","assemble.py"])ok(loaded.includes(P+"/"+n),"Required executable module");
for(const n of ["exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof/source.py","exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof/domains.py","ordinary-5x5x5/three_round/verify.py","ordinary-5x5x5/four_round/verify.py","ordinary-5x5x5/delayed_counter/response.py","ordinary-5x5x5/last4_early104_guards/runtime.py"])ok(loaded.includes(n),"Required public primitive module");
const h6=read("h6.json");
keys(h6,["format","frame","domain_starts","domain_X7_interfaces","H7_predecessor_multiplicity","finite_callbacks","finite_terminals","actual_OWIN_leaves","child_opaque_public_payloads","max_start_remaining","handoff_sha256","all_actual_X7_nonwinning","all_child_payload_identities_preserved","actual_ordinary_timing_checked","closed_and_foreign_states_rejected","premature_DRAW_rejected","ordinary_pure_continuation_reachable","virtual_full_board_plays","ordinary_terminal_kinds","ordinary_OWIN_checked_only_when_observed","runtime_restored_after_nested_exception","child_replayed_in_same_gate","proof_inputs"],"H6 report fields");
ok(h6.format==="FORCE30-FREE-O7-H6-COMPLETE-V1","H6 format");eq(h6.frame,CONTROLLER,"H6 frame");
eq([h6.domain_starts,h6.domain_X7_interfaces,h6.H7_predecessor_multiplicity,h6.finite_callbacks,h6.finite_terminals,h6.actual_OWIN_leaves,h6.max_start_remaining],[114,12882,2,220,219,110,3],"Exact H6 runtime census");
int(h6.child_opaque_public_payloads,12989,12989+56*(K+1)+10,"Bounded genuine child payload allocations");
eq(h6.handoff_sha256,binding.handoff_sha256,"Independent full12882-interface transcript");eq(h6.proof_inputs,prepared,"H6 prepared39 inputs");
for(const k of ["all_actual_X7_nonwinning","all_child_payload_identities_preserved","actual_ordinary_timing_checked","closed_and_foreign_states_rejected","ordinary_OWIN_checked_only_when_observed","runtime_restored_after_nested_exception","child_replayed_in_same_gate"])ok(h6[k]===true,k);
ok(binding.expected_fixtures.some(f=>!f.ordinary_already_terminal_at_pure_leaf),"A genuine ordinary pure continuation exists");
ok(h6.premature_DRAW_rejected===true&&h6.ordinary_pure_continuation_reachable===true,"Premature DRAW guard exercised");
const plays=h6.virtual_full_board_plays;ok(Array.isArray(plays)&&plays.length===K+1,"One fixture per selected support plus finite pure root");
const kinds=new Set(["OWIN"]);
for(let i=0;i<plays.length;i++){
 const f=plays[i];keys(f,["source_index","finite_path","initial_X_marks","virtual_steps","virtual_result","ordinary_result","ordinary_already_terminal_at_pure_leaf"],"Full-board fixture fields");
 const core={...f};delete core.ordinary_result;eq(core,binding.expected_fixtures[i],"Exact fixture source/path/virtual transcript");
 ok(["OWIN","DRAW"].includes(f.ordinary_result),"Observed ordinary terminal result");if(f.ordinary_already_terminal_at_pure_leaf)ok(f.ordinary_result==="OWIN","Existing ordinary win preserved");kinds.add(f.ordinary_result);
}
eq(h6.ordinary_terminal_kinds,[...kinds].sort(),"Only observed ordinary terminal kinds");
const verified=read("verified.json");
const expectedVerified={format:"FORCE30-FREE-O7-COMPLETE-V1",complete_source:true,complete_local_H6_controller:true,frame:FRAME,controller_frame:CONTROLLER,raw_positions:6441,nonwinning_positions:6441,direct_positions:6440,finite_positions:1,original_supports:K,finite_statistics:STATS,runtime_source_replies:6441,runtime_finite_callbacks:220,runtime_finite_terminals:219,runtime_H6_starts:114,runtime_H6_X7_interfaces:12882,compiled_H6_X7_interfaces:12882,H7_predecessor_multiplicity:2,max_reply_remaining:2,max_start_remaining:3,all_selected_matchings_fresh:true,all_direct_certificates_public_checked:true,all_finite_leaves_public_checked:true,all_actual_X7_nonwinning:true,all_child_payload_identities_preserved:true,all_ordinary_terminal_guards_checked:true,closed_and_foreign_states_rejected:true,runtime_restored_after_nested_exception:true,child_replayed_in_same_gate:true,candidate_validity_inherited:false,ordinary_terminal_kinds:h6.ordinary_terminal_kinds,virtual_full_board_plays:plays,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:receiptInputs};
eq(verified,expectedVerified,"Exact completed45-input joint receipt");
eq(read(P+"/complete.json"),{format:"FORCE30-FREE-O7-DEFAULT-V1",root:OUT,authority:AUTH,verified:fp("verified.json")},"Exact original default descriptor");
const performance=read("performance.json");
keys(performance,["seconds","rss_kib","fresh_no_argument_source_and_H6_defaults_passed","default_proof_inputs","proof_inputs"],"Default performance fields");
ok(typeof performance.seconds==="number"&&Number.isFinite(performance.seconds)&&performance.seconds>=0&&performance.seconds<=3600,"Verification wall time");
int(performance.rss_kib,1,245760,"Verification RSS cap");
ok(performance.fresh_no_argument_source_and_H6_defaults_passed===true,"Both real no-argument defaults");
eq([performance.default_proof_inputs,performance.proof_inputs],[47,45],"Default and receipt closure counts");
const driver=read("driver_report.json");
keys(driver,["format","frame","controller_frame","complete_source","complete_local_H6_controller","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","phases","artifact_downloads","candidate_validity_inherited","failed","seconds","all_managed_children_stopped_before_export","unreaped_children"],"Driver fields");
ok(driver.format==="FORCE30-FREE-O7-DRIVER-V1"&&driver.complete_source===true&&driver.complete_local_H6_controller===true&&driver.failed===false&&driver.all_managed_children_stopped_before_export===true,"Fresh successful driver");
eq(driver.frame,FRAME,"Driver frame");eq(driver.controller_frame,CONTROLLER,"Driver H6 frame");eq(driver.unreaped_children,[],"All managed children reaped");
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","candidate_validity_inherited"])ok(driver[k]===false,k);
eq(driver.artifact_downloads,0,"No artifact restoration");
ok(typeof driver.seconds==="number"&&Number.isFinite(driver.seconds)&&driver.seconds>=0&&driver.seconds<=4800,"Overall producer time");
ok(Array.isArray(driver.phases)&&driver.phases.length===2,"Assemble and verify phases");
let checkout=null,pythonExe=null;
for(let i=0;i<2;i++){
 const phase=driver.phases[i],name=i?"verify":"assemble";
 keys(phase,["name","argv","limit_seconds","returncode","seconds","log"],"Successful phase fields");
 eq(phase.name,name,"Phase order");eq(phase.returncode,0,"Successful phase exit");
 ok(typeof phase.seconds==="number"&&Number.isFinite(phase.seconds)&&phase.seconds>=0,"Phase duration");
 ok(typeof phase.limit_seconds==="number"&&Number.isFinite(phase.limit_seconds)&&phase.limit_seconds>0&&phase.limit_seconds<=(i?3600:900)&&phase.seconds<=phase.limit_seconds+30,"Bounded managed phase");
 const a=phase.argv;ok(Array.isArray(a)&&a.length===8&&a.every(v=>typeof v==="string"),"Exact phase argv shape");
 ok(a[0].startsWith("/")&&/\/python[0-9.]*$/.test(a[0])&&a[1]==="-B"&&a[2]==="-u","Pinned Python launch form");
 const suffix="/"+P+"/"+name+".py";ok(a[3].endsWith(suffix),"Exact phase module");
 const root=a[3].slice(0,-suffix.length);ok(root.startsWith("/")&&!root.split("/").includes(".."),"Checkout root");
 if(checkout===null){checkout=root;pythonExe=a[0];}else{eq(root,checkout,"Same checkout");eq(a[0],pythonExe,"Same interpreter");}
 eq(a.slice(4),["--authority-sha256",AUTH.sha256,"--output",root+"/"+OUT],"Exact phase authority and output");eq(phase.log,fp(name+".log"),"Exact process log pin");
}
eq(read("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real termination preflight receipt");
const lastJson=name=>{const rows=rawFile(name).trim().split(/\r?\n/);ok(rows.length>0,"Process completion log");return u.parse(rows[rows.length-1]);};
eq(lastJson("assemble.log"),{direct_positions:6440,finite_positions:1,retained_supports:K,complete_source:false},"Actual assembler final log");
eq(lastJson("verify.log"),{phase:"complete free-O7 force30 joint source",H7:6441,direct:6440,finite:1,H6:114,interfaces:12882,ordinary_terminal_kinds:h6.ordinary_terminal_kinds,whole_H6_router_complete:false},"Actual verifier final log");
return {...baseline,status:"ACCEPT_COMPLETE_PRODUCER_FREE_O7_SOURCE_AND_H6",sourceCompletionAccepted:true,producer_fresh_native_matching:true,producer_fresh_public_certificates:true,producer_fresh_ordinary_runtime:true,observer_checks:"Exact transport, byte closures, actual-board geometry, selector legality, finite structure and deterministic receipt transcripts; no local-game or crossing-matching replay.",frame:FRAME,controller_frame:CONTROLLER,direct_positions:6440,finite_positions:1,original_supports:K,finite_statistics:STATS,H6_starts:114,H6_X7_interfaces:12882,source_opaque_public_payloads:6549,H6_opaque_public_payloads:h6.child_opaque_public_payloads,virtual_fixture_count:plays.length,ordinary_terminal_kinds:h6.ordinary_terminal_kinds,direct_binding_sha256:binding.direct_binding_sha256,terminal_sha256:binding.terminal_sha256,handoff_sha256:binding.handoff_sha256,proof_input_counts:{static:33,initial:34,prepared:39,receipt:45,default:47},default_inputs:defaultInputs,verified:fp("verified.json"),default:fp(P+"/complete.json"),manifest:pin(transport.manifest.pin),restored_files:20,raw_file_bytes:manifest.total_raw_bytes};

function deriveFreeO7Bindings(data,u,makeSHA){
"use strict";
const {ok,same,parse}=u,B=Array.from({length:125},(_,i)=>i),X0=[0,1,60,90,120],O0=[4,30,31,33,62,91],O5=[4,31,33,62,91],V=B.filter(p=>!X0.includes(p)&&!O0.includes(p));
const sorted=a=>a.slice().sort((a,b)=>a-b),cells=(a,n,label)=>{ok(Array.isArray(a)&&a.length===n&&a.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&same(a,sorted([...new Set(a)])),label);return a;};
const keys=(a,ks,label)=>ok(u.object(a)&&same(Object.keys(a).sort(),ks.slice().sort()),label);
const lines=[];
for(const start of B)for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const ds=[dx,dy,dz];if(ds.find(v=>v)!==1)continue;
 const a=[Math.floor(start/25),Math.floor(start/5)%5,start%5],end=a.map((v,i)=>v+4*ds[i]);
 if(end.some(v=>v<0||v>4))continue;
 lines.push(Array.from({length:5},(_,k)=>25*(a[0]+k*dx)+5*(a[1]+k*dy)+a[2]+k*dz));
}
ok(lines.length===109&&V.length===114,"Independent geometry size");
const won=x=>lines.some(e=>e.every(p=>x.includes(p)));
function geometry(x,o){
 let max=0;const holes=new Set(),tails=[];
 for(const e of lines){if(e.some(p=>o.includes(p)))continue;const live=e.filter(p=>x.includes(p)).length;max=Math.max(max,live);
 if(live===4)holes.add(e.find(p=>!x.includes(p)));if(live===3)tails.push(e.filter(p=>!x.includes(p)));}
 const fork=tails.some((a,i)=>tails.slice(0,i).some(b=>!same(sorted(a),sorted(b))&&a.some(p=>b.includes(p))));
 return{kind:max===5?1:holes.size?2:fork?3:0,max,holes:sorted([...holes])};
}
const decode=i=>{let j=1;while(j*(j-1)/2<=i)j++;j--;const a=i-j*(j-1)/2;ok(a>=0&&a<j&&j<114,"Colex index");return sorted(X0.concat(V[a],V[j]));};
const frame={name:"force30_free_o7",base_x:X0,before_o:O0,degree:2,variables:V,raw:6441};
const controller={base_x6:X0,before_o5:O5,reply_o6:30,admitted_H6:114,legal_X7_interfaces:12882,H7_predecessor_multiplicity:2,whole_H6_router_complete:false,local_H6_only:true};
const hist=[0,0,0,0];let max=0;
for(let i=0;i<6441;i++){const q=geometry(decode(i),O0);hist[q.kind]++;max=Math.max(max,q.max);}
for(const v of V){const q=geometry(sorted(X0.concat(v)),O5);ok(q.kind===2&&same(q.holes,[30]),"Unique forced O6");}
ok(same(hist,[6441,0,0,0])&&max===3,"Independent H7 census");
const geometryResult={frame,controller_frame:controller,counts:hist,max_live_X7:max,X7_interfaces:12882,multiplicity:2,flags:u.rawMeta(new Uint8Array(6441)),multiplicity_file:u.rawMeta(new Uint8Array(6441).fill(2))};
if(data===null)return{geometry:geometryResult};
const direct=parse(data.direct),index=parse(data.finite_index),coverage=u.b64decode(data.coverage_base64),policies=u.bytes(data.policies);
ok(direct.format==="FORCE30-FREE-O7-DIRECT-V1"&&direct.candidate_only===true&&direct.complete_source===false&&same(direct.frame,frame),"Direct data frame");
ok(index.format==="FORCE30-FREE-O7-FINITE-INDEX-V1"&&index.candidate_only===true&&index.complete_source===false&&same(index.frame,frame),"Finite index frame");
ok(Array.isArray(direct.supports)&&direct.supports.length>0&&direct.supports.length<=693,"Direct support count");
function flat(cert,x,o){
 ok(Array.isArray(cert)&&cert.length===2&&Number.isInteger(cert[0])&&cert[0]>=0&&cert[0]<=2,"Flat axis");
 const axis=cert[0],m=cert[1];ok(Array.isArray(m)&&m.length===5&&m.every(n=>Number.isInteger(n)&&n>=0&&n<33554432),"Flat masks");
 for(const p of x.concat(o)){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],local=xyz.filter((_,a)=>a!==axis);ok(!(m[xyz[axis]]&(1<<(5*local[0]+local[1]))),"Occupied local support");}
}
const rows=direct.supports,replies=[],seen=new Set();
for(const row of rows){ok(Array.isArray(row)&&row.length===3,"Direct row");const o=cells(row[0],7,"Direct O cells"),q=o.filter(p=>!O0.includes(p));ok(O0.every(p=>o.includes(p))&&q.length===1&&!X0.includes(q[0]),"One free O7 reply");flat(row.slice(1),X0,o);const key=u.encoded(row);ok(!seen.has(key),"Unique direct row");seen.add(key);replies.push(q[0]);}
ok(coverage.length===25764,"Exact selector bytes");
const tokens=Array.from({length:6441},(_,i)=>(coverage[4*i]|coverage[4*i+1]<<8|coverage[4*i+2]<<16|coverage[4*i+3]<<24)>>>0);
const groups=new Map(),missing=[];
for(let i=0;i<6441;i++){const t=tokens[i];ok(t<=rows.length,"Selector token");if(!t){missing.push(i);continue;}const x=decode(i),row=rows[t-1];ok(!x.some(p=>row[0].includes(p)),"Actual legal O reply");flat(row.slice(1),x,row[0]);if(!groups.has(t))groups.set(t,[]);groups.get(t).push(i);}
ok(groups.size===rows.length&&same(missing,[4022]),"Exact direct/finite partition");
ok(index.root_count===1&&Array.isArray(index.entries)&&index.entries.length===1,"One finite root");
ok(same(index.policies,u.rawMeta(policies)),"Policy file pin");
const item=index.entries[0];ok(item.index===4022&&item.reply===32&&item.remaining===2&&item.offset===0&&item.bytes===policies.length&&item.sha256===u.sha(policies),"Exact indexed finite bytes");
const entry=parse(data.policies);keys(entry,["index","reply","node"],"Finite entry keys");ok(entry.index===4022&&entry.reply===32&&u.encoded(entry)===data.policies,"Canonical finite entry");
const stats={roots:1,root_child_bindings:0,finite_nodes:0,callbacks:0,terminals:0,pure_terminals:0,OWIN_terminals:0,max_remaining:0},localDigest=makeSHA(),globalDigest=makeSHA();let firstPure=null;
function walk(node,x,o,level,path){
 keys(node,["x","o","book","unknown"],"Finite node keys");
 ok(level<2&&same(node.x,x)&&same(node.o,o)&&same(node.unknown,[])&&!x.some(p=>o.includes(p))&&x.length===7+level&&o.length===7+level&&!won(x)&&!won(o),"Actual finite node board");
 const legal=B.filter(p=>!x.includes(p)&&!o.includes(p));ok(legal.length===111-2*level,"Finite legal move count");
 ok(u.object(node.book)&&same(Object.keys(node.book).sort(),legal.map(String).sort()),"Exact finite child keys");stats.finite_nodes++;let depth=1;
 for(const xp of legal){const pair=node.book[String(xp)];ok(Array.isArray(pair)&&pair.length===2,"Finite edge pair");const [q,child]=pair,xx=sorted(x.concat(xp));ok(Number.isInteger(q)&&B.includes(q)&&!xx.includes(q)&&!o.includes(q)&&!won(xx),"X-first nonwin then legal O reply");const oo=sorted(o.concat(q)),next=path.concat(xp);stats.callbacks++;if(level===0)stats.root_child_bindings++;
 if(u.object(child)){depth=Math.max(depth,1+walk(child,xx,oo,level+1,next));}else{if(child==="OWIN"){ok(won(oo),"Actual ordinary OWIN");stats.OWIN_terminals++;}else{flat(child,xx,oo);stats.pure_terminals++;if(firstPure===null)firstPure={path:next,x:xx,o:oo};}stats.terminals++;localDigest.update(u.bytes(u.encoded([xx,oo,child])));globalDigest.update(u.bytes(u.encoded([4022,next,xx,oo,child])));}
 }
 ok(depth<=2-level,"Finite depth bound");return depth;
}
stats.max_remaining=walk(entry.node,decode(4022),sorted(O0.concat(32)),0,[]);
const signature=localDigest.digest();ok(same(stats,{roots:1,root_child_bindings:111,finite_nodes:2,callbacks:220,terminals:219,pure_terminals:109,OWIN_terminals:110,max_remaining:2}),"Exact4022 book statistics");
ok(same(item.statistics,stats)&&same(index.statistics,stats)&&item.terminal_sha256===signature,"Finite statistics and terminal signature");
const binding=makeSHA(),fixtures=[];
for(const [token,indices]of [...groups.entries()].sort((a,b)=>a[0]-b[0])){for(const i of indices)binding.update(u.bytes(u.encoded([i,replies[token-1],token])));fixtures.push({source_index:indices[0],finite_path:[],initial_X_marks:7,virtual_steps:56,virtual_result:"DRAW",ordinary_already_terminal_at_pure_leaf:won(rows[token-1][0])});}
binding.update(u.bytes(u.encoded([4022,32,0])));
fixtures.push({source_index:4022,finite_path:firstPure.path,initial_X_marks:9,virtual_steps:54,virtual_result:"DRAW",ordinary_already_terminal_at_pure_leaf:won(firstPure.o)});
const handoff=makeSHA();let interfaces=0;
for(let a=0;a<V.length;a++)for(let b=0;b<V.length;b++){if(a===b)continue;const lo=Math.min(a,b),hi=Math.max(a,b),i=lo+hi*(hi-1)/2,t=tokens[i];handoff.update(u.bytes(u.encoded([V[a],i,V[b],t?replies[t-1]:32,t?"pure":"finite",t?0:2])));interfaces++;}
ok(interfaces===12882,"Independent H6 interface count");
const normalized=[rows.length+" 1",...rows.map((row,i)=>[replies[i],row[1],...row[2]].join(" ")),"4022 32"].join("\n")+"\n";
ok(data.normalized===normalized,"Exact normalized native source input");
return{geometry:geometryResult,direct_positions:6440,finite_positions:1,original_supports:rows.length,finite_statistics:stats,direct_binding_sha256:binding.digest(),terminal_sha256:globalDigest.digest(),finite_policy_terminal_sha256:signature,handoff_sha256:handoff.digest(),expected_fixtures:fixtures,selector:u.rawMeta(coverage),normalized:u.rawMeta(u.bytes(normalized)),candidate_or_local_game_validity_replayed:false};
}

}
