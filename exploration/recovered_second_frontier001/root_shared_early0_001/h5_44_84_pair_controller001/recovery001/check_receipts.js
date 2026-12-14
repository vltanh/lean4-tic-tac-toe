function checkH54484PairRecovery(t,u,refs,observed){
"use strict";
const M=1048576,P="exploration/recovered_second_frontier001/root_shared_early0_001/h5_44_84_pair_controller001";
const A={"bytes":301439,"sha256":"d07848128370725253f30926b6cfc74bc139e0633174621e412c1df6432d9127"};
const G={"bytes":15192,"sha256":"cb410dd09a5c95040745350d1ee0c4140fd84cd19042d4da4562154c149ea339"},F={"bytes":26151,"sha256":"bd47e1a4616fc9469656ebb680b8beac45a7a19e2f20b7c780e9bb9e9034f604"};
const {ok,same,parse,bytes,encoded}=u,eq=(a,b,m)=>ok(same(a,b),m),pin=raw=>u.rawMeta(bytes(raw)),part=p=>({bytes:p.bytes,sha256:p.sha256});
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m);
const integer=(n,a,b,m)=>ok(Number.isSafeInteger(n)&&n>=a&&n<=b,m),finite=(n,a,b,m)=>ok(typeof n==="number"&&Number.isFinite(n)&&n>=a&&n<=b,m);
const sha=(v,m)=>ok(typeof v==="string"&&/^[0-9a-f]{64}$/.test(v),m),digest=v=>u.sha(bytes(encoded(v)));
function map(m){ok(u.object(m),"Input map");const r={};for(const[n,p]of Object.entries(m)){ok(n&&!n.startsWith("/")&&!n.includes("\\")&&!n.split("/").some(v=>!v||v==="."||v===".."),"Safe proof input path");u.pinShape(p,512*M);r[n]=part(p);}return r;}
function merge(...maps){const r={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(Object.hasOwn(r,n))eq(r[n],part(p),"Conflicting proof input");r[n]=part(p);}return r;}
const ROLES=["o30","o30_3100","narrow90","shared9","family44"],COUNTS={o30:337,o30_3100:391,narrow90:37,shared9:55,family44:43};
const CHILD_RANKS={o30:"finite_stage_then_pure",o30_3100:"finite_stage_then_pure",narrow90:"finite_stage_then_pure",shared9:"actual_free_cells",family44:"actual_free_cells"},CHILD_MAX={o30:3,o30_3100:3,narrow90:2,shared9:113,family44:113};
keys(refs,["authority","expected_geometry","fixture_plan",...ROLES.map(r=>r+"_dependency"),...ROLES.map(r=>r+"_receipt"),...ROLES.filter(r=>r!=="narrow90").map(r=>r+"_default"),"source_binding"],"Exact raw reference set");
eq(pin(refs.authority),A,"Frozen H5 authority");eq(pin(refs.expected_geometry),G,"Frozen independent geometry");eq(pin(refs.fixture_plan),F,"Frozen50-fixture plan");
const a=parse(refs.authority),geo=parse(refs.expected_geometry),plan=parse(refs.fixture_plan);
const frame={"base_x":[0,1,60,120],"before_o4":[4,31,33,62],"legal_X6_interfaces":230,"local_H5_only":true,"max_start_remaining":115,"rank_semantics":"actual_free_cells","selected_H5_roots":2,"selected_O5":91,"selected_X5":[44,84]};
ok(a.format==="H5-44-84-PAIR-AUTHORITY-V1"&&a.prefix===P&&a.basis==="ec51a1df345e9f8301a7df2742696bbf4bcd1f7b","Exact H5 authority identity");
eq(a.frame,frame,"Exact two H5 roots and actual outer rank");
ok(a.bound_completed_children===true&&a.all_logical_inputs_present_before_execution===true&&a.execution_status==="pending_fresh_original_H5_gate","Frozen completed-child premises");
for(const k of ["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[k]===false,"Authority local-only scope");
eq(a.expected_input_counts,{static:520,initial:521,receipt:528,explicit:529,default:530},"Exact H5 closure counts");
eq(a.expected_child_boundary_counts,COUNTS,"Exact accepted child boundaries");
const staticInputs=map(a.files);ok(Object.keys(staticInputs).length===520,"520 static inputs");
const ownNames=["__init__.py","common.py","delivery.py","domains.py","driver.py","source.py","verify.py"];
eq(Object.keys(a.code).sort(),ownNames.map(n=>P+"/"+n).sort(),"Seven own executable files");
for(const[n,p]of Object.entries(a.code))eq(staticInputs[n],part(p),"Exact own code premise");
eq(part(a.expected_geometry),G,"Geometry authority pin");eq(part(a.expected_fixture_plan),F,"Fixture authority pin");
ok(a.expected_geometry.path===P+"/preoutput/expected_geometry.json"&&a.expected_fixture_plan.path===P+"/preoutput/fixture_plan.json","Exact prepared metadata paths");
const dependencies={},childReceipts={},boundaries={},childPrefixes={o30:"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_subset2552_controller001",o30_3100:"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional3100_controller001",narrow90:"exploration/recovered_second_frontier001/root_shared_early0_001/narrow90_h6_adapter001",shared9:"exploration/recovered_second_frontier001/root_shared_early0_001/early104_shared9_source001",family44:"exploration/recovered_second_frontier001/root_shared_early0_001/early104_family44_source001"};
eq(Object.keys(a.providers).sort(),ROLES.slice().sort(),"Five exact providers");
for(const role of ROLES){
 const item=a.providers[role],raw=refs[role+"_dependency"],dep=parse(raw),child=parse(refs[role+"_receipt"]);dependencies[role]=dep;childReceipts[role]=child;
 keys(item,["prefix","module","code","dependency"],"Provider fields");ok(item.prefix===childPrefixes[role]&&item.module==="source","Provider path/entry");
 ok(item.dependency.path===P+"/dependencies/"+role+".json","Dependency exact path");eq(pin(raw),part(item.dependency),"Exact dependency raw bytes");eq(staticInputs[item.dependency.path],part(item.dependency),"Dependency static pin");
 keys(dep,["format","role","prefix","module","accepted_completed_source","authority","default_descriptor","receipt","proof_inputs"],"Completed premise fields");
 ok(dep.format==="H5-44-84-PAIR-COMPLETED-H6-PREMISE-V1"&&dep.role===role&&dep.prefix===item.prefix&&dep.module==="source"&&dep.accepted_completed_source===true,"Exact accepted child premise");
 eq(pin(refs[role+"_receipt"]),part(dep.receipt),"Exact accepted child receipt raw bytes");
 ok(dep.authority.path===item.prefix+"/authority.json"&&dep.receipt.path.startsWith(item.prefix+"/"),"Child authority/receipt paths");
 const boundary=map(dep.proof_inputs);boundaries[role]=boundary;
 ok(Object.keys(boundary).length===COUNTS[role],"Complete child default input count");
 eq(boundary[dep.authority.path],part(dep.authority),"Child authority in boundary");eq(boundary[dep.receipt.path],part(dep.receipt),"Child receipt in boundary");
 for(const[n,p]of Object.entries(item.code)){ok(n.startsWith(item.prefix+"/"),"Provider code namespace");eq(boundary[n],part(p),"Accepted provider code");eq(staticInputs[n],part(p),"Static provider code");}
 for(const n of ["__init__.py","common.py","domains.py","source.py"])ok(Object.hasOwn(item.code,item.prefix+"/"+n),"Required provider module");
 ok(child.complete_local_H6_controller===true,"Accepted completed H6 child");
 for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(child[k]===false,"Child scope");
 let expected=merge(map(child.proof_inputs),{[dep.receipt.path]:part(dep.receipt)});
 if(role==="shared9"||role==="family44"){
  const family44=role==="family44";
  ok(child.format===(family44?"EARLY104-FAMILY44-COMPLETE-V1":"EARLY104-SHARED9-COMPLETE-V1")&&child.complete_source===true&&child.rank_semantics==="actual_free_cells"&&child.max_start_remaining===113,"Accepted early source and rank");
  for(const[k,v]of Object.entries(family44?{"runtime_H6_starts":2,"runtime_H7_interfaces":226,"runtime_initial_counter_interfaces":222,"canonical_H6_starts":1,"canonical_H7_interfaces":113,"canonical_initial_counter_interfaces":111,"pure_bindings":330,"family_pure_bindings":330,"mirrored_pure_bindings":330,"mirrored_actual_certificate_checks":449,"selected_supports":119,"used_supports":119,"public_batches":1,"runtime_batches":1,"pure_full_board_fixture_count":119,"ordinary_counter_fixture_count":111,"pure_fixture_steps":6508,"initial_unequal_safeNext_checks":3850,"pending_counter_callbacks":3815,"pending_actual_OWIN":3780,"pending_pure_handoffs":35}:{"runtime_H6_starts":18,"runtime_H7_interfaces":2034,"runtime_initial_counter_interfaces":1998,"canonical_H6_starts":9,"canonical_H7_interfaces":1017,"canonical_initial_counter_interfaces":999,"pure_bindings":2862,"family_pure_bindings":2970,"mirrored_pure_bindings":2862,"mirrored_actual_certificate_checks":3402,"selected_supports":540,"used_supports":540,"public_batches":5,"runtime_batches":9,"pure_full_board_fixture_count":540,"ordinary_counter_fixture_count":999,"pure_fixture_steps":29536,"initial_unequal_safeNext_checks":46530,"pending_counter_callbacks":46107,"pending_actual_OWIN":45684,"pending_pure_handoffs":423}))eq(child[k],v,"Accepted "+role+" "+k);
  eq(child.initial_counter_cases,family44?{endpoint:2,equal:74,unequal:35,full_pass:0}:{endpoint:18,equal:558,unequal:423,full_pass:0},"Accepted early counter cases");
  eq(child.scope.family_values,family44?[44]:[41,61,64,79,81,84,93,121,123],"Exact role-specific early family identities");
  ok(child.scope.supported_H6_roots===(family44?2:18)&&child.scope.unique_selected_shared_boards===(family44?330:2862)&&child.scope.per_family_selected_bindings===(family44?330:2970)&&child.scope.shared_degree===2&&child.scope.special_X7===90&&child.scope.special_O7===30&&same(child.scope.counter_endpoints,[32,34])&&child.scope.rank_semantics==="actual_free_cells"&&child.scope.max_start_remaining===113,"Accepted role-specific early family scope");
  for(const k of ["all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh","ordinary_X_before_O_checked","virtual_O_wins_do_not_stop","equal_preview_invariant_checked","unequal_preview_safeNext_checked","full_virtual_pass_guard_checked","all_initial_interfaces_replayed","actual_free_cell_rank_checked","opaque_descendant_identity_preserved","issued_state_mutations_rejected","runtime_restored_after_nested_exception","ordinary_terminal_stops","XY_projection_checked","mirrored_native_matchings_fresh","mirrored_certificates_fresh","mirrored_initial_interfaces_replayed","mirrored_ordinary_fullplays_checked","mirrored_issued_state_guards_checked","family_identity_checked"])ok(child[k]===true,"Accepted early semantic guard "+k);
  ok(child.mirrored.runtime_H6_starts===(family44?1:9)&&child.mirrored.runtime_H7_interfaces===(family44?113:1017)&&child.mirrored.runtime_initial_counter_interfaces===(family44?111:999)&&child.mirrored.ordinary_counter_fixture_count===(family44?111:999),"Accepted role-specific XY scope");
  for(const k of ["actual_free_cell_rank_checked","all_mirrored_actual_X_before_O_checked","exact_XY_state_projection_checked"])ok(child.mirrored[k]===true,"Accepted XY guard");
  ok(child.runtime_access_scope==="authenticated_cache_inside_bounded_phases"&&child.strict_rehash_at_every_runtime_callback===false&&child.candidate_validity_inherited===false&&child.saved_candidate_selector_used===false,"Accepted child cache boundary remains separate from strict outer callbacks");
 }else{
  ok(child.child_certificates_replayed===false,"Completed child payload premise");
  for(const k of ["all_child_payload_identities_preserved","ordinary_terminal_timing_checked","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception"])ok(child[k]===true,"Accepted child semantic guard");
  if(role!=="narrow90"){
   const [roots,interfaces]={o30:[2552,288376],o30_3100:[3100,350300]}[role];
   ok(child.format==="O30-H6-"+roots+"-COMPLETE-V1"&&child.complete_source===true&&child.runtime_H6_starts===roots&&child.runtime_X7_interfaces===interfaces&&child.max_start_remaining===3,"Accepted O30 receipt");
   ok(child.child_validity_inherited_from_completed_receipts===true&&child.issued_state_and_descendant_mutations_rejected===true,"Accepted O30 semantic closure");
  }else{
   ok(child.format==="NARROW90-ORDINARY-H6-COMPLETE-V1"&&child.runtime_H6_starts===114&&child.runtime_X7_interfaces===12882&&child.direct_interfaces===12880&&child.finite_interfaces===2&&child.finite_callbacks_checked===222&&child.max_start_remaining===2,"Accepted narrow90 receipt");
   ok(child.child_validity_inherited_from_completed_receipt===true&&child.mutated_legacy_payload_rejected===true,"Accepted narrow90 semantic closure");
  }
 }
 if(role!=="narrow90"){
  const p=dep.default_descriptor;ok(u.object(p)&&p.path===item.prefix+"/complete.json","Child default descriptor path");eq(pin(refs[role+"_default"]),part(p),"Accepted descriptor raw bytes");
  const d=parse(refs[role+"_default"]);keys(d,["format","root","authority","verified"],"Child descriptor fields");
  const format=role==="shared9"?"EARLY104-SHARED9-DEFAULT-V1":role==="family44"?"EARLY104-FAMILY44-DEFAULT-V1":"O30-H6-"+({o30:2552,o30_3100:3100}[role])+"-DEFAULT-V1";
  ok(d.format===format&&d.root.startsWith(item.prefix+"/runs/")&&dep.receipt.path===d.root+"/verified.json","Child completed root");
  eq(d.authority,part(dep.authority),"Child default authority");eq(d.verified,part(dep.receipt),"Child default receipt");expected=merge(expected,{[p.path]:part(p)});
 }else ok(dep.default_descriptor===null&&dep.receipt.path===item.prefix+"/verified.json","Narrow90 default shape");
 eq(boundary,expected,"Exact receipt-to-default child closure");
}
const childUnion=merge(...ROLES.map(role=>boundaries[role]));ok(Object.keys(childUnion).length===506,"506 exact completed-child union");
const needed=merge(childUnion,map(a.code),Object.fromEntries(ROLES.map(role=>[a.providers[role].dependency.path,part(a.providers[role].dependency)])),{[a.expected_geometry.path]:G,[a.expected_fixture_plan.path]:F});eq(staticInputs,needed,"Exact static union with no extra or missing premises");
eq(map(a.existing_files),childUnion,"All inherited files");eq(map(a.new_files),Object.fromEntries(Object.entries(needed).filter(([n])=>!Object.hasOwn(childUnion,n))),"All new own premises");
const initial=merge(staticInputs,{[P+"/authority.json"]:A});ok(Object.keys(initial).length===521,"521 initial inputs");
ok(geo.format==="H5-44-84-PAIR-GEOMETRY-V1"&&plan.format==="H5-44-84-PAIR-FIXTURE-PLAN-V1","Exact pre-output formats");eq(geo.frame,frame,"Geometry frame");eq(plan.frame,frame,"Fixture frame");
ok(geo.H5_starts===2&&geo.X6_interfaces===230&&geo.geometric_X7_interfaces===25990&&geo.distinct_H6_children===229&&geo.lines===109&&geo.max_start_remaining===115&&geo.rank_after_first_O6===113&&geo.rank_semantics==="actual_free_cells","Complete geometric census and actual outer ranks");
const ROLE_COUNTS={"family44":2,"narrow90":2,"o30":80,"o30_3100":144,"shared9":2},NEXT_ROLES={"alternate":88,"direct":17674,"family44_counter":2,"family44_direct":224,"narrow90":226,"primary":7226,"primary002":324,"shared9_counter":2,"shared9_direct":224};
eq(geo.child_roles,ROLE_COUNTS,"Exact first role counts");eq(geo.next_roles,NEXT_ROLES,"Exact next role counts");eq(geo.child_rank_semantics,CHILD_RANKS,"Separate child rank semantics");eq(geo.child_max_remaining,CHILD_MAX,"Separate child rank bounds");
ok(geo.no_362_184_52_or_34_provider===true&&geo.shared9_acceptance_pending===false&&geo.family44_acceptance_pending===false&&geo.child_source_validity_replayed===false,"Exact accepted provider scope");
eq(geo.finite_entries,{},"No finite22 or finite26 child entries");eq(geo.finite_route_instances,[],"No finite22 or finite26 routes");
eq(digest(geo.first_interfaces),geo.first_interface_sha256,"First handoff digest");sha(geo.second_interface_sha256,"Independent geometric next-interface digest");
for(const row of geo.first_interfaces)ok(row.length===8&&row[5]===113&&row[6]===CHILD_MAX[row[3]]&&row[7]===CHILD_RANKS[row[3]],"Actual outer versus child first rank");
const SELECTED=[44,84],BATCH_MOVES=[44,44,84,84],PHASES=["geometry","runtime","fixtures000","fixtures001","fixtures002","fixtures003","guards","aggregate"],RESULTS=["geometry.json","runtime.json","fixtures000.json","fixtures001.json","fixtures002.json","fixtures003.json","guards.json"];
for(const selected of SELECTED)eq([...new Set(geo.first_interfaces.filter(row=>row[0]===selected).map(row=>row[3]))].sort(),ROLES.slice().sort(),"Exact per-root constructor role set");
ok(plan.ordinary_fixture_count===50&&Array.isArray(plan.rows)&&plan.rows.length===50&&plan.fixed_OWIN_on_prefix===14&&plan.DRAW_eligible===36&&plan.finite_fixture_count===0&&plan.shared_family_fixture_count===24&&plan.ordinary_fixed_role_fixture_count===26&&plan.reachable_finite_policy_fixture_claimed===true&&plan.pure_certificates_replayed===false,"Exactly50 ordinary and24 early fixtures with no finite routes");
eq(plan.scenario_counts,{"OWIN":10,"early_direct":4,"early_endpoint32":4,"early_endpoint34":4,"early_equal":4,"early_pending_OWIN":4,"early_pending_forced":4,"forced":10,"ordinary":6},"Exact scenario coverage");
eq(plan.fixture_batches.map(b=>[b.number,b.H5_move,b.phase,b.ordinary_fixture_count,b.fixed_OWIN]),[[0,44,"fixtures000",20,6],[1,44,"fixtures001",5,1],[2,84,"fixtures002",20,6],[3,84,"fixtures003",5,1]],"Four fixed batches no larger than20");
eq(plan.fixture_batches.flatMap(b=>b.row_ids),Array.from({length:50},(_,i)=>i),"Complete contiguous fixture partition");
eq(a.resource_plan,{"aggregate_RSS_admission_kib":245760,"durable_limits":{"max_file_bytes":4194304,"max_files":64,"max_gzip_bytes":4194304,"max_objects":64,"max_raw_bytes":16777216,"max_stdout_bytes":8388608},"expected_text_exports":21,"fixture_batches":4,"internal_seconds":{"aggregate":600,"fixtures000":600,"fixtures001":600,"fixtures002":600,"fixtures003":600,"geometry":600,"guards":1200,"runtime":1200},"maximum_X_callbacks_per_fixture":58,"maximum_fixtures_per_batch":20,"native_or_child_certificate_replays":0,"ordinary_fixture_count":50,"overall_seconds":7200,"parent_watchdogs":{"aggregate":630,"fixtures000":630,"fixtures001":630,"fixtures002":630,"fixtures003":630,"geometry":630,"guards":1230,"runtime":1230},"part_bytes":1048576,"phases":["geometry","runtime","fixtures000","fixtures001","fixtures002","fixtures003","guards","aggregate"],"public_lookup":"strict authenticated union on every valid callback","verifier_public_cache_used":false},"Exact producer resource/cache contract");
ok(typeof refs.source_binding==="string"&&bytes(refs.source_binding).length<=4096,"Bounded external source binding");
const b=parse(refs.source_binding);keys(b,["format","source","authority","output","source_outputs_read"],"Exact external binding");
ok(b.format==="H5-44-84-PAIR-SOURCE-BINDING-V1"&&b.source_outputs_read===false,"Metadata frozen before outputs");eq(b.authority,A,"Binding authority");
const S=b.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Exact source fields");
for(const k of ["run_id","job_id","run_attempt"])integer(S[k],1,Number.MAX_SAFE_INTEGER,"Numeric original source ID");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===".github/workflows/h5_44_84_pair_controller001.yml","Original workflow/head");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(b.output,OUT,"Exact output directory");for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed original "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="H5-44-84-PAIR-STREAMED-FILES-V1"&&t.sourceCompletionAccepted===false,"Frozen transport handoff");eq(t.source,S,"Transport original identity");eq(t.sourceBinding,pin(refs.source_binding),"Transport binding raw identity");eq(t.sourceJobSuccess,success,"Observed job success");
u.pinShape(t.original_log,16*M);integer(t.original_log.bytes,0,16*M,"Original log bounds");
const baseline={format:"H5-44-84-PAIR-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),authority:A,source_job_success:success,sourceCompletionAccepted:false,complete_source:false,complete_local_H5_controller:false,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,python_or_native_execution:false,child_certificate_replay:false,original_log:part(t.original_log)};
const diagnostics=[];if(!success)diagnostics.push("original_job_not_success");if(!t.hasManifest)diagnostics.push("no_manifest");if(!t.manifestClaimsComplete)diagnostics.push("manifest_not_complete");if(!t.allFilesHashChecked)diagnostics.push("original_files_incomplete");if(t.missingFiles.length)diagnostics.push("missing_original_files");if(t.unreferencedObjects.length)diagnostics.push("unreferenced_original_objects");
if(diagnostics.length)return{...baseline,status:"RECOVERED_DIAGNOSTICS_ONLY",diagnostics,verified_files:Object.keys(t.filePins).length};
const names=[...RESULTS,...PHASES.map(n=>n+".log"),"verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json"].map(n=>OUT+"/"+n).concat(P+"/complete.json").sort();
ok(names.length===21,"Exactly21 complete outputs");eq(Object.keys(t.filePins).sort(),names,"All21 original files");eq(Object.keys(t.captured).sort(),names,"All21 raw UTF8 captures");eq(t.binaryBase64,{},"No binary outputs");eq(t.binarySummaries,{},"No binary summaries");
for(const n of names){ok(typeof t.captured[n]==="string","Original text preserved");eq(pin(t.captured[n]),t.filePins[n],"Every original complete-file hash");}
ok(t.manifest.value.complete_source===true&&t.manifest.value.complete_local_H5_controller===true&&t.manifest.value.validation_error===null,"Complete manifest flags");eq(t.manifest.value.authority,A,"Manifest authority");eq(t.manifest.value.frame,frame,"Manifest frame");
const read=n=>parse(t.captured[n==="complete.json"?P+"/complete.json":OUT+"/"+n]);
function checkLoaded(row){const names=row.loaded_repository_python;ok(Array.isArray(names)&&names.length>0,"Actual loaded repository modules");eq(names,[...new Set(names)].sort(),"Unique sorted loaded modules");ok(names.every(n=>typeof n==="string"&&n.endsWith(".py")&&Object.hasOwn(initial,n)),"All actual modules within initial union");
for(const n of ["verify.py","source.py","common.py","domains.py"])ok(names.includes(P+"/"+n),"Own runtime module loaded");for(const role of ROLES)ok(names.includes(childPrefixes[role]+"/source.py"),"Actual completed child module loaded");}
const gg=read("geometry.json"),rr=read("runtime.json"),batches=Array.from({length:4},(_,v)=>read("fixtures"+String(v).padStart(3,"0")+".json")),guard=read("guards.json");
for(const row of [gg,rr,...batches,guard]){eq(row.proof_inputs,initial,"Every phase authenticates initial union");checkLoaded(row);}
eq(gg,{...geo,proof_inputs:initial,loaded_repository_python:gg.loaded_repository_python},"Exact independently derived geometry output");
eq(rr,{format:"H5-44-84-PAIR-RUNTIME-V1",frame,runtime_H5_starts:2,runtime_X6_interfaces:230,role_handoffs:ROLE_COUNTS,first_interfaces:geo.first_interfaces,first_interface_sha256:geo.first_interface_sha256,opaque_H6_payloads:230,rank_semantics:"actual_free_cells",max_start_remaining:115,rank_after_first_O6:113,child_rank_semantics:CHILD_RANKS,child_max_remaining:CHILD_MAX,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,shared_family_identity_checked:true,all_start_boards_and_O5_legal:true,all_legal_X6_interfaces_checked:true,all_earlier_terminals_checked:true,all_child_payload_identities_preserved:true,inherited_policy_methods_unchanged:true,ordinary_terminal_timing_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,adoption_observer_calls_original_method_unchanged:true,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:rr.loaded_repository_python},"Exact230 actual runtime handoffs and rank semantics");
const plays=[];
for(let j=0;j<4;j++){
 const selected=BATCH_MOVES[j],fx=batches[j],batch=plan.fixture_batches[j],ids=batch.row_ids;
 integer(ids.length,1,20,"Bounded fixture process");
 eq(fx.fixture_batch_number,j,"Fixture batch number");eq(fx.fixture_H5_move,selected,"Fixture batch H5 move");eq(fx.fixture_ids,ids,"Exact fixture batch IDs");
 ok(Array.isArray(fx.ordinary_fixtures)&&fx.ordinary_fixtures.length===ids.length,"Exact fixtures per process");eq(fx.ordinary_fixtures.map(p=>p.id),ids,"Batch fixture record order");plays.push(...fx.ordinary_fixtures);
}ok(plays.length===50,"50 complete ordinary fixtures");
const L=[],B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]);
for(let p=0;p<125;p++)for(let q=p+1;q<125;q++){const delta=C[q].map((v,j)=>(v-C[p][j])/4);if(delta.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[p][0]+k*delta[0])+5*(C[p][1]+k*delta[1])+C[p][2]+k*delta[2]));}ok(L.length===109,"Independent terminal lines");
const won=s=>L.some(l=>l.every(p=>s.has(p)));
function cells(v,m){ok(Array.isArray(v)&&v.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&same(v,[...new Set(v)].sort((a,b)=>a-b)),m);return new Set(v);}
let Xcallbacks=0,Oreplies=0,adoptions=0;const kinds={},roles=Object.fromEntries(ROLES.map(r=>[r,0])),scenarios={};
const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;
const first=new Map(geo.first_interfaces.map(row=>[row[0]+":"+row[1],row])),sharedProjections=new Map();
for(let i=0;i<50;i++){
 const v=plays[i],p=plan.rows[i];keys(v,["id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index","scenario","prefix_X_moves","early_prefix_contract","finite_entry_pin","X_callbacks","O_replies","result","final_x","final_o","opaque_child_adoptions","steps_sha256","rank_semantics","child_rank_semantics","observed_prefix_O_replies","observed_prefix_child_kinds","finite_O_replies","finite_remaining_path"],"Exact fixture record fields");
 for(const k of ["id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index","scenario","prefix_X_moves","early_prefix_contract","finite_entry_pin"])eq(v[k],p[k],"Exact planned fixture "+k);
 ok(v.rank_semantics==="actual_free_cells"&&v.child_rank_semantics===CHILD_RANKS[v.role],"Outer and child rank semantics stay separate");
 integer(v.X_callbacks,1,58,"Finite ordinary board bound");integer(v.O_replies,0,58,"Ordinary O replies");eq(v.opaque_child_adoptions,v.O_replies,"Every actual O reply adopts exact child");sha(v.steps_sha256,"Producer-checked ordinary path hash");
 const x=cells(v.final_x,"Final X cells"),o=cells(v.final_o,"Final O cells"),firstRow=first.get(v.H5_move+":"+v.X6_move);
 ok(firstRow&&firstRow[2]===v.first_child_index&&firstRow[3]===v.role&&v.prefix_X_moves[0]===v.X6_move,"Exact planned first route identity");
 ok([...x].every(p=>!o.has(p))&&!won(x),"Disjoint nonwinning final X");
 ok([...frame.base_x,v.H5_move,...v.prefix_X_moves].every(p=>x.has(p))&&[...frame.before_o4,91,firstRow[4]].every(p=>o.has(p)),"Final board extends exact X5/prefix/O5/O6 history");
 ok(v.X_callbacks>=v.prefix_X_moves.length,"All pinned prefix calls occurred");
 eq(v.finite_O_replies,p.expected_finite_O_replies,"Exact issued finite O replies");eq(v.finite_remaining_path,p.expected_finite_rank_path,"Exact finite depth path");
 const isFinite=v.scenario.startsWith("finite_"),isEarly=["shared9","family44"].includes(v.role);
 ok(isFinite===["finite26","finite22"].includes(v.H7_role)&&(v.finite_entry_pin!==null)===isFinite,"Exact finite26/22 fixture scope");
 if(isFinite){
  ok(["finite_lowest","finite_highest","finite_OWIN"].includes(v.scenario),"Finite fixture behavior");
  const info=geo.finite_entries[v.H7_role+"/"+v.child_H7_index];ok(info,"Reachable finite entry");
  eq(v.finite_entry_pin,info.entry_pin,"Exact finite policy entry pin");
  eq(v.finite_remaining_path,Array.from({length:info.height+1},(_,k)=>info.height-k),"Finite child rank decreases to pure or terminal");
  ok(v.prefix_X_moves.length===info.height+2&&v.finite_O_replies.length===v.prefix_X_moves.length-1&&v.finite_O_replies.every(q=>o.has(q)),"Complete finite path and final O marks");
 }else{eq(v.finite_O_replies,[],"Nonfinite reply observation empty");eq(v.finite_remaining_path,[],"Nonfinite rank observation empty");}
 if(isEarly){
  const early=v.early_prefix_contract;keys(early,["actual_O_replies","canonical_kinds","child_rank_semantics","family_value","projection"],"Exact role-specific early family contract");
  ok(v.X6_move===20||v.X6_move===100,"Exact early projection first move");
  const projection=v.X6_move===20?"canonical":"xy",family=v.X6_move===20?v.H5_move:xy(v.H5_move);
  ok(early.projection===projection&&early.family_value===family&&family===(v.role==="family44"?44:84)&&early.child_rank_semantics==="actual_free_cells","Exact role-specific canonical/XY family tag");
  eq(v.observed_prefix_O_replies,early.actual_O_replies,"Exact observed early O replies");eq(v.observed_prefix_child_kinds,early.canonical_kinds,"Exact observed early child kinds");
  ok(early.actual_O_replies.length===v.prefix_X_moves.length&&early.canonical_kinds.length===v.prefix_X_moves.length&&early.canonical_kinds[0]==="start"&&early.actual_O_replies[0]===firstRow[4],"Complete tagged early prefix");
  const key=[v.role,v.H5_move,v.X6_move,family,projection].join(":");if(!sharedProjections.has(key))sharedProjections.set(key,[]);sharedProjections.get(key).push(v.scenario);
 }else{eq(v.early_prefix_contract,null,"Nonshared early contract absent");eq(v.observed_prefix_O_replies,[],"Nonshared early replies absent");eq(v.observed_prefix_child_kinds,[],"Nonshared early kinds absent");}
 if(isFinite||isEarly){
  const replies=isEarly?v.observed_prefix_O_replies:[firstRow[4],...v.finite_O_replies],xx=new Set([...frame.base_x,v.H5_move]),oo=new Set([...frame.before_o4,91]);
  for(let k=0;k<v.prefix_X_moves.length;k++){
   const xp=v.prefix_X_moves[k],q=replies[k];
   ok(!won(xx)&&!won(oo)&&!xx.has(xp)&&!oo.has(xp),"Prefix begins before terminal and legal X");
   xx.add(xp);ok(!won(xx)&&Number.isInteger(q)&&q>=0&&q<125&&!xx.has(q)&&!oo.has(q),"Actual X before legal O");oo.add(q);
   const terminal=k===v.prefix_X_moves.length-1&&(v.scenario==="finite_OWIN"||v.scenario==="early_pending_OWIN");
   ok(won(oo)===terminal,"Exact finite/shared actual terminal timing");
   ok(125-xx.size-oo.size===115-2*(k+1),"Actual prefix free-cell rank");
  }
  ok([...oo].every(q=>o.has(q)),"Final O extends every observed prefix reply");
 }else if(v.scenario!=="ordinary"){
  ok(["primary","primary002","primary004","alternate"].includes(v.H7_role)&&v.prefix_X_moves.length===3,"Exact counter fixture scope");
  const q7=v.H7_role==="alternate"?34:32,endpoint=v.H7_role==="alternate"?32:34;ok(o.has(q7),"Actual counter O7 present in final board");
  if(v.scenario==="forced")ok(v.prefix_X_moves[2]===endpoint&&x.has(endpoint),"Actual forced counter endpoint in X");
  else ok(v.scenario==="OWIN"&&v.prefix_X_moves[2]!==endpoint&&v.result==="OWIN"&&v.X_callbacks===3&&o.has(endpoint),"Actual three-callback counter OWIN");
 }else ok(v.prefix_X_moves.length===2,"Ordinary fixture prefix extent");
 if(v.scenario==="finite_OWIN")ok(v.result==="OWIN"&&v.X_callbacks===v.prefix_X_moves.length,"Exact finite OWIN callback");
 if(v.scenario==="early_pending_OWIN")ok(v.result==="OWIN"&&v.X_callbacks===4,"Exact Shared9 pending OWIN callback");
 ok(x.size===5+v.X_callbacks&&o.size===5+v.O_replies,"One actual mark per callback/reply");
 if(v.result==="DRAW")ok(v.X_callbacks===58&&v.O_replies===57&&x.size===63&&o.size===62&&x.size+o.size===125&&!won(o),"Full nonwinning ordinary DRAW geometry");
 else ok(v.result==="OWIN"&&v.O_replies===v.X_callbacks&&x.size===o.size&&won(o)&&v.X_callbacks<=57,"Actual ordinary OWIN geometry");
 Xcallbacks+=v.X_callbacks;Oreplies+=v.O_replies;adoptions+=v.opaque_child_adoptions;kinds[v.result]=(kinds[v.result]||0)+1;roles[v.role]++;scenarios[v.scenario]=(scenarios[v.scenario]||0)+1;
}
eq(roles,{o30:10,o30_3100:14,narrow90:2,shared9:12,family44:12},"Both roots and all five child roles exercised");eq(scenarios,plan.scenario_counts,"Every planned scenario accounted");
ok(sharedProjections.size===4,"All4 role-specific early family projections");for(const cases of sharedProjections.values())eq(cases.slice().sort(),["early_direct","early_endpoint32","early_endpoint34","early_equal","early_pending_OWIN","early_pending_forced"].sort(),"Six behaviors per early family projection");
const terminalKinds=Object.keys(kinds).sort(),fixtureHash=digest(plays),finitePlays=plays.filter(p=>p.scenario.startsWith("finite_")),finiteHash=digest(finitePlays);
ok(finitePlays.length===0,"No finite fixture records");
const finiteRoutes=new Map(),routeKey=p=>[p.H5_move,p.X6_move,p.prefix_X_moves[1],p.H7_role,p.child_H7_index].join(":");
for(const p of finitePlays){const key=routeKey(p);if(!finiteRoutes.has(key))finiteRoutes.set(key,[]);finiteRoutes.get(key).push(p.scenario);}
eq([...finiteRoutes.keys()].sort(),geo.finite_route_instances.map(p=>[p.H5_move,p.X6_move,p.X7_move,p.H7_role,p.child_H7_index].join(":")).sort(),"No reached finite26/22 routes");
ok(finiteRoutes.size===0,"Zero finite route instances");for(const [key,cases]of finiteRoutes){const index=Number(key.split(":").at(-1));eq(cases.slice().sort(),([246791,246904].includes(index)?["finite_OWIN","finite_highest","finite_lowest"]:["finite_highest","finite_lowest"]).sort(),"Exact reachable finite behaviors per route");}
eq([...new Set(finitePlays.map(p=>p.child_H7_index))].sort((a,b)=>a-b),[],"No finite child indices");
for(let j=0;j<4;j++){const selected=BATCH_MOVES[j],fx=batches[j],current=plan.fixture_batches[j].row_ids.map(i=>plays[i]);eq(fx,{format:"H5-44-84-PAIR-FIXTURES-V1",frame,fixture_batch_number:j,fixture_H5_move:selected,fixture_ids:current.map(p=>p.id),ordinary_fixture_count:current.length,ordinary_fixtures:current,ordinary_terminal_kinds:[...new Set(current.map(p=>p.result))].sort(),fixture_transcript_sha256:digest(current),all_child_payload_identities_preserved:true,all_earlier_terminals_checked:true,ordinary_terminal_timing_checked:true,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,all_early_prefix_contracts_checked:true,all_reachable_finite_prefixes_checked:true,shared_family_identity_checked:true,full_board_DRAW_guard_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:fx.loaded_repository_python},"Exact ordinary fixture batch accounting");}
eq(guard,{format:"H5-44-84-PAIR-GUARDS-V1",frame,outside_start_rejections:115,mutations_rejected_before_public_access:107,issued_state_and_descendant_mutations_rejected:true,early_state_projections_checked:4,early_virtual_descendant_seals_checked:true,shared_family_identity_checked:true,finite_payload_states_checked:0,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,closed_foreign_and_fabricated_states_rejected:true,ordinary_terminal_states_rejected:true,premature_DRAW_rejected:true,premature_DRAW_child_roles:["narrow90","shared9","family44"],premature_DRAW_projections_checked:5,full_board_DRAW_guard_checked:true,nested_runtime_exception_restored:true,runtime_restored_after_nested_exception:true,unbound_repository_module_rejected:true,all_role_hooks_authenticated:true,inherited_policy_methods_unchanged:true,strict_public_hook_exercised:true,completed_children_required_in_verifier:true,proof_inputs:initial,loaded_repository_python:guard.loaded_repository_python},"Exact107 pre-public mutations,4 projections and ordinary guards");
const driver=read("driver_report.json");
keys(driver,["format","frame","complete_source","complete_local_H5_controller","whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance","phases","artifact_downloads","candidate_validity_inherited","child_validity_inherited_from_completed_receipts","failed","seconds","all_managed_children_stopped_before_export","unreaped_children"],"Exact completed driver fields");
ok(driver.format==="H5-44-84-PAIR-DRIVER-V1"&&driver.failed===false&&driver.complete_source===true&&driver.complete_local_H5_controller===true,"Successful original driver");eq(driver.frame,frame,"Driver exact frame");
ok(driver.artifact_downloads===0&&driver.candidate_validity_inherited===false&&driver.child_validity_inherited_from_completed_receipts===true,"Completed child-only inheritance");
for(const k of ["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(driver[k]===false,"Driver local scope");
ok(driver.all_managed_children_stopped_before_export===true,"Managed children stopped");eq(driver.unreaped_children,[],"No unreaped children");eq(driver.phases.map(p=>p.name),PHASES,"Eight successful isolated phases");finite(driver.seconds,0,7300,"Original driver elapsed bound");
let checkout=null,python=null,phaseSeconds=0;
for(const p of driver.phases){
 keys(p,["name","argv","limit_seconds","returncode","seconds","log"],"Exact normal process record");ok(p.returncode===0,"Original phase succeeded");const cap=p.name==="runtime"||p.name==="guards"?1230:630;finite(p.limit_seconds,Number.MIN_VALUE,cap,"Exact process deadline");finite(p.seconds,0,cap+30,"Process elapsed bound");phaseSeconds+=p.seconds;eq(p.log,t.filePins[OUT+"/"+p.name+".log"],"Exact original process log");
 ok(Array.isArray(p.argv)&&p.argv.length===10&&p.argv.every(v=>typeof v==="string")&&p.argv[1]==="-B"&&p.argv[2]==="-u"&&p.argv[3].endsWith("/"+P+"/verify.py"),"Exact private verifier invocation");
 const root=p.argv[3].slice(0,-(P+"/verify.py").length);ok(root.startsWith("/")&&root.endsWith("/")&&p.argv[0].startsWith("/"),"Absolute interpreter and checkout");if(checkout===null){checkout=root;python=p.argv[0];}eq(root,checkout,"Single original checkout");eq(p.argv[0],python,"Single private interpreter");eq(p.argv.slice(4),["--authority-sha256",A.sha256,"--output",checkout+OUT,"--phase",p.name],"Exact phase authority/output arguments");
}
ok(phaseSeconds<=driver.seconds+0.5,"Managed phases fit original driver interval");
eq(read("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real-signal registration/wait cleanup preflight");
const outputs=Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])),receiptInputs=merge(initial,outputs);ok(Object.keys(receiptInputs).length===528,"528 receipt inputs");
const flags=["all_start_boards_and_O5_legal","all_legal_X6_interfaces_checked","all_earlier_terminals_checked","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception","completed_children_required_in_verifier","ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected","all_role_hooks_authenticated","full_board_DRAW_guard_checked","fresh_explicit_and_default_constructors_checked","actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked","early_virtual_descendant_seals_checked","shared_family_identity_checked","all_reachable_finite_prefixes_checked","sequential_closed_family_disposal_checked","failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"];
const verified={format:"H5-44-84-PAIR-COMPLETE-V1",complete_source:true,complete_local_H5_controller:true,frame,runtime_H5_starts:2,runtime_X6_interfaces:230,role_handoffs:ROLE_COUNTS,rank_semantics:"actual_free_cells",max_start_remaining:115,child_rank_semantics:CHILD_RANKS,geometric_X7_interfaces:25990,next_roles:NEXT_ROLES,ordinary_fixture_count:50,ordinary_fixtures:plays,ordinary_terminal_kinds:terminalKinds,fixture_batches:4,fixture_batch_H5_moves:BATCH_MOVES,fixture_batch_sha256:batches.map(fx=>fx.fixture_transcript_sha256),finite_fixture_count:0,finite_route_instances:0,finite_H7_indices:[],finite_fixture_transcript_sha256:finiteHash,first_interface_sha256:geo.first_interface_sha256,second_interface_sha256:geo.second_interface_sha256,fixture_transcript_sha256:fixtureHash,opaque_H6_payloads:230,outside_start_rejections:115,mutation_rejection_count:107,early_state_projections_checked:4,finite_payload_states_checked:0,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,completed_child_inputs:boundaries,gate_outputs:outputs,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:receiptInputs,...Object.fromEntries(flags.map(k=>[k,true]))};
eq(read("verified.json"),verified,"Exact complete ordinary H5 receipt");
const verifiedPin=t.filePins[OUT+"/verified.json"],explicit=merge(receiptInputs,{[OUT+"/verified.json"]:verifiedPin});ok(Object.keys(explicit).length===529,"529 explicit-constructor inputs");
eq(read("complete.json"),{format:"H5-44-84-PAIR-DEFAULT-V1",root:OUT,authority:A,verified:verifiedPin},"Original no-argument default descriptor");
const defaults=merge(explicit,{[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===530,"530 no-argument default inputs");
eq(read("default_contract.json"),{format:"H5-44-84-PAIR-DEFAULT-CONTRACT-V1",frame,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,rank_semantics:"actual_free_cells",max_start_remaining:115,child_rank_semantics:CHILD_RANKS,all_H5_roots_and_child_roles_checked:true,strict_public_hook_exercised:true,failed_constructor_probe_disposal_checked:true,aggregate_reduction_without_live_family:true,phase_envelopes_released_after_validation:true,proof_inputs:defaults},"Fresh actual explicit and default constructors");
const perf=read("performance.json");keys(perf,["rss_kib","fresh_explicit_and_no_argument_defaults_passed","initial_proof_inputs","proof_inputs","explicit_proof_inputs","default_proof_inputs"],"Exact performance fields");integer(perf.rss_kib,1,245760,"Observed RSS bound");
ok(perf.fresh_explicit_and_no_argument_defaults_passed===true&&perf.initial_proof_inputs===521&&perf.proof_inputs===528&&perf.explicit_proof_inputs===529&&perf.default_proof_inputs===530,"Fresh default boundary performance");
const s=t.objectSummary;integer(s.unique_objects,1,64,"Object cap");integer(s.unique_gzip_bytes,1,4*M,"Compressed cap");eq(s.raw_objects_checked,s.unique_objects,"Every gzip object checked");eq(s.verified_raw_file_bytes,names.reduce((n,k)=>n+t.filePins[k].bytes,0),"Every original raw byte checked");ok(s.verified_raw_file_bytes<=16*M,"Raw output cap");eq(s.captured_metadata_bytes,s.verified_raw_file_bytes,"Every UTF8 byte retained");eq(s.captured_binary_bytes,0,"No binary output bytes");eq(s.unique_objects,t.manifest.value.objects,"Manifest exact object count");eq(t.manifest.value.raw_file_count,21,"Manifest exact file count");
return{...baseline,status:"ACCEPT_COMPLETE_PRODUCER_H5_CONTROLLER",sourceCompletionAccepted:true,complete_source:true,complete_local_H5_controller:true,H5_roots:2,selected_X5:SELECTED,selected_O5:91,X6_interfaces:230,distinct_H6_children:229,role_handoffs:ROLE_COUNTS,geometric_X7_interfaces:25990,geometric_next_roles:NEXT_ROLES,child_default_input_counts:{...COUNTS,union:506},ordinary_fixture_count:50,ordinary_fixture_results:kinds,fixture_batches:4,fixture_batch_H5_moves:BATCH_MOVES,fixture_batch_sha256:batches.map(fx=>fx.fixture_transcript_sha256),forced_counter_fixture_count:10,actual_OWIN_counter_fixture_count:10,shared_family_fixture_count:24,shared_family_projections:4,finite_fixture_count:0,finite_route_instances:0,actual_OWIN_finite_fixture_count:0,finite_fixture_transcript_sha256:finiteHash,ordinary_fixture_X_callbacks:Xcallbacks,ordinary_fixture_O_replies:Oreplies,ordinary_fixture_child_adoptions:adoptions,ordinary_terminal_kinds:terminalKinds,opaque_H6_payloads:230,rank_semantics:"actual_free_cells",max_start_remaining:115,rank_after_first_O6:113,child_rank_semantics:CHILD_RANKS,child_max_remaining:CHILD_MAX,mutation_rejections:107,outside_start_rejections:115,early_state_projections_checked:4,finite_payload_states_checked:0,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,first_interface_sha256:geo.first_interface_sha256,second_interface_sha256:geo.second_interface_sha256,fixture_transcript_sha256:fixtureHash,fullplay_paths:"producer_checked_and_cross_receipt_bound",static_input_count:520,initial_input_count:521,receipt_input_count:528,explicit_input_count:529,default_input_count:530,default_inputs:defaults,original_files:21,original_raw_bytes:s.verified_raw_file_bytes,original_gzip_objects:s.unique_objects,original_gzip_bytes:s.unique_gzip_bytes,restoration_manifest:part(t.manifest.pin),managed_phases:8,all_managed_children_stopped:true,seconds:driver.seconds,rss_kib:perf.rss_kib,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,shared_family_identity_checked:true,all_reachable_finite_prefixes_checked:true,sequential_closed_family_disposal_checked:true,failed_constructor_probe_disposal_checked:true,aggregate_reduction_without_live_family:true,phase_envelopes_released_after_validation:true};
}
