function checkH5Pair9294Recovery(t,u,refs,observed){
"use strict";
const M=1048576,P="exploration/recovered_second_frontier001/root_shared_early0_001/h5_pair92_94_controller001";
const A={bytes:291245,sha256:"457d4772b7b78745df0feb65732cab664303e626eaee822c7eb363303cf735e6"};
const G={bytes:14657,sha256:"f4e8bf393397b6710e5a8cb9e7dd49c77d4a453eda237d7acbfd6b2092b00c87"},F={bytes:17180,sha256:"eff806158c62abdc612ed97e7656d4ac7199b02857a482f0fc45fc8afa724528"};
const {ok,same,parse,bytes,encoded}=u,eq=(a,b,m)=>ok(same(a,b),m),pin=raw=>u.rawMeta(bytes(raw)),part=p=>({bytes:p.bytes,sha256:p.sha256});
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m);
const integer=(n,a,b,m)=>ok(Number.isSafeInteger(n)&&n>=a&&n<=b,m),finite=(n,a,b,m)=>ok(typeof n==="number"&&Number.isFinite(n)&&n>=a&&n<=b,m);
const sha=(v,m)=>ok(typeof v==="string"&&/^[0-9a-f]{64}$/.test(v),m),digest=v=>u.sha(bytes(encoded(v)));
function map(m){ok(u.object(m),"Input map");const r={};for(const[n,p]of Object.entries(m)){ok(n&&!n.startsWith("/")&&!n.includes("\\")&&!n.split("/").some(v=>!v||v==="."||v===".."),"Safe proof input path");u.pinShape(p,512*M);r[n]=part(p);}return r;}
function merge(...maps){const r={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(Object.hasOwn(r,n))eq(r[n],part(p),"Conflicting proof input");r[n]=part(p);}return r;}
keys(refs,["authority","expected_geometry","fixture_plan","o30_dependency","o30_receipt","o30_default","o30_3100_dependency","o30_3100_receipt","o30_3100_default","narrow90_dependency","narrow90_receipt","early92_dependency","early92_receipt","early92_default","early94_dependency","early94_receipt","early94_default","source_binding"],"Exact raw reference set");
eq(pin(refs.authority),A,"Frozen H5 authority");eq(pin(refs.expected_geometry),G,"Frozen independent geometry");eq(pin(refs.fixture_plan),F,"Frozen44-fixture plan");
const a=parse(refs.authority),geo=parse(refs.expected_geometry),plan=parse(refs.fixture_plan);
const frame={base_x:[0,1,60,120],before_o4:[4,31,33,62],selected_X5:[92,94],selected_O5:91,selected_H5_roots:2,legal_X6_interfaces:230,local_H5_only:true,rank_semantics:"actual_free_cells",max_start_remaining:115};
const ROLES=["o30","o30_3100","narrow90","early92","early94"],EARLY=["early92","early94"],COUNTS={o30:181,o30_3100:43,narrow90:2,early92:2,early94:2},BOUNDARIES={o30:337,o30_3100:391,narrow90:37,early92:43,early94:43},CHILD_RANKS={o30:3,o30_3100:3,narrow90:2,early92:113,early94:113},RANKS=Object.fromEntries(ROLES.map(r=>[r,EARLY.includes(r)?"actual_free_cells":"finite_stage_then_pure"]));
ok(a.format==="H5-PAIR92-94-AUTHORITY-V1"&&a.prefix===P&&a.basis==="d8eba27d1ade521d42e7c3c700f29db2eb403e62","Exact H5 authority identity");
eq(a.frame,frame,"Exact two H5 roots");
ok(a.bound_completed_children===true&&a.all_logical_inputs_present_before_execution===true&&a.execution_status==="pending_fresh_original_H5_gate","Frozen completed-child premises");
for(const k of ["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[k]===false,"Authority local-only scope");
eq(a.expected_input_counts,{static:508,initial:509,receipt:513,explicit:514,default:515},"Exact H5 closure counts");
eq(a.expected_child_boundary_counts,BOUNDARIES,"Exact accepted child boundaries");
const staticInputs=map(a.files);ok(Object.keys(staticInputs).length===508,"508 static inputs");
const ownNames=["__init__.py","common.py","delivery.py","domains.py","driver.py","source.py","verify.py"];
eq(Object.keys(a.code).sort(),ownNames.map(n=>P+"/"+n).sort(),"Seven own executable files");
for(const[n,p]of Object.entries(a.code))eq(staticInputs[n],part(p),"Exact own code premise");
eq(part(a.expected_geometry),G,"Geometry authority pin");eq(part(a.expected_fixture_plan),F,"Fixture authority pin");
ok(a.expected_geometry.path===P+"/preoutput/expected_geometry.json"&&a.expected_fixture_plan.path===P+"/preoutput/fixture_plan.json","Exact prepared metadata paths");
const dependencies={},childReceipts={},boundaries={},childPrefixes={o30:"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_subset2552_controller001",o30_3100:"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional3100_controller001",narrow90:"exploration/recovered_second_frontier001/root_shared_early0_001/narrow90_h6_adapter001",early92:"exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent92_source002",early94:"exploration/recovered_second_frontier001/root_shared_early0_001/earlier_parent94_source002"};
eq(Object.keys(a.providers).sort(),ROLES.slice().sort(),"Five exact providers");
for(const role of ROLES){
 const item=a.providers[role],raw=refs[role+"_dependency"],dep=parse(raw),child=parse(refs[role+"_receipt"]);dependencies[role]=dep;childReceipts[role]=child;
 keys(item,["prefix","module","code","dependency"],"Provider fields");ok(item.prefix===childPrefixes[role]&&item.module==="source","Provider path/entry");
 ok(item.dependency.path===P+"/dependencies/"+role+".json","Dependency exact path");eq(pin(raw),part(item.dependency),"Exact dependency raw bytes");eq(staticInputs[item.dependency.path],part(item.dependency),"Dependency static pin");
 keys(dep,["format","role","prefix","module","accepted_completed_source","authority","default_descriptor","receipt","proof_inputs"],"Completed premise fields");
 ok(dep.format==="H5-PAIR92-94-COMPLETED-H6-PREMISE-V1"&&dep.role===role&&dep.prefix===item.prefix&&dep.module==="source"&&dep.accepted_completed_source===true,"Exact accepted child premise");
 eq(pin(refs[role+"_receipt"]),part(dep.receipt),"Exact accepted child receipt raw bytes");
 ok(dep.authority.path===item.prefix+"/authority.json"&&dep.receipt.path.startsWith(item.prefix+"/"),"Child authority/receipt paths");
 const boundary=map(dep.proof_inputs);boundaries[role]=boundary;
 ok(Object.keys(boundary).length===BOUNDARIES[role],"Complete child default input count");
 eq(boundary[dep.authority.path],part(dep.authority),"Child authority in boundary");eq(boundary[dep.receipt.path],part(dep.receipt),"Child receipt in boundary");
 for(const[n,p]of Object.entries(item.code)){ok(n.startsWith(item.prefix+"/"),"Provider code namespace");eq(boundary[n],part(p),"Accepted provider code");eq(staticInputs[n],part(p),"Static provider code");}
 for(const n of ["__init__.py","common.py","domains.py","source.py"])ok(Object.hasOwn(item.code,item.prefix+"/"+n),"Required provider module");
 ok(child.complete_local_H6_controller===true,"Accepted completed H6 child");
 for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(child[k]===false,"Child scope");
 let defaultFormat=null,expected=merge(map(child.proof_inputs),{[dep.receipt.path]:part(dep.receipt)});
 if(EARLY.includes(role)){
  const v=role==="early92"?92:94,rows=v===92?104:111,canonical=v===92?100272:107497,mirror=v===92?133391:133562;
  ok(child.format==="EARLIER-PARENT"+v+"-EARLY104-COMPLETE-V1"&&child.complete_source===true,"Accepted earlier-parent receipt");
  ok(child.rank_semantics==="actual_free_cells"&&child.max_start_remaining===113&&child.runtime_H6_starts===2&&child.runtime_H7_interfaces===226&&child.runtime_initial_counter_interfaces===222,"Earlier actual free-cell rank and canonical/XY scope");
  ok(child.canonical_H6_starts===1&&child.canonical_H7_interfaces===113&&child.canonical_initial_counter_interfaces===111&&child.pure_bindings===330&&child.mirrored_pure_bindings===330,"Earlier full canonical/mirrored bindings");
  ok(child.selected_supports===rows&&child.mirrored_actual_certificate_checks===330+rows,"Earlier exact support/certificate count");
  const scope=child.scope;ok(scope.H6_index===canonical&&scope.reply_O6===104&&scope.special_X7===90&&scope.special_O7===30&&scope.rank_semantics==="actual_free_cells"&&scope.max_start_remaining===113&&scope.supported_H6_roots===2,"Earlier canonical timing");
  eq(scope.x6,[0,1,20,60,v,120],"Earlier canonical X6");eq(scope.before_o5,[4,31,33,62,91],"Earlier exact O5");eq(scope.counter_endpoints,[32,34],"Earlier endpoint pair");
  eq(scope.XY_companion,{H6_index:mirror,x6:[0,1,60,v,100,120],before_o5:[4,31,33,62,91],reply_O6:24,mapping:"coordinate_xy_swap"},"Earlier exact XY projection");
  for(const k of ["all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh","ordinary_X_before_O_checked","virtual_O_wins_do_not_stop","equal_preview_invariant_checked","unequal_preview_safeNext_checked","full_virtual_pass_guard_checked","all_initial_interfaces_replayed","actual_free_cell_rank_checked","opaque_descendant_identity_preserved","issued_state_mutations_rejected","runtime_restored_after_nested_exception","ordinary_terminal_stops","XY_projection_checked","mirrored_native_matchings_fresh","mirrored_certificates_fresh","mirrored_initial_interfaces_replayed","mirrored_ordinary_fullplays_checked","mirrored_issued_state_guards_checked"])ok(child[k]===true,"Accepted earlier semantic guard "+k);
  ok(child.runtime_access_scope==="authenticated_cache_inside_bounded_phases"&&child.strict_rehash_at_every_runtime_callback===false&&child.candidate_validity_inherited===false&&child.saved_candidate_selector_used===false,"Earlier cache/admission scope");
  defaultFormat="EARLIER-PARENT"+v+"-EARLY104-DEFAULT-V1";
 }else{
  ok(child.child_certificates_replayed===false,"Inherited legacy child validity");
  for(const k of ["all_child_payload_identities_preserved","ordinary_terminal_timing_checked","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception"])ok(child[k]===true,"Accepted child semantic guard");
  if(role!=="narrow90"){
   const roots=role==="o30"?2552:3100,interfaces=role==="o30"?288376:350300;
   ok(child.format==="O30-H6-"+roots+"-COMPLETE-V1"&&child.complete_source===true&&child.runtime_H6_starts===roots&&child.runtime_X7_interfaces===interfaces&&child.max_start_remaining===3,"Accepted O30 receipt");
   ok(child.child_validity_inherited_from_completed_receipts===true&&child.issued_state_and_descendant_mutations_rejected===true,"Accepted O30 semantic closure");defaultFormat="O30-H6-"+roots+"-DEFAULT-V1";
  }else{
   ok(child.format==="NARROW90-ORDINARY-H6-COMPLETE-V1"&&child.runtime_H6_starts===114&&child.runtime_X7_interfaces===12882&&child.direct_interfaces===12880&&child.finite_interfaces===2&&child.finite_callbacks_checked===222&&child.max_start_remaining===2,"Accepted narrow90 receipt");
   ok(child.child_validity_inherited_from_completed_receipt===true&&child.mutated_legacy_payload_rejected===true,"Accepted narrow90 semantic closure");
  }
 }
 if(defaultFormat!==null){
  const p=dep.default_descriptor;ok(u.object(p)&&p.path===item.prefix+"/complete.json","Child default descriptor path");eq(pin(refs[role+"_default"]),part(p),"Accepted descriptor raw bytes");
  const d=parse(refs[role+"_default"]);keys(d,["format","root","authority","verified"],"Child descriptor fields");
  ok(d.format===defaultFormat&&d.root.startsWith(item.prefix+"/runs/")&&dep.receipt.path===d.root+"/verified.json","Child completed root");
  eq(d.authority,part(dep.authority),"Child default authority");eq(d.verified,part(dep.receipt),"Child default receipt");expected=merge(expected,{[p.path]:part(p)});
 }else ok(dep.default_descriptor===null&&dep.receipt.path===item.prefix+"/verified.json","Narrow90 default shape");
 eq(boundary,expected,"Exact receipt-to-default child closure");
}
const childUnion=merge(...ROLES.map(r=>boundaries[r]));ok(Object.keys(childUnion).length===494,"494 exact completed-child union");
const needed=merge(childUnion,map(a.code),Object.fromEntries(ROLES.map(r=>[a.providers[r].dependency.path,part(a.providers[r].dependency)])),{[a.expected_geometry.path]:G,[a.expected_fixture_plan.path]:F});eq(staticInputs,needed,"Exact static union with no extra or missing premises");
eq(map(a.existing_files),childUnion,"All inherited files");eq(map(a.new_files),Object.fromEntries(Object.entries(needed).filter(([n])=>!Object.hasOwn(childUnion,n))),"All new own premises");
const initial=merge(staticInputs,{[P+"/authority.json"]:A});ok(Object.keys(initial).length===509,"509 initial inputs");
ok(geo.format==="H5-PAIR92-94-GEOMETRY-V1"&&plan.format==="H5-PAIR92-94-FIXTURE-PLAN-V1","Exact pre-output formats");eq(geo.frame,frame,"Geometry frame");eq(plan.frame,frame,"Fixture frame");
ok(geo.H5_starts===2&&geo.X6_interfaces===230&&geo.geometric_X7_interfaces===25990&&geo.distinct_H6_children===229&&geo.lines===109&&geo.max_start_remaining===115&&geo.rank_after_first_O6===113&&geo.rank_semantics==="actual_free_cells","Complete geometric census and outer rank");
eq(geo.child_roles,COUNTS,"Exact first role counts");eq(geo.next_roles,{direct:22998,primary:2252,primary002:54,alternate:8,narrow90:226,early92_direct:224,early92_counter:2,early94_direct:224,early94_counter:2},"Exact next role counts");
eq(geo.child_max_remaining,CHILD_RANKS,"Separate child depth/free-cell ranks");eq(geo.child_rank_semantics,RANKS,"Separate child rank semantics");
eq(digest(geo.first_interfaces),geo.first_interface_sha256,"First handoff digest");sha(geo.second_interface_sha256,"Independent geometric next-interface digest");
ok(plan.ordinary_fixture_count===44&&Array.isArray(plan.rows)&&plan.rows.length===44&&plan.reachable_finite_policy_fixture_claimed===false,"Exactly44 ordinary fixtures");
eq(plan.scenario_counts,{ordinary:6,forced:7,OWIN:7,early_direct:4,early_endpoint32:4,early_endpoint34:4,early_equal:4,early_pending_forced:4,early_pending_OWIN:4},"Exact legacy and canonical/XY early fixture scenarios");
const PHASES=["geometry","runtime","fixtures","guards","aggregate"],RESULTS=["geometry.json","runtime.json","fixtures.json","guards.json"];
eq(a.resource_plan,{"aggregate_RSS_admission_kib":245760,"durable_limits":{"max_file_bytes":4194304,"max_files":32,"max_gzip_bytes":4194304,"max_objects":64,"max_raw_bytes":16777216,"max_stdout_bytes":8388608},"expected_text_exports":15,"internal_seconds":{"aggregate":300,"fixtures":1200,"geometry":300,"guards":600,"runtime":600},"maximum_X_callbacks_per_fixture":58,"native_or_child_certificate_replays":0,"ordinary_fixture_count":44,"overall_seconds":3600,"parent_watchdogs":{"aggregate":330,"fixtures":1230,"geometry":330,"guards":630,"runtime":630},"part_bytes":1048576,"phases":["geometry","runtime","fixtures","guards","aggregate"],"public_lookup":"strict authenticated union on every valid callback","verifier_public_cache_used":false},"Exact producer resource/cache contract");
ok(typeof refs.source_binding==="string"&&bytes(refs.source_binding).length<=4096,"Bounded external source binding");
const b=parse(refs.source_binding);keys(b,["format","source","authority","output","source_outputs_read"],"Exact external binding");
ok(b.format==="H5-PAIR92-94-SOURCE-BINDING-V1"&&b.source_outputs_read===false,"Metadata frozen before outputs");eq(b.authority,A,"Binding authority");
const S=b.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Exact source fields");
for(const k of ["run_id","job_id","run_attempt"])integer(S[k],1,Number.MAX_SAFE_INTEGER,"Numeric original source ID");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===".github/workflows/h5_pair92_94_controller001.yml","Original workflow/head");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(b.output,OUT,"Exact output directory");for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed original "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="H5-PAIR92-94-STREAMED-FILES-V1"&&t.sourceCompletionAccepted===false,"Frozen transport handoff");eq(t.source,S,"Transport original identity");eq(t.sourceBinding,pin(refs.source_binding),"Transport binding raw identity");eq(t.sourceJobSuccess,success,"Observed job success");
u.pinShape(t.original_log,16*M);integer(t.original_log.bytes,0,16*M,"Original log bounds");
const baseline={format:"H5-PAIR92-94-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),authority:A,source_job_success:success,sourceCompletionAccepted:false,complete_source:false,complete_local_H5_controller:false,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,python_or_native_execution:false,child_certificate_replay:false,original_log:part(t.original_log)};
const diagnostics=[];if(!success)diagnostics.push("original_job_not_success");if(!t.hasManifest)diagnostics.push("no_manifest");if(!t.manifestClaimsComplete)diagnostics.push("manifest_not_complete");if(!t.allFilesHashChecked)diagnostics.push("original_files_incomplete");if(t.missingFiles.length)diagnostics.push("missing_original_files");if(t.unreferencedObjects.length)diagnostics.push("unreferenced_original_objects");
if(diagnostics.length)return{...baseline,status:"RECOVERED_DIAGNOSTICS_ONLY",diagnostics,verified_files:Object.keys(t.filePins).length};
const names=[...RESULTS,...PHASES.map(n=>n+".log"),"verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json"].map(n=>OUT+"/"+n).concat(P+"/complete.json").sort();
ok(names.length===15,"Exactly15 complete outputs");eq(Object.keys(t.filePins).sort(),names,"All15 original files");eq(Object.keys(t.captured).sort(),names,"All15 raw UTF8 captures");eq(t.binaryBase64,{},"No binary outputs");eq(t.binarySummaries,{},"No binary summaries");
for(const n of names){ok(typeof t.captured[n]==="string","Original text preserved");eq(pin(t.captured[n]),t.filePins[n],"Every original complete-file hash");}
ok(t.manifest.value.complete_source===true&&t.manifest.value.complete_local_H5_controller===true&&t.manifest.value.validation_error===null,"Complete manifest flags");eq(t.manifest.value.authority,A,"Manifest authority");eq(t.manifest.value.frame,frame,"Manifest frame");
const read=n=>parse(t.captured[n==="complete.json"?P+"/complete.json":OUT+"/"+n]);
function checkLoaded(row){const names=row.loaded_repository_python;ok(Array.isArray(names)&&names.length>0,"Actual loaded repository modules");eq(names,[...new Set(names)].sort(),"Unique sorted loaded modules");ok(names.every(n=>typeof n==="string"&&n.endsWith(".py")&&Object.hasOwn(initial,n)),"All actual modules within initial union");
for(const n of ["verify.py","source.py","common.py","domains.py"])ok(names.includes(P+"/"+n),"Own runtime module loaded");for(const role of ROLES)ok(names.includes(childPrefixes[role]+"/source.py"),"Actual completed child module loaded");}
const gg=read("geometry.json"),rr=read("runtime.json"),fx=read("fixtures.json"),guard=read("guards.json");
for(const row of [gg,rr,fx,guard]){eq(row.proof_inputs,initial,"Every phase authenticates initial union");checkLoaded(row);}
eq(gg,{...geo,proof_inputs:initial,loaded_repository_python:gg.loaded_repository_python},"Exact independently derived geometry output");
eq(rr,{format:"H5-PAIR92-94-RUNTIME-V1",frame,runtime_H5_starts:2,runtime_X6_interfaces:230,role_handoffs:COUNTS,first_interfaces:geo.first_interfaces,first_interface_sha256:geo.first_interface_sha256,opaque_H6_payloads:230,rank_semantics:"actual_free_cells",max_start_remaining:115,rank_after_first_O6:113,child_rank_semantics:RANKS,child_max_remaining:CHILD_RANKS,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,all_start_boards_and_O5_legal:true,all_legal_X6_interfaces_checked:true,all_earlier_terminals_checked:true,all_child_payload_identities_preserved:true,inherited_policy_methods_unchanged:true,ordinary_terminal_timing_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,adoption_observer_calls_original_method_unchanged:true,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:rr.loaded_repository_python},"Exact230 actual runtime handoffs and separate ranks");
const plays=fx.ordinary_fixtures;ok(Array.isArray(plays)&&plays.length===44,"Forty-four complete ordinary fixtures");
const L=[],B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]);
for(let p=0;p<125;p++)for(let q=p+1;q<125;q++){const delta=C[q].map((v,j)=>(v-C[p][j])/4);if(delta.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[p][0]+k*delta[0])+5*(C[p][1]+k*delta[1])+C[p][2]+k*delta[2]));}ok(L.length===109,"Independent terminal lines");
const won=s=>L.some(l=>l.every(p=>s.has(p)));
function cells(v,m){ok(Array.isArray(v)&&v.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&same(v,[...new Set(v)].sort((a,b)=>a-b)),m);return new Set(v);}
let Xcallbacks=0,Oreplies=0,adoptions=0;const kinds={},roles=Object.fromEntries(ROLES.map(r=>[r,0])),scenarioCounts={};
for(let i=0;i<44;i++){
 const v=plays[i],p=plan.rows[i];keys(v,["id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index","scenario","prefix_X_moves","early_prefix_contract","X_callbacks","O_replies","result","final_x","final_o","opaque_child_adoptions","steps_sha256","rank_semantics","child_rank_semantics","observed_prefix_O_replies","observed_prefix_child_kinds"],"Exact fixture record fields");
 for(const k of ["id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index","scenario","prefix_X_moves","early_prefix_contract"])eq(v[k],p[k],"Exact planned fixture "+k);
 ok(v.rank_semantics==="actual_free_cells"&&v.child_rank_semantics===RANKS[v.role],"Exact fixture outer/child rank semantics");
 integer(v.X_callbacks,1,58,"Finite ordinary board bound");integer(v.O_replies,0,58,"Ordinary O replies");eq(v.opaque_child_adoptions,v.O_replies,"Every actual O reply adopts exact child");sha(v.steps_sha256,"Producer-checked ordinary path hash");
 const x=cells(v.final_x,"Final X cells"),o=cells(v.final_o,"Final O cells");
 ok([...x].every(p=>!o.has(p))&&!won(x),"Disjoint nonwinning final X");
 const first=geo.first_interfaces.find(row=>row[0]===v.H5_move&&row[1]===v.X6_move);ok(first&&first[2]===v.first_child_index&&first[3]===v.role,"Exact fixture first route");const q6=first[4];
 ok([...frame.base_x,v.H5_move,...v.prefix_X_moves].every(p=>x.has(p))&&[...frame.before_o4,91,q6].every(p=>o.has(p)),"Final board extends exact X5/prefix/O5/O6 history");
 ok(v.X_callbacks>=v.prefix_X_moves.length,"All pinned prefix calls occurred");
 if(EARLY.includes(v.role)){
  const e=v.early_prefix_contract;ok(u.object(e)&&e.child_rank_semantics==="actual_free_cells"&&["canonical","xy"].includes(e.projection),"Explicit earlier projection contract");
  eq(v.observed_prefix_O_replies,e.actual_O_replies,"Exact early observed prefix replies");eq(v.observed_prefix_child_kinds,e.canonical_kinds,"Exact early observed canonical kinds");
  ok(e.actual_O_replies.length===v.prefix_X_moves.length&&e.canonical_kinds.length===v.prefix_X_moves.length&&e.actual_O_replies[0]===q6,"Early prefix lengths and first reply");
  ok(e.actual_O_replies.every(q=>o.has(q)),"All actual early O replies remain in terminal board");
  let xx=new Set([...frame.base_x,v.H5_move]),oo=new Set([...frame.before_o4,91]);
  for(let j=0;j<v.prefix_X_moves.length;j++){
   const xp=v.prefix_X_moves[j],q=e.actual_O_replies[j];ok(!xx.has(xp)&&!oo.has(xp),"Early prefix X is legal");xx.add(xp);ok(!won(xx),"Early prefix X before O");
   ok(Number.isInteger(q)&&q>=0&&q<125&&!xx.has(q)&&!oo.has(q),"Early prefix O is legal");oo.add(q);
   ok(won(oo)===(v.scenario==="early_pending_OWIN"&&j===3),"Exact early terminal timing");
  }
  ok(v.H7_role===v.role+(v.scenario==="early_direct"?"_direct":"_counter"),"Early H7 role");
  if(v.scenario==="early_pending_OWIN")ok(v.result==="OWIN"&&v.X_callbacks===4&&v.O_replies===4,"Actual four-callback early pending OWIN");
 }else{
  eq(v.early_prefix_contract,null,"Legacy roles have no early prefix contract");eq(v.observed_prefix_O_replies,[],"No legacy early reply claims");eq(v.observed_prefix_child_kinds,[],"No legacy early kind claims");
  if(v.scenario!=="ordinary"){
   ok(["primary","primary002","alternate"].includes(v.H7_role)&&v.prefix_X_moves.length===3,"Exact counter fixture scope");
   const q7=v.H7_role==="alternate"?34:32,endpoint=v.H7_role==="alternate"?32:34;
   ok(o.has(q7),"Actual counter O7 present in final board");
   if(v.scenario==="forced")ok(v.prefix_X_moves[2]===endpoint&&x.has(endpoint),"Actual forced counter endpoint in X");
   else ok(v.scenario==="OWIN"&&v.prefix_X_moves[2]!==endpoint&&v.result==="OWIN"&&v.X_callbacks===3&&o.has(endpoint),"Actual three-callback counter OWIN");
  }else ok(v.prefix_X_moves.length===2,"Ordinary fixture prefix extent");
 }
 ok(x.size===5+v.X_callbacks&&o.size===5+v.O_replies,"One actual mark per callback/reply");
 if(v.result==="DRAW")ok(v.X_callbacks===58&&v.O_replies===57&&x.size===63&&o.size===62&&x.size+o.size===125&&!won(o),"Full nonwinning ordinary DRAW geometry");
 else ok(v.result==="OWIN"&&v.O_replies===v.X_callbacks&&x.size===o.size&&won(o)&&v.X_callbacks<=57,"Actual ordinary OWIN geometry");
 Xcallbacks+=v.X_callbacks;Oreplies+=v.O_replies;adoptions+=v.opaque_child_adoptions;kinds[v.result]=(kinds[v.result]||0)+1;roles[v.role]++;scenarioCounts[v.scenario]=(scenarioCounts[v.scenario]||0)+1;
}
eq(roles,{o30:8,o30_3100:10,narrow90:2,early92:12,early94:12},"Both roots and all reached child role pairs exercised");
eq(scenarioCounts,plan.scenario_counts,"Every pinned ordinary/early scenario exercised");ok(Xcallbacks<=1951,"Exact mixed fixed-prefix/full-board callback bound");
const terminalKinds=Object.keys(kinds).sort(),fixtureHash=digest(plays);
eq(fx,{format:"H5-PAIR92-94-FIXTURES-V1",frame,ordinary_fixture_count:44,ordinary_fixtures:plays,ordinary_terminal_kinds:terminalKinds,fixture_transcript_sha256:fixtureHash,all_child_payload_identities_preserved:true,all_earlier_terminals_checked:true,ordinary_terminal_timing_checked:true,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,all_early_prefix_contracts_checked:true,full_board_DRAW_guard_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:fx.loaded_repository_python},"Exact ordinary fixture accounting");
eq(guard,{format:"H5-PAIR92-94-GUARDS-V1",frame,outside_start_rejections:115,mutations_rejected_before_public_access:86,issued_state_and_descendant_mutations_rejected:true,early_state_projections_checked:4,early_virtual_descendant_seals_checked:true,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,closed_foreign_and_fabricated_states_rejected:true,ordinary_terminal_states_rejected:true,premature_DRAW_rejected:true,premature_DRAW_child_roles:["narrow90","early92","early94"],full_board_DRAW_guard_checked:true,nested_runtime_exception_restored:true,runtime_restored_after_nested_exception:true,unbound_repository_module_rejected:true,all_role_hooks_authenticated:true,inherited_policy_methods_unchanged:true,strict_public_hook_exercised:true,completed_children_required_in_verifier:true,proof_inputs:initial,loaded_repository_python:guard.loaded_repository_python},"Exact86 pre-public mutations and ordinary guards");
const driver=read("driver_report.json");
keys(driver,["format","frame","complete_source","complete_local_H5_controller","whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance","phases","artifact_downloads","candidate_validity_inherited","child_validity_inherited_from_completed_receipts","failed","seconds","all_managed_children_stopped_before_export","unreaped_children"],"Exact completed driver fields");
ok(driver.format==="H5-PAIR92-94-DRIVER-V1"&&driver.failed===false&&driver.complete_source===true&&driver.complete_local_H5_controller===true,"Successful original driver");eq(driver.frame,frame,"Driver exact frame");
ok(driver.artifact_downloads===0&&driver.candidate_validity_inherited===false&&driver.child_validity_inherited_from_completed_receipts===true,"Completed child-only inheritance");
for(const k of ["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(driver[k]===false,"Driver local scope");
ok(driver.all_managed_children_stopped_before_export===true,"Managed children stopped");eq(driver.unreaped_children,[],"No unreaped children");eq(driver.phases.map(p=>p.name),PHASES,"Five successful isolated phases");finite(driver.seconds,0,3700,"Original driver elapsed bound");
let checkout=null,python=null,phaseSeconds=0;
for(const p of driver.phases){
 keys(p,["name","argv","limit_seconds","returncode","seconds","log"],"Exact normal process record");ok(p.returncode===0,"Original phase succeeded");const cap=p.name==="fixtures"?1230:p.name==="runtime"||p.name==="guards"?630:330;finite(p.limit_seconds,Number.MIN_VALUE,cap,"Exact process deadline");finite(p.seconds,0,cap+30,"Process elapsed bound");phaseSeconds+=p.seconds;eq(p.log,t.filePins[OUT+"/"+p.name+".log"],"Exact original process log");
 ok(Array.isArray(p.argv)&&p.argv.length===10&&p.argv.every(v=>typeof v==="string")&&p.argv[1]==="-B"&&p.argv[2]==="-u"&&p.argv[3].endsWith("/"+P+"/verify.py"),"Exact private verifier invocation");
 const root=p.argv[3].slice(0,-(P+"/verify.py").length);ok(root.startsWith("/")&&root.endsWith("/")&&p.argv[0].startsWith("/"),"Absolute interpreter and checkout");if(checkout===null){checkout=root;python=p.argv[0];}eq(root,checkout,"Single original checkout");eq(p.argv[0],python,"Single private interpreter");eq(p.argv.slice(4),["--authority-sha256",A.sha256,"--output",checkout+OUT,"--phase",p.name],"Exact phase authority/output arguments");
}
ok(phaseSeconds<=driver.seconds+0.5,"Managed phases fit original driver interval");
eq(read("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real-signal registration/wait cleanup preflight");
const outputs=Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])),receiptInputs=merge(initial,outputs);ok(Object.keys(receiptInputs).length===513,"513 receipt inputs");
const flags=["all_start_boards_and_O5_legal","all_legal_X6_interfaces_checked","all_earlier_terminals_checked","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception","completed_children_required_in_verifier","ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected","all_role_hooks_authenticated","full_board_DRAW_guard_checked","fresh_explicit_and_default_constructors_checked","actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked","early_virtual_descendant_seals_checked"];
const verified={format:"H5-PAIR92-94-COMPLETE-V1",complete_source:true,complete_local_H5_controller:true,frame,runtime_H5_starts:2,runtime_X6_interfaces:230,role_handoffs:COUNTS,rank_semantics:"actual_free_cells",max_start_remaining:115,child_rank_semantics:RANKS,geometric_X7_interfaces:25990,next_roles:geo.next_roles,ordinary_fixture_count:44,ordinary_fixtures:plays,ordinary_terminal_kinds:terminalKinds,first_interface_sha256:geo.first_interface_sha256,second_interface_sha256:geo.second_interface_sha256,fixture_transcript_sha256:fixtureHash,opaque_H6_payloads:230,outside_start_rejections:115,mutation_rejection_count:86,early_state_projections_checked:4,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,completed_child_inputs:boundaries,gate_outputs:outputs,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:receiptInputs,...Object.fromEntries(flags.map(k=>[k,true]))};
eq(read("verified.json"),verified,"Exact complete ordinary H5 receipt");
const verifiedPin=t.filePins[OUT+"/verified.json"],explicit=merge(receiptInputs,{[OUT+"/verified.json"]:verifiedPin});ok(Object.keys(explicit).length===514,"514 explicit-constructor inputs");
eq(read("complete.json"),{format:"H5-PAIR92-94-DEFAULT-V1",root:OUT,authority:A,verified:verifiedPin},"Original no-argument default descriptor");
const defaults=merge(explicit,{[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===515,"515 no-argument default inputs");
eq(read("default_contract.json"),{format:"H5-PAIR92-94-DEFAULT-CONTRACT-V1",frame,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,rank_semantics:"actual_free_cells",max_start_remaining:115,child_rank_semantics:RANKS,both_H5_roots_and_child_roles_checked:true,strict_public_hook_exercised:true,proof_inputs:defaults},"Fresh actual explicit and default constructors");
const perf=read("performance.json");keys(perf,["rss_kib","fresh_explicit_and_no_argument_defaults_passed","initial_proof_inputs","proof_inputs","explicit_proof_inputs","default_proof_inputs"],"Exact performance fields");integer(perf.rss_kib,1,245760,"Observed RSS bound");
ok(perf.fresh_explicit_and_no_argument_defaults_passed===true&&perf.initial_proof_inputs===509&&perf.proof_inputs===513&&perf.explicit_proof_inputs===514&&perf.default_proof_inputs===515,"Fresh default boundary performance");
const s=t.objectSummary;integer(s.unique_objects,1,64,"Object cap");integer(s.unique_gzip_bytes,1,4*M,"Compressed cap");eq(s.raw_objects_checked,s.unique_objects,"Every gzip object checked");eq(s.verified_raw_file_bytes,names.reduce((n,k)=>n+t.filePins[k].bytes,0),"Every original raw byte checked");ok(s.verified_raw_file_bytes<=16*M,"Raw output cap");eq(s.captured_metadata_bytes,s.verified_raw_file_bytes,"Every UTF8 byte retained");eq(s.captured_binary_bytes,0,"No binary output bytes");eq(s.unique_objects,t.manifest.value.objects,"Manifest exact object count");eq(t.manifest.value.raw_file_count,15,"Manifest exact file count");
return{...baseline,status:"ACCEPT_COMPLETE_PRODUCER_H5_CONTROLLER",sourceCompletionAccepted:true,complete_source:true,complete_local_H5_controller:true,H5_roots:2,selected_X5:[92,94],selected_O5:91,X6_interfaces:230,distinct_H6_children:229,role_handoffs:COUNTS,geometric_X7_interfaces:25990,geometric_next_roles:geo.next_roles,child_default_input_counts:{...BOUNDARIES,union:494},ordinary_fixture_count:44,ordinary_fixture_results:kinds,forced_counter_fixture_count:7,actual_OWIN_counter_fixture_count:7,early_prefix_fixture_count:24,actual_early_pending_OWIN_fixture_count:4,ordinary_fixture_scenarios:scenarioCounts,ordinary_fixture_X_callbacks:Xcallbacks,ordinary_fixture_O_replies:Oreplies,ordinary_fixture_child_adoptions:adoptions,ordinary_terminal_kinds:terminalKinds,opaque_H6_payloads:230,rank_semantics:"actual_free_cells",max_start_remaining:115,child_max_remaining:CHILD_RANKS,child_rank_semantics:RANKS,mutation_rejections:86,early_state_projections_checked:4,outside_start_rejections:115,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,first_interface_sha256:geo.first_interface_sha256,second_interface_sha256:geo.second_interface_sha256,fixture_transcript_sha256:fixtureHash,fullplay_paths:"producer_checked_and_cross_receipt_bound",static_input_count:508,initial_input_count:509,receipt_input_count:513,explicit_input_count:514,default_input_count:515,default_inputs:defaults,original_files:15,original_raw_bytes:s.verified_raw_file_bytes,original_gzip_objects:s.unique_objects,original_gzip_bytes:s.unique_gzip_bytes,restoration_manifest:part(t.manifest.pin),managed_phases:5,all_managed_children_stopped:true,seconds:driver.seconds,rss_kib:perf.rss_kib};
}
