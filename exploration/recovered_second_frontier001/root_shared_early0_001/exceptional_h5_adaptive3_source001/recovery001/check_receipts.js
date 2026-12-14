function checkExceptional3Recovery(t,u,refs,observed){
"use strict";
const M=1048576,P="exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive3_source001";
const A={bytes:22041,sha256:"c2a7c5841d0d7e6081f47ffaa7cd459c90a779abea68fa2ce49fc91cd6293731"},
 C={bytes:35361,sha256:"9fdc258457e5bbcbb02ca5e8d7b62b983e549bf74a1c091322c3fbe46b9319f1"},
 E={bytes:13391,sha256:"182c3d33487df04844c48d14c9a9637a01823323c02568ca8e34b7fd8e3ea7f7"};
const {ok,same,parse,bytes,rawMeta,encoded}=u,eq=(a,b,m)=>ok(same(a,b),m),pin=raw=>rawMeta(bytes(raw)),part=p=>({bytes:p.bytes,sha256:p.sha256});
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m);
const integer=(n,a,b,m)=>ok(Number.isSafeInteger(n)&&n>=a&&n<=b,m),finite=(n,a,b,m)=>ok(typeof n==="number"&&Number.isFinite(n)&&n>=a&&n<=b,m);
const sha=(s,m)=>ok(typeof s==="string"&&/^[0-9a-f]{64}$/.test(s),m),digest=rows=>u.sha(bytes(rows.map(encoded).join("")));
function map(m){ok(u.object(m),"Input map");const r={};for(const[n,p]of Object.entries(m)){ok(n&&!n.startsWith("/")&&!n.includes("\\")&&!n.split("/").some(v=>!v||v==="."||v===".."),"Safe input path");u.pinShape(p,16*M);r[n]=part(p);}return r;}
function merge(...maps){const r={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(Object.hasOwn(r,n))eq(r[n],part(p),"Conflicting input pin");r[n]=part(p);}return r;}
keys(refs,["authority","candidates","expected_data","source_binding"],"Exact raw reference set");
eq(pin(refs.authority),A,"Frozen authority");eq(pin(refs.candidates),C,"Frozen112-row candidates");eq(pin(refs.expected_data),E,"Frozen independently derived data");
const a=parse(refs.authority),e=parse(refs.expected_data),candidate=parse(refs.candidates);
ok(a.format==="EXCEPTIONAL-H5-ADAPTIVE3-AUTHORITY-V1"&&a.prefix===P&&a.basis==="64945dcfeb2047050fd0f74fcb1367d5766d9b1c","Exact authority namespace/basis");
ok(a.candidate_inputs_supply_no_validity===true&&a.generic_theorem_is_not_a_concrete_LocalBook_instance===true,"Candidate/theorem honesty");
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[k]===false,"Authority local scope");
eq(part(a.candidate_input),C,"Authority candidate pin");ok(a.candidate_input.path===P+"/seeds/candidates.json","Candidate exact path");
eq(a.expected_closures,{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43},"Authority exact closures");
const staticInputs=map(a.files);ok(Object.keys(staticInputs).length===32,"32 static inputs");
for(const group of ["code","runtime_inputs","native_inputs"])for(const[n,p]of Object.entries(a[group]))eq(staticInputs[n],part(p),"Exact code/runtime/native premise");
eq([Object.keys(a.code).length,Object.keys(a.runtime_inputs).length,Object.keys(a.native_inputs).length],[10,18,2],"Initial premise groups");
eq(staticInputs[a.candidate_input.path],C,"Candidate initial premise");eq(staticInputs[a.theorem_input.path],part(a.theorem_input),"Generic theorem initial premise");
ok(a.theorem_input.path==="ordinary-5x5x5/FiveCube/CounterDefenseGeneral.lean","Exact generic theorem");
const initial=merge(staticInputs,{[P+"/authority.json"]:A});ok(Object.keys(initial).length===33,"33 initial inputs");
ok(e.format==="EXCEPTIONAL3-PREOUTPUT-EXPECTED-DATA-V1"&&e.source_execution_claimed===false&&e.source_validity_claimed===false,"Pre-output expected scope");
eq(part(e.authority),A,"Expected authority");eq(e.scope,a.scope,"Exact three-book scope");eq(e.statistics,a.statistics,"Exact three-book statistics");eq(e.initial_inputs,initial,"Expected input identity");
eq(e.closures,a.expected_closures,"Expected closures");
const scope=a.scope,stats=a.statistics,BOOKS=["H5_30_X6_91","H5_91_X6_32","H5_91_X6_34"],BASES=[[0,1,30,60,91,120],[0,1,32,60,91,120],[0,1,34,60,91,120]],O5=[[4,31,33,62,90],[4,30,31,33,62],[4,30,31,33,62]],MOVES=[[30,90,91],[91,30,32],[91,30,34]],NAMES=["h5_30_x6_91","h5_91_x6_32","h5_91_x6_34"],BOARD=Array.from({length:125},(_,i)=>i),sort=x=>x.slice().sort((a,b)=>a-b),BEFORES=O5.map(x=>sort([...x,20])),VARIABLES=BASES.map((x,f)=>BOARD.filter(p=>!x.includes(p)&&!BEFORES[f].includes(p)));
const frames=BASES.map((x,f)=>({name:"exceptional_adaptive3_"+NAMES[f]+"_h7",base_x:x,before_o:BEFORES[f],degree:1,variables:VARIABLES[f],raw:113}));
eq(scope,{book_ids:BOOKS,roots:BOOKS.map((id,f)=>({id,H5:MOVES[f][0],O5:MOVES[f][1],X6:MOVES[f][2],x6:BASES[f],before_o5:O5[f],reply_O6:20,after_o6:BEFORES[f]})),frames,selected_indices:frames.map(f=>f.variables.map((_,i)=>i)),rank_semantics:"actual_free_cells",max_start_remaining:113,pure_children_only:true},"Exactly three literal direct H6 books");
eq(stats,{H6_roots:3,H7_interfaces:339,pure_bindings:339,candidate_rows:112,frame_rows:[35,37,40],row_fixtures:112,pure_fixture_steps:6272,max_start_remaining:113,rank_semantics:"actual_free_cells"},"Exact direct-book statistics");
ok(a.expected_candidate_rows===112&&a.complete_export_files===22&&e.complete_exports===22,"Exact support and export counts");
ok(candidate.format==="EXCEPTIONAL-H5-ADAPTIVE3-CONTINUATION-SEEDS-V1"&&candidate.candidate_only===true&&candidate.complete_source===false&&candidate.all_old_rows_are_proposals_only===true&&candidate.no_original_validity_inherited===true&&candidate.ordinary_opening_complete===false&&candidate.concrete_Lean_instance===false,"Proposals remain unadopted");
eq(candidate.frames.map(f=>f.supports.length),[35,37,40],"Exact per-book support domains");
for(let f=0;f<3;f++){const c=candidate.frames[f];eq(c.frame,frames[f],"Literal candidate frame");eq(c.selected_indices,scope.selected_indices[f],"Every X7 selected");eq([c.book_id,c.name,c.H5,c.O5,c.X6,c.O6,c.before_O6],[BOOKS[f],NAMES[f],...MOVES[f],20,O5[f]],"Literal candidate prefix");}
const rows=candidate.frames.flatMap((f,n)=>f.supports.map(row=>[n,row]));ok(rows.length===112,"Exact112 input row ordering");
eq(e.runtime,{runtime_H6_starts:3,runtime_H7_interfaces:339,pure_full_board_fixtures:112,pure_fixture_steps:6272,ordinary_root_fixtures:339,required_virtual_steps_per_row:56,initial_free_cells:113,after_O7_free_cells:111,max_ordinary_fixture_steps:57,all_first_choices_enter_pure:true},"Direct-book runtime domain");
ok(typeof refs.source_binding==="string"&&bytes(refs.source_binding).length<=4096,"Bounded pre-output source binding");
const b=parse(refs.source_binding);keys(b,["format","source","authority","output","source_outputs_read"],"Exact binding fields");
ok(b.format==="EXCEPTIONAL-H5-ADAPTIVE3-SOURCE-BINDING-V1"&&b.source_outputs_read===false,"External pre-output metadata binding");eq(b.authority,A,"Binding authority");
const S=b.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Exact source fields");for(const k of ["run_id","job_id","run_attempt"])integer(S[k],1,Number.MAX_SAFE_INTEGER,"Numeric source ID");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===".github/workflows/exceptional_h5_adaptive3_source001.yml","Workflow/head binding");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(b.output,OUT,"Original output directory");for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed original "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="EXCEPTIONAL-H5-ADAPTIVE3-STREAMED-FILES-V1"&&t.sourceCompletionAccepted===false,"Frozen transport handoff");eq(t.source,S,"Transport source");eq(t.sourceBinding,pin(refs.source_binding),"Transport source-binding identity");eq(t.sourceJobSuccess,success,"Observed successful original");
u.pinShape(t.original_log,16*M);integer(t.original_log.bytes,0,16*M,"Original log bound");
const baseline={format:"EXCEPTIONAL-H5-ADAPTIVE3-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),authority:A,source_job_success:success,sourceCompletionAccepted:false,complete_source:false,complete_local_H6_controller:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,concrete_Lean_LocalBooks_generated_by_this_gate:false,python_or_native_execution:false,public_certificate_replay:false,original_log:part(t.original_log)};
const diagnostics=[];if(!success)diagnostics.push("original_job_not_success");if(!t.hasManifest)diagnostics.push("no_manifest");if(!t.manifestClaimsComplete)diagnostics.push("manifest_not_complete");if(!t.allFilesHashChecked)diagnostics.push("original_files_incomplete");if(t.missingFiles.length)diagnostics.push("missing_original_files");if(t.unreferencedObjects.length)diagnostics.push("unreferenced_original_objects");
if(diagnostics.length)return{...baseline,status:"RECOVERED_DIAGNOSTICS_ONLY",diagnostics,verified_files:Object.keys(t.filePins).length};
const PHASES=["assemble","native","public","runtime","guards","aggregate"],DATA=["source.json","index.json","policies.jsonl","source.txt"],RESULTS=["native.json","certificates.json","runtime.json","guards.json"];
eq(e.phases,PHASES,"Exact six phase plan");
const completeNames=[...DATA,...RESULTS,...PHASES.map(n=>n+".log"),"selection.json","assembly.json","verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json","@complete.json"];
ok(completeNames.length===22&&new Set(completeNames).size===22,"Unique22 complete outputs");
const names=completeNames.map(n=>n==="@complete.json"?P+"/complete.json":OUT+"/"+n).sort();
eq(Object.keys(t.filePins).sort(),names,"All22 exact original files");eq(Object.keys(t.captured).sort(),names,"All22 exact UTF8 captures");eq(t.binaryBase64,{},"No binary originals");eq(t.binarySummaries,{},"No binary summaries");
for(const n of names){ok(typeof t.captured[n]==="string","Exact original text");eq(pin(t.captured[n]),t.filePins[n],"Every complete original file hash");}
ok(t.manifest.value.complete_source===true&&t.manifest.value.complete_local_H6_controller===true&&t.manifest.value.validation_error===null,"Complete joint manifest");eq(t.manifest.value.authority,A,"Manifest authority");eq(t.manifest.value.scope,scope,"Manifest scope");
const read=n=>parse(t.captured[n==="complete.json"?P+"/complete.json":OUT+"/"+n]);
const dataPins=Object.fromEntries(DATA.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]]));
for(const n of DATA)eq(t.filePins[OUT+"/"+n],part(e.prepared_files[n]),"Independent prepared data "+n);
const prepared=merge(initial,dataPins);ok(Object.keys(prepared).length===37,"37 prepared inputs");
const index=read("index.json"),bindings=index.bindings,witnesses=index.row_witnesses;
ok(Array.isArray(bindings)&&bindings.length===339&&Array.isArray(witnesses)&&witnesses.length===112,"Exact selected binding and row-witness rosters");
eq(bindings.map(v=>[v.frame,v.index,v.cell]),frames.flatMap((f,k)=>f.variables.map((p,i)=>[k,i,p])),"All339 exact ordered X7 callbacks");
eq(witnesses.map(w=>w.token),Array.from({length:112},(_,i)=>i+1),"All112 exact support witnesses");
eq([...new Set(bindings.map(v=>v.token))].sort((a,b)=>a-b),Array.from({length:112},(_,i)=>i+1),"Every support is selected");
const nativeValue=selecting=>({format:"EXCEPTIONAL-H5-ADAPTIVE3-NATIVE-V1",candidate_selection_only:selecting,complete_matching_binding_gate:!selecting,support_rows:112,selected_bindings:339,frame_rows:[35,37,40],frame_bindings:[113,113,113],row_board_pairs_examined:12656,unresolved:0,used_supports:112,forced_leaf_bindings:0,actual_H7_interfaces:339,actual_H6_roots:3,all_initial_X7_nonwinning:true,all_selected_X_nonwinning:true,saved_candidate_selector_used:false,bindings,row_witnesses:witnesses});
eq(pin(encoded(nativeValue(true))),part(e.native_selection),"Independent native selection bytes");
eq(e.native_check_mode_delta,{candidate_selection_only:false,complete_matching_binding_gate:true},"Exact native check-mode delta");
const selection={format:"EXCEPTIONAL-H5-ADAPTIVE3-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope,initial_inputs:initial,raw_candidate_rows:112,locally_checked_rows:112,native_selection:nativeValue(true),saved_candidate_selector_used:false,candidate_validity_inherited:false};
eq(read("selection.json"),selection,"Exact candidate-selection report");
eq(read("assembly.json"),{...selection,data:dataPins,retained_supports:112,selected_bindings:339,all_selected_leaves_have_candidates:true},"Exact fresh assembly report");
const py={scope,statistics:stats,forced_bindings:[],all_initial_X7_nonwinning:true,all_selected_leaf_X_nonwinning:true,all_three_H6_prefixes_legal:true};
eq(read("native.json"),{format:"EXCEPTIONAL-H5-ADAPTIVE3-NATIVE-RECEIPT-V1",scope,native:nativeValue(false),independent_Python:py,proof_inputs:prepared},"Exact fresh native and Python geometry receipt");
const CACHE="authenticated_cache_inside_bounded_phases",witnessRecords=witnesses.map(w=>{const[f,row]=rows[w.token-1],reply=row[0].filter(p=>!BEFORES[f].includes(p));ok(f===w.frame&&reply.length===1&&VARIABLES[f][w.index]===w.cell,"Exact row witness domain");return[w.token,f,w.index,w.cell,reply[0]];}),bindingRecords=bindings.map(v=>[v.frame,v.index,v.cell,v.token,v.reply]),initialRecords=bindings.map(v=>[v.frame,v.cell,v.reply,"single",111,v.token]);
eq(digest(witnessRecords),e.public.row_witness_sha256,"Independent public witness digest");eq(digest(bindingRecords),e.public.binding_sha256,"Independent public binding digest");
eq(e.public,{fresh_rows:112,planar_local_games:560,actual_certificate_checks:451,row_witnesses:112,selected_bindings:339,row_witness_sha256:digest(witnessRecords),binding_sha256:digest(bindingRecords)},"Exact public replay domain");
eq(read("certificates.json"),{format:"EXCEPTIONAL-H5-ADAPTIVE3-CERTIFICATES-COMPLETE-V1",scope,...e.public,row_witness_records:witnessRecords,candidate_validity_inherited:false,saved_candidate_selector_used:false,virtual_policies_stop_at_O_wins:false,runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,proof_inputs:prepared},"Exact451 fresh public certificate checks");
const rr=read("runtime.json"),gg=read("guards.json");
const fixedRuntime={format:"EXCEPTIONAL-H5-ADAPTIVE3-RUNTIME-COMPLETE-V1",scope,statistics:stats,runtime_H6_starts:3,runtime_H7_interfaces:339,
initial_H7_records:initialRecords,initial_H7_sha256:digest(initialRecords),
pure_full_board_fixtures:rr.pure_full_board_fixtures,pure_fixture_steps:6272,pure_fixture_sha256:rr.pure_fixture_sha256,
ordinary_root_fixtures:rr.ordinary_root_fixtures,ordinary_fixture_sha256:rr.ordinary_fixture_sha256,ordinary_fixture_steps:rr.ordinary_fixture_steps,ordinary_terminal_kinds:rr.ordinary_terminal_kinds,pure_policy_aliases_checked:112,
actual_free_cell_rank_checked:true,max_start_remaining:113,rank_semantics:"actual_free_cells",virtual_O_wins_do_not_stop:true,all_initial_interfaces_replayed:true,all_three_H6_starts_checked:true,opaque_descendant_identity_preserved:true,
runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,loaded_repository_python:rr.loaded_repository_python,proof_inputs:prepared};
eq(rr,fixedRuntime,"Exact three-book runtime fields and initial transcripts");
sha(rr.pure_fixture_sha256,"Producer pure fullplay transcript");sha(rr.ordinary_fixture_sha256,"Producer ordinary fullplay transcript");
const lines=[],lineKeys=new Set();
for(const dx of [-1,0,1])for(const dy of [-1,0,1])for(const dz of [-1,0,1]){
const delta=[dx,dy,dz];if(delta.find(x=>x!==0)!==1)continue;
for(let p=0;p<125;p++){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5];if(xyz.some((v,j)=>v+4*delta[j]<0||v+4*delta[j]>=5))continue;
const edge=Array.from({length:5},(_,k)=>25*(xyz[0]+k*dx)+5*(xyz[1]+k*dy)+xyz[2]+k*dz),key=edge.slice().sort((a,b)=>a-b).join(",");
if(!lineKeys.has(key)){lineKeys.add(key);lines.push(edge);}}}
ok(lines.length===109,"Independent ordinary terminal geometry");
function cells(x,label){ok(Array.isArray(x)&&x.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&same(x,[...new Set(x)].sort((a,b)=>a-b)),label);return new Set(x);}
const won=x=>lines.some(line=>line.every(p=>x.has(p)));
const pure=rr.pure_full_board_fixtures,ordinary=rr.ordinary_root_fixtures,terminalKinds=new Set(),pureCounts={},ordinaryCounts={};
ok(Array.isArray(pure)&&pure.length===112&&Array.isArray(ordinary)&&ordinary.length===339,"All112 virtual and339 ordinary fixtures");
let virtualSteps=0,afterTerminal=0,ordinarySteps=0;
for(let i=0;i<112;i++){
const v=pure[i],f={...witnesses[i],virtual_steps:56};keys(v,["token","frame","index","cell","virtual_steps","virtual_result","ordinary_result","ordinary_steps","virtual_steps_after_actual_terminal"],"Exact pure fixture fields");
for(const[k,n]of Object.entries(f))eq(v[k],n,"Exact row fixture domain "+k);
ok(v.virtual_result==="DRAW","Pure virtual full-board sentinel");integer(v.ordinary_steps,1,56,"Pure-fixture ordinary steps");
integer(v.virtual_steps_after_actual_terminal,0,55,"Virtual continuation steps");ok(v.ordinary_steps+v.virtual_steps_after_actual_terminal===56,"Pure virtual fullplay accounting");
if(v.ordinary_result==="DRAW")ok(v.ordinary_steps===56&&v.virtual_steps_after_actual_terminal===0,"Actual full-board DRAW timing");
else ok(v.ordinary_result==="OWIN"&&v.ordinary_steps<56&&v.virtual_steps_after_actual_terminal>0,"Actual OWIN then virtual continuation");
virtualSteps+=v.virtual_steps;afterTerminal+=v.virtual_steps_after_actual_terminal;terminalKinds.add(v.ordinary_result);pureCounts[v.ordinary_result]=(pureCounts[v.ordinary_result]||0)+1;
}
ok(virtualSteps===6272&&afterTerminal>0,"Virtual O wins do not truncate full plays");
const bookCounts=BOOKS.map((book_id,frame)=>({book_id,frame,ordinary_fixtures:0,ordinary_steps:0,pure_rows:0,pure_steps:0}));
for(const v of pure){bookCounts[v.frame].pure_rows++;bookCounts[v.frame].pure_steps+=v.virtual_steps;}
for(let i=0;i<339;i++){
const v=ordinary[i],first=bindings[i],f=first.frame;keys(v,["frame","initial_X7","ordinary_steps","result","final_x","final_o"],"Exact ordinary fixture fields");
eq([v.frame,v.initial_X7],[f,first.cell],"Every exact direct-book first move");integer(v.ordinary_steps,2,57,"Actual113-free-cell fixture bound");
const x=cells(v.final_x,"Sorted unique final X"),o=cells(v.final_o,"Sorted unique final O");
ok([...x].every(p=>!o.has(p))&&BASES[f].every(p=>x.has(p))&&BEFORES[f].every(p=>o.has(p))&&x.has(first.cell)&&o.has(first.reply)&&!won(x),"Actual final board extends its exact first history");
ok(x.size===6+v.ordinary_steps,"One actual X mark per ordinary step");
if(v.result==="DRAW")ok(v.ordinary_steps===57&&x.size===63&&o.size===62&&x.size+o.size===125&&!won(o),"Full ordinary DRAW geometry");
else ok(v.result==="OWIN"&&v.ordinary_steps<=56&&o.size===6+v.ordinary_steps&&won(o),"Actual ordinary OWIN geometry");
ordinarySteps+=v.ordinary_steps;bookCounts[f].ordinary_fixtures++;bookCounts[f].ordinary_steps+=v.ordinary_steps;terminalKinds.add(v.result);ordinaryCounts[v.result]=(ordinaryCounts[v.result]||0)+1;
}
eq(bookCounts.map(v=>v.ordinary_fixtures),[113,113,113],"All three complete ordinary fixture domains");eq(bookCounts.map(v=>v.pure_rows),[35,37,40],"All three complete support fixture domains");
eq(rr.ordinary_fixture_steps,ordinarySteps,"Exact ordinary fixture step total");
eq(rr.ordinary_terminal_kinds,[...terminalKinds].sort(),"Only actual observed ordinary terminal kinds");
const loaded=rr.loaded_repository_python;ok(Array.isArray(loaded)&&loaded.length>0&&loaded.every(n=>typeof n==="string"&&n.endsWith(".py")&&Object.hasOwn(prepared,n)),"All loaded repository modules pinned");eq(loaded,[...new Set(loaded)].sort(),"Unique loaded repository modules");
for(const n of ["verify.py","source.py","common.py","policy.py","domains.py","assemble.py"])ok(loaded.includes(P+"/"+n),"Actual own runtime module loaded");
for(const n of ["exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof/source.py","ordinary-5x5x5/last4_early104_guards/runtime.py","ordinary-5x5x5/three_round/verify.py","ordinary-5x5x5/delayed_counter/response.py"])ok(loaded.includes(n),"Actual public primitive module loaded");
eq(e.guards.checks_count,21,"Expected guard count");eq(e.guards.mutations_rejected_before_public_access,8,"Expected mutation count");eq(e.guards.synthetic_full_pass_rank,[1,0],"Expected last-cell rank");
eq(gg,{format:"EXCEPTIONAL-H5-ADAPTIVE3-GUARDS-COMPLETE-V1",scope,...e.guards,synthetic_transition_guards_are_not_certificate_premises:true,runtime_restored_after_nested_exception:true,issued_state_mutations_rejected:true,opaque_descendant_identity_preserved:true,ordinary_X_before_O_checked:true,ordinary_terminal_stops:true,all_three_H6_starts_checked:true,failed_constructor_probe_disposal_checked:true,proof_inputs:prepared},"Exact21 state/terminal/cache/lifetime guards");
const driver=read("driver_report.json");
keys(driver,["format","scope","complete_source","complete_local_H6_controller","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","phases","artifact_downloads","candidate_validity_inherited","failed","seconds","all_managed_children_stopped_before_export","unreaped_children"],"Exact successful driver fields");
ok(driver.format==="EXCEPTIONAL-H5-ADAPTIVE3-DRIVER-V1"&&driver.failed===false&&driver.complete_source===true&&driver.complete_local_H6_controller===true,"Successful original driver");
eq(driver.scope,scope,"Driver root/books scope");ok(driver.artifact_downloads===0&&driver.candidate_validity_inherited===false,"No candidate validity inheritance");
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(driver[k]===false,"Driver local scope");
ok(driver.all_managed_children_stopped_before_export===true,"All managed children stopped");eq(driver.unreaped_children,[],"All managed children reaped");
eq(driver.phases.map(p=>p.name),PHASES,"All six isolated phases");finite(driver.seconds,0,5500,"Original driver elapsed bound");
let cwd=null,python=null,phaseSeconds=0;
for(const p of driver.phases){
keys(p,["name","argv","limit_seconds","returncode","seconds","log"],"Exact normal process record");
ok(p.returncode===0,"Original phase succeeded");const cap=p.name==="runtime"?1830:630;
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
const receiptInputs=merge(prepared,Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])));ok(Object.keys(receiptInputs).length===41,"41 complete receipt inputs");
const flags=["all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh","ordinary_X_before_O_checked","virtual_O_wins_do_not_stop","all_initial_interfaces_replayed","actual_free_cell_rank_checked","opaque_descendant_identity_preserved","issued_state_mutations_rejected","runtime_restored_after_nested_exception","ordinary_terminal_stops","all_three_H6_starts_checked","failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"];
eq(e.complete_flags,flags,"Exact lifetime and semantic completion flags");
const transcripts=["initial_H7_sha256","pure_fixture_sha256","ordinary_fixture_sha256"];
const verified={format:"EXCEPTIONAL-H5-ADAPTIVE3-COMPLETE-V1",complete_source:true,complete_local_H6_controller:true,scope,statistics:stats,runtime_H6_starts:3,runtime_H7_interfaces:339,
pure_bindings:339,selected_supports:112,used_supports:112,planar_local_games:560,rank_semantics:"actual_free_cells",max_start_remaining:113,
pure_full_board_fixtures:pure,ordinary_root_fixtures:ordinary,ordinary_terminal_kinds:rr.ordinary_terminal_kinds,ordinary_fixture_steps:ordinarySteps,pure_fixture_steps:6272,
binding_sha256:e.public.binding_sha256,row_witness_sha256:e.public.row_witness_sha256,...Object.fromEntries(transcripts.map(k=>[k,rr[k]])),...Object.fromEntries(flags.map(k=>[k,true])),
runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,candidate_validity_inherited:false,saved_candidate_selector_used:false,
whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
controller_semantics:"three_complete_literal_books_with_pure_children",concrete_Lean_LocalBooks_generated_by_this_gate:false,proof_inputs:receiptInputs};
eq(read("verified.json"),verified,"Exact three direct-book completion receipt");
const verifiedPin=t.filePins[OUT+"/verified.json"],explicit=merge(receiptInputs,{[OUT+"/verified.json"]:verifiedPin});ok(Object.keys(explicit).length===42,"42 explicit constructor inputs");
eq(read("complete.json"),{format:"EXCEPTIONAL-H5-ADAPTIVE3-DEFAULT-V1",root:OUT,authority:A,verified:verifiedPin},"Original no-argument default descriptor");
const defaults=merge(explicit,{[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===43,"43 default constructor inputs");
eq(read("default_contract.json"),{format:"EXCEPTIONAL-H5-ADAPTIVE3-DEFAULT-CONTRACT-V1",scope,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,rank_semantics:"actual_free_cells",max_start_remaining:113,all_three_H6_starts_checked:true,all_three_pure_branches_checked:true,aggregate_reduction_without_live_family:true,phase_envelopes_released_after_validation:true,failed_constructor_probe_disposal_checked:true,proof_inputs:defaults},"Actual explicit/default rank and lifetime contract");
const perf=read("performance.json");keys(perf,["seconds","rss_kib","fresh_no_argument_default_passed","fresh_explicit_constructor_passed","proof_inputs","default_proof_inputs"],"Exact performance fields");
finite(perf.seconds,0,660,"Aggregate phase elapsed");integer(perf.rss_kib,1,245760,"Resident-memory cap");
ok(perf.fresh_no_argument_default_passed===true&&perf.fresh_explicit_constructor_passed===true&&perf.proof_inputs===41&&perf.default_proof_inputs===43,"Fresh actual default boundaries");
const s=t.objectSummary;integer(s.unique_objects,1,64,"Exact object count cap");integer(s.unique_gzip_bytes,1,4*M,"Exact compressed cap");
eq(s.raw_objects_checked,s.unique_objects,"Every original gzip object checked");eq(s.verified_raw_file_bytes,names.reduce((v,n)=>v+t.filePins[n].bytes,0),"Every original raw byte checked");
ok(s.verified_raw_file_bytes<=16*M,"Raw output cap");eq(s.captured_metadata_bytes,s.verified_raw_file_bytes,"Every text byte retained");eq(s.captured_binary_bytes,0,"No binary bytes");
eq(s.unique_objects,t.manifest.value.objects,"Exact manifest object count");eq(t.manifest.value.raw_file_count,22,"Exact manifest file count");
return{...baseline,status:"ACCEPT_COMPLETE_PRODUCER_EXCEPTIONAL3_CONTROLLER",sourceCompletionAccepted:true,complete_source:true,complete_local_H6_controller:true,
book_ids:BOOKS,H6_roots:3,H7_interfaces:339,pure_bindings:339,support_rows:112,used_supports:112,frame_rows:[35,37,40],planar_local_games:560,public_certificate_checks:451,all_first_choices_enter_pure:true,reply_O6:20,
rank_semantics:"actual_free_cells",max_start_remaining:113,pure_full_board_fixtures:112,pure_fixture_steps:6272,virtual_steps_after_actual_terminal:afterTerminal,pure_fixture_ordinary_results:pureCounts,
ordinary_root_fixtures:339,ordinary_fixture_steps:ordinarySteps,ordinary_fixture_results:ordinaryCounts,book_runtime_summary:bookCounts,
ordinary_terminal_kinds:rr.ordinary_terminal_kinds,mutation_rejections:8,guard_checks:21,synthetic_transition_guards_are_not_certificate_premises:true,
runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,rank_not_a_uniform_handoff_round_bound:true,
failed_constructor_probe_disposal_checked:true,aggregate_reduction_without_live_family:true,phase_envelopes_released_after_validation:true,
initial_transcripts_independently_derived:true,fullplay_transcripts:"producer_checked_and_cross_receipt_bound",...Object.fromEntries(transcripts.map(k=>[k,rr[k]])),
static_input_count:32,initial_input_count:33,prepared_input_count:37,receipt_input_count:41,explicit_input_count:42,default_input_count:43,default_inputs:defaults,
original_files:22,original_raw_bytes:s.verified_raw_file_bytes,original_gzip_objects:s.unique_objects,original_gzip_bytes:s.unique_gzip_bytes,restoration_manifest:part(t.manifest.pin),
managed_phases:6,all_managed_children_stopped:true,seconds:driver.seconds,rss_kib:perf.rss_kib,controller_semantics:"three_complete_literal_books_with_pure_children",complete_H5_controller:false,concrete_Lean_LocalBooks_generated_by_this_gate:false};
}
