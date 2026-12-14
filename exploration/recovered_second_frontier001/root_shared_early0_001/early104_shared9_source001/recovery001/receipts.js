function checkShared9Recovery(t,u,refs,observed){
"use strict";
const M=1048576,P="exploration/recovered_second_frontier001/root_shared_early0_001/early104_shared9_source001";
const A={bytes:38365,sha256:"73e5acadb4582f76704b3bfa666181e166ca6559d1f60c840473b77d14cc570e"},
 C={bytes:391899,sha256:"149447f7069a902180c88ac568e0678e76f9ebc7f22c9fd1c1576c02fd426789"},
 E={bytes:935078,sha256:"d9b0edc1bf0ae8032c34dc702dd195a0989782b358e6f7049b04bf547856a378"};
const {ok,same,parse,bytes,rawMeta,encoded}=u,eq=(a,b,m)=>ok(same(a,b),m),pin=raw=>rawMeta(bytes(raw)),part=p=>({bytes:p.bytes,sha256:p.sha256});
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m);
const integer=(n,a,b,m)=>ok(Number.isSafeInteger(n)&&n>=a&&n<=b,m),finite=(n,a,b,m)=>ok(typeof n==="number"&&Number.isFinite(n)&&n>=a&&n<=b,m);
const sha=(s,m)=>ok(typeof s==="string"&&/^[0-9a-f]{64}$/.test(s),m),digest=rows=>u.sha(bytes(rows.map(encoded).join("")));
function map(m){ok(u.object(m),"Input map");const r={};for(const[n,p]of Object.entries(m)){ok(n&&!n.startsWith("/")&&!n.includes("\\")&&!n.split("/").some(v=>!v||v==="."||v===".."),"Safe input path");u.pinShape(p,16*M);r[n]=part(p);}return r;}
function merge(...maps){const r={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(Object.hasOwn(r,n))eq(r[n],part(p),"Conflicting input pin");r[n]=part(p);}return r;}
keys(refs,["authority","candidates","expected_data","source_binding"],"Exact raw reference set");
eq(pin(refs.authority),A,"Frozen authority");eq(pin(refs.candidates),C,"Frozen540-row candidates");eq(pin(refs.expected_data),E,"Frozen independently derived data");
const a=parse(refs.authority),e=parse(refs.expected_data),candidate=parse(refs.candidates);
ok(a.format==="EARLY104-SHARED9-AUTHORITY-V1"&&a.prefix===P&&a.basis==="316c27e9ad33adb65ef068ed9e412e444236b8b4","Exact authority namespace/basis");
ok(a.candidate_inputs_supply_no_validity===true&&a.generic_theorem_is_not_a_concrete_LocalBook_instance===true,"Candidate/theorem honesty");
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[k]===false,"Authority local scope");
eq(part(a.candidate_input),C,"Authority candidate pin");ok(a.candidate_input.path===P+"/seeds/candidates.json","Candidate exact path");
eq(a.expected_closures,{static:32,initial:33,prepared:37,receipt:53,explicit:54,default:55},"Authority exact closures");
const staticInputs=map(a.files);ok(Object.keys(staticInputs).length===32,"32 static inputs");
for(const group of ["code","runtime_inputs","native_inputs"])for(const[n,p]of Object.entries(a[group]))eq(staticInputs[n],part(p),"Exact code/runtime/native premise");
eq([Object.keys(a.code).length,Object.keys(a.runtime_inputs).length,Object.keys(a.native_inputs).length],[10,18,2],"Initial premise groups");
eq(staticInputs[a.candidate_input.path],C,"Candidate initial premise");eq(staticInputs[a.theorem_input.path],part(a.theorem_input),"Generic theorem initial premise");
ok(a.theorem_input.path==="ordinary-5x5x5/FiveCube/CounterDefenseGeneral.lean","Exact generic theorem");
const initial=merge(staticInputs,{[P+"/authority.json"]:A});ok(Object.keys(initial).length===33,"33 initial inputs");
ok(e.format==="EARLY104-SHARED9-PREOUTPUT-EXPECTED-V1"&&e.fullplay_paths_are_fresh_producer_claims===true&&e.native_or_public_execution_replayed===false&&e.ordinary_source_accepted===false,"Pre-output expected scope");
eq(part(e.authority),A,"Expected authority");eq(part(e.candidate),C,"Expected candidates");
eq(e.scope,a.scope,"Exact family/books scope");eq(e.statistics,a.statistics,"Exact family/books statistics");eq(e.initial_inputs,initial,"Expected input identity");eq(e.expected_closures,a.expected_closures,"Expected closures");
const scope=a.scope,stats=a.statistics,VALUES=[41,61,64,79,81,84,93,121,123];
eq(scope.family_values,VALUES,"Exact nine canonical family values");
ok(scope.families.length===9&&scope.supported_H6_roots===18&&scope.shared_degree===2&&scope.special_X7===90&&scope.special_O7===30&&scope.rank_semantics==="actual_free_cells"&&scope.max_start_remaining===113,"18 exact ordinary roots with actual rank");
eq(scope.counter_endpoints,[32,34],"Exact endpoints");
const rootIDs=[];for(let j=0;j<9;j++){const f=scope.families[j];ok(f.family_value===VALUES[j]&&f.reply_O6===104&&f.XY_companion.reply_O6===24&&f.XY_companion.mapping==="coordinate_xy_swap","Typed alternate reply family");eq(f.before_o5,[4,31,33,62,91],"Fixed canonical O5");eq(f.XY_companion.before_o5,f.before_o5,"Fixed mirrored O5");rootIDs.push(f.H6_index,f.XY_companion.H6_index);}
eq(rootIDs,[26882,132596,29222,131361,32358,131474,63698,131267,69027,131287,77578,131290,103842,133476,235638,238469,248407,251238],"Exact18 literal root IDs");ok(new Set(rootIDs).size===18,"Disjoint family starts");
ok(candidate.format==="EARLY104-SHARED9-COMPLETE-PROPOSALS-V1"&&candidate.candidate_only===true&&candidate.complete_source===false&&candidate.ordinary_opening_complete===false&&candidate.concrete_Lean_instance===false,"Input rows remain proposals");
eq(candidate.family_values,VALUES,"Proposal family roster");eq(candidate.frames.map(f=>f.supports.length),[188,195,157],"Exact540 proposal rows");
ok(e.native_select.support_rows===540&&e.native_select.bindings.length===2862&&e.native_select.row_witnesses.length===540&&e.native_select.used_supports===540,"Exact raw selected row/binding domains");
ok(e.public_batches.length===5&&e.runtime_batches.length===9&&e.guard_names.length===33&&e.prepublic_mutations===15,"Preoutput batch and guard domains");
ok(typeof refs.source_binding==="string"&&bytes(refs.source_binding).length<=4096,"Bounded pre-output source binding");
const b=parse(refs.source_binding);keys(b,["format","source","authority","output","source_outputs_read"],"Exact binding fields");
ok(b.format==="EARLY104-SHARED9-SOURCE-BINDING-V1"&&b.source_outputs_read===false,"External pre-output metadata binding");eq(b.authority,A,"Binding authority");
const S=b.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Exact source fields");for(const k of ["run_id","job_id","run_attempt"])integer(S[k],1,Number.MAX_SAFE_INTEGER,"Numeric source ID");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===".github/workflows/early104_shared9_source001.yml","Workflow/head binding");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(b.output,OUT,"Original output directory");for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed original "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="EARLY104-SHARED9-STREAMED-FILES-V1"&&t.sourceCompletionAccepted===false,"Frozen transport handoff");eq(t.source,S,"Transport source");eq(t.sourceBinding,pin(refs.source_binding),"Transport source-binding identity");eq(t.sourceJobSuccess,success,"Observed successful original");
u.pinShape(t.original_log,16*M);integer(t.original_log.bytes,0,16*M,"Original log bound");
const baseline={format:"EARLY104-SHARED9-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),authority:A,source_job_success:success,sourceCompletionAccepted:false,complete_source:false,complete_local_H6_controller:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,concrete_Lean_LocalBooks_generated_by_this_gate:false,python_or_native_execution:false,public_certificate_replay:false,original_log:part(t.original_log)};
const diagnostics=[];if(!success)diagnostics.push("original_job_not_success");if(!t.hasManifest)diagnostics.push("no_manifest");if(!t.manifestClaimsComplete)diagnostics.push("manifest_not_complete");if(!t.allFilesHashChecked)diagnostics.push("original_files_incomplete");if(t.missingFiles.length)diagnostics.push("missing_original_files");if(t.unreferencedObjects.length)diagnostics.push("unreferenced_original_objects");
if(diagnostics.length)return{...baseline,status:"RECOVERED_DIAGNOSTICS_ONLY",diagnostics,verified_files:Object.keys(t.filePins).length};
const PHASES=["assemble","native",...Array.from({length:5},(_,i)=>"public"+String(i).padStart(3,"0")),...Array.from({length:9},(_,i)=>"runtime"+String(i).padStart(3,"0")),"guards","aggregate"],
 DATA=["source.json","index.json","policies.jsonl","source.txt"],
 RESULTS=["native.json",...Array.from({length:5},(_,i)=>"certificates"+String(i).padStart(3,"0")+".json"),...Array.from({length:9},(_,i)=>"runtime"+String(i).padStart(3,"0")+".json"),"guards.json"];
eq(e.phase_names,PHASES,"Exact18 phase plan");eq(a.phase_names,PHASES,"Authority18 phase plan");ok(a.public_batches===5&&a.runtime_batches===9&&a.complete_export_files===46,"Authority batch/export counts");
const completeNames=[...DATA,...RESULTS,...PHASES.map(n=>n+".log"),"selection.json","assembly.json","verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json","@complete.json"].sort();
eq(e.output_names,completeNames,"Independently declared46 output names");ok(completeNames.length===46&&new Set(completeNames).size===46,"Unique46 outputs");
const names=completeNames.map(n=>n==="@complete.json"?P+"/complete.json":OUT+"/"+n).sort();
eq(Object.keys(t.filePins).sort(),names,"All46 exact original files");eq(Object.keys(t.captured).sort(),names,"All46 exact UTF8 captures");eq(t.binaryBase64,{},"No binary originals");eq(t.binarySummaries,{},"No binary summaries");
for(const n of names){ok(typeof t.captured[n]==="string","Exact original text");eq(pin(t.captured[n]),t.filePins[n],"Every complete original file hash");}
ok(t.manifest.value.complete_source===true&&t.manifest.value.complete_local_H6_controller===true&&t.manifest.value.validation_error===null,"Complete joint manifest");eq(t.manifest.value.authority,A,"Manifest authority");eq(t.manifest.value.scope,scope,"Manifest scope");
const read=n=>parse(t.captured[n==="complete.json"?P+"/complete.json":OUT+"/"+n]);
const dataPins=Object.fromEntries(DATA.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]]));
for(const n of DATA)eq(t.filePins[OUT+"/"+n],part(e.data[n]),"Independent prepared data "+n);
const prepared=merge(initial,dataPins);ok(Object.keys(prepared).length===37,"37 prepared inputs");
const selection={format:"EARLY104-SHARED9-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope,initial_inputs:initial,raw_candidate_rows:540,locally_checked_rows:540,native_selection:e.native_select,saved_candidate_selector_used:false,candidate_validity_inherited:false};
eq(read("selection.json"),selection,"Exact candidate-selection report");
eq(read("assembly.json"),{...selection,data:dataPins,retained_supports:540,selected_bindings:2862,all_selected_leaves_have_candidates:true},"Exact fresh assembly report");
eq(read("native.json"),{format:"EARLY104-SHARED9-NATIVE-RECEIPT-V1",scope,native:e.native_check,independent_Python:e.census,proof_inputs:prepared},"Exact fresh native and Python geometry receipt");
const CACHE="authenticated_cache_inside_bounded_phases",publicSummaries=[],seenPublicTokens=[],seenPublicBindings=[];
for(let j=0;j<5;j++){
 const cc=read("certificates"+String(j).padStart(3,"0")+".json"),ec=e.public_batches[j];
 ok(ec.batch_id===j&&ec.batch_count===5,"Expected ordered public batch");
 eq(cc,{format:"EARLY104-SHARED9-CERTIFICATES-BATCH-V1",scope,...ec,mirrored_certificates_fresh:true,candidate_validity_inherited:false,saved_candidate_selector_used:false,virtual_policies_stop_at_O_wins:false,runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,proof_inputs:prepared},"Exact fresh public batch "+j);
 seenPublicTokens.push(...cc.tokens);seenPublicBindings.push(...cc.binding_records.map(v=>[v[0],v[1]]));
 publicSummaries.push(Object.fromEntries(["batch_id","fresh_rows","selected_bindings","row_witness_sha256","binding_sha256","mirrored_row_witness_sha256","mirrored_binding_sha256"].map(k=>[k,cc[k]])));
}
eq(seenPublicTokens,Array.from({length:540},(_,i)=>i+1),"Exactly once540 public witnesses");
ok(seenPublicBindings.length===2862&&new Set(seenPublicBindings.map(v=>v.join(","))).size===2862,"Exactly once2862 public board bindings");
const lines=[],lineKeys=new Set();
for(const dx of [-1,0,1])for(const dy of [-1,0,1])for(const dz of [-1,0,1]){
 const delta=[dx,dy,dz];if(delta.find(x=>x!==0)!==1)continue;
 for(let p=0;p<125;p++){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5];if(xyz.some((v,j)=>v+4*delta[j]<0||v+4*delta[j]>=5))continue;
 const edge=Array.from({length:5},(_,k)=>25*(xyz[0]+k*dx)+5*(xyz[1]+k*dy)+xyz[2]+k*dz),key=edge.slice().sort((a,b)=>a-b).join(",");
 if(!lineKeys.has(key)){lineKeys.add(key);lines.push(edge);}}}
