function checkParent116Recovery(t,u,refs,observed){
"use strict";
const M=1048576,P="exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent116_source001";
const A={bytes:21745,sha256:"5ee4ad2b94ef168f0666a19c77e6430fd4636a2712140fa12b088ee4bfbec8c3"},
 C={bytes:23588,sha256:"0379e1c8be6c9edc14fdd055a16f172ae1428d58fb916e8c4923b0e0e1a342aa"},
 E={bytes:77398,sha256:"aa6ef29bd1cd34939dddc96e210f7c775d77d379d16269fcd39e601fc0cd0ce7"};
const {ok,same,parse,bytes,rawMeta,encoded}=u,eq=(a,b,m)=>ok(same(a,b),m),pin=raw=>rawMeta(bytes(raw)),part=p=>({bytes:p.bytes,sha256:p.sha256});
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m);
const integer=(n,a,b,m)=>ok(Number.isSafeInteger(n)&&n>=a&&n<=b,m),finite=(n,a,b,m)=>ok(typeof n==="number"&&Number.isFinite(n)&&n>=a&&n<=b,m);
const sha=(s,m)=>ok(typeof s==="string"&&/^[0-9a-f]{64}$/.test(s),m),digest=rows=>u.sha(bytes(rows.map(encoded).join("")));
function map(m){ok(u.object(m),"Input map");const r={};for(const[n,p]of Object.entries(m)){ok(n&&!n.startsWith("/")&&!n.includes("\\")&&!n.split("/").some(v=>!v||v==="."||v===".."),"Safe input path");u.pinShape(p,16*M);r[n]=part(p);}return r;}
function merge(...maps){const r={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(Object.hasOwn(r,n))eq(r[n],part(p),"Conflicting input pin");r[n]=part(p);}return r;}
keys(refs,["authority","candidates","expected_data","source_binding"],"Exact raw reference set");
eq(pin(refs.authority),A,"Frozen authority");eq(pin(refs.candidates),C,"Frozen102-row candidates");eq(pin(refs.expected_data),E,"Frozen independently derived data");
const a=parse(refs.authority),e=parse(refs.expected_data),candidate=parse(refs.candidates);
ok(a.format==="EARLIER-PARENT116-EARLY104-AUTHORITY-V1"&&a.prefix===P&&a.basis==="3f494cf43d537b4936b33868d2b672115a3592f9","Exact authority namespace/basis");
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
ok(e.format==="EARLIER-PARENT116-EARLY104-PREOUTPUT-EXPECTED-V1"&&e.source_execution_claim===false&&e.metadata_only_expected_after_fresh_producer_execution===true,"Pre-output expected scope");
eq(e.scope,a.scope,"Exact root/books scope");eq(e.statistics,a.statistics,"Exact root/books statistics");eq(e.initial_inputs,initial,"Expected input identity");
eq(e.expected_closures,a.expected_closures,"Expected closures");
const scope=a.scope,stats=a.statistics;
ok(scope.H6_index===211436&&scope.reply_O6===104&&scope.special_X7===90&&scope.special_O7===30&&scope.rank_semantics==="actual_free_cells"&&scope.max_start_remaining===113,"Two ordinary roots with actual rank");
eq(scope.x6,[0,1,20,60,116,120],"Fixed canonical X6");
ok(scope.supported_H6_roots===2,"Two exact ordinary roots");
eq(scope.XY_companion,{H6_index:133737,x6:[0,1,60,96,100,120],before_o5:[4,31,33,62,91],reply_O6:24,mapping:"coordinate_xy_swap"},"Exact mirrored root");eq(scope.before_o5,[4,31,33,62,91],"Fixed O5");eq(scope.counter_endpoints,[32,34],"Exact endpoints");
ok(candidate.format==="EARLIER-PARENT116-EARLY104-CONTINUATION-SEEDS-V1"&&candidate.candidate_only===true&&candidate.complete_source===false&&candidate.all_old_rows_are_proposals_only===true&&candidate.no_original_validity_inherited===true,"Proposals remain unadopted");
const rows=candidate.frames.flatMap((f,n)=>f.supports.map(row=>[n,row]));eq(rows,e.rows,"Exact102 input row ordering");
ok(rows.length===102&&e.bindings.length===330&&e.row_witnesses.length===102&&e.selected_tokens.length===102,"Exact row/binding domains");
ok(typeof refs.source_binding==="string"&&bytes(refs.source_binding).length<=4096,"Bounded pre-output source binding");
const b=parse(refs.source_binding);keys(b,["format","source","authority","output","source_outputs_read"],"Exact binding fields");
ok(b.format==="EARLIER-PARENT116-EARLY104-SOURCE-BINDING-V1"&&b.source_outputs_read===false,"External pre-output metadata binding");eq(b.authority,A,"Binding authority");
const S=b.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Exact source fields");for(const k of ["run_id","job_id","run_attempt"])integer(S[k],1,Number.MAX_SAFE_INTEGER,"Numeric source ID");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===".github/workflows/earlier_parent116_source001.yml","Workflow/head binding");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(b.output,OUT,"Original output directory");for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed original "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="EARLIER-PARENT116-EARLY104-STREAMED-FILES-V1"&&t.sourceCompletionAccepted===false,"Frozen transport handoff");eq(t.source,S,"Transport source");eq(t.sourceBinding,pin(refs.source_binding),"Transport source-binding identity");eq(t.sourceJobSuccess,success,"Observed successful original");
u.pinShape(t.original_log,16*M);integer(t.original_log.bytes,0,16*M,"Original log bound");
const baseline={format:"EARLIER-PARENT116-EARLY104-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),authority:A,source_job_success:success,sourceCompletionAccepted:false,complete_source:false,complete_local_H6_controller:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,concrete_Lean_LocalBooks_generated_by_this_gate:false,python_or_native_execution:false,public_certificate_replay:false,original_log:part(t.original_log)};
const diagnostics=[];if(!success)diagnostics.push("original_job_not_success");if(!t.hasManifest)diagnostics.push("no_manifest");if(!t.manifestClaimsComplete)diagnostics.push("manifest_not_complete");if(!t.allFilesHashChecked)diagnostics.push("original_files_incomplete");if(t.missingFiles.length)diagnostics.push("missing_original_files");if(t.unreferencedObjects.length)diagnostics.push("unreferenced_original_objects");
if(diagnostics.length)return{...baseline,status:"RECOVERED_DIAGNOSTICS_ONLY",diagnostics,verified_files:Object.keys(t.filePins).length};
const PHASES=["assemble","native","public","runtime","guards","aggregate"],DATA=["source.json","index.json","policies.jsonl","source.txt"],RESULTS=["native.json","certificates.json","runtime.json","guards.json"];
const names=e.complete_outputs.map(n=>n==="$PREFIX/complete.json"?P+"/complete.json":OUT+"/"+n).sort();ok(names.length===22,"22 complete outputs");
eq(Object.keys(t.filePins).sort(),names,"All22 exact original files");eq(Object.keys(t.captured).sort(),names,"All22 exact UTF8 captures");eq(t.binaryBase64,{},"No binary originals");eq(t.binarySummaries,{},"No binary summaries");
for(const n of names){ok(typeof t.captured[n]==="string","Exact original text");eq(pin(t.captured[n]),t.filePins[n],"Every complete original file hash");}
ok(t.manifest.value.complete_source===true&&t.manifest.value.complete_local_H6_controller===true&&t.manifest.value.validation_error===null,"Complete joint manifest");eq(t.manifest.value.authority,A,"Manifest authority");eq(t.manifest.value.scope,scope,"Manifest scope");
const read=n=>parse(t.captured[n==="complete.json"?P+"/complete.json":OUT+"/"+n]);
const dataPins=Object.fromEntries(DATA.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]]));
for(const n of DATA)eq(t.filePins[OUT+"/"+n],e.data[n],"Independent prepared data "+n);
const prepared=merge(initial,dataPins);ok(Object.keys(prepared).length===37,"37 prepared inputs");
const nativeValue=selecting=>({format:"EARLIER-PARENT116-EARLY104-NATIVE-V1",candidate_selection_only:selecting,complete_matching_binding_gate:!selecting,...e.native,mirrored_actual_matching_checks:selecting?0:432,mirrored_matching_gate_complete:!selecting,
all_initial_X7_nonwinning:true,all_selected_X_nonwinning:true,saved_candidate_selector_used:false,bindings:e.bindings,row_witnesses:e.row_witnesses});
const selection={format:"EARLIER-PARENT116-EARLY104-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope,initial_inputs:initial,raw_candidate_rows:102,locally_checked_rows:102,native_selection:nativeValue(true),saved_candidate_selector_used:false,candidate_validity_inherited:false};
eq(read("selection.json"),selection,"Exact candidate-selection report");
eq(read("assembly.json"),{...selection,data:dataPins,retained_supports:102,selected_bindings:330,all_selected_leaves_have_candidates:true},"Exact fresh assembly report");
const py={scope,statistics:stats,forced_bindings:[[0,26,30,[90]]],
all_initial_X7_nonwinning:true,all_selected_leaf_X_nonwinning:true,special_forced_reply:30,actual_two_endpoint_counter:true};
eq(read("native.json"),{format:"EARLIER-PARENT116-EARLY104-NATIVE-RECEIPT-V1",scope,native:nativeValue(false),independent_Python:py,proof_inputs:prepared},"Exact fresh native and Python geometry receipt");
const CACHE="authenticated_cache_inside_bounded_phases";
eq(read("certificates.json"),{format:"EARLIER-PARENT116-EARLY104-CERTIFICATES-COMPLETE-V1",scope,...e.public,candidate_validity_inherited:false,saved_candidate_selector_used:false,virtual_policies_stop_at_O_wins:false,runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,proof_inputs:prepared},"Exact432 fresh public certificate checks");
const rr=read("runtime.json"),gg=read("guards.json"),r=e.runtime;
const fixedRuntime={format:"EARLIER-PARENT116-EARLY104-RUNTIME-COMPLETE-V1",scope,statistics:stats,runtime_H6_starts:2,runtime_H7_interfaces:226,runtime_initial_counter_interfaces:222,
canonical_H6_starts:1,canonical_H7_interfaces:113,canonical_initial_counter_interfaces:111,mirrored:rr.mirrored,initial_counter_case_scope:"canonical_root",
initial_counter_cases:{endpoint:2,equal:65,unequal:44,full_pass:0},initial_unequal_safeNext_checks:4840,pending_counter_callbacks:4796,pending_actual_OWIN:4752,pending_pure_handoffs:44,initial_opaque_adoptions:46,
initial_H7_records:r.initial_H7_records,initial_counter_records:r.initial_counter_records,initial_H7_sha256:r.initial_H7_sha256,initial_counter_sha256:r.initial_counter_sha256,safeNext_sha256:r.safeNext_sha256,pending_callbacks_sha256:r.pending_callbacks_sha256,
pure_full_board_fixtures:rr.pure_full_board_fixtures,pure_fixture_steps:5572,pure_fixture_sha256:rr.pure_fixture_sha256,
ordinary_counter_fixtures:rr.ordinary_counter_fixtures,ordinary_fixture_sha256:rr.ordinary_fixture_sha256,ordinary_terminal_kinds:rr.ordinary_terminal_kinds,
actual_free_cell_rank_checked:true,max_start_remaining:113,rank_semantics:"actual_free_cells",virtual_O_wins_do_not_stop:true,all_initial_interfaces_replayed:true,XY_projection_checked:true,mirrored_initial_interfaces_replayed:true,mirrored_ordinary_fullplays_checked:true,opaque_descendant_identity_preserved:true,
runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,loaded_repository_python:rr.loaded_repository_python,proof_inputs:prepared};
eq(rr,fixedRuntime,"Exact ordinary general-counter runtime fields and initial transcripts");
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
const pure=rr.pure_full_board_fixtures,ordinary=rr.ordinary_counter_fixtures,terminalKinds=new Set(),pureCounts={},ordinaryCounts={};
ok(Array.isArray(pure)&&pure.length===102&&Array.isArray(ordinary)&&ordinary.length===111,"All102 virtual and111 ordinary fixtures");
let virtualSteps=0,afterTerminal=0,ordinarySteps=0,maxEqual=0,bookAdoptions=0;
for(let i=0;i<102;i++){
const v=pure[i],f=r.pure_fixture_domains[i];keys(v,["token","frame","index","cell","virtual_steps","virtual_result","ordinary_result","ordinary_steps","virtual_steps_after_actual_terminal"],"Exact pure fixture fields");
for(const[k,n]of Object.entries(f))eq(v[k],n,"Exact row fixture domain "+k);
ok(v.virtual_result==="DRAW","Pure virtual full-board sentinel");integer(v.ordinary_steps,1,f.virtual_steps,"Pure-fixture ordinary steps");
integer(v.virtual_steps_after_actual_terminal,0,f.virtual_steps-1,"Virtual continuation steps");ok(v.ordinary_steps+v.virtual_steps_after_actual_terminal===f.virtual_steps,"Pure virtual fullplay accounting");
if(v.ordinary_result==="DRAW")ok(v.ordinary_steps===f.virtual_steps&&v.virtual_steps_after_actual_terminal===0,"Actual full-board DRAW timing");
else ok(v.ordinary_result==="OWIN"&&v.ordinary_steps<f.virtual_steps&&v.virtual_steps_after_actual_terminal>0,"Actual OWIN then virtual continuation");
virtualSteps+=v.virtual_steps;afterTerminal+=v.virtual_steps_after_actual_terminal;terminalKinds.add(v.ordinary_result);pureCounts[v.ordinary_result]=(pureCounts[v.ordinary_result]||0)+1;
}
ok(virtualSteps===5572&&afterTerminal>0,"Virtual O wins do not truncate full plays");
const baseX=[0,1,20,60,90,116,120],baseO=[4,30,31,33,62,91,104];
for(let i=0;i<111;i++){
const v=ordinary[i],first=r.ordinary_fixture_initial_cells[i];keys(v,["initial_X8","ordinary_steps","result","max_consecutive_equal_previews","finite_book_adoptions","final_x","final_o"],"Exact ordinary fixture fields");
eq(v.initial_X8,first,"Every initial counter move fixture");integer(v.ordinary_steps,1,56,"Actual111-free-cell fixture bound");
integer(v.max_consecutive_equal_previews,0,v.ordinary_steps,"Repeated common-reply count");integer(v.finite_book_adoptions,0,1,"Book adoption count");
eq(v.finite_book_adoptions,(first===32||first===34)?1:0,"Only initial endpoint fixtures adopt a finite book");
const branch=r.initial_counter_records[i][1];if(branch==="equal")ok(v.max_consecutive_equal_previews>=1,"Common replies actually exercised");else eq(v.max_consecutive_equal_previews,0,"Endpoint/unequal branch leaves repeated counter");
const x=cells(v.final_x,"Sorted unique final X"),o=cells(v.final_o,"Sorted unique final O");
ok([...x].every(p=>!o.has(p))&&baseX.every(p=>x.has(p))&&baseO.every(p=>o.has(p))&&x.has(first)&&o.has(r.initial_counter_records[i][2])&&!won(x),"Actual final board extends the fixed nonwinning history");
ok(x.size===7+v.ordinary_steps,"One actual X mark per ordinary step");
if(v.result==="DRAW")ok(v.ordinary_steps===56&&x.size===63&&o.size===62&&x.size+o.size===125&&!won(o),"Full ordinary DRAW geometry");
else ok(v.result==="OWIN"&&v.ordinary_steps<=55&&o.size===7+v.ordinary_steps&&won(o),"Actual ordinary OWIN geometry");
ordinarySteps+=v.ordinary_steps;maxEqual=Math.max(maxEqual,v.max_consecutive_equal_previews);bookAdoptions+=v.finite_book_adoptions;terminalKinds.add(v.result);ordinaryCounts[v.result]=(ordinaryCounts[v.result]||0)+1;
}
ok(bookAdoptions===2&&maxEqual>=1,"Finite endpoint adoptions and repeated-common controller fixtures");
eq(rr.ordinary_terminal_kinds,[...terminalKinds].sort(),"Only actual observed ordinary terminal kinds");
const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5,sorted=a=>a.slice().sort((a,b)=>a-b);
ok(Array.from({length:125},(_,i)=>i).every(p=>xy(xy(p))===p),"XY board involution");
eq(lines.map(v=>sorted(v.map(xy)).join(",")).sort(),lines.map(v=>sorted(v).join(",")).sort(),"Independent XY line automorphism");
const mr=rr.mirrored,mexpected=r.mirrored;
const expectedMirrored={runtime_H6_starts:1,runtime_H7_interfaces:113,runtime_initial_counter_interfaces:111,
pending_callbacks:4796,safeNext_checks:4840,ordinary_counter_fixtures:mr.ordinary_counter_fixtures,
initial_H7_records:mexpected.initial_H7_records,initial_counter_records:mexpected.initial_counter_records,
initial_H7_sha256:mexpected.initial_H7_sha256,initial_counter_sha256:mexpected.initial_counter_sha256,
pending_callbacks_sha256:mexpected.pending_callbacks_sha256,safeNext_sha256:mexpected.safeNext_sha256,
ordinary_fixture_sha256:mr.ordinary_fixture_sha256,exact_XY_state_projection_checked:true,
all_mirrored_actual_X_before_O_checked:true,actual_free_cell_rank_checked:true};
eq(mr,expectedMirrored,"Exact mirrored runtime fields and independently derived initial transcripts");
sha(mr.ordinary_fixture_sha256,"Producer mirrored fullplay transcript");
const mappedPlays=ordinary.map(v=>({...v,initial_X8:xy(v.initial_X8),final_x:sorted(v.final_x.map(xy)),final_o:sorted(v.final_o.map(xy))}));
eq(mr.ordinary_counter_fixtures,mappedPlays,"Every mirrored ordinary fixture is the exact canonical projection");
eq(mr.ordinary_counter_fixtures.map(v=>v.initial_X8),mexpected.ordinary_fixture_initial_cells,"All111 actual mirrored initial moves");
const mirrorBaseX=baseX.map(xy),mirrorBaseO=baseO.map(xy);
for(let i=0;i<mr.ordinary_counter_fixtures.length;i++){
const v=mr.ordinary_counter_fixtures[i],x=cells(v.final_x,"Mirrored final X"),o=cells(v.final_o,"Mirrored final O");
ok([...x].every(p=>!o.has(p))&&mirrorBaseX.every(p=>x.has(p))&&mirrorBaseO.every(p=>o.has(p))&&x.has(v.initial_X8)&&o.has(mr.initial_counter_records[i][2])&&!won(x),"Actual mirrored terminal extends the mirrored history");
if(v.result==="DRAW")ok(x.size===63&&o.size===62&&x.size+o.size===125&&!won(o),"Actual mirrored DRAW geometry");
else ok(v.result==="OWIN"&&won(o)&&x.size===o.size,"Actual mirrored OWIN geometry");
}
const loaded=rr.loaded_repository_python;ok(Array.isArray(loaded)&&loaded.length>0&&loaded.every(n=>typeof n==="string"&&n.endsWith(".py")&&Object.hasOwn(prepared,n)),"All loaded repository modules pinned");eq(loaded,[...new Set(loaded)].sort(),"Unique loaded repository modules");
for(const n of ["verify.py","source.py","common.py","policy.py","domains.py","assemble.py"])ok(loaded.includes(P+"/"+n),"Actual own runtime module loaded");
for(const n of ["exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof/source.py","ordinary-5x5x5/last4_early104_guards/runtime.py","ordinary-5x5x5/three_round/verify.py","ordinary-5x5x5/delayed_counter/response.py"])ok(loaded.includes(n),"Actual public primitive module loaded");
eq(gg,{format:"EARLIER-PARENT116-EARLY104-GUARDS-COMPLETE-V1",scope,...e.guards,runtime_restored_after_nested_exception:true,issued_state_mutations_rejected:true,opaque_descendant_identity_preserved:true,full_virtual_pass_guard_checked:true,ordinary_X_before_O_checked:true,ordinary_terminal_stops:true,proof_inputs:prepared},"Exact27 state/terminal/cache guards");
const driver=read("driver_report.json");
keys(driver,["format","scope","complete_source","complete_local_H6_controller","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","phases","artifact_downloads","candidate_validity_inherited","failed","seconds","all_managed_children_stopped_before_export","unreaped_children"],"Exact successful driver fields");
ok(driver.format==="EARLIER-PARENT116-EARLY104-DRIVER-V1"&&driver.failed===false&&driver.complete_source===true&&driver.complete_local_H6_controller===true,"Successful original driver");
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
const flags=["all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh","ordinary_X_before_O_checked","virtual_O_wins_do_not_stop","equal_preview_invariant_checked","unequal_preview_safeNext_checked","full_virtual_pass_guard_checked","all_initial_interfaces_replayed","actual_free_cell_rank_checked","opaque_descendant_identity_preserved","issued_state_mutations_rejected","runtime_restored_after_nested_exception","ordinary_terminal_stops","XY_projection_checked","mirrored_native_matchings_fresh","mirrored_certificates_fresh","mirrored_initial_interfaces_replayed","mirrored_ordinary_fullplays_checked","mirrored_issued_state_guards_checked"];
const transcripts=["initial_H7_sha256","initial_counter_sha256","safeNext_sha256","pending_callbacks_sha256","pure_fixture_sha256","ordinary_fixture_sha256"];
const verified={format:"EARLIER-PARENT116-EARLY104-COMPLETE-V1",complete_source:true,complete_local_H6_controller:true,scope,statistics:stats,runtime_H6_starts:2,runtime_H7_interfaces:226,runtime_initial_counter_interfaces:222,
canonical_H6_starts:1,canonical_H7_interfaces:113,canonical_initial_counter_interfaces:111,mirrored:rr.mirrored,initial_counter_case_scope:"canonical_root",
initial_counter_cases:rr.initial_counter_cases,initial_unequal_safeNext_checks:4840,pending_counter_callbacks:4796,pending_actual_OWIN:4752,pending_pure_handoffs:44,
pure_bindings:330,selected_supports:102,used_supports:102,planar_local_games:510,mirrored_pure_bindings:330,mirrored_actual_certificate_checks:432,mirrored_planar_local_games:510,mirrored_binding_sha256:e.public.mirrored_binding_sha256,mirrored_row_witness_sha256:e.public.mirrored_row_witness_sha256,rank_semantics:"actual_free_cells",max_start_remaining:113,
pure_full_board_fixtures:pure,ordinary_counter_fixtures:ordinary,ordinary_terminal_kinds:rr.ordinary_terminal_kinds,pure_fixture_steps:5572,
binding_sha256:e.public.binding_sha256,row_witness_sha256:e.public.row_witness_sha256,...Object.fromEntries(transcripts.map(k=>[k,rr[k]])),...Object.fromEntries(flags.map(k=>[k,true])),
runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,candidate_validity_inherited:false,saved_candidate_selector_used:false,
whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
theorem_semantics:"CounterDefenseGeneral.two_endpoint_nonloss_of_books",concrete_Lean_LocalBooks_generated_by_this_gate:false,proof_inputs:receiptInputs};
eq(read("verified.json"),verified,"Exact ordinary general-counter completion receipt");
const verifiedPin=t.filePins[OUT+"/verified.json"],explicit=merge(receiptInputs,{[OUT+"/verified.json"]:verifiedPin});ok(Object.keys(explicit).length===42,"42 explicit constructor inputs");
eq(read("complete.json"),{format:"EARLIER-PARENT116-EARLY104-DEFAULT-V1",root:OUT,authority:A,verified:verifiedPin},"Original no-argument default descriptor");
const defaults=merge(explicit,{[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===43,"43 default constructor inputs");
eq(read("default_contract.json"),{format:"EARLIER-PARENT116-EARLY104-DEFAULT-CONTRACT-V1",scope,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,rank_semantics:"actual_free_cells",max_start_remaining:113,counter_and_direct_branches_checked:true,mirrored_counter_and_direct_branches_checked:true,XY_projection_checked:true,supported_H6_roots:2,proof_inputs:defaults},"Actual explicit/default rank/counter contract");
const perf=read("performance.json");keys(perf,["seconds","rss_kib","fresh_no_argument_default_passed","fresh_explicit_constructor_passed","proof_inputs","default_proof_inputs"],"Exact performance fields");
finite(perf.seconds,0,660,"Aggregate phase elapsed");integer(perf.rss_kib,1,245760,"Resident-memory cap");
ok(perf.fresh_no_argument_default_passed===true&&perf.fresh_explicit_constructor_passed===true&&perf.proof_inputs===41&&perf.default_proof_inputs===43,"Fresh actual default boundaries");
const s=t.objectSummary;integer(s.unique_objects,1,64,"Exact object count cap");integer(s.unique_gzip_bytes,1,4*M,"Exact compressed cap");
eq(s.raw_objects_checked,s.unique_objects,"Every original gzip object checked");eq(s.verified_raw_file_bytes,names.reduce((v,n)=>v+t.filePins[n].bytes,0),"Every original raw byte checked");
ok(s.verified_raw_file_bytes<=16*M,"Raw output cap");eq(s.captured_metadata_bytes,s.verified_raw_file_bytes,"Every text byte retained");eq(s.captured_binary_bytes,0,"No binary bytes");
eq(s.unique_objects,t.manifest.value.objects,"Exact manifest object count");eq(t.manifest.value.raw_file_count,22,"Exact manifest file count");
return{...baseline,status:"ACCEPT_COMPLETE_PRODUCER_PARENT116_CONTROLLER",sourceCompletionAccepted:true,complete_source:true,complete_local_H6_controller:true,
H6_roots:2,H7_interfaces:226,canonical_H6_roots:1,mirrored_H6_roots:1,canonical_H7_interfaces:113,mirrored_H7_interfaces:113,pure_bindings:330,mirrored_pure_bindings:330,support_rows:102,used_supports:102,planar_local_games:510,public_certificate_checks:432,
initial_counter_interfaces:222,canonical_initial_counter_interfaces:111,mirrored_initial_counter_interfaces:111,initial_counter_case_scope:"canonical_root",initial_counter_cases:rr.initial_counter_cases,initial_unequal_safeNext_checks:4840,pending_callbacks:4796,pending_actual_OWIN:4752,pending_pure_handoffs:44,
rank_semantics:"actual_free_cells",max_start_remaining:113,pure_full_board_fixtures:102,pure_fixture_steps:5572,virtual_steps_after_actual_terminal:afterTerminal,pure_fixture_ordinary_results:pureCounts,
ordinary_counter_fixtures:111,mirrored_ordinary_counter_fixtures:111,ordinary_counter_steps:ordinarySteps,mirrored_ordinary_counter_steps:ordinarySteps,mirrored_fixture_results:ordinaryCounts,mirrored_actual_certificate_checks:432,mirrored_planar_local_games:510,mirrored_initial_transcripts_independently_derived:true,mirrored_ordinary_fixture_sha256:mr.ordinary_fixture_sha256,exact_XY_projection_checked:true,ordinary_fixture_results:ordinaryCounts,maximum_observed_equal_preview_run:maxEqual,finite_book_adoptions:bookAdoptions,
ordinary_terminal_kinds:rr.ordinary_terminal_kinds,mutation_rejections:11,guard_checks:27,synthetic_transition_guards_are_not_certificate_premises:true,
runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,rank_not_a_uniform_handoff_round_bound:true,
initial_transcripts_independently_derived:true,fullplay_transcripts:"producer_checked_and_cross_receipt_bound",...Object.fromEntries(transcripts.map(k=>[k,rr[k]])),
static_input_count:32,initial_input_count:33,prepared_input_count:37,receipt_input_count:41,explicit_input_count:42,default_input_count:43,default_inputs:defaults,
original_files:22,original_raw_bytes:s.verified_raw_file_bytes,original_gzip_objects:s.unique_objects,original_gzip_bytes:s.unique_gzip_bytes,restoration_manifest:part(t.manifest.pin),
managed_phases:6,all_managed_children_stopped:true,seconds:driver.seconds,rss_kib:perf.rss_kib,Lean_generic_constant:"FiveCube.CounterDefense.two_endpoint_nonloss_of_books",concrete_Lean_LocalBooks_generated_by_this_gate:false};
}
