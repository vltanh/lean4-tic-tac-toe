function checkH5Pair4080Recovery(t,u,refs,observed){
"use strict";
const M=1048576,P="exploration/recovered_second_frontier001/root_shared_early0_001/h5_pair40_80_controller002";
const A={"bytes":373950,"sha256":"04ecf42d92f43e47f60e8283259481d7cafe7795fabe34e56b7fe6ca67d689e7"};
const G={"bytes":8329,"sha256":"4039ffe57bf0f5b7a27101a591c4d993af89816d4e51a9104b26560090e5d603"},F={"bytes":38703,"sha256":"4994379d468602320890a673ca7ac65e676ed2c914802d2fc6c856b0e2448056"};
const {ok,same,parse,bytes,encoded}=u,eq=(a,b,m)=>ok(same(a,b),m),pin=raw=>u.rawMeta(bytes(raw)),part=p=>({bytes:p.bytes,sha256:p.sha256});
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m);
const integer=(n,a,b,m)=>ok(Number.isSafeInteger(n)&&n>=a&&n<=b,m),finite=(n,a,b,m)=>ok(typeof n==="number"&&Number.isFinite(n)&&n>=a&&n<=b,m);
const sha=(v,m)=>ok(typeof v==="string"&&/^[0-9a-f]{64}$/.test(v),m),digest=v=>u.sha(bytes(encoded(v)));
function map(m){ok(u.object(m),"Input map");const r={};for(const[n,p]of Object.entries(m)){ok(n&&!n.startsWith("/")&&!n.includes("\\")&&!n.split("/").some(v=>!v||v==="."||v===".."),"Safe proof input path");u.pinShape(p,512*M);r[n]=part(p);}return r;}
function merge(...maps){const r={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(Object.hasOwn(r,n))eq(r[n],part(p),"Conflicting proof input");r[n]=part(p);}return r;}
keys(refs,["authority","expected_geometry","fixture_plan","o30_dependency","o30_3100_dependency","o30_362_dependency","o30_184_dependency","o30_52_dependency","narrow90_dependency","o30_receipt","o30_3100_receipt","o30_362_receipt","o30_184_receipt","o30_52_receipt","narrow90_receipt","o30_default","o30_3100_default","o30_362_default","o30_184_default","o30_52_default","source_binding"],"Exact raw reference set");
eq(pin(refs.authority),A,"Frozen H5 authority");eq(pin(refs.expected_geometry),G,"Frozen independent geometry");eq(pin(refs.fixture_plan),F,"Frozen92-fixture plan");
const a=parse(refs.authority),geo=parse(refs.expected_geometry),plan=parse(refs.fixture_plan);
const frame={base_x:[0,1,60,120],before_o4:[4,31,33,62],selected_X5:[40,80],selected_O5:91,selected_H5_roots:2,legal_X6_interfaces:230,local_H5_only:true};
ok(a.format==="H5-PAIR40-80-AUTHORITY-V1"&&a.prefix===P&&a.basis==="b1b051897397d04016cc26555ace100c36a86912","Exact H5 authority identity");
eq(a.frame,frame,"Exact two H5 roots");
ok(a.bound_completed_children===true&&a.all_logical_inputs_present_before_execution===true&&a.execution_status==="pending_fresh_original_H5_gate","Frozen completed-child premises");
for(const k of ["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[k]===false,"Authority local-only scope");
eq(a.expected_input_counts,{static:655,initial:656,receipt:663,explicit:664,default:665},"Exact H5 closure counts");
eq(a.expected_child_boundary_counts,{o30:337,o30_3100:391,o30_362:402,o30_184:451,o30_52:475,narrow90:37},"Exact accepted child boundaries");
const staticInputs=map(a.files);ok(Object.keys(staticInputs).length===655,"655 static inputs");
const ownNames=["__init__.py","common.py","delivery.py","domains.py","driver.py","source.py","verify.py"];
eq(Object.keys(a.code).sort(),ownNames.map(n=>P+"/"+n).sort(),"Seven own executable files");
for(const[n,p]of Object.entries(a.code))eq(staticInputs[n],part(p),"Exact own code premise");
eq(part(a.expected_geometry),G,"Geometry authority pin");eq(part(a.expected_fixture_plan),F,"Fixture authority pin");
ok(a.expected_geometry.path===P+"/preoutput/expected_geometry.json"&&a.expected_fixture_plan.path===P+"/preoutput/fixture_plan.json","Exact prepared metadata paths");
const dependencies={},childReceipts={},boundaries={},childPrefixes={o30:"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_subset2552_controller001",o30_3100:"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional3100_controller001",o30_362:"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional362_controller001",o30_184:"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional184_controller001",o30_52:"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional52_controller001",narrow90:"exploration/recovered_second_frontier001/root_shared_early0_001/narrow90_h6_adapter001"};
eq(Object.keys(a.providers).sort(),["narrow90","o30","o30_184","o30_3100","o30_362","o30_52"],"Six exact providers");
for(const role of ["o30","o30_3100","o30_362","o30_184","o30_52","narrow90"]){
 const item=a.providers[role],raw=refs[role+"_dependency"],dep=parse(raw),child=parse(refs[role+"_receipt"]);dependencies[role]=dep;childReceipts[role]=child;
 keys(item,["prefix","module","code","dependency"],"Provider fields");ok(item.prefix===childPrefixes[role]&&item.module==="source","Provider path/entry");
 ok(item.dependency.path===P+"/dependencies/"+role+".json","Dependency exact path");eq(pin(raw),part(item.dependency),"Exact dependency raw bytes");eq(staticInputs[item.dependency.path],part(item.dependency),"Dependency static pin");
 keys(dep,["format","role","prefix","module","accepted_completed_source","authority","default_descriptor","receipt","proof_inputs"],"Completed premise fields");
 ok(dep.format==="H5-PAIR40-80-COMPLETED-H6-PREMISE-V1"&&dep.role===role&&dep.prefix===item.prefix&&dep.module==="source"&&dep.accepted_completed_source===true,"Exact accepted child premise");
 eq(pin(refs[role+"_receipt"]),part(dep.receipt),"Exact accepted child receipt raw bytes");
 ok(dep.authority.path===item.prefix+"/authority.json"&&dep.receipt.path.startsWith(item.prefix+"/"),"Child authority/receipt paths");
 const boundary=map(dep.proof_inputs);boundaries[role]=boundary;
 ok(Object.keys(boundary).length===({o30:337,o30_3100:391,o30_362:402,o30_184:451,o30_52:475,narrow90:37}[role]),"Complete child default input count");
 eq(boundary[dep.authority.path],part(dep.authority),"Child authority in boundary");eq(boundary[dep.receipt.path],part(dep.receipt),"Child receipt in boundary");
 for(const[n,p]of Object.entries(item.code)){ok(n.startsWith(item.prefix+"/"),"Provider code namespace");eq(boundary[n],part(p),"Accepted provider code");eq(staticInputs[n],part(p),"Static provider code");}
 for(const n of ["__init__.py","common.py","domains.py","source.py"])ok(Object.hasOwn(item.code,item.prefix+"/"+n),"Required provider module");
 ok(child.complete_local_H6_controller===true&&child.child_certificates_replayed===false,"Accepted completed H6 child");
 for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(child[k]===false,"Child scope");
 for(const k of ["all_child_payload_identities_preserved","ordinary_terminal_timing_checked","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception"])ok(child[k]===true,"Accepted child semantic guard");
 let expected=merge(map(child.proof_inputs),{[dep.receipt.path]:part(dep.receipt)});
 if(role!=="narrow90"){
  const [roots,interfaces]={o30:[2552,288376],o30_3100:[3100,350300],o30_362:[362,40906],o30_184:[184,20792],o30_52:[52,5876]}[role];
  ok(child.format==="O30-H6-"+roots+"-COMPLETE-V1"&&child.complete_source===true&&child.runtime_H6_starts===roots&&child.runtime_X7_interfaces===interfaces&&child.max_start_remaining===3,"Accepted O30 receipt");
  ok(child.child_validity_inherited_from_completed_receipts===true&&child.issued_state_and_descendant_mutations_rejected===true,"Accepted O30 semantic closure");
  const p=dep.default_descriptor;ok(u.object(p)&&p.path===item.prefix+"/complete.json","O30 default descriptor path");eq(pin(refs[role+"_default"]),part(p),"Accepted O30 descriptor raw bytes");
  const d=parse(refs[role+"_default"]);keys(d,["format","root","authority","verified"],"O30 descriptor fields");
  ok(d.format==="O30-H6-"+roots+"-DEFAULT-V1"&&d.root.startsWith(item.prefix+"/runs/")&&dep.receipt.path===d.root+"/verified.json","O30 completed root");
  eq(d.authority,part(dep.authority),"O30 default authority");eq(d.verified,part(dep.receipt),"O30 default receipt");expected=merge(expected,{[p.path]:part(p)});
 }else{
  ok(child.format==="NARROW90-ORDINARY-H6-COMPLETE-V1"&&child.runtime_H6_starts===114&&child.runtime_X7_interfaces===12882&&child.direct_interfaces===12880&&child.finite_interfaces===2&&child.finite_callbacks_checked===222&&child.max_start_remaining===2,"Accepted narrow90 receipt");
  ok(child.child_validity_inherited_from_completed_receipt===true&&child.mutated_legacy_payload_rejected===true,"Accepted narrow90 semantic closure");
  ok(dep.default_descriptor===null&&dep.receipt.path===item.prefix+"/verified.json","Narrow90 default shape");
 }
 eq(boundary,expected,"Exact receipt-to-default child closure");
}
const childUnion=merge(boundaries.o30,boundaries.o30_3100,boundaries.o30_362,boundaries.o30_184,boundaries.o30_52,boundaries.narrow90);ok(Object.keys(childUnion).length===640,"640 exact completed-child union");
const needed=merge(childUnion,map(a.code),{[a.providers.o30.dependency.path]:part(a.providers.o30.dependency),[a.providers.o30_3100.dependency.path]:part(a.providers.o30_3100.dependency),[a.providers.o30_362.dependency.path]:part(a.providers.o30_362.dependency),[a.providers.o30_184.dependency.path]:part(a.providers.o30_184.dependency),[a.providers.o30_52.dependency.path]:part(a.providers.o30_52.dependency),[a.providers.narrow90.dependency.path]:part(a.providers.narrow90.dependency),[a.expected_geometry.path]:G,[a.expected_fixture_plan.path]:F});eq(staticInputs,needed,"Exact static union with no extra or missing premises");
eq(map(a.existing_files),childUnion,"All inherited files");eq(map(a.new_files),Object.fromEntries(Object.entries(needed).filter(([n])=>!Object.hasOwn(childUnion,n))),"All new own premises");
const initial=merge(staticInputs,{[P+"/authority.json"]:A});ok(Object.keys(initial).length===656,"656 initial inputs");
ok(geo.format==="H5-PAIR40-80-GEOMETRY-V1"&&plan.format==="H5-PAIR40-80-FIXTURE-PLAN-V1","Exact pre-output formats");eq(geo.frame,frame,"Geometry frame");eq(plan.frame,frame,"Fixture frame");
ok(geo.H5_starts===2&&geo.X6_interfaces===230&&geo.geometric_X7_interfaces===25990&&geo.distinct_H6_children===229&&geo.lines===109&&geo.max_start_remaining===4,"Complete geometric census");
eq(geo.child_roles,{o30:48,o30_3100:138,o30_362:28,o30_184:4,o30_52:10,narrow90:2},"Exact first role counts");eq(geo.next_roles,{direct:21468,primary:3224,primary002:940,primary004:84,primary006:8,primary007:16,alternate:20,finite4:4,narrow90:226},"Exact next role counts");
eq(digest(geo.first_interfaces),geo.first_interface_sha256,"First handoff digest");sha(geo.second_interface_sha256,"Independent geometric next-interface digest");
ok(plan.ordinary_fixture_count===92&&Array.isArray(plan.rows)&&plan.rows.length===92&&plan.forced_counter_fixtures===34&&plan.actual_OWIN_counter_fixtures===34&&plan.actual_OWIN_finite_fixtures===4&&plan.fixed_OWIN_on_prefix===38&&plan.DRAW_eligible===54&&plan.nested_finite_fixtures===12&&plan.reachable_finite_policy_fixture_claimed===true,"Exactly92 ordinary and nested finite fixtures");
eq(plan.nested_finite4_entries,[122063,124058],"Both nested finite entries");
eq(plan.fixture_batches.map(b=>[b.number,b.H5_move,b.phase,b.ordinary_fixture_count,b.fixed_OWIN]),[[0,40,"fixtures000",23,9],[1,40,"fixtures001",23,10],[2,80,"fixtures002",23,9],[3,80,"fixtures003",23,10]],"Four fixed23 batches");
const SELECTED=[40,80],BATCH_MOVES=[40,40,80,80],PHASES=["geometry","runtime","fixtures000","fixtures001","fixtures002","fixtures003","guards","aggregate"],RESULTS=["geometry.json","runtime.json","fixtures000.json","fixtures001.json","fixtures002.json","fixtures003.json","guards.json"];
eq(a.resource_plan,{"aggregate_RSS_admission_kib":245760,"durable_limits":{"max_file_bytes":4194304,"max_files":32,"max_gzip_bytes":4194304,"max_objects":64,"max_raw_bytes":16777216,"max_stdout_bytes":8388608},"expected_text_exports":21,"internal_seconds":{"aggregate":300,"fixtures000":600,"fixtures001":600,"fixtures002":600,"fixtures003":600,"geometry":300,"guards":300,"runtime":600},"maximum_X_callbacks_per_fixture":58,"native_or_child_certificate_replays":0,"ordinary_fixture_count":92,"overall_seconds":4500,"parent_watchdogs":{"aggregate":330,"fixtures000":630,"fixtures001":630,"fixtures002":630,"fixtures003":630,"geometry":330,"guards":330,"runtime":630},"part_bytes":1048576,"phases":["geometry","runtime","fixtures000","fixtures001","fixtures002","fixtures003","guards","aggregate"],"public_lookup":"strict authenticated union on every valid callback","verifier_public_cache_used":false},"Exact producer resource/cache contract");
ok(typeof refs.source_binding==="string"&&bytes(refs.source_binding).length<=4096,"Bounded external source binding");
const b=parse(refs.source_binding);keys(b,["format","source","authority","output","source_outputs_read"],"Exact external binding");
ok(b.format==="H5-PAIR40-80-SOURCE-BINDING-V1"&&b.source_outputs_read===false,"Metadata frozen before outputs");eq(b.authority,A,"Binding authority");
const S=b.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Exact source fields");
for(const k of ["run_id","job_id","run_attempt"])integer(S[k],1,Number.MAX_SAFE_INTEGER,"Numeric original source ID");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===".github/workflows/h5_pair40_80_controller002.yml","Original workflow/head");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(b.output,OUT,"Exact output directory");for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed original "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="H5-PAIR40-80-STREAMED-FILES-V1"&&t.sourceCompletionAccepted===false,"Frozen transport handoff");eq(t.source,S,"Transport original identity");eq(t.sourceBinding,pin(refs.source_binding),"Transport binding raw identity");eq(t.sourceJobSuccess,success,"Observed job success");
u.pinShape(t.original_log,16*M);integer(t.original_log.bytes,0,16*M,"Original log bounds");
const baseline={format:"H5-PAIR40-80-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),authority:A,source_job_success:success,sourceCompletionAccepted:false,complete_source:false,complete_local_H5_controller:false,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,python_or_native_execution:false,child_certificate_replay:false,original_log:part(t.original_log)};
const diagnostics=[];if(!success)diagnostics.push("original_job_not_success");if(!t.hasManifest)diagnostics.push("no_manifest");if(!t.manifestClaimsComplete)diagnostics.push("manifest_not_complete");if(!t.allFilesHashChecked)diagnostics.push("original_files_incomplete");if(t.missingFiles.length)diagnostics.push("missing_original_files");if(t.unreferencedObjects.length)diagnostics.push("unreferenced_original_objects");
if(diagnostics.length)return{...baseline,status:"RECOVERED_DIAGNOSTICS_ONLY",diagnostics,verified_files:Object.keys(t.filePins).length};
const names=[...RESULTS,...PHASES.map(n=>n+".log"),"verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json"].map(n=>OUT+"/"+n).concat(P+"/complete.json").sort();
ok(names.length===21,"Exactly21 complete outputs");eq(Object.keys(t.filePins).sort(),names,"All21 original files");eq(Object.keys(t.captured).sort(),names,"All21 raw UTF8 captures");eq(t.binaryBase64,{},"No binary outputs");eq(t.binarySummaries,{},"No binary summaries");
for(const n of names){ok(typeof t.captured[n]==="string","Original text preserved");eq(pin(t.captured[n]),t.filePins[n],"Every original complete-file hash");}
ok(t.manifest.value.complete_source===true&&t.manifest.value.complete_local_H5_controller===true&&t.manifest.value.validation_error===null,"Complete manifest flags");eq(t.manifest.value.authority,A,"Manifest authority");eq(t.manifest.value.frame,frame,"Manifest frame");
const read=n=>parse(t.captured[n==="complete.json"?P+"/complete.json":OUT+"/"+n]);
function checkLoaded(row){const names=row.loaded_repository_python;ok(Array.isArray(names)&&names.length>0,"Actual loaded repository modules");eq(names,[...new Set(names)].sort(),"Unique sorted loaded modules");ok(names.every(n=>typeof n==="string"&&n.endsWith(".py")&&Object.hasOwn(initial,n)),"All actual modules within initial union");
for(const n of ["verify.py","source.py","common.py","domains.py"])ok(names.includes(P+"/"+n),"Own runtime module loaded");for(const role of ["o30","o30_3100","o30_362","o30_184","o30_52","narrow90"])ok(names.includes(childPrefixes[role]+"/source.py"),"Actual completed child module loaded");}
const gg=read("geometry.json"),rr=read("runtime.json"),batches=Array.from({length:4},(_,v)=>read("fixtures"+String(v).padStart(3,"0")+".json")),guard=read("guards.json");
for(const row of [gg,rr,...batches,guard]){eq(row.proof_inputs,initial,"Every phase authenticates initial union");checkLoaded(row);}
eq(gg,{...geo,proof_inputs:initial,loaded_repository_python:gg.loaded_repository_python},"Exact independently derived geometry output");
eq(rr,{format:"H5-PAIR40-80-RUNTIME-V1",frame,runtime_H5_starts:2,runtime_X6_interfaces:230,role_handoffs:{o30:48,o30_3100:138,o30_362:28,o30_184:4,o30_52:10,narrow90:2},first_interfaces:geo.first_interfaces,first_interface_sha256:geo.first_interface_sha256,opaque_H6_payloads:230,all_start_boards_and_O5_legal:true,all_legal_X6_interfaces_checked:true,all_earlier_terminals_checked:true,all_child_payload_identities_preserved:true,inherited_policy_methods_unchanged:true,ordinary_terminal_timing_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,adoption_observer_calls_original_method_unchanged:true,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:rr.loaded_repository_python},"Exact230 actual runtime handoffs");
const plays=[];
for(let j=0;j<4;j++){
 const selected=BATCH_MOVES[j],fx=batches[j],batch=plan.fixture_batches[j],ids=Array.from({length:23},(_,k)=>j*23+k);
 eq(batch.row_ids,ids,"Frozen contiguous23 fixture IDs");eq(fx.fixture_batch_number,j,"Fixture batch number");eq(fx.fixture_H5_move,selected,"Fixture batch H5 move");eq(fx.fixture_ids,ids,"Exact fixture batch IDs");
 ok(Array.isArray(fx.ordinary_fixtures)&&fx.ordinary_fixtures.length===23,"Exactly23 fixtures per process");eq(fx.ordinary_fixtures.map(p=>p.id),ids,"Batch fixture record order");plays.push(...fx.ordinary_fixtures);
}ok(plays.length===92,"92 complete ordinary fixtures");
const L=[],B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]);
for(let p=0;p<125;p++)for(let q=p+1;q<125;q++){const delta=C[q].map((v,j)=>(v-C[p][j])/4);if(delta.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[p][0]+k*delta[0])+5*(C[p][1]+k*delta[1])+C[p][2]+k*delta[2]));}ok(L.length===109,"Independent terminal lines");
const won=s=>L.some(l=>l.every(p=>s.has(p)));
function cells(v,m){ok(Array.isArray(v)&&v.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&same(v,[...new Set(v)].sort((a,b)=>a-b)),m);return new Set(v);}
let Xcallbacks=0,Oreplies=0,adoptions=0;const kinds={},roles={o30:0,o30_3100:0,o30_362:0,o30_184:0,o30_52:0,narrow90:0};
for(let i=0;i<92;i++){
 const v=plays[i],p=plan.rows[i];keys(v,["id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index","counter_case","prefix_X_moves","X_callbacks","O_replies","result","final_x","final_o","opaque_child_adoptions","steps_sha256","finite_O_replies","finite_remaining_path"],"Exact fixture record fields");
 for(const k of ["id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index","counter_case","prefix_X_moves"])eq(v[k],p[k],"Exact planned fixture "+k);
 integer(v.X_callbacks,1,58,"Finite ordinary board bound");integer(v.O_replies,0,58,"Ordinary O replies");eq(v.opaque_child_adoptions,v.O_replies,"Every actual O reply adopts exact child");sha(v.steps_sha256,"Producer-checked ordinary path hash");
 const x=cells(v.final_x,"Final X cells"),o=cells(v.final_o,"Final O cells");
 ok([...x].every(p=>!o.has(p))&&!won(x),"Disjoint nonwinning final X");
 ok([...frame.base_x,v.H5_move,...v.prefix_X_moves].every(p=>x.has(p))&&[...frame.before_o4,91,v.role==="narrow90"?90:30].every(p=>o.has(p)),"Final board extends exact X5/prefix/O5/O6 history");
 ok(v.X_callbacks>=v.prefix_X_moves.length,"All pinned prefix calls occurred");
 eq(v.finite_O_replies,p.expected_finite_O_replies,"Exact issued finite O replies");eq(v.finite_remaining_path,p.expected_finite_rank_path,"Exact finite depth path");
 if(v.H7_role==="finite4"){
  ok([122063,124058].includes(v.child_H7_index)&&["finite_lowest","finite_highest","finite_OWIN"].includes(v.counter_case)&&v.prefix_X_moves.length===4,"Exact nested finite fixture scope");
  eq(v.finite_remaining_path,[2,1,0],"Nested finite depth decreases2 to1 to0");ok(v.finite_O_replies.length===3&&v.finite_O_replies.every(q=>o.has(q)),"Final O extends every finite reply");
  const xx=new Set([...frame.base_x,v.H5_move]),oo=new Set([...frame.before_o4,91]);
  for(let k=0;k<4;k++){
   const xp=v.prefix_X_moves[k],q=k===0?30:v.finite_O_replies[k-1];
   ok(!won(xx)&&!won(oo)&&!xx.has(xp)&&!oo.has(xp),"Finite prefix begins before terminal and legal X");
   xx.add(xp);ok(!won(xx)&&!xx.has(q)&&!oo.has(q),"Finite actual X before legal O");oo.add(q);
   ok(won(oo)===(k===3&&v.counter_case==="finite_OWIN"),"Exact nested finite terminal timing");
  }
  if(v.counter_case==="finite_OWIN")ok(v.result==="OWIN"&&v.X_callbacks===4,"Four-callback finite OWIN");
  else ok(p.expected_terminal_on_prefix==="CONTINUE","Finite pure continuation remains ordinary");
 }else{
  eq(v.finite_O_replies,[],"Nonfinite reply observation empty");eq(v.finite_remaining_path,[],"Nonfinite rank observation empty");
  if(v.counter_case!=="ordinary"){
   ok(["primary","primary002","primary004","primary006","primary007","alternate"].includes(v.H7_role)&&v.prefix_X_moves.length===3,"Exact counter fixture scope");
   const q7=v.H7_role==="alternate"?34:32,endpoint=v.H7_role==="alternate"?32:34;
   ok(o.has(q7),"Actual counter O7 present in final board");
   if(v.counter_case==="forced")ok(v.prefix_X_moves[2]===endpoint&&x.has(endpoint),"Actual forced counter endpoint in X");
   else ok(v.counter_case==="OWIN"&&v.prefix_X_moves[2]!==endpoint&&v.result==="OWIN"&&v.X_callbacks===3&&o.has(endpoint),"Actual three-callback counter OWIN");
  }else ok(v.prefix_X_moves.length===2,"Ordinary fixture prefix extent");
 }
 ok(x.size===5+v.X_callbacks&&o.size===5+v.O_replies,"One actual mark per callback/reply");
 if(v.result==="DRAW")ok(v.X_callbacks===58&&v.O_replies===57&&x.size===63&&o.size===62&&x.size+o.size===125&&!won(o),"Full nonwinning ordinary DRAW geometry");
 else ok(v.result==="OWIN"&&v.O_replies===v.X_callbacks&&x.size===o.size&&won(o)&&v.X_callbacks<=57,"Actual ordinary OWIN geometry");
 Xcallbacks+=v.X_callbacks;Oreplies+=v.O_replies;adoptions+=v.opaque_child_adoptions;kinds[v.result]=(kinds[v.result]||0)+1;roles[v.role]++;
}
eq(roles,{o30:6,o30_3100:20,o30_362:18,o30_184:18,o30_52:28,narrow90:2},"Both roots and all reached child role pairs exercised");
const terminalKinds=Object.keys(kinds).sort(),fixtureHash=digest(plays);
const finitePlays=plays.filter(p=>p.H7_role==="finite4"),finiteHash=digest(finitePlays);
ok(finitePlays.length===12,"All12 finite fixture records");
const finiteRoutes=new Map();
for(const p of finitePlays){const key=[p.H5_move,p.X6_move,p.role,p.child_H7_index].join(":");if(!finiteRoutes.has(key))finiteRoutes.set(key,[]);finiteRoutes.get(key).push(p.counter_case);}
eq([...finiteRoutes.keys()].sort(),["40:100:o30_3100:122063","40:20:o30_52:122063","80:100:o30_52:124058","80:20:o30_3100:124058"].sort(),"All four exact nested finite routes");
for(const cases of finiteRoutes.values())eq(cases.slice().sort(),["finite_OWIN","finite_highest","finite_lowest"],"Three finite behaviors per route");
for(let j=0;j<4;j++){const selected=BATCH_MOVES[j],fx=batches[j],current=plays.slice(j*23,(j+1)*23);eq(fx,{format:"H5-PAIR40-80-FIXTURES-V1",frame,fixture_batch_number:j,fixture_H5_move:selected,fixture_ids:current.map(p=>p.id),ordinary_fixture_count:23,ordinary_fixtures:current,ordinary_terminal_kinds:[...new Set(current.map(p=>p.result))].sort(),fixture_transcript_sha256:digest(current),all_child_payload_identities_preserved:true,all_earlier_terminals_checked:true,ordinary_terminal_timing_checked:true,full_board_DRAW_guard_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:fx.loaded_repository_python},"Exact ordinary fixture batch accounting");}
eq(guard,{format:"H5-PAIR40-80-GUARDS-V1",frame,outside_start_rejections:115,mutations_rejected_before_public_access:64,issued_state_and_descendant_mutations_rejected:true,closed_foreign_and_fabricated_states_rejected:true,ordinary_terminal_states_rejected:true,premature_DRAW_rejected:true,full_board_DRAW_guard_checked:true,nested_runtime_exception_restored:true,runtime_restored_after_nested_exception:true,unbound_repository_module_rejected:true,all_role_hooks_authenticated:true,inherited_policy_methods_unchanged:true,strict_public_hook_exercised:true,completed_children_required_in_verifier:true,foreign_wait_has_no_family_reference:true,foreign_constructor_sequenced_before_active:true,proof_inputs:initial,loaded_repository_python:guard.loaded_repository_python},"Exact64 pre-public mutations and ordinary guards");
const driver=read("driver_report.json");
keys(driver,["format","frame","complete_source","complete_local_H5_controller","whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance","phases","artifact_downloads","candidate_validity_inherited","child_validity_inherited_from_completed_receipts","failed","seconds","all_managed_children_stopped_before_export","unreaped_children"],"Exact completed driver fields");
ok(driver.format==="H5-PAIR40-80-DRIVER-V1"&&driver.failed===false&&driver.complete_source===true&&driver.complete_local_H5_controller===true,"Successful original driver");eq(driver.frame,frame,"Driver exact frame");
ok(driver.artifact_downloads===0&&driver.candidate_validity_inherited===false&&driver.child_validity_inherited_from_completed_receipts===true,"Completed child-only inheritance");
for(const k of ["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(driver[k]===false,"Driver local scope");
ok(driver.all_managed_children_stopped_before_export===true,"Managed children stopped");eq(driver.unreaped_children,[],"No unreaped children");eq(driver.phases.map(p=>p.name),PHASES,"Eight successful isolated phases");finite(driver.seconds,0,4600,"Original driver elapsed bound");
let checkout=null,python=null,phaseSeconds=0;
for(const p of driver.phases){
 keys(p,["name","argv","limit_seconds","returncode","seconds","log"],"Exact normal process record");ok(p.returncode===0,"Original phase succeeded");const cap=p.name==="runtime"||p.name.startsWith("fixtures")?630:330;finite(p.limit_seconds,Number.MIN_VALUE,cap,"Exact process deadline");finite(p.seconds,0,cap+30,"Process elapsed bound");phaseSeconds+=p.seconds;eq(p.log,t.filePins[OUT+"/"+p.name+".log"],"Exact original process log");
 ok(Array.isArray(p.argv)&&p.argv.length===10&&p.argv.every(v=>typeof v==="string")&&p.argv[1]==="-B"&&p.argv[2]==="-u"&&p.argv[3].endsWith("/"+P+"/verify.py"),"Exact private verifier invocation");
 const root=p.argv[3].slice(0,-(P+"/verify.py").length);ok(root.startsWith("/")&&root.endsWith("/")&&p.argv[0].startsWith("/"),"Absolute interpreter and checkout");if(checkout===null){checkout=root;python=p.argv[0];}eq(root,checkout,"Single original checkout");eq(p.argv[0],python,"Single private interpreter");eq(p.argv.slice(4),["--authority-sha256",A.sha256,"--output",checkout+OUT,"--phase",p.name],"Exact phase authority/output arguments");
}
ok(phaseSeconds<=driver.seconds+0.5,"Managed phases fit original driver interval");
eq(read("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real-signal registration/wait cleanup preflight");
const outputs=Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])),receiptInputs=merge(initial,outputs);ok(Object.keys(receiptInputs).length===663,"663 receipt inputs");
const flags=["all_start_boards_and_O5_legal","all_legal_X6_interfaces_checked","all_earlier_terminals_checked","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception","completed_children_required_in_verifier","ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected","all_role_hooks_authenticated","full_board_DRAW_guard_checked","fresh_explicit_and_default_constructors_checked","all_nested_finite_prefixes_checked","failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"];
const verified={format:"H5-PAIR40-80-COMPLETE-V1",complete_source:true,complete_local_H5_controller:true,frame,runtime_H5_starts:2,runtime_X6_interfaces:230,role_handoffs:{o30:48,o30_3100:138,o30_362:28,o30_184:4,o30_52:10,narrow90:2},max_start_remaining:4,geometric_X7_interfaces:25990,next_roles:{direct:21468,primary:3224,primary002:940,primary004:84,primary006:8,primary007:16,alternate:20,finite4:4,narrow90:226},ordinary_fixture_count:92,ordinary_fixtures:plays,ordinary_terminal_kinds:terminalKinds,fixture_batches:4,fixture_batch_H5_moves:BATCH_MOVES,fixture_batch_sha256:batches.map(fx=>fx.fixture_transcript_sha256),nested_finite_fixture_count:12,nested_finite_route_instances:4,nested_finite_H7_indices:[122063,124058],finite_fixture_transcript_sha256:finiteHash,first_interface_sha256:geo.first_interface_sha256,second_interface_sha256:geo.second_interface_sha256,fixture_transcript_sha256:fixtureHash,opaque_H6_payloads:230,outside_start_rejections:115,mutation_rejection_count:64,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,completed_child_inputs:boundaries,gate_outputs:outputs,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:receiptInputs,...Object.fromEntries(flags.map(k=>[k,true]))};
eq(read("verified.json"),verified,"Exact complete ordinary H5 receipt");
const verifiedPin=t.filePins[OUT+"/verified.json"],explicit=merge(receiptInputs,{[OUT+"/verified.json"]:verifiedPin});ok(Object.keys(explicit).length===664,"664 explicit-constructor inputs");
eq(read("complete.json"),{format:"H5-PAIR40-80-DEFAULT-V1",root:OUT,authority:A,verified:verifiedPin},"Original no-argument default descriptor");
const defaults=merge(explicit,{[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===665,"665 no-argument default inputs");
eq(read("default_contract.json"),{format:"H5-PAIR40-80-DEFAULT-CONTRACT-V1",frame,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,max_start_remaining:4,all_H5_roots_and_child_roles_checked:true,strict_public_hook_exercised:true,failed_constructor_probe_disposal_checked:true,aggregate_reduction_without_live_family:true,phase_envelopes_released_after_validation:true,proof_inputs:defaults},"Fresh actual explicit and default constructors");
const perf=read("performance.json");keys(perf,["rss_kib","fresh_explicit_and_no_argument_defaults_passed","initial_proof_inputs","proof_inputs","explicit_proof_inputs","default_proof_inputs"],"Exact performance fields");integer(perf.rss_kib,1,245760,"Observed RSS bound");
ok(perf.fresh_explicit_and_no_argument_defaults_passed===true&&perf.initial_proof_inputs===656&&perf.proof_inputs===663&&perf.explicit_proof_inputs===664&&perf.default_proof_inputs===665,"Fresh default boundary performance");
const s=t.objectSummary;integer(s.unique_objects,1,64,"Object cap");integer(s.unique_gzip_bytes,1,4*M,"Compressed cap");eq(s.raw_objects_checked,s.unique_objects,"Every gzip object checked");eq(s.verified_raw_file_bytes,names.reduce((n,k)=>n+t.filePins[k].bytes,0),"Every original raw byte checked");ok(s.verified_raw_file_bytes<=16*M,"Raw output cap");eq(s.captured_metadata_bytes,s.verified_raw_file_bytes,"Every UTF8 byte retained");eq(s.captured_binary_bytes,0,"No binary output bytes");eq(s.unique_objects,t.manifest.value.objects,"Manifest exact object count");eq(t.manifest.value.raw_file_count,21,"Manifest exact file count");
return{...baseline,status:"ACCEPT_COMPLETE_PRODUCER_H5_CONTROLLER",sourceCompletionAccepted:true,complete_source:true,complete_local_H5_controller:true,H5_roots:2,selected_X5:[40,80],selected_O5:91,X6_interfaces:230,distinct_H6_children:229,role_handoffs:{o30:48,o30_3100:138,o30_362:28,o30_184:4,o30_52:10,narrow90:2},geometric_X7_interfaces:25990,geometric_next_roles:{direct:21468,primary:3224,primary002:940,primary004:84,primary006:8,primary007:16,alternate:20,finite4:4,narrow90:226},child_default_input_counts:{o30:337,o30_3100:391,o30_362:402,o30_184:451,o30_52:475,narrow90:37,union:640},ordinary_fixture_count:92,ordinary_fixture_results:kinds,fixture_batches:4,fixture_batch_H5_moves:BATCH_MOVES,fixture_batch_sha256:batches.map(fx=>fx.fixture_transcript_sha256),forced_counter_fixture_count:34,actual_OWIN_counter_fixture_count:34,nested_finite_fixture_count:12,nested_finite_route_instances:4,actual_OWIN_finite_fixture_count:4,finite_fixture_transcript_sha256:finiteHash,ordinary_fixture_X_callbacks:Xcallbacks,ordinary_fixture_O_replies:Oreplies,ordinary_fixture_child_adoptions:adoptions,ordinary_terminal_kinds:terminalKinds,opaque_H6_payloads:230,max_start_remaining:4,mutation_rejections:64,outside_start_rejections:115,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,first_interface_sha256:geo.first_interface_sha256,second_interface_sha256:geo.second_interface_sha256,fixture_transcript_sha256:fixtureHash,fullplay_paths:"producer_checked_and_cross_receipt_bound",static_input_count:655,initial_input_count:656,receipt_input_count:663,explicit_input_count:664,default_input_count:665,default_inputs:defaults,original_files:21,original_raw_bytes:s.verified_raw_file_bytes,original_gzip_objects:s.unique_objects,original_gzip_bytes:s.unique_gzip_bytes,restoration_manifest:part(t.manifest.pin),managed_phases:8,all_managed_children_stopped:true,seconds:driver.seconds,rss_kib:perf.rss_kib,failed_constructor_probe_disposal_checked:true,aggregate_reduction_without_live_family:true,phase_envelopes_released_after_validation:true};
}
