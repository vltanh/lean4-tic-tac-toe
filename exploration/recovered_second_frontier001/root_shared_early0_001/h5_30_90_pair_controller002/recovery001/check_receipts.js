function checkH53090Pair2Recovery(t,u,refs,observed){
"use strict";
const M=1048576,P="exploration/recovered_second_frontier001/root_shared_early0_001/h5_30_90_pair_controller002";
const A={"bytes":176756,"sha256":"0873da282810d59bf18406a471c2de01842e623755131d981179f5e09bd919ca"};
const G={"bytes":16294,"sha256":"52f735905fb3e79a289cb581760daf08d62a2f9bef00afe853e713b2a2666bd2"},F={"bytes":174224,"sha256":"2ee07a8d5770d36df6bcfa705561143ec302a7e4fe8652d765e483a5c066ee4d"};
const {ok,same,parse,bytes,encoded}=u,eq=(a,b,m)=>ok(same(a,b),m),pin=raw=>u.rawMeta(bytes(raw)),part=p=>({bytes:p.bytes,sha256:p.sha256});
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m);
const integer=(n,a,b,m)=>ok(Number.isSafeInteger(n)&&n>=a&&n<=b,m),finite=(n,a,b,m)=>ok(typeof n==="number"&&Number.isFinite(n)&&n>=a&&n<=b,m);
const sha=(v,m)=>ok(typeof v==="string"&&/^[0-9a-f]{64}$/.test(v),m),digest=v=>u.sha(bytes(encoded(v)));
function map(m){ok(u.object(m),"Input map");const r={};for(const[n,p]of Object.entries(m)){ok(n&&!n.startsWith("/")&&!n.includes("\\")&&!n.split("/").some(v=>!v||v==="."||v===".."),"Safe proof input path");u.pinShape(p,512*M);r[n]=part(p);}return r;}
function merge(...maps){const r={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(Object.hasOwn(r,n))eq(r[n],part(p),"Conflicting proof input");r[n]=part(p);}return r;}
const ROLES=["o30","narrow90","exceptional3","exceptional4"],COUNTS={o30:337,narrow90:37,exceptional3:43,exceptional4:43};
const CHILD_RANKS={o30:"finite_stage_then_pure",narrow90:"finite_stage_then_pure",exceptional3:"actual_free_cells",exceptional4:"actual_free_cells"},CHILD_MAX={o30:3,narrow90:2,exceptional3:113,exceptional4:113};
keys(refs,["authority","expected_geometry","fixture_plan",...ROLES.map(r=>r+"_dependency"),...ROLES.map(r=>r+"_receipt"),...ROLES.filter(r=>r!=="narrow90").map(r=>r+"_default"),"source_binding"],"Exact raw reference set");
eq(pin(refs.authority),A,"Frozen H5 authority");eq(pin(refs.expected_geometry),G,"Frozen independent geometry");eq(pin(refs.fixture_plan),F,"Frozen351-fixture plan");
const a=parse(refs.authority),geo=parse(refs.expected_geometry),plan=parse(refs.fixture_plan);
const frame={"base_x":[0,1,60,120],"before_o4":[4,31,33,62],"exceptional_actual_O6":20,"exceptional_provider_starts":2,"legal_X6_interfaces":230,"local_H5_only":true,"max_start_remaining":115,"rank_semantics":"actual_free_cells","retimed_actual_O6":91,"retimed_provider_starts":228,"selected_H5_roots":2,"selected_O5":[90,30],"selected_X5":[30,90]};
ok(a.format==="H5-30-90-PAIR2-AUTHORITY-V1"&&a.prefix===P&&a.basis==="2c5a0e2f4453f88fb138b44b2fcc26b3024a88d3","Exact H5 authority identity");
eq(a.frame,frame,"Exact two H5 roots and actual outer rank");
ok(a.bound_completed_children===true&&a.all_logical_inputs_present_before_execution===true&&a.execution_status==="pending_fresh_original_H5_gate","Frozen completed-child premises");
for(const k of ["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[k]===false,"Authority local-only scope");
eq(a.expected_input_counts,{static:412,initial:413,receipt:434,explicit:435,default:436},"Exact H5 closure counts");
eq(a.expected_child_boundary_counts,COUNTS,"Exact accepted child boundaries");
const staticInputs=map(a.files);ok(Object.keys(staticInputs).length===412,"412 static inputs");
const ownNames=["__init__.py","common.py","delivery.py","domains.py","driver.py","source.py","verify.py"];
eq(Object.keys(a.code).sort(),ownNames.map(n=>P+"/"+n).sort(),"Seven own executable files");
for(const[n,p]of Object.entries(a.code))eq(staticInputs[n],part(p),"Exact own code premise");
eq(part(a.expected_geometry),G,"Geometry authority pin");eq(part(a.expected_fixture_plan),F,"Fixture authority pin");
ok(a.expected_geometry.path===P+"/preoutput/expected_geometry.json"&&a.expected_fixture_plan.path===P+"/preoutput/fixture_plan.json","Exact prepared metadata paths");
const dependencies={},childReceipts={},boundaries={},childPrefixes={o30:"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_subset2552_controller001",narrow90:"exploration/recovered_second_frontier001/root_shared_early0_001/narrow90_h6_adapter001",exceptional3:"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive3_source001",exceptional4:"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_source001"};
eq(Object.keys(a.providers).sort(),ROLES.slice().sort(),"Four exact providers");
for(const role of ROLES){
 const item=a.providers[role],raw=refs[role+"_dependency"],dep=parse(raw),child=parse(refs[role+"_receipt"]);dependencies[role]=dep;childReceipts[role]=child;
 keys(item,["prefix","module","code","dependency"],"Provider fields");ok(item.prefix===childPrefixes[role]&&item.module==="source","Provider path/entry");
 ok(item.dependency.path===P+"/dependencies/"+role+".json","Dependency exact path");eq(pin(raw),part(item.dependency),"Exact dependency raw bytes");eq(staticInputs[item.dependency.path],part(item.dependency),"Dependency static pin");
 keys(dep,["format","role","prefix","module","accepted_completed_source","authority","default_descriptor","receipt","proof_inputs"],"Completed premise fields");
 ok(dep.format==="H5-30-90-PAIR2-COMPLETED-H6-PREMISE-V1"&&dep.role===role&&dep.prefix===item.prefix&&dep.module==="source"&&dep.accepted_completed_source===true,"Exact accepted child premise");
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
 if(role==="exceptional3"||role==="exceptional4"){
  const fourth=role==="exceptional4",roots=fourth?1:3,interfaces=fourth?113:339,supports=fourth?41:112;
  ok(child.format===(fourth?"EXCEPTIONAL-H5-ADAPTIVE4-COMPLETE-V1":"EXCEPTIONAL-H5-ADAPTIVE3-COMPLETE-V1")&&child.complete_source===true&&child.rank_semantics==="actual_free_cells"&&child.max_start_remaining===113,"Accepted exceptional source and actual rank");
  ok(child.runtime_H6_starts===roots&&child.runtime_H7_interfaces===interfaces&&child.pure_bindings===interfaces&&child.selected_supports===supports&&child.used_supports===supports,"Exact exceptional domain");
  ok(child.pure_full_board_fixtures.length===supports&&child.ordinary_root_fixtures.length===(fourth?223:339)&&child.pure_fixture_steps===(fourth?2295:6272),"Accepted exceptional fixture scope");
  for(const k of ["all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh","ordinary_X_before_O_checked","virtual_O_wins_do_not_stop","all_initial_interfaces_replayed","actual_free_cell_rank_checked","opaque_descendant_identity_preserved","issued_state_mutations_rejected","runtime_restored_after_nested_exception","ordinary_terminal_stops","failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"])ok(child[k]===true,"Accepted exceptional semantic guard "+k);
  ok(child.runtime_access_scope==="authenticated_cache_inside_bounded_phases"&&child.strict_rehash_at_every_runtime_callback===false&&child.candidate_validity_inherited===false&&child.saved_candidate_selector_used===false,"Accepted child cache boundary remains separate from strict outer callbacks");
  ok(child.scope.roots.length===roots,"Exceptional literal root count");
  const selected=child.scope.roots[0];
  eq(selected.x6,fourth?[0,1,60,90,91,120]:[0,1,30,60,91,120],"Exact exceptional selected X6");
  eq(selected.before_o5,fourth?[4,30,31,33,62]:[4,31,33,62,90],"Exact exceptional actual O5");
  ok(selected.reply_O6===20,"Exceptional actual O6");
  eq(selected.after_o6,fourth?[4,20,30,31,33,62]:[4,20,31,33,62,90],"Exact exceptional issued O set");
  if(fourth){
   ok(child.runtime_counter_H8_interfaces===111&&child.statistics.counter_immediate_OWIN===110&&child.statistics.forced_pure_handoffs===1,"Exact accepted fourth counter domain");
   for(const k of ["literal_H6_start_checked","all_counter_H8_interfaces_replayed","forced_handoff_identity_preserved","actual_counter_OWIN_checked"])ok(child[k]===true,"Accepted fourth semantic guard "+k);
  }else ok(child.all_three_H6_starts_checked===true,"Accepted three-book source");
 }else{
  ok(child.child_certificates_replayed===false,"Completed child payload premise");
  for(const k of ["all_child_payload_identities_preserved","ordinary_terminal_timing_checked","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception"])ok(child[k]===true,"Accepted child semantic guard");
  if(role==="o30"){
   ok(child.format==="O30-H6-2552-COMPLETE-V1"&&child.complete_source===true&&child.runtime_H6_starts===2552&&child.runtime_X7_interfaces===288376&&child.max_start_remaining===3,"Accepted original2552 O30 receipt");
   ok(child.child_validity_inherited_from_completed_receipts===true&&child.issued_state_and_descendant_mutations_rejected===true,"Accepted O30 semantic closure");
   eq(child.frame,{base_x:[0,1,60,120],before_o5:[4,31,33,62,91],selected_O6:30,global_base_x:[0,1,120],global_raw_positions:260130,local_pair_positions:6555,selected_H6_roots:2552},"Exact original2552 frame");
  }else{
   ok(role==="narrow90"&&child.format==="NARROW90-ORDINARY-H6-COMPLETE-V1"&&child.runtime_H6_starts===114&&child.runtime_X7_interfaces===12882&&child.direct_interfaces===12880&&child.finite_interfaces===2&&child.finite_callbacks_checked===222&&child.max_start_remaining===2,"Accepted narrow90 receipt");
   ok(child.child_validity_inherited_from_completed_receipt===true&&child.mutated_legacy_payload_rejected===true,"Accepted narrow90 semantic closure");
   eq(child.frame,{admitted_H6:114,base_x6:[0,1,30,60,120],before_o5:[4,31,33,62,91],child_H7:6441,each_child_multiplicity:2,legal_X7_interfaces:12882,local_H6_only:true,raw_H6:115,reply_o6:90,whole_H6_router_complete:false},"Exact narrow90 canonical frame");
  }
 }
 if(role!=="narrow90"){
  const p=dep.default_descriptor;ok(u.object(p)&&p.path===item.prefix+"/complete.json","Child default descriptor path");eq(pin(refs[role+"_default"]),part(p),"Accepted descriptor raw bytes");
  const d=parse(refs[role+"_default"]);keys(d,["format","root","authority","verified"],"Child descriptor fields");
  const format={o30:"O30-H6-2552-DEFAULT-V1",exceptional3:"EXCEPTIONAL-H5-ADAPTIVE3-DEFAULT-V1",exceptional4:"EXCEPTIONAL-H5-ADAPTIVE4-DEFAULT-V1"}[role];
  ok(d.format===format&&d.root.startsWith(item.prefix+"/runs/")&&dep.receipt.path===d.root+"/verified.json","Child completed root");
  eq(d.authority,part(dep.authority),"Child default authority");eq(d.verified,part(dep.receipt),"Child default receipt");expected=merge(expected,{[p.path]:part(p)});
 }else ok(dep.default_descriptor===null&&dep.receipt.path===item.prefix+"/verified.json","Narrow90 default shape");
 eq(boundary,expected,"Exact receipt-to-default child closure");
}
const childUnion=merge(...ROLES.map(role=>boundaries[role]));ok(Object.keys(childUnion).length===399,"399 exact completed-child union");
const needed=merge(childUnion,map(a.code),Object.fromEntries(ROLES.map(role=>[a.providers[role].dependency.path,part(a.providers[role].dependency)])),{[a.expected_geometry.path]:G,[a.expected_fixture_plan.path]:F});eq(staticInputs,needed,"Exact static union with no extra or missing premises");
eq(a.existing_files,Object.keys(childUnion).sort(),"All inherited paths");eq(a.new_files,Object.keys(needed).filter(n=>!Object.hasOwn(childUnion,n)).sort(),"All new own paths");
const initial=merge(staticInputs,{[P+"/authority.json"]:A});ok(Object.keys(initial).length===413,"413 initial inputs");
ok(geo.format==="H5-30-90-PAIR2-GEOMETRY-V1"&&plan.format==="H5-30-90-PAIR2-FIXTURE-PLAN-V1","Exact pre-output formats");eq(geo.frame,frame,"Geometry frame");eq(plan.frame,frame,"Fixture frame");
ok(geo.H5_starts===2&&geo.X6_interfaces===230&&geo.geometric_X7_interfaces===25990&&geo.distinct_H6_children===230&&geo.lines===109&&geo.max_start_remaining===115&&geo.rank_after_first_O6===113&&geo.rank_semantics==="actual_free_cells","Complete geometric census and actual outer ranks");
const ROLE_COUNTS={o30:114,narrow90:114,exceptional3:1,exceptional4:1},NEXT_ROLES={direct:12880,narrow:2,narrow90_direct:12880,narrow90_finite:2,exceptional3_direct:113,exceptional4_direct:112,exceptional4_counter:1};
eq(geo.child_roles,ROLE_COUNTS,"Exact first role counts");eq(geo.next_roles,NEXT_ROLES,"Exact next role counts");eq(geo.child_rank_semantics,CHILD_RANKS,"Separate child rank semantics");eq(geo.child_max_remaining,CHILD_MAX,"Separate child rank bounds");
ok(geo.retimed_provider_starts===228&&geo.exceptional_provider_starts===2&&geo.canonical_reply_not_exposed===true&&geo.actual_and_canonical_child_boards_equal===true,"Exact retimed first handoff contract");
const SELECTED=[30,90],BATCH_MOVES=[30,30,30,30,30,30,90,90,90,90,90,90,90,90,90,90,90,90],PHASES=["geometry","runtime",...Array.from({length:18},(_,i)=>"fixtures"+String(i).padStart(3,"0")),"guards","aggregate"],RESULTS=PHASES.filter(p=>p!=="aggregate").map(p=>p+".json");
eq(geo.start_rows,[[30,[0,1,30,60,120],90],[90,[0,1,60,90,120],30]],"Exact actual O5 starts");
const board=Array.from({length:125},(_,i)=>i),canonicalBefore=[4,31,33,62,91],narrowVars=board.filter(p=>![0,1,30,60,120,4,31,33,62,91,90].includes(p)),globalVars=board.filter(p=>![0,1,120,...canonicalBefore].includes(p));
const firstExpected=[];
for(const H5 of SELECTED){
 const O5=H5===30?90:30,x5=[...frame.base_x,H5].sort((a,b)=>a-b),o5=[...frame.before_o4,O5].sort((a,b)=>a-b);
 for(const X6 of board.filter(p=>!x5.includes(p)&&!o5.includes(p))){
  const exceptional=X6===91,role=exceptional?(H5===30?"exceptional3":"exceptional4"):(H5===30?"narrow90":"o30"),q=exceptional?20:91,cq=exceptional?20:O5;
  const x6=[...x5,X6].sort((a,b)=>a-b),rs=x6.filter(p=>![0,1,120].includes(p)).map(p=>globalVars.indexOf(p)).sort((a,b)=>a-b);
  const index=exceptional?0:role==="narrow90"?narrowVars.indexOf(X6):rs[0]+rs[1]*(rs[1]-1)/2+rs[2]*(rs[2]-1)*(rs[2]-2)/6;
  const canonical=exceptional?o5:canonicalBefore;
  eq([...o5,q].sort((a,b)=>a-b),[...canonical,cq].sort((a,b)=>a-b),"Actual and provider O sets exactly equal");
  ok(Number.isInteger(index)&&index>=0&&!x6.includes(q)&&!o5.includes(q),"Exact provider index and actual O6");
  firstExpected.push([H5,X6,index,role,q,113,CHILD_MAX[role],CHILD_RANKS[role],cq]);
 }
}
eq(geo.first_interfaces,firstExpected,"All230 literal actual/canonical handoff identities");eq(digest(firstExpected),geo.first_interface_sha256,"First handoff digest");sha(geo.second_interface_sha256,"Independent geometric next-interface digest");
for(const selected of SELECTED)eq([...new Set(geo.first_interfaces.filter(row=>row[0]===selected).map(row=>row[3]))].sort(),(selected===30?["narrow90","exceptional3"]:["o30","exceptional4"]).sort(),"Exact per-root constructor role set");
ok(plan.ordinary_fixture_count===351&&Array.isArray(plan.rows)&&plan.rows.length===351&&plan.fixed_OWIN_on_prefix===112&&plan.DRAW_eligible===239&&plan.finite_fixture_count===10&&plan.first_branch_fixture_count===230&&plan.exceptional_counter_fixture_count===111&&plan.all_first_X6_branches_covered===true&&plan.all_fourth_counter_X8_prefixes_covered===true&&plan.pure_certificates_replayed===false,"Exactly351 complete ordinary fixtures");
eq(plan.scenario_counts,{first_branch:230,finite_highest:4,finite_lowest:4,finite_OWIN:2,exceptional_OWIN:110,exceptional_forced:1},"Exact scenario coverage");
eq(plan.fixture_batches.map(b=>[b.number,b.H5_move,b.phase,b.ordinary_fixture_count,b.fixed_OWIN]),[[0,30,"fixtures000",20,0],[1,30,"fixtures001",20,0],[2,30,"fixtures002",20,0],[3,30,"fixtures003",20,0],[4,30,"fixtures004",20,0],[5,30,"fixtures005",19,0],[6,90,"fixtures006",20,1],[7,90,"fixtures007",20,0],[8,90,"fixtures008",20,0],[9,90,"fixtures009",20,0],[10,90,"fixtures010",20,14],[11,90,"fixtures011",20,20],[12,90,"fixtures012",20,20],[13,90,"fixtures013",20,20],[14,90,"fixtures014",20,20],[15,90,"fixtures015",20,16],[16,90,"fixtures016",20,1],[17,90,"fixtures017",12,0]],"Eighteen fixed batches no larger than20");
eq(plan.fixture_batches.flatMap(b=>b.row_ids),Array.from({length:351},(_,i)=>i),"Complete contiguous fixture partition");
eq(a.resource_plan,{"aggregate_RSS_admission_kib":245760,"durable_limits":{"max_file_bytes":4194304,"max_files":64,"max_gzip_bytes":4194304,"max_objects":64,"max_raw_bytes":16777216,"max_stdout_bytes":8388608},"expected_text_exports":49,"fixture_batches":18,"internal_seconds":{"aggregate":600,"fixtures000":600,"fixtures001":600,"fixtures002":600,"fixtures003":600,"fixtures004":600,"fixtures005":600,"fixtures006":600,"fixtures007":600,"fixtures008":600,"fixtures009":600,"fixtures010":600,"fixtures011":600,"fixtures012":600,"fixtures013":600,"fixtures014":600,"fixtures015":600,"fixtures016":600,"fixtures017":600,"geometry":600,"guards":1200,"runtime":1200},"maximum_X_callbacks_per_fixture":58,"maximum_fixtures_per_batch":20,"native_or_child_certificate_replays":0,"ordinary_fixture_count":351,"overall_seconds":7200,"parent_watchdogs":{"aggregate":630,"fixtures000":630,"fixtures001":630,"fixtures002":630,"fixtures003":630,"fixtures004":630,"fixtures005":630,"fixtures006":630,"fixtures007":630,"fixtures008":630,"fixtures009":630,"fixtures010":630,"fixtures011":630,"fixtures012":630,"fixtures013":630,"fixtures014":630,"fixtures015":630,"fixtures016":630,"fixtures017":630,"geometry":630,"guards":1230,"runtime":1230},"part_bytes":1048576,"phases":["geometry","runtime","fixtures000","fixtures001","fixtures002","fixtures003","fixtures004","fixtures005","fixtures006","fixtures007","fixtures008","fixtures009","fixtures010","fixtures011","fixtures012","fixtures013","fixtures014","fixtures015","fixtures016","fixtures017","guards","aggregate"],"public_lookup":"strict authenticated union on every valid callback","verifier_public_cache_used":false},"Exact producer resource/cache contract");
ok(typeof refs.source_binding==="string"&&bytes(refs.source_binding).length<=4096,"Bounded external source binding");
const b=parse(refs.source_binding);keys(b,["format","source","authority","output","source_outputs_read"],"Exact external binding");
ok(b.format==="H5-30-90-PAIR2-SOURCE-BINDING-V1"&&b.source_outputs_read===false,"Metadata frozen before outputs");eq(b.authority,A,"Binding authority");
const S=b.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Exact source fields");
for(const k of ["run_id","job_id","run_attempt"])integer(S[k],1,Number.MAX_SAFE_INTEGER,"Numeric original source ID");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===".github/workflows/h5_30_90_pair_controller002.yml","Original workflow/head");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(b.output,OUT,"Exact output directory");for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed original "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="H5-30-90-PAIR2-STREAMED-FILES-V1"&&t.sourceCompletionAccepted===false,"Frozen transport handoff");eq(t.source,S,"Transport original identity");eq(t.sourceBinding,pin(refs.source_binding),"Transport binding raw identity");eq(t.sourceJobSuccess,success,"Observed job success");
u.pinShape(t.original_log,16*M);integer(t.original_log.bytes,0,16*M,"Original log bounds");
const baseline={format:"H5-30-90-PAIR2-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),authority:A,source_job_success:success,sourceCompletionAccepted:false,complete_source:false,complete_local_H5_controller:false,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,python_or_native_execution:false,child_certificate_replay:false,original_log:part(t.original_log)};
const diagnostics=[];if(!success)diagnostics.push("original_job_not_success");if(!t.hasManifest)diagnostics.push("no_manifest");if(!t.manifestClaimsComplete)diagnostics.push("manifest_not_complete");if(!t.allFilesHashChecked)diagnostics.push("original_files_incomplete");if(t.missingFiles.length)diagnostics.push("missing_original_files");if(t.unreferencedObjects.length)diagnostics.push("unreferenced_original_objects");
if(diagnostics.length)return{...baseline,status:"RECOVERED_DIAGNOSTICS_ONLY",diagnostics,verified_files:Object.keys(t.filePins).length};
const names=[...RESULTS,...PHASES.map(n=>n+".log"),"verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json"].map(n=>OUT+"/"+n).concat(P+"/complete.json").sort();
ok(names.length===49,"Exactly49 complete outputs");eq(Object.keys(t.filePins).sort(),names,"All49 original files");eq(Object.keys(t.captured).sort(),names,"All49 raw UTF8 captures");eq(t.binaryBase64,{},"No binary outputs");eq(t.binarySummaries,{},"No binary summaries");
for(const n of names){ok(typeof t.captured[n]==="string","Original text preserved");eq(pin(t.captured[n]),t.filePins[n],"Every original complete-file hash");}
ok(t.manifest.value.complete_source===true&&t.manifest.value.complete_local_H5_controller===true&&t.manifest.value.validation_error===null,"Complete manifest flags");eq(t.manifest.value.authority,A,"Manifest authority");eq(t.manifest.value.frame,frame,"Manifest frame");
const read=n=>parse(t.captured[n==="complete.json"?P+"/complete.json":OUT+"/"+n]);
function checkLoaded(row){const names=row.loaded_repository_python;ok(Array.isArray(names)&&names.length>0,"Actual loaded repository modules");eq(names,[...new Set(names)].sort(),"Unique sorted loaded modules");ok(names.every(n=>typeof n==="string"&&n.endsWith(".py")&&Object.hasOwn(initial,n)),"All actual modules within initial union");
for(const n of ["verify.py","source.py","common.py","domains.py"])ok(names.includes(P+"/"+n),"Own runtime module loaded");for(const role of ROLES)ok(names.includes(childPrefixes[role]+"/source.py"),"Actual completed child module loaded");}
const gg=read("geometry.json"),rr=read("runtime.json"),batches=Array.from({length:18},(_,v)=>read("fixtures"+String(v).padStart(3,"0")+".json")),guard=read("guards.json");
for(const row of [gg,rr,...batches,guard]){eq(row.proof_inputs,initial,"Every phase authenticates initial union");checkLoaded(row);}
eq(gg,{...geo,proof_inputs:initial,loaded_repository_python:gg.loaded_repository_python},"Exact independently derived geometry output");
eq(rr,{format:"H5-30-90-PAIR2-RUNTIME-V1",frame,runtime_H5_starts:2,runtime_X6_interfaces:230,role_handoffs:ROLE_COUNTS,first_interfaces:geo.first_interfaces,first_interface_sha256:geo.first_interface_sha256,opaque_H6_payloads:230,retimed_provider_starts:228,exceptional_provider_starts:2,rank_semantics:"actual_free_cells",max_start_remaining:115,rank_after_first_O6:113,child_rank_semantics:CHILD_RANKS,child_max_remaining:CHILD_MAX,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,exceptional_book_identity_checked:true,retimed_provider_replies_checked:true,canonical_actual_child_boards_equal:true,all_start_boards_and_O5_legal:true,all_legal_X6_interfaces_checked:true,all_earlier_terminals_checked:true,all_child_payload_identities_preserved:true,inherited_policy_methods_unchanged:true,ordinary_terminal_timing_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,adoption_observer_calls_original_method_unchanged:true,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:rr.loaded_repository_python},"Exact230 runtime handoffs and retimed rank semantics");
const plays=[];
for(let j=0;j<18;j++){
 const selected=BATCH_MOVES[j],fx=batches[j],batch=plan.fixture_batches[j],ids=batch.row_ids;
 integer(ids.length,1,20,"Bounded fixture process");
 eq(fx.fixture_batch_number,j,"Fixture batch number");eq(fx.fixture_H5_move,selected,"Fixture batch H5 move");eq(fx.fixture_ids,ids,"Exact fixture batch IDs");
 ok(Array.isArray(fx.ordinary_fixtures)&&fx.ordinary_fixtures.length===ids.length,"Exact fixtures per process");eq(fx.ordinary_fixtures.map(p=>p.id),ids,"Batch fixture record order");plays.push(...fx.ordinary_fixtures);
}ok(plays.length===351,"351 complete ordinary fixtures");
const L=[],B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]);
for(let p=0;p<125;p++)for(let q=p+1;q<125;q++){const delta=C[q].map((v,j)=>(v-C[p][j])/4);if(delta.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[p][0]+k*delta[0])+5*(C[p][1]+k*delta[1])+C[p][2]+k*delta[2]));}ok(L.length===109,"Independent terminal lines");
const won=s=>L.some(l=>l.every(p=>s.has(p)));
function cells(v,m){ok(Array.isArray(v)&&v.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&same(v,[...new Set(v)].sort((a,b)=>a-b)),m);return new Set(v);}
let Xcallbacks=0,Oreplies=0,adoptions=0;const kinds={},roles=Object.fromEntries(ROLES.map(r=>[r,0])),scenarios={};
const first=new Map(geo.first_interfaces.map(row=>[row[0]+":"+row[1],row])),firstBranches=new Set();
for(let i=0;i<351;i++){
 const v=plays[i],p=plan.rows[i];keys(v,["id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index","native_child_index","scenario","prefix_X_moves","finite_entry_pin","X_callbacks","O_replies","result","final_x","final_o","opaque_child_adoptions","steps_sha256","rank_semantics","child_rank_semantics","observed_prefix_O_replies","observed_prefix_child_kinds","observed_prefix_child_ranks"],"Exact fixture record fields");
 for(const k of ["id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index","native_child_index","scenario","prefix_X_moves","finite_entry_pin"])eq(v[k],p[k],"Exact planned fixture "+k);
 ok(v.rank_semantics==="actual_free_cells"&&v.child_rank_semantics===CHILD_RANKS[v.role],"Outer and child rank semantics stay separate");
 integer(v.X_callbacks,p.prefix_X_moves.length,58,"Finite ordinary board bound");integer(v.O_replies,0,58,"Ordinary O replies");eq(v.opaque_child_adoptions,v.O_replies,"Every actual O reply adopts exact child");sha(v.steps_sha256,"Producer-checked ordinary path hash");
 const x=cells(v.final_x,"Final X cells"),o=cells(v.final_o,"Final O cells"),firstRow=first.get(v.H5_move+":"+v.X6_move),actualO5=v.H5_move===30?90:30;
 ok(firstRow&&firstRow[2]===v.first_child_index&&firstRow[3]===v.role&&v.prefix_X_moves[0]===v.X6_move,"Exact planned first route identity");
 ok([...x].every(p=>!o.has(p))&&!won(x),"Disjoint nonwinning final X");
 ok([...frame.base_x,v.H5_move,...v.prefix_X_moves].every(p=>x.has(p))&&[...frame.before_o4,actualO5,firstRow[4]].every(p=>o.has(p)),"Final board extends exact actual X5/prefix/O5/O6 history");
 const replies=v.observed_prefix_O_replies,ranks=v.observed_prefix_child_ranks,childKinds=v.observed_prefix_child_kinds,prefix=v.prefix_X_moves,finitePrefix=v.scenario.startsWith("finite_"),counterPrefix=v.scenario.startsWith("exceptional_"),early=["exceptional3","exceptional4"].includes(v.role);
 ok(Array.isArray(replies)&&Array.isArray(ranks)&&Array.isArray(childKinds)&&replies.length===prefix.length&&ranks.length===prefix.length&&childKinds.length===prefix.length,"Complete observed actual prefix");
 ok(replies[0]===firstRow[4]&&ranks[0]===CHILD_MAX[v.role]&&childKinds[0]===(early?"start":"_Wait"),"Exact issued first state and actual reply");
 if(p.expected_prefix_O_replies.length){eq(replies,p.expected_prefix_O_replies,"Exact finite/counter actual replies");eq(ranks,p.expected_child_rank_path,"Exact separate child rank path");}else ok(v.scenario==="first_branch","Only first-branch suffix is producer observed");
 if(p.expected_child_kinds.length)eq(childKinds,p.expected_child_kinds,"Exact fourth pending and forced child kinds");
 const xx=new Set([...frame.base_x,v.H5_move]),oo=new Set([...frame.before_o4,actualO5]);
 for(let k=0;k<prefix.length;k++){
  const xp=prefix[k],q=replies[k];ok(!won(xx)&&!won(oo)&&!xx.has(xp)&&!oo.has(xp),"Prefix begins before terminal and legal X");
  xx.add(xp);ok(!won(xx)&&Number.isInteger(q)&&q>=0&&q<125&&!xx.has(q)&&!oo.has(q),"Actual X before legal O");oo.add(q);
  const terminal=won(oo);ok(!terminal||k===prefix.length-1,"No callback after actual OWIN");
  integer(ranks[k],0,CHILD_MAX[v.role],"Separate provider rank bound");
  if(early){
   eq(ranks[k],terminal?0:125-xx.size-oo.size,"Exceptional actual child free-cell rank");
   const kind=k===0?"start":terminal?"OWIN":v.role==="exceptional4"&&k===1&&xp===93?"pending":"single";eq(childKinds[k],kind,"Exact exceptional issued state kind");
  }else{
   eq(childKinds[k],k===0?"_Wait":terminal?"_Terminal":"_Continuation","Exact canonical provider state kind");
   if(k===1)eq(ranks[k],terminal?0:v.H7_role==="narrow90_finite"?1:v.H7_role==="narrow"?2:0,"Actual first provider reply stage");
  }
  if(!terminal)ok(125-xx.size-oo.size===115-2*(k+1),"Outer rank follows actual board cardinality");
  else ok(v.result==="OWIN"&&v.X_callbacks===prefix.length,"Actual prefix win stops the full play immediately");
 }
 ok([...oo].every(q=>o.has(q)),"Final O extends every actual observed prefix reply");
 if(p.expected_terminal_on_prefix==="OWIN")ok(won(oo)&&v.result==="OWIN"&&v.X_callbacks===prefix.length,"Exact planned actual OWIN callback");
 if(p.expected_terminal_on_prefix==="CONTINUE")ok(!won(oo)&&v.X_callbacks>prefix.length,"Pinned live child must continue");
 if(finitePrefix){
  ok(v.finite_entry_pin!==null&&["narrow90_finite","narrow"].includes(v.H7_role),"Exact two finite policies");
  const entry=geo.finite_entries[v.role==="narrow90"?"narrow90/14":"o30/narrow/4022"];eq(v.finite_entry_pin,entry.entry_pin,"Exact finite policy entry pin");
  eq(ranks,v.role==="narrow90"?[2,1,0]:v.scenario==="finite_OWIN"?[3,2,0]:[3,2,1,0],"Finite provider reaches0 while outer remains live or actually wins");
 }else ok(v.finite_entry_pin===null,"Nonfinite policy pin absent");
 if(counterPrefix){
  const forced=prefix[2]===34;
  ok(v.role==="exceptional4"&&v.H5_move===90&&v.X6_move===91&&prefix.length===3&&prefix[1]===93&&v.H7_role==="exceptional4_counter"&&v.child_H7_index===null,"Exact fourth counter fixture scope");
  eq(replies,[20,32,forced?41:34],"Exact fourth ordinary replies");
  eq(ranks,[113,111,forced?109:0],"Exact forced109 or actual terminal0");
  ok(v.scenario===(forced?"exceptional_forced":"exceptional_OWIN"),"Exact fourth terminal branch");
 }else if(!finitePrefix){ok(v.scenario==="first_branch"&&prefix.length===2,"Exact all-first-branches fixture scope");const key=v.H5_move+":"+v.X6_move;ok(!firstBranches.has(key),"Unique first-branch fixture");firstBranches.add(key);}
 ok(x.size===5+v.X_callbacks&&o.size===5+v.O_replies,"One actual mark per callback/reply");
 if(v.result==="DRAW")ok(v.X_callbacks===58&&v.O_replies===57&&x.size===63&&o.size===62&&x.size+o.size===125&&!won(o),"Full nonwinning ordinary DRAW geometry");
 else ok(v.result==="OWIN"&&v.O_replies===v.X_callbacks&&x.size===o.size&&won(o)&&v.X_callbacks<=57,"Actual ordinary OWIN geometry");
 Xcallbacks+=v.X_callbacks;Oreplies+=v.O_replies;adoptions+=v.opaque_child_adoptions;kinds[v.result]=(kinds[v.result]||0)+1;roles[v.role]++;scenarios[v.scenario]=(scenarios[v.scenario]||0)+1;
}
eq(roles,{o30:120,narrow90:118,exceptional3:1,exceptional4:112},"All exact provider fixture counts");eq(scenarios,plan.scenario_counts,"Every planned scenario accounted");eq([...firstBranches].sort(),[...first.keys()].sort(),"All230 first branches exercised");
const terminalKinds=Object.keys(kinds).sort(),fixtureHash=digest(plays),finitePlays=plays.filter(p=>p.scenario.startsWith("finite_")),finiteHash=digest(finitePlays),counterPlays=plays.filter(p=>p.scenario.startsWith("exceptional_")),counterHash=digest(counterPlays);
ok(finitePlays.length===10&&counterPlays.length===111,"Exact finite and fourth counter fixture records");
const finiteRoutes=new Map(),routeKey=p=>[p.H5_move,p.X6_move,p.prefix_X_moves[1],p.H7_role,p.child_H7_index,p.native_child_index].join(":");
for(const p of finitePlays){const key=routeKey(p);if(!finiteRoutes.has(key))finiteRoutes.set(key,[]);finiteRoutes.get(key).push(p.scenario);}
eq([...finiteRoutes.keys()].sort(),geo.finite_route_instances.map(p=>[p.H5_move,p.X6_move,p.X7_move,p.H7_role,p.child_H7_index,p.native_child_index].join(":")).sort(),"All four exact finite routes including both orders");
ok(finiteRoutes.size===4,"Four finite route instances");for(const[key,cases]of finiteRoutes)eq(cases.slice().sort(),(key.startsWith("30:")?["finite_highest","finite_lowest"]:["finite_OWIN","finite_highest","finite_lowest"]).sort(),"Exact reachable finite behaviors per route");
eq([...new Set(finitePlays.map(p=>p.native_child_index))].sort((a,b)=>a-b),[14,4022],"Two exact native finite indices");
const counterFree=B.filter(p=>![0,1,60,90,91,93,120,4,20,30,31,32,33,62].includes(p));
eq(counterPlays.map(p=>p.prefix_X_moves[2]).sort((a,b)=>a-b),counterFree,"Every111 fourth counter reply exactly once");
for(let j=0;j<18;j++){const selected=BATCH_MOVES[j],fx=batches[j],current=plan.fixture_batches[j].row_ids.map(i=>plays[i]);eq(fx,{format:"H5-30-90-PAIR2-FIXTURES-V1",frame,fixture_batch_number:j,fixture_H5_move:selected,fixture_ids:current.map(p=>p.id),ordinary_fixture_count:current.length,ordinary_fixtures:current,ordinary_terminal_kinds:[...new Set(current.map(p=>p.result))].sort(),fixture_transcript_sha256:digest(current),all_child_payload_identities_preserved:true,all_earlier_terminals_checked:true,ordinary_terminal_timing_checked:true,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,all_early_prefix_contracts_checked:true,all_reachable_finite_prefixes_checked:true,exceptional_book_identity_checked:true,full_board_DRAW_guard_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:fx.loaded_repository_python},"Exact ordinary fixture batch accounting");}
eq(guard,{format:"H5-30-90-PAIR2-GUARDS-V1",frame,outside_start_rejections:115,mutations_rejected_before_public_access:60,issued_state_and_descendant_mutations_rejected:true,early_state_projections_checked:2,early_virtual_descendant_seals_checked:true,exceptional_book_identity_checked:true,finite_payload_states_checked:6,retimed_provider_reply_rejections:6,retimed_provider_replies_checked:true,canonical_actual_child_boards_equal:true,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,closed_foreign_and_fabricated_states_rejected:true,ordinary_terminal_states_rejected:true,premature_DRAW_rejected:true,premature_DRAW_child_roles:ROLES.slice().sort(),premature_DRAW_projections_checked:4,full_board_DRAW_guard_checked:true,synthetic_full_pass_rank:[1,0],synthetic_transition_guards_are_not_certificate_premises:true,X_before_O_positive_guard_checked:true,nested_runtime_exception_restored:true,runtime_restored_after_nested_exception:true,unbound_repository_module_rejected:true,all_role_hooks_authenticated:true,inherited_policy_methods_unchanged:true,strict_public_hook_exercised:true,completed_children_required_in_verifier:true,proof_inputs:initial,loaded_repository_python:guard.loaded_repository_python},"Exact60 state mutations,6 retiming rejections and ordinary guards");
const driver=read("driver_report.json");
keys(driver,["format","frame","complete_source","complete_local_H5_controller","whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance","phases","artifact_downloads","candidate_validity_inherited","child_validity_inherited_from_completed_receipts","failed","seconds","all_managed_children_stopped_before_export","unreaped_children"],"Exact completed driver fields");
ok(driver.format==="H5-30-90-PAIR2-DRIVER-V1"&&driver.failed===false&&driver.complete_source===true&&driver.complete_local_H5_controller===true,"Successful original driver");eq(driver.frame,frame,"Driver exact frame");
ok(driver.artifact_downloads===0&&driver.candidate_validity_inherited===false&&driver.child_validity_inherited_from_completed_receipts===true,"Completed child-only inheritance");
for(const k of ["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(driver[k]===false,"Driver local scope");
ok(driver.all_managed_children_stopped_before_export===true,"Managed children stopped");eq(driver.unreaped_children,[],"No unreaped children");eq(driver.phases.map(p=>p.name),PHASES,"Twenty-two successful isolated phases");finite(driver.seconds,0,7300,"Original driver elapsed bound");
let checkout=null,python=null,phaseSeconds=0;
for(const p of driver.phases){
 keys(p,["name","argv","limit_seconds","returncode","seconds","log"],"Exact normal process record");ok(p.returncode===0,"Original phase succeeded");const cap=p.name==="runtime"||p.name==="guards"?1230:630;finite(p.limit_seconds,Number.MIN_VALUE,cap,"Exact process deadline");finite(p.seconds,0,cap+30,"Process elapsed bound");phaseSeconds+=p.seconds;eq(p.log,t.filePins[OUT+"/"+p.name+".log"],"Exact original process log");
 ok(Array.isArray(p.argv)&&p.argv.length===10&&p.argv.every(v=>typeof v==="string")&&p.argv[1]==="-B"&&p.argv[2]==="-u"&&p.argv[3].endsWith("/"+P+"/verify.py"),"Exact private verifier invocation");
 const root=p.argv[3].slice(0,-(P+"/verify.py").length);ok(root.startsWith("/")&&root.endsWith("/")&&p.argv[0].startsWith("/"),"Absolute interpreter and checkout");if(checkout===null){checkout=root;python=p.argv[0];}eq(root,checkout,"Single original checkout");eq(p.argv[0],python,"Single private interpreter");eq(p.argv.slice(4),["--authority-sha256",A.sha256,"--output",checkout+OUT,"--phase",p.name],"Exact phase authority/output arguments");
}
ok(phaseSeconds<=driver.seconds+0.5,"Managed phases fit original driver interval");
eq(read("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real-signal registration/wait cleanup preflight");
const outputs=Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])),receiptInputs=merge(initial,outputs);ok(Object.keys(receiptInputs).length===434,"434 receipt inputs");
const flags=["all_start_boards_and_O5_legal","all_legal_X6_interfaces_checked","all_earlier_terminals_checked","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception","completed_children_required_in_verifier","ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected","all_role_hooks_authenticated","full_board_DRAW_guard_checked","fresh_explicit_and_default_constructors_checked","actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked","early_virtual_descendant_seals_checked","exceptional_book_identity_checked","all_reachable_finite_prefixes_checked","sequential_closed_family_disposal_checked","failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation","retimed_provider_replies_checked","canonical_actual_child_boards_equal"];
const verified={format:"H5-30-90-PAIR2-COMPLETE-V1",complete_source:true,complete_local_H5_controller:true,frame,runtime_H5_starts:2,runtime_X6_interfaces:230,role_handoffs:ROLE_COUNTS,retimed_provider_starts:228,exceptional_provider_starts:2,rank_semantics:"actual_free_cells",max_start_remaining:115,child_rank_semantics:CHILD_RANKS,geometric_X7_interfaces:25990,next_roles:NEXT_ROLES,ordinary_fixture_count:351,ordinary_fixtures:plays,ordinary_terminal_kinds:terminalKinds,fixture_batches:18,fixture_batch_H5_moves:BATCH_MOVES,fixture_batch_sha256:batches.map(fx=>fx.fixture_transcript_sha256),first_branch_fixture_count:230,finite_fixture_count:10,finite_route_instances:4,finite_native_indices:[14,4022],finite_fixture_transcript_sha256:finiteHash,exceptional_counter_fixture_count:111,exceptional_counter_OWIN_prefixes:110,exceptional_forced_handoff_prefixes:1,counter_fixture_transcript_sha256:counterHash,first_interface_sha256:geo.first_interface_sha256,second_interface_sha256:geo.second_interface_sha256,fixture_transcript_sha256:fixtureHash,opaque_H6_payloads:230,outside_start_rejections:115,mutation_rejection_count:60,early_state_projections_checked:2,finite_payload_states_checked:6,retimed_provider_reply_rejections:6,synthetic_full_pass_rank:[1,0],synthetic_transition_guards_are_not_certificate_premises:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,completed_child_inputs:boundaries,gate_outputs:outputs,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:receiptInputs,...Object.fromEntries(flags.map(k=>[k,true]))};
eq(read("verified.json"),verified,"Exact complete ordinary H5 receipt");
const verifiedPin=t.filePins[OUT+"/verified.json"],explicit=merge(receiptInputs,{[OUT+"/verified.json"]:verifiedPin});ok(Object.keys(explicit).length===435,"435 explicit-constructor inputs");
eq(read("complete.json"),{format:"H5-30-90-PAIR2-DEFAULT-V1",root:OUT,authority:A,verified:verifiedPin},"Original no-argument default descriptor");
const defaults=merge(explicit,{[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===436,"436 no-argument default inputs");
eq(read("default_contract.json"),{format:"H5-30-90-PAIR2-DEFAULT-CONTRACT-V1",frame,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,rank_semantics:"actual_free_cells",max_start_remaining:115,child_rank_semantics:CHILD_RANKS,all_H5_roots_and_child_roles_checked:true,strict_public_hook_exercised:true,failed_constructor_probe_disposal_checked:true,aggregate_reduction_without_live_family:true,phase_envelopes_released_after_validation:true,proof_inputs:defaults},"Fresh actual explicit and default constructors");
const perf=read("performance.json");keys(perf,["rss_kib","fresh_explicit_and_no_argument_defaults_passed","initial_proof_inputs","proof_inputs","explicit_proof_inputs","default_proof_inputs"],"Exact performance fields");integer(perf.rss_kib,1,245760,"Observed RSS bound");
ok(perf.fresh_explicit_and_no_argument_defaults_passed===true&&perf.initial_proof_inputs===413&&perf.proof_inputs===434&&perf.explicit_proof_inputs===435&&perf.default_proof_inputs===436,"Fresh default boundary performance");
const s=t.objectSummary;integer(s.unique_objects,1,64,"Object cap");integer(s.unique_gzip_bytes,1,4*M,"Compressed cap");eq(s.raw_objects_checked,s.unique_objects,"Every gzip object checked");eq(s.verified_raw_file_bytes,names.reduce((n,k)=>n+t.filePins[k].bytes,0),"Every original raw byte checked");ok(s.verified_raw_file_bytes<=16*M,"Raw output cap");eq(s.captured_metadata_bytes,s.verified_raw_file_bytes,"Every UTF8 byte retained");eq(s.captured_binary_bytes,0,"No binary output bytes");eq(s.unique_objects,t.manifest.value.objects,"Manifest exact object count");eq(t.manifest.value.raw_file_count,49,"Manifest exact file count");
return{...baseline,status:"ACCEPT_COMPLETE_PRODUCER_H5_CONTROLLER",sourceCompletionAccepted:true,complete_source:true,complete_local_H5_controller:true,H5_roots:2,selected_X5:SELECTED,selected_O5:[90,30],X6_interfaces:230,distinct_H6_children:230,role_handoffs:ROLE_COUNTS,retimed_provider_starts:228,exceptional_provider_starts:2,geometric_X7_interfaces:25990,geometric_next_roles:NEXT_ROLES,child_default_input_counts:{...COUNTS,union:399},ordinary_fixture_count:351,ordinary_fixture_results:kinds,fixture_batches:18,fixture_batch_H5_moves:BATCH_MOVES,fixture_batch_sha256:batches.map(fx=>fx.fixture_transcript_sha256),first_branch_fixture_count:230,finite_fixture_count:10,finite_route_instances:4,finite_native_indices:[14,4022],actual_OWIN_finite_fixture_count:2,finite_fixture_transcript_sha256:finiteHash,exceptional_counter_fixture_count:111,exceptional_counter_OWIN_prefixes:110,exceptional_forced_handoff_prefixes:1,counter_fixture_transcript_sha256:counterHash,ordinary_fixture_X_callbacks:Xcallbacks,ordinary_fixture_O_replies:Oreplies,ordinary_fixture_child_adoptions:adoptions,ordinary_terminal_kinds:terminalKinds,opaque_H6_payloads:230,rank_semantics:"actual_free_cells",max_start_remaining:115,rank_after_first_O6:113,child_rank_semantics:CHILD_RANKS,child_max_remaining:CHILD_MAX,mutation_rejections:60,outside_start_rejections:115,early_state_projections_checked:2,finite_payload_states_checked:6,retimed_provider_reply_rejections:6,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,first_interface_sha256:geo.first_interface_sha256,second_interface_sha256:geo.second_interface_sha256,fixture_transcript_sha256:fixtureHash,fullplay_paths:"producer_checked_and_cross_receipt_bound",static_input_count:412,initial_input_count:413,receipt_input_count:434,explicit_input_count:435,default_input_count:436,default_inputs:defaults,original_files:49,original_raw_bytes:s.verified_raw_file_bytes,original_gzip_objects:s.unique_objects,original_gzip_bytes:s.unique_gzip_bytes,restoration_manifest:part(t.manifest.pin),managed_phases:22,all_managed_children_stopped:true,seconds:driver.seconds,rss_kib:perf.rss_kib,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,exceptional_book_identity_checked:true,retimed_provider_replies_checked:true,canonical_actual_child_boards_equal:true,all_reachable_finite_prefixes_checked:true,sequential_closed_family_disposal_checked:true,failed_constructor_probe_disposal_checked:true,aggregate_reduction_without_live_family:true,phase_envelopes_released_after_validation:true};
}