ok(lines.length===109,"Independent ordinary terminal geometry");
function cells(x,label){ok(Array.isArray(x)&&x.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&same(x,[...new Set(x)].sort((a,b)=>a-b)),label);return new Set(x);}
const won=x=>lines.some(line=>line.every(p=>x.has(p))),xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5,sorted=a=>a.slice().sort((a,b)=>a-b);
ok(Array.from({length:125},(_,i)=>i).every(p=>xy(xy(p))===p),"XY board involution");
eq(lines.map(v=>sorted(v.map(xy)).join(",")).sort(),lines.map(v=>sorted(v).join(",")).sort(),"Independent XY line automorphism");
const familySummaries=[],runtimeSummaries=[],allPure=[],allOrdinary=[],allKinds=new Set(),pureCounts={},ordinaryCounts={},runtimeSummary=[];
const transcriptKeys=["initial_H7_sha256","initial_counter_sha256","safeNext_sha256","pending_callbacks_sha256","pure_fixture_sha256","ordinary_fixture_sha256"];
let totalVirtualSteps=0,totalAfterTerminal=0,totalOrdinarySteps=0,maxEqual=0,totalAdoptions=0;
for(let j=0;j<9;j++){
 const rr=read("runtime"+String(j).padStart(3,"0")+".json"),r=e.runtime_batches[j],value=VALUES[j];
 ok(r.batch_id===j&&r.batch_count===9&&r.family.family_value===value,"Expected ordered family batch");eq(r.family,scope.families[j],"Literal family descriptor");
 const fields={format:"EARLY104-SHARED9-RUNTIME-BATCH-V1",scope,statistics:stats,batch_id:j,batch_count:9,family:r.family,runtime_H6_starts:2,runtime_H7_interfaces:226,runtime_initial_counter_interfaces:222,canonical_H6_starts:1,canonical_H7_interfaces:113,canonical_initial_counter_interfaces:111,mirrored:rr.mirrored,initial_counter_case_scope:"one_canonical_family",
 initial_counter_cases:r.initial_counter_cases,initial_unequal_safeNext_checks:r.initial_unequal_safeNext_checks,pending_counter_callbacks:r.pending_counter_callbacks,pending_actual_OWIN:r.pending_actual_OWIN,pending_pure_handoffs:r.pending_pure_handoffs,initial_opaque_adoptions:r.initial_opaque_adoptions,
 initial_H7_records:r.initial_H7_records,initial_counter_records:r.initial_counter_records,initial_H7_sha256:r.initial_H7_sha256,initial_counter_sha256:r.initial_counter_sha256,safeNext_sha256:r.safeNext_sha256,pending_callbacks_sha256:r.pending_callbacks_sha256,
 pure_full_board_fixtures:rr.pure_full_board_fixtures,pure_fixture_steps:r.pure_fixture_steps,pure_fixture_sha256:rr.pure_fixture_sha256,ordinary_counter_fixtures:rr.ordinary_counter_fixtures,ordinary_fixture_sha256:rr.ordinary_fixture_sha256,ordinary_terminal_kinds:rr.ordinary_terminal_kinds,
 actual_free_cell_rank_checked:true,max_start_remaining:113,rank_semantics:"actual_free_cells",virtual_O_wins_do_not_stop:true,all_initial_interfaces_replayed:true,XY_projection_checked:true,mirrored_initial_interfaces_replayed:true,mirrored_ordinary_fullplays_checked:true,opaque_descendant_identity_preserved:true,family_identity_checked:true,runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,loaded_repository_python:rr.loaded_repository_python,proof_inputs:prepared};
 eq(rr,fields,"Exact runtime family fields and initial transcripts "+value);
 sha(rr.pure_fixture_sha256,"Producer pure fullplay transcript");sha(rr.ordinary_fixture_sha256,"Producer ordinary fullplay transcript");
 const pure=rr.pure_full_board_fixtures,ordinary=rr.ordinary_counter_fixtures,terminalKinds=new Set();
 ok(Array.isArray(pure)&&pure.length===r.pure_fixture_domains.length&&Array.isArray(ordinary)&&ordinary.length===111,"Exact family fixture rosters");
 let virtualSteps=0,afterTerminal=0,ordinarySteps=0,familyMaxEqual=0,adoptions=0;
 for(let i=0;i<pure.length;i++){
  const v=pure[i],f=r.pure_fixture_domains[i];keys(v,["token","frame","index","cells","family_value","virtual_steps","virtual_result","ordinary_result","ordinary_steps","virtual_steps_after_actual_terminal"],"Exact pure fixture fields");
  for(const[k,n]of Object.entries(f))eq(v[k],n,"Exact row fixture domain "+k);
  ok(v.family_value===value&&v.virtual_result==="DRAW","Pure family identity and full-board sentinel");integer(v.ordinary_steps,1,f.virtual_steps,"Pure-fixture ordinary steps");integer(v.virtual_steps_after_actual_terminal,0,f.virtual_steps-1,"Virtual continuation steps");
  ok(v.ordinary_steps+v.virtual_steps_after_actual_terminal===f.virtual_steps,"Pure virtual fullplay accounting");
  if(v.ordinary_result==="DRAW")ok(v.ordinary_steps===f.virtual_steps&&v.virtual_steps_after_actual_terminal===0,"Actual full-board DRAW timing");
  else ok(v.ordinary_result==="OWIN"&&v.ordinary_steps<f.virtual_steps&&v.virtual_steps_after_actual_terminal>0,"Actual OWIN then virtual continuation");
  virtualSteps+=v.virtual_steps;afterTerminal+=v.virtual_steps_after_actual_terminal;terminalKinds.add(v.ordinary_result);pureCounts[v.ordinary_result]=(pureCounts[v.ordinary_result]||0)+1;
 }
 eq(virtualSteps,r.pure_fixture_steps,"Family virtual fullplay length");allPure.push(...pure);totalVirtualSteps+=virtualSteps;totalAfterTerminal+=afterTerminal;
 const baseX=sorted([...r.family.x6,90]),baseO=[4,30,31,33,62,91,104];
 for(let i=0;i<ordinary.length;i++){
  const v=ordinary[i],first=r.ordinary_fixture_starts[i];keys(v,["initial_X8","ordinary_steps","result","max_consecutive_equal_previews","finite_book_adoptions","final_x","final_o"],"Exact ordinary fixture fields");
  eq(v.initial_X8,first.initial_X8,"Every exact family counter move");integer(v.ordinary_steps,1,56,"Actual111-free-cell fixture bound");
  integer(v.max_consecutive_equal_previews,0,v.ordinary_steps,"Repeated common-reply count");integer(v.finite_book_adoptions,0,2,"Book adoption count");
  if(first.counter_case==="endpoint")ok(v.finite_book_adoptions>=1,"Endpoint actually adopts a finite book");
  if(first.counter_case==="equal")ok(v.max_consecutive_equal_previews>=1,"Common reply actually exercised");else eq(v.max_consecutive_equal_previews,0,"Endpoint/unequal branch leaves repeated counter");
  const x=cells(v.final_x,"Sorted unique final X"),o=cells(v.final_o,"Sorted unique final O");
  ok([...x].every(p=>!o.has(p))&&baseX.every(p=>x.has(p))&&baseO.every(p=>o.has(p))&&x.has(first.initial_X8)&&o.has(first.first_reply)&&!won(x),"Actual final board extends this family's first history");
  ok(x.size===7+v.ordinary_steps,"One actual X mark per ordinary step");
  if(v.result==="DRAW")ok(v.ordinary_steps===56&&x.size===63&&o.size===62&&x.size+o.size===125&&!won(o),"Full ordinary DRAW geometry");
  else ok(v.result==="OWIN"&&v.ordinary_steps<=55&&o.size===7+v.ordinary_steps&&won(o),"Actual ordinary OWIN geometry");
  ordinarySteps+=v.ordinary_steps;familyMaxEqual=Math.max(familyMaxEqual,v.max_consecutive_equal_previews);adoptions+=v.finite_book_adoptions;terminalKinds.add(v.result);ordinaryCounts[v.result]=(ordinaryCounts[v.result]||0)+1;
 }
 ok(adoptions>=2&&familyMaxEqual>=1,"Family endpoint adoptions and repeated-common fixtures");eq(rr.ordinary_terminal_kinds,[...terminalKinds].sort(),"Exact family observed terminal kinds");
 const mr=rr.mirrored,expectedMirrored={runtime_H6_starts:1,runtime_H7_interfaces:113,runtime_initial_counter_interfaces:111,pending_callbacks:r.pending_counter_callbacks,safeNext_checks:r.initial_unequal_safeNext_checks,ordinary_counter_fixtures:mr.ordinary_counter_fixtures,...r.mirrored,ordinary_fixture_sha256:mr.ordinary_fixture_sha256,exact_XY_state_projection_checked:true,all_mirrored_actual_X_before_O_checked:true,actual_free_cell_rank_checked:true};
 eq(mr,expectedMirrored,"Exact mirrored family fields and initial transcripts");sha(mr.ordinary_fixture_sha256,"Producer mirrored fullplay transcript");
 const mappedPlays=ordinary.map(v=>({...v,initial_X8:xy(v.initial_X8),final_x:sorted(v.final_x.map(xy)),final_o:sorted(v.final_o.map(xy))}));
 eq(mr.ordinary_counter_fixtures,mappedPlays,"Every family mirrored ordinary fixture is the exact canonical projection");
 const mirrorBaseX=baseX.map(xy),mirrorBaseO=baseO.map(xy);
 for(let i=0;i<111;i++){
  const v=mr.ordinary_counter_fixtures[i],x=cells(v.final_x,"Mirrored final X"),o=cells(v.final_o,"Mirrored final O");
  ok([...x].every(p=>!o.has(p))&&mirrorBaseX.every(p=>x.has(p))&&mirrorBaseO.every(p=>o.has(p))&&x.has(xy(r.ordinary_fixture_starts[i].initial_X8))&&o.has(xy(r.ordinary_fixture_starts[i].first_reply))&&!won(x),"Actual mirrored terminal extends this family history");
  if(v.result==="DRAW")ok(x.size===63&&o.size===62&&x.size+o.size===125&&!won(o),"Actual mirrored DRAW geometry");else ok(v.result==="OWIN"&&won(o)&&x.size===o.size,"Actual mirrored OWIN geometry");
 }
 const loaded=rr.loaded_repository_python;ok(Array.isArray(loaded)&&loaded.length>0&&loaded.every(n=>typeof n==="string"&&n.endsWith(".py")&&Object.hasOwn(prepared,n)),"All loaded repository modules pinned");eq(loaded,[...new Set(loaded)].sort(),"Unique loaded repository modules");
 for(const n of ["verify.py","source.py","common.py","policy.py","domains.py","assemble.py"])ok(loaded.includes(P+"/"+n),"Actual own runtime module loaded");
 for(const n of ["exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof/source.py","ordinary-5x5x5/last4_early104_guards/runtime.py","ordinary-5x5x5/three_round/verify.py","ordinary-5x5x5/delayed_counter/response.py"])ok(loaded.includes(n),"Actual public primitive module loaded");
 familySummaries.push({family_value:value,counter_cases:r.initial_counter_cases,pure_fixtures:pure.length,pure_steps:rr.pure_fixture_steps,ordinary_fixtures:111,mirrored_ordinary_fixtures:111});
 runtimeSummaries.push({batch_id:j,family_value:value,...Object.fromEntries(transcriptKeys.map(k=>[k,rr[k]])),mirrored:Object.fromEntries(["initial_H7_sha256","initial_counter_sha256","safeNext_sha256","pending_callbacks_sha256","ordinary_fixture_sha256"].map(k=>[k,mr[k]]))});
 runtimeSummary.push({family_value:value,canonical_root:r.family.H6_index,mirrored_root:r.family.XY_companion.H6_index,ordinary_steps:ordinarySteps,pure_fixtures:pure.length,virtual_steps_after_actual_terminal:afterTerminal});
 totalOrdinarySteps+=ordinarySteps;maxEqual=Math.max(maxEqual,familyMaxEqual);totalAdoptions+=adoptions;
 for(const k of terminalKinds)allKinds.add(k);allOrdinary.push(...ordinary.map(v=>({family_value:value,...v})));
}
eq(allPure.map(v=>v.token).sort((a,b)=>a-b),Array.from({length:540},(_,i)=>i+1),"Exactly once540 runtime row witnesses");ok(totalVirtualSteps===29536&&totalAfterTerminal>0&&allOrdinary.length===999,"Whole fixed fixture scope and virtual continuation");
const gg=read("guards.json");
eq(gg,{format:"EARLY104-SHARED9-GUARDS-COMPLETE-V1",scope,checks:e.guard_names,checks_count:33,mutations_rejected_before_public_access:15,synthetic_transition_guards_are_not_certificate_premises:true,synthetic_full_pass_rank:[3,1,0],runtime_restored_after_nested_exception:true,issued_state_mutations_rejected:true,family_identity_checked:true,opaque_descendant_identity_preserved:true,full_virtual_pass_guard_checked:true,ordinary_X_before_O_checked:true,mirrored_issued_state_guards_checked:true,mirrored_full_pass_rank:[3,1,0],ordinary_terminal_stops:true,proof_inputs:prepared},"Exact33 family/terminal/cache guards");
const driver=read("driver_report.json");
keys(driver,["format","scope","complete_source","complete_local_H6_controller","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","phases","phase_count","public_batches","runtime_batches","artifact_downloads","candidate_validity_inherited","failed","seconds","all_managed_children_stopped_before_export","unreaped_children"],"Exact successful driver fields");
ok(driver.format==="EARLY104-SHARED9-DRIVER-V1"&&driver.failed===false&&driver.complete_source===true&&driver.complete_local_H6_controller===true,"Successful original driver");
eq(driver.scope,scope,"Driver root/books scope");ok(driver.artifact_downloads===0&&driver.candidate_validity_inherited===false,"No candidate validity inheritance");
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(driver[k]===false,"Driver local scope");
ok(driver.all_managed_children_stopped_before_export===true,"All managed children stopped");eq(driver.unreaped_children,[],"All managed children reaped");
eq(driver.phases.map(p=>p.name),PHASES,"All18 isolated phases");ok(driver.phase_count===18&&driver.public_batches===5&&driver.runtime_batches===9,"Driver batch and phase counts");finite(driver.seconds,0,5500,"Original driver elapsed bound");
let cwd=null,python=null,phaseSeconds=0;
for(const p of driver.phases){
keys(p,["name","argv","limit_seconds","returncode","seconds","log"],"Exact normal process record");
ok(p.returncode===0,"Original phase succeeded");const cap=p.name.startsWith("runtime")?1830:630;
finite(p.limit_seconds,Number.MIN_VALUE,cap,"Exact process budget");finite(p.seconds,0,cap+30,"Process elapsed bound");phaseSeconds+=p.seconds;
eq(p.log,t.filePins[OUT+"/"+p.name+".log"],"Exact original phase log");
ok(Array.isArray(p.argv)&&p.argv.every(x=>typeof x==="string"),"Recorded process argv");
const module=p.name==="assemble"?"assemble.py":"verify.py";ok(p.argv.length===(p.name==="assemble"?8:10)&&p.argv[1]==="-B"&&p.argv[2]==="-u"&&p.argv[3].endsWith("/"+P+"/"+module),"Exact isolated source executable");
const here=p.argv[3].slice(0,-(P+"/"+module).length);ok(here.startsWith("/")&&here.endsWith("/")&&p.argv[0].startsWith("/"),"Absolute isolated interpreter/checkout");
if(cwd===null){cwd=here;python=p.argv[0];}eq(here,cwd,"One source checkout");eq(p.argv[0],python,"One private interpreter");
eq(p.argv.slice(4),["--authority-sha256",A.sha256,"--output",cwd+OUT,...(p.name==="assemble"?[]:["--phase",p.name])],"Exact phase authority/output");
}
ok(phaseSeconds<=driver.seconds+0.5,"Managed phase times fit driver interval");
eq(read("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real-signal process preflight");
const receiptInputs=merge(prepared,Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])));ok(Object.keys(receiptInputs).length===53,"53 complete receipt inputs");
const expectedFlags=["all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh","ordinary_X_before_O_checked","virtual_O_wins_do_not_stop","equal_preview_invariant_checked","unequal_preview_safeNext_checked","full_virtual_pass_guard_checked","all_initial_interfaces_replayed","actual_free_cell_rank_checked","opaque_descendant_identity_preserved","issued_state_mutations_rejected","runtime_restored_after_nested_exception","ordinary_terminal_stops","XY_projection_checked","mirrored_native_matchings_fresh","mirrored_certificates_fresh","mirrored_initial_interfaces_replayed","mirrored_ordinary_fullplays_checked","mirrored_issued_state_guards_checked","family_identity_checked"];eq(e.complete_flags,expectedFlags,"Exact complete semantic flag roster");
const verified={format:"EARLY104-SHARED9-COMPLETE-V1",complete_source:true,complete_local_H6_controller:true,scope,statistics:stats,
 runtime_H6_starts:18,runtime_H7_interfaces:2034,runtime_initial_counter_interfaces:1998,canonical_H6_starts:9,canonical_H7_interfaces:1017,canonical_initial_counter_interfaces:999,initial_counter_case_scope:"all_nine_canonical_roots",
 initial_counter_cases:{endpoint:18,equal:558,unequal:423,full_pass:0},initial_unequal_safeNext_checks:46530,pending_counter_callbacks:46107,pending_actual_OWIN:45684,pending_pure_handoffs:423,initial_opaque_adoptions:441,
 pure_bindings:2862,family_pure_bindings:2970,selected_supports:540,used_supports:540,planar_local_games:2700,mirrored_pure_bindings:2862,mirrored_actual_certificate_checks:3402,mirrored_planar_local_games:2700,
 mirrored:{runtime_H6_starts:9,runtime_H7_interfaces:1017,runtime_initial_counter_interfaces:999,pending_callbacks:46107,safeNext_checks:46530,ordinary_counter_fixture_count:999,actual_free_cell_rank_checked:true,all_mirrored_actual_X_before_O_checked:true,exact_XY_state_projection_checked:true},
 pure_full_board_fixture_count:540,ordinary_counter_fixture_count:999,pure_fixture_steps:29536,ordinary_terminal_kinds:[...allKinds].sort(),public_batches:5,runtime_batches:9,
 family_runtime_summaries:familySummaries,public_batch_records:publicSummaries,runtime_batch_records:runtimeSummaries,
 binding_sha256:e.binding_sha256,row_witness_sha256:e.row_witness_sha256,mirrored_binding_sha256:e.mirrored_binding_sha256,mirrored_row_witness_sha256:e.mirrored_row_witness_sha256,
 rank_semantics:"actual_free_cells",max_start_remaining:113,...Object.fromEntries(expectedFlags.map(k=>[k,true])),
 runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,candidate_validity_inherited:false,saved_candidate_selector_used:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 theorem_semantics:"FiveCube.CounterDefense.two_endpoint_nonloss_of_books",concrete_Lean_LocalBooks_generated_by_this_gate:false,proof_inputs:receiptInputs};
