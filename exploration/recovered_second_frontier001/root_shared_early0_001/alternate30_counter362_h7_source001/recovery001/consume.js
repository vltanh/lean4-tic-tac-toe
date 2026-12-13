function checkCounter362Recovery(t,u,refs,observed){
"use strict";
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_counter362_h7_source001",W=".github/workflows/alternate30_counter362_h7_source001.yml",M=1048576;
const AUTH={bytes:28186,sha256:"8add12083f32db83706f36fb6186c53e0fc75d43c0b08217ea7aad3e06482446"};
const POOL={bytes:93872,sha256:"3b2884b327f573194028a2ef7ee4da076499ce14637d0f12af62fd28673c9c33"};
const EXPECTED={bytes:32665,sha256:"5694f407597ab4eaf3a9aa49b531fb0d21abfd6c9177d17740ff2a6d9f5d24a3"};
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),object=v=>v!==null&&typeof v==="object"&&!Array.isArray(v);
const keys=(v,ks,m)=>{ok(object(v),m+" object");eq(Object.keys(v).sort(),ks.slice().sort(),m+" keys");};
const integer=(n,lo,hi,m)=>ok(Number.isSafeInteger(n)&&n>=lo&&n<=hi,m),finite=(n,lo,hi,m)=>ok(typeof n==="number"&&Number.isFinite(n)&&n>=lo&&n<=hi,m);
const pin=(p,cap=8*M)=>{keys(p,["bytes","sha256"],"Pin");u.pinShape(p,cap);return p;},meta=s=>{ok(typeof s==="string","UTF8 text");return u.rawMeta(u.bytes(s));},enc=u.encoded;
function ref(name,p){eq(meta(refs[name]),p,"Frozen "+name);return u.parse(refs[name]);}
const a=ref("authority",AUTH),c=ref("candidates",POOL),e=ref("expected_data",EXPECTED),S=a.scope,ST=a.statistics;
ok(a.format==="ALTERNATE30-COUNTER362-AUTHORITY-V1"&&a.prefix===P&&a.candidate_inputs_supply_no_validity===true,"Frozen authority");
eq(e.scope,S,"Frozen scope");eq(e.statistics,ST,"Frozen statistics");
ok(e.format==="ALTERNATE30-COUNTER362-PREOUTPUT-DATA-AUDIT-V1"&&e.candidate_only===true&&e.complete_source===false&&e.selected_supports===70,"Pre-output expected data");
eq(ST,{roots:362,callbacks:40182,counter_nodes:362,actual_OWIN_deviations:39820,pure_handoffs:362,max_remaining:1},"Exact counter scope");
for(const f of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[f]===false,"Authority false "+f);
eq(a.expected_closures,{static:31,initial:32,prepared:36,receipt:39,default:41},"Exact closure declaration");
ok(a.complete_export_files===17&&a.selected_positions===362&&a.expected_candidate_rows===70,"Authority counts");
ok(c.format==="ALTERNATE30-362-COUNTER34-CANDIDATES-V1"&&c.candidate_only===true&&c.complete_source===false&&c.ordinary_opening_complete===false&&c.concrete_Lean_instance===false,"Candidate shape");
eq(c.frame,S.child_frame,"Actual child frame");ok(c.supports.length===70&&c.targets.length===362&&e.bindings.length===362&&e.fixtures.length===70,"Literal cardinalities");
eq(c.targets.map(v=>v.H7_index),S.selected_indices,"Literal H7 indices");eq(c.targets.map(v=>v.H8_index),S.child_indices,"Literal H8 indices");
ok(typeof refs.source_binding==="string"&&u.bytes(refs.source_binding).length<=4096,"Bounded original binding");
const binding=u.parse(refs.source_binding);keys(binding,["format","source","authority","output","source_outputs_read"],"Source binding");
ok(binding.format==="ALTERNATE30-COUNTER362-SOURCE-BINDING-V1"&&binding.source_outputs_read===false,"Pre-output binding");eq(binding.authority,AUTH,"Bound authority");
const ID=binding.source;keys(ID,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Original source IDs");
for(const k of ["run_id","job_id","run_attempt"])integer(ID[k],1,Number.MAX_SAFE_INTEGER,"Numeric original "+k);
ok(typeof ID.head_sha==="string"&&/^[0-9a-f]{40}$/.test(ID.head_sha)&&ID.workflow_path===W,"Original head/workflow");
const OUT=P+"/runs/actions-"+ID.run_id+"-"+ID.run_attempt;eq(binding.output,OUT,"Original output path");
for(const[k,v]of Object.entries(ID))eq(observed[k],v,"Observed original "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(object(t)&&t.format==="ALTERNATE30-COUNTER362-STREAMED-FILES-V1","Frozen transport");
eq(t.source,ID,"Transport source");eq(t.sourceBinding,meta(refs.source_binding),"Transport original binding");
eq(t.sourceJobSuccess,success,"Observed success");pin(t.original_log,32*M);
ok(t.sourceCompletionAccepted===false&&t.python_or_native_execution===false&&t.public_certificate_replay===false,"Transport has not adopted source validity");
const diagnostic=why=>({format:"ALTERNATE30-COUNTER362-INDEPENDENT-RECOVERY-V1",status:"DIAGNOSTIC_ONLY",reason:why,
source:ID,source_binding:meta(refs.source_binding),original_log:t.original_log,sourceJobSuccess:success,
sourceCompletionAccepted:false,complete_source:false,complete_ordinary_H7:false,whole_H7_frame_complete:false,
whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,python_or_native_execution:false,public_certificate_replay:false});
if(!t.manifest){ok(t.hasManifest===false&&t.manifestClaimsComplete===false&&t.allFilesHashChecked===false,"No-manifest diagnostic");return diagnostic("No authenticated manifest");}
ok(t.hasManifest===true,"Manifest present");const bundle=t.manifest;pin(bundle.pin,2*M);eq(meta(bundle.rawText),bundle.pin,"Manifest raw identity");
const m=u.parse(bundle.rawText);eq(m,bundle.value,"Manifest raw/value");
ok(m.format==="ALTERNATE30-COUNTER362-DURABLE-RESTORE-V1","Manifest format");
eq([m.source_run,m.source_attempt,m.source_head,m.output],[String(ID.run_id),String(ID.run_attempt),ID.head_sha,OUT],"Original manifest IDs");
eq(m.authority,AUTH,"Manifest authority");eq(m.scope,S,"Manifest exact scope");
ok(typeof m.complete_source==="boolean"&&m.complete_ordinary_H7===m.complete_source,"Manifest ordinary completion flags");
for(const f of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(m[f]===false,"Manifest false "+f);
eq(t.manifestClaimsComplete,m.complete_source,"Transport complete label");ok(Array.isArray(t.missingFiles)&&Array.isArray(t.unreferencedObjects),"Missing/orphan lists");
if(!t.allFilesHashChecked||t.missingFiles.length)return diagnostic("Incomplete authenticated file reconstruction");
if(!m.complete_source)return diagnostic("Producer export is partial");
ok(success&&t.original_log.bytes>0,"Successful completed original job");
eq(m.validation_error,null,"No completion validation error");eq(t.missingFiles,[],"No missing files");eq(t.unreferencedObjects,[],"No orphan objects");eq(t.diagnostic_failures,[],"No transport failures");
const DATA=["source.json","index.json","policies.jsonl","source.txt"],RESULTS=["native.json","certificates.json","runtime.json"],
REST=["verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json","selection.json","assembly.json","assemble.log","verify.log"];
const names=[...DATA,...RESULTS,...REST].map(n=>OUT+"/"+n).concat(P+"/complete.json").sort();
eq(names.length,17,"Exact17 members");eq(Object.keys(m.files).sort(),names,"Manifest file set");eq(m.raw_file_count,17,"Manifest file count");
eq(Object.keys(t.filePins).sort(),names,"Complete file pin set");eq(Object.keys(t.captured).sort(),names,"All17 exact UTF8 captures");eq(t.binaryBase64,{},"No binary capture");eq(t.binarySummaries,{},"No binary summaries");
let total=0;const files={};for(const name of names){pin(t.filePins[name],2*M);eq(t.filePins[name],m.files[name].raw,"Complete file pin "+name);eq(meta(t.captured[name]),t.filePins[name],"Captured bytes "+name);files[name]=t.filePins[name];total+=files[name].bytes;}
eq(total,m.total_raw_bytes,"Exact raw byte total");ok(total<=8*M,"Bounded raw total");
const sum=t.objectSummary;ok(object(sum),"Transport summary");integer(sum.unique_objects,1,32,"Object count");eq(sum.unique_objects,m.objects,"Exact objects");eq(sum.raw_objects_checked,sum.unique_objects,"All raw parts checked");
const rawParts={},parts=[];for(const file of Object.values(m.files))for(const part of file.parts){parts.push(part);if(rawParts[part.file])eq(rawParts[part.file],part.raw,"Repeated raw identity");else rawParts[part.file]=part.raw;}
eq(sum.raw_part_pins,rawParts,"Exact raw part closure");eq(sum.part_inflations,parts.length,"One bounded inflation per reference");eq(sum.unique_gzip_bytes,m.emission.gzip_bytes,"Unique gzip bytes");
integer(sum.maximum_raw_part_bytes,1,M,"Raw part cap");eq(sum.verified_raw_file_bytes,total,"Verified raw total");eq(sum.captured_metadata_bytes,total,"Captured text total");eq(sum.captured_binary_bytes,0,"Zero binary total");eq(Object.keys(rawParts).length,sum.unique_objects,"Referenced object count");
for(const p of Object.values(rawParts))pin(p,M);
const json=n=>u.parse(t.captured[n==="complete.json"?P+"/complete.json":OUT+"/"+n]);
const merge=(...maps)=>{const result={};for(const map of maps)for(const[k,v]of Object.entries(map)){const p={bytes:v.bytes,sha256:v.sha256};pin(p);if(Object.hasOwn(result,k))eq(result[k],p,"Conflicting premise");else result[k]=p;}return result;};
const initial=merge(a.files,{[P+"/authority.json"]:AUTH}),dataPins=Object.fromEntries(DATA.map(n=>[OUT+"/"+n,files[OUT+"/"+n]])),resultPins=Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,files[OUT+"/"+n]]));
const prepared=merge(initial,dataPins),proof=merge(prepared,resultPins),defaults=merge(proof,{[OUT+"/verified.json"]:files[OUT+"/verified.json"],[P+"/complete.json"]:files[P+"/complete.json"]});
eq([Object.keys(a.files).length,Object.keys(initial).length,Object.keys(prepared).length,Object.keys(proof).length,Object.keys(defaults).length],[31,32,36,39,41],"Exact31→32→36→39→41 closure");
eq(json("source.json"),{format:"ALTERNATE30-COUNTER362-DATA-V1",candidate_only:true,complete_source:false,scope:S,proof_inputs:initial,statistics:ST},"Prepared source description");
for(const [name,p]of Object.entries(e.data))eq(files[OUT+"/"+name],p,"Frozen deterministic data "+name);
const index=json("index.json");eq(index.format,"ALTERNATE30-COUNTER362-INDEX-V1","Index format");eq(index.scope,S,"Index scope");eq(index.bindings,e.bindings,"Frozen fresh selected bindings");
eq(index.policies,files[OUT+"/policies.jsonl"],"Policy stream complete identity");
eq(t.captured[OUT+"/policies.jsonl"],c.supports.map(enc).join(""),"Exact unchanged candidate row stream");
const normalized=[String(70),...c.supports.map(([o,a,ms])=>[o.find(q=>!S.child_frame.before_o.includes(q)),a,...ms].join(" ")),String(362),...e.bindings.map(v=>[v.index,v.H8_index,v.token,v.reply].join(" "))].join("\n")+"\n";
eq(t.captured[OUT+"/source.txt"],normalized,"Exact native input");
const groups=Array.from({length:70},()=>[]);for(const b of e.bindings){integer(b.token,1,70,"Binding token");groups[b.token-1].push(b.index);}ok(groups.every(v=>v.length>0),"Every row used");
for(let i=0;i<70;i++)eq(e.fixtures[i],{source_index:groups[i][0],token:i+1,initial_pure_X_marks:8,virtual_steps:55},"Exact fixture start");
// Reconstruct every actual counter edge independently of the producer receipts.
const coords=p=>[p/25|0,(p/5|0)%5,p%5],lines=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=coords(a),y=coords(b),v=y.map((q,j)=>(q-x[j])/4);if(v.some(q=>!Number.isInteger(q)||Math.abs(q)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*v[0])+5*(x[1]+k*v[1])+x[2]+k*v[2]));}
eq(lines.length,109,"Independent lines");const won=x=>lines.some(l=>l.every(p=>x.includes(p))),all=Array.from({length:125},(_,i)=>i),before=S.child_frame.before_o,byIndex=new Map(c.targets.map(v=>[v.H7_index,v])),callback=[],bindingLines=[];
ok(!won(before)&&won([...before,32]),"Actual O counter");
for(let r=0;r<70;r++)for(const index of groups[r]){
 const target=byIndex.get(index),b=e.bindings.find(v=>v.index===index),row=c.supports[r],x=target.x7;
 eq(target.H8_index,b.H8_index,"Actual H8 mapping");eq(target.x8,[...x,32].sort((a,b)=>a-b),"Forced board identity");eq(row[0],[...before,b.reply].sort((a,b)=>a-b),"Exact O8 row");
 ok(!x.includes(32)&&!x.includes(34)&&!won(x)&&!target.x8.includes(b.reply),"Legal actual continuation");
 const [oo,axis,masks]=row;integer(axis,0,2,"Actual axis");for(const mask of masks)integer(mask,0,33554431,"Local mask");
 for(const q of target.x8.concat(oo)){const xyz=coords(q),uv=xyz.filter((_,j)=>j!==axis);ok(!((masks[xyz[axis]]>>>(uv[0]*5+uv[1]))&1),"Actual support freedom");}
 for(const xp of all.filter(q=>!x.includes(q)&&!before.includes(q))){const xx=[...x,xp];ok(!won(xx),"Earlier X8 is nonwinning");const forced=xp===32,q=forced?b.reply:32;ok(!xx.includes(q)&&!before.includes(q),"Legal actual O8");if(!forced)ok(won([...before,q]),"Actual O8 win");callback.push(enc([index,xp,q,forced?"pure":"OWIN",0]));}
 bindingLines.push(enc([index,b.H8_index,r+1,b.reply]));
}
eq(callback.length,40182,"All actual interfaces");eq(u.sha(u.bytes(callback.join(""))),e.callback_sha256,"Exact ordinary callback transcript");eq(u.sha(u.bytes(bindingLines.join(""))),e.binding_sha256,"Exact pure handoff transcript");
const nativeExpected=select=>({format:"ALTERNATE30-COUNTER362-NATIVE-V1",candidate_selection_only:select,complete_matching_binding_gate:!select,
raw_positions:246905,selected_positions:362,excluded_positions:246543,actual_X8_callbacks:40182,actual_OWIN_deviations:39820,forced_pure_handoffs:362,
fresh_actual_matchings:362,unresolved:0,used_supports:70,H8_live_max:[0,62,292,8,0],all_selected_X7_nonwinning:true,all_actual_X8_nonwinning:true,saved_candidate_selector_used:false,bindings:e.bindings});
eq(json("native.json"),{format:"ALTERNATE30-COUNTER362-NATIVE-RECEIPT-V1",scope:S,native:nativeExpected(false),
independent_Python:{scope:S,statistics:ST,H8_live_max:[0,62,292,8,0],all_selected_X7_nonwinning:true,all_counter_endpoints_legal:true},proof_inputs:prepared},"Exact fresh native and Python receipt");
const selection={format:"ALTERNATE30-COUNTER362-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope:S,initial_inputs:initial,raw_candidate_rows:70,locally_checked_rows:70,native_selection:nativeExpected(true),saved_candidate_selector_used:false,candidate_validity_inherited:false};
eq(json("selection.json"),selection,"Exact fresh candidate selection");eq(json("assembly.json"),{...selection,data:dataPins,retained_supports:70,counter_positions:362,all_selected_roots_have_candidates:true},"Completed assembly");
eq(json("certificates.json"),{format:"ALTERNATE30-COUNTER362-CERTIFICATES-COMPLETE-V1",scope:S,pure_actual_checks:362,original_local_games:70,binding_sha256:e.binding_sha256,candidate_validity_inherited:false,saved_candidate_selector_used:false,proof_inputs:prepared},"Exact362 public certificates");
const runtime=json("runtime.json"),plays=runtime.virtual_full_board_plays;
ok(Array.isArray(plays)&&plays.length===70,"Seventy full virtual fixtures");
const kinds=new Set();let ordinarySteps=0,draws=0;
for(let i=0;i<70;i++){
 const play=plays[i];keys(play,["source_index","token","initial_pure_X_marks","virtual_steps","virtual_result","ordinary_result","ordinary_pure_steps","virtual_steps_after_ordinary_terminal"],"Fixture record");
 eq([play.source_index,play.token,play.initial_pure_X_marks,play.virtual_steps,play.virtual_result],[e.fixtures[i].source_index,i+1,8,55,"DRAW"],"Exact fixture binding and virtual timing");
 ok(play.ordinary_result==="OWIN"||play.ordinary_result==="DRAW","Ordinary terminal kind");
 integer(play.ordinary_pure_steps,1,55,"Ordinary fixture steps");integer(play.virtual_steps_after_ordinary_terminal,0,54,"Virtual-only steps");
 eq(play.ordinary_pure_steps+play.virtual_steps_after_ordinary_terminal,55,"Honest ordinary/virtual partition");
 if(play.ordinary_result==="DRAW"){eq([play.ordinary_pure_steps,play.virtual_steps_after_ordinary_terminal],[55,0],"Full ordinary draw");draws++;}
 else ok(play.ordinary_pure_steps<=54&&play.virtual_steps_after_ordinary_terminal>=1,"OWIN stops before virtual draw");
 ordinarySteps+=play.ordinary_pure_steps;kinds.add(play.ordinary_result);
}
const terminalKinds=[...kinds].sort(),fixtureHash=runtime.fixture_step_sha256;
ok(typeof fixtureHash==="string"&&/^[0-9a-f]{64}$/.test(fixtureHash),"Authenticated fixture-step SHA");
const loaded=runtime.loaded_repository_python;ok(Array.isArray(loaded)&&loaded.length>0,"Loaded repository modules");
eq(loaded,[...new Set(loaded)].sort(),"Sorted loaded module list");
for(const path of loaded)ok(typeof path==="string"&&path.endsWith(".py")&&Object.hasOwn(prepared,path),"Every loaded module bound");
for(const name of ["verify.py","assemble.py","source.py","common.py","domains.py","policy.py"])ok(loaded.includes(P+"/"+name),"Own executed module "+name);
for(const path of ["exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof/source.py","ordinary-5x5x5/last4_early104_guards/runtime.py","ordinary-5x5x5/three_round/verify.py","ordinary-5x5x5/delayed_counter/response.py"])ok(loaded.includes(path),"Pinned public runtime");
eq(runtime,{format:"ALTERNATE30-COUNTER362-RUNTIME-COMPLETE-V1",scope:S,statistics:ST,source_replies:362,counter_callbacks:40182,
actual_OWIN_deviations:39820,pure_handoffs:362,outside_domain_rejections:246543,opaque_public_payloads:362,
callback_sha256:e.callback_sha256,binding_sha256:e.binding_sha256,virtual_full_board_plays:plays,fixture_step_sha256:fixtureHash,
fixture_opaque_public_payloads:70+ordinarySteps-draws,ordinary_terminal_kinds:terminalKinds,max_reply_remaining:1,
all_source_states_issued:true,all_child_payload_identities_preserved:true,closed_and_foreign_states_rejected:true,
issued_state_mutations_rejected:true,mutations_rejected_before_public_access:5,premature_DRAW_rejected:true,
authenticated_parent_hook_checked:true,runtime_restored_after_nested_exception:true,loaded_repository_python:loaded,proof_inputs:prepared},"Exact ordinary runtime and36-input closure");
const verified={format:"ALTERNATE30-COUNTER362-COMPLETE-V1",complete_source:true,complete_declared_domain:true,complete_ordinary_H7:true,
scope:S,statistics:ST,selected_supports:70,runtime_source_replies:362,runtime_counter_callbacks:40182,runtime_actual_OWIN_deviations:39820,
runtime_pure_handoffs:362,runtime_outside_domain_rejections:246543,max_reply_remaining:1,all_native_interfaces_fresh:true,
all_native_matchings_fresh:true,all_pure_bindings_public_checked:true,all_OWIN_deviations_actual:true,
all_runtime_counter_callbacks_replayed:true,all_child_payload_identities_preserved:true,ordinary_OWIN_stops:true,
full_board_DRAW_guard_checked:true,runtime_restored_after_nested_exception:true,issued_state_mutations_rejected:true,
candidate_validity_inherited:false,saved_candidate_selector_used:false,callback_sha256:e.callback_sha256,binding_sha256:e.binding_sha256,
fixture_step_sha256:fixtureHash,virtual_full_board_plays:plays,ordinary_terminal_kinds:terminalKinds,
whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:proof};
eq(json("verified.json"),verified,"Complete39-input producer receipt");
eq(json("complete.json"),{format:"ALTERNATE30-COUNTER362-DEFAULT-V1",root:OUT,authority:AUTH,verified:files[OUT+"/verified.json"]},"Exact default descriptor");
eq(json("default_contract.json"),{format:"ALTERNATE30-COUNTER362-DEFAULT-CONTRACT-V1",scope:S,real_no_argument_constructor_passed:true,
max_reply_remaining:1,forced_pure_and_actual_OWIN_branches_checked:true,proof_inputs:defaults},"Real default and41-input boundary");
const performance=json("performance.json");keys(performance,["seconds","rss_kib","fresh_no_argument_default_passed","default_proof_inputs","proof_inputs"],"Performance");
finite(performance.seconds,0,1800,"Verifier time");integer(performance.rss_kib,1,245760,"RSS cap");
eq([performance.fresh_no_argument_default_passed,performance.default_proof_inputs,performance.proof_inputs],[true,41,39],"Exact default/proof counts");
eq(json("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real isolated termination preflight");
const driver=json("driver_report.json");ok(Array.isArray(driver.phases)&&driver.phases.length===2,"Exactly two managed processes");
let repo=null,python=null;
for(let i=0;i<2;i++){
 const phase=driver.phases[i],name=i?"verify":"assemble",budget=i?1800:240;
 keys(phase,["name","argv","limit_seconds","returncode","seconds","log"],"Successful phase");
 eq([phase.name,phase.returncode],[name,0],"Exact clean phase order");finite(phase.limit_seconds,0.000001,budget,"Phase limit");finite(phase.seconds,0,budget+60,"Phase elapsed");
 eq(phase.log,files[OUT+"/"+name+".log"],"Actual phase log pin");
 ok(Array.isArray(phase.argv)&&phase.argv.length===8&&phase.argv.every(v=>typeof v==="string"&&v.length<=4096&&!v.includes("\0")),"Bounded exact argv");
 const argv=phase.argv,suffix="/"+P+"/"+name+".py";ok(argv[3].startsWith("/")&&argv[3].endsWith(suffix),"Exact phase script");
 const root=argv[3].slice(0,-suffix.length);ok(root.length>0&&!root.includes("\\")&&!root.split("/").includes(".."),"Absolute checkout");
 if(repo===null){repo=root;python=argv[0];ok(python.startsWith("/"),"Absolute Python");}else eq([root,argv[0]],[repo,python],"Shared checkout and Python");
 eq(argv,[python,"-B","-u",repo+suffix,"--authority-sha256",AUTH.sha256,"--output",repo+"/"+OUT],"Exact phase invocation");
}
finite(driver.seconds,0,2160,"Driver elapsed");
eq(driver,{format:"ALTERNATE30-COUNTER362-DRIVER-V1",frame:S.frame,scope:S,complete_source:true,complete_ordinary_H7:true,
whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
phases:driver.phases,artifact_downloads:0,candidate_validity_inherited:false,failed:false,seconds:driver.seconds,
all_managed_children_stopped_before_export:true,unreaped_children:[]},"Stopped successful producer");
ok(t.captured[OUT+"/assemble.log"].endsWith(enc({counter_positions:362,retained_supports:70,complete_source:false})),"Assembly completed marker");
ok(t.captured[OUT+"/verify.log"].endsWith(enc({phase:"complete ordinary counter362",selected_H7:362,actual_X8_interfaces:40182,
actual_OWIN_deviations:39820,pure_handoffs:362,ordinary_terminal_kinds:terminalKinds,whole_H7_frame_complete:false,whole_H6_router_complete:false})),"Verification completed marker");
return{format:"ALTERNATE30-COUNTER362-INDEPENDENT-RECOVERY-V1",status:"ACCEPT_COMPLETE_PRODUCER_LITERAL_ORDINARY_H7_SOURCE",
source:ID,source_binding:meta(refs.source_binding),authority:AUTH,candidates:POOL,preoutput_expected_data:EXPECTED,
original_log:t.original_log,manifest:bundle.pin,output:OUT,accepted_output_files:files,accepted_default_proof_inputs:defaults,
accepted_verified:files[OUT+"/verified.json"],accepted_descriptor:files[P+"/complete.json"],
raw_positions:246905,selected_positions:362,outside_domain:246543,selected_supports:70,actual_X8_interfaces:40182,
actual_OWIN_deviations:39820,pure_handoffs:362,binding_sha256:e.binding_sha256,callback_sha256:e.callback_sha256,
virtual_full_board_fixtures:70,virtual_steps_per_fixture:55,ordinary_fixture_steps:ordinarySteps,ordinary_terminal_kinds:terminalKinds,
authenticated_fixture_step_sha256:fixtureHash,closures:{static:31,initial:32,prepared:36,receipt:39,default:41},max_reply_remaining:1,
sourceCompletionAccepted:true,complete_source:true,complete_ordinary_H7:true,literal_selected_domain_only:true,
whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
independent_checks:{exact_original_identity:true,all17_UTF8_file_hashes:true,exact_selected_domain_and_policy_data:true,
all40182_actual_counter_edges:true,all362_actual_pure_board_bindings:true,exact_callback_and_handoff_transcripts:true,
exact_native_public_runtime_default_receipts:true,exact_process_phases_and_logs:true},
validity_basis:"Fresh native, public-certificate and ordinary runtime execution by the successful pinned producer. Recovery checks exact bytes, literal domains, actual counter geometry, transcripts and receipt closure; it does not rerun native matching, planar minimax or continuation fixtures.",
python_or_native_execution:false,public_certificate_replay:false,continuation_fixture_replay:false};
}