eq(read("verified.json"),verified,"Exact nine-family ordinary general-counter completion receipt");
const verifiedPin=t.filePins[OUT+"/verified.json"],explicit=merge(receiptInputs,{[OUT+"/verified.json"]:verifiedPin});ok(Object.keys(explicit).length===54,"54 explicit constructor inputs");
eq(read("complete.json"),{format:"EARLY104-SHARED9-DEFAULT-V1",root:OUT,authority:A,verified:verifiedPin},"Original no-argument default descriptor");
const defaults=merge(explicit,{[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===55,"55 default constructor inputs");
eq(read("default_contract.json"),{format:"EARLY104-SHARED9-DEFAULT-CONTRACT-V1",scope,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,rank_semantics:"actual_free_cells",max_start_remaining:113,counter_and_direct_branches_checked:true,mirrored_counter_and_direct_branches_checked:true,XY_projection_checked:true,family_identity_checked:true,supported_H6_roots:18,sequential_closed_family_disposal_checked:true,proof_inputs:defaults},"Actual explicit/default family/rank/disposal contract");
const perf=read("performance.json");keys(perf,["seconds","rss_kib","fresh_no_argument_default_passed","fresh_explicit_constructor_passed","sequential_closed_family_disposal_checked","proof_inputs","default_proof_inputs"],"Exact performance fields");
finite(perf.seconds,0,660,"Aggregate phase elapsed");integer(perf.rss_kib,1,245760,"Resident-memory cap");
ok(perf.fresh_no_argument_default_passed===true&&perf.fresh_explicit_constructor_passed===true&&perf.sequential_closed_family_disposal_checked===true&&perf.proof_inputs===53&&perf.default_proof_inputs===55,"Fresh actual default boundaries");
const s=t.objectSummary;integer(s.unique_objects,1,64,"Exact object count cap");integer(s.unique_gzip_bytes,1,4*M,"Exact compressed cap");
eq(s.raw_objects_checked,s.unique_objects,"Every original gzip object checked");eq(s.verified_raw_file_bytes,names.reduce((v,n)=>v+t.filePins[n].bytes,0),"Every original raw byte checked");
ok(s.verified_raw_file_bytes<=16*M,"Raw output cap");eq(s.captured_metadata_bytes,s.verified_raw_file_bytes,"Every text byte retained");eq(s.captured_binary_bytes,0,"No binary bytes");
eq(s.unique_objects,t.manifest.value.objects,"Exact manifest object count");eq(t.manifest.value.raw_file_count,46,"Exact manifest file count");
return{...baseline,status:"ACCEPT_COMPLETE_PRODUCER_SHARED9_CONTROLLER",sourceCompletionAccepted:true,complete_source:true,complete_local_H6_controller:true,
 family_values:VALUES,H6_roots:18,canonical_H6_roots:9,mirrored_H6_roots:9,root_reply_policy:"canonical104_XY24",fixed_O6_30_family_expansion:false,
 H7_interfaces:2034,canonical_H7_interfaces:1017,mirrored_H7_interfaces:1017,pure_bindings:2862,family_pure_bindings:2970,mirrored_pure_bindings:2862,support_rows:540,used_supports:540,planar_local_game_checks:2700,mirrored_planar_local_game_checks:2700,public_certificate_checks_per_orientation:3402,
 initial_counter_interfaces:1998,canonical_initial_counter_interfaces:999,mirrored_initial_counter_interfaces:999,initial_counter_case_scope:"all_nine_canonical_roots",initial_counter_cases:{endpoint:18,equal:558,unequal:423,full_pass:0},
 canonical_initial_unequal_safeNext_checks:46530,canonical_pending_callbacks:46107,canonical_pending_actual_OWIN:45684,canonical_pending_pure_handoffs:423,mirrored_initial_unequal_safeNext_checks:46530,mirrored_pending_callbacks:46107,mirrored_pending_actual_OWIN:45684,mirrored_pending_pure_handoffs:423,
 rank_semantics:"actual_free_cells",max_start_remaining:113,rank_not_a_uniform_handoff_round_bound:true,pure_full_board_fixtures:540,pure_fixture_steps:29536,virtual_steps_after_actual_terminal:totalAfterTerminal,pure_fixture_ordinary_results:pureCounts,
 ordinary_counter_fixtures:999,mirrored_ordinary_counter_fixtures:999,ordinary_counter_steps:totalOrdinarySteps,mirrored_ordinary_counter_steps:totalOrdinarySteps,ordinary_fixture_results:ordinaryCounts,mirrored_fixture_results:ordinaryCounts,maximum_observed_equal_preview_run:maxEqual,finite_book_adoptions:totalAdoptions,
 ordinary_terminal_kinds:[...allKinds].sort(),family_runtime_summary:runtimeSummary,exact_XY_projection_checked:true,family_identity_checked:true,mutation_rejections:15,guard_checks:33,synthetic_transition_guards_are_not_certificate_premises:true,
 runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,sequential_closed_family_disposal_checked:true,initial_transcripts_independently_derived:true,fullplay_transcripts:"producer_checked_and_cross_receipt_bound",
 public_batch_records:publicSummaries,runtime_batch_records:runtimeSummaries,static_input_count:32,initial_input_count:33,prepared_input_count:37,receipt_input_count:53,explicit_input_count:54,default_input_count:55,default_inputs:defaults,
 original_files:46,original_raw_bytes:s.verified_raw_file_bytes,original_gzip_objects:s.unique_objects,original_gzip_bytes:s.unique_gzip_bytes,restoration_manifest:part(t.manifest.pin),
 managed_phases:18,public_batches:5,runtime_batches:9,all_managed_children_stopped:true,seconds:driver.seconds,rss_kib:perf.rss_kib,Lean_generic_constant:"FiveCube.CounterDefense.two_endpoint_nonloss_of_books",concrete_Lean_LocalBooks_generated_by_this_gate:false};
}