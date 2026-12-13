function checkRetiming44Recovery(t,u,refs,observed){
"use strict";
const M=1024*1024,P="exploration/recovered_second_frontier001/root_shared_early0_001/retiming44_adapter002";
const A={bytes:271013,sha256:"6877c3e98c1f9d8925e5569ce033a2670a004ca6ac4132cf0ab5a11aa5ef5bc5"};
const {ok,same,parse,bytes,rawMeta,encoded}=u,eq=(a,b,m)=>ok(same(a,b),m);
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m),pin=s=>rawMeta(bytes(s));
const integer=(x,lo,hi,m)=>ok(Number.isSafeInteger(x)&&x>=lo&&x<=hi,m),finite=(x,lo,hi,m)=>ok(typeof x==="number"&&Number.isFinite(x)&&x>=lo&&x<=hi,m);
const part=p=>({bytes:p.bytes,sha256:p.sha256});
function map(raw){ok(u.object(raw),"Pin map");const out={};for(const[name,p]of Object.entries(raw)){ok(name&&!name.startsWith("/")&&!name.includes("\\")&&!name.split("/").some(x=>!x||x==="."||x===".."),"Safe input path");u.pinShape(p,32*M);out[name]=part(p);}return out;}
function merge(...maps){const out={};for(const m of maps)for(const[name,p]of Object.entries(m)){if(Object.hasOwn(out,name))eq(out[name],part(p),"Conflicting input pin");out[name]=part(p);}return out;}
keys(refs,["authority","dependencies","expected_geometry","expected_handoffs","expected_fixture_plan","peer_geometry_report","source_binding"],"Frozen reference set");
eq(pin(refs.authority),A,"Exact parent authority");
const a=parse(refs.authority);
ok(a.format==="RETIMING44-ORDINARY-H6-AUTHORITY-V2"&&a.prefix===P&&a.bound_completed_children===true,"Completed four-child authority");
eq(a.basis,"f3594e572b7ccfdfe65adb8be194de7bd203d401","Immutable153 basis");
for(const flag of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[flag]===false,"Authority local scope");
eq(pin(refs.expected_geometry),{bytes:41185,sha256:"2f7fa07fbffd741c647d5f3a7216d40f3e5dbfc93a4664e45106d32e5025268b"},"Exact geometry reference");
eq(pin(refs.expected_handoffs),{bytes:1208,sha256:"d34919beb48eb0dc50c9d520cb5e3b56e68840c15909e9eb415fee4dfdb2431c"},"Exact indexed handoff reference");
eq(pin(refs.expected_fixture_plan),{bytes:5730,sha256:"a103751d38a1efbc669a69333a079c94788a640037bf8632220c9517d2648d66"},"Exact88 fixture plan");
eq(pin(refs.peer_geometry_report),{bytes:7598,sha256:"f3506ed1f2952d8cf7b9d4a07bdca9119c5ce8ffcee900c61757e4326fa68cdf"},"Independent role geometry");
const expectedGeometry=parse(refs.expected_geometry),expectedHandoffs=parse(refs.expected_handoffs),fixturePlan=parse(refs.expected_fixture_plan);
const derived=deriveRetiming44Expected(u,retimingGeometry(),parse(refs.peer_geometry_report));
eq(derived.geometry,expectedGeometry,"Fresh independent4972 geometry");
eq(derived.fixture_plan,fixturePlan,"Fresh88 fixture starts");eq(a.frame,expectedGeometry.frame,"Authority exact frame");
ok(typeof refs.source_binding==="string"&&bytes(refs.source_binding).length<=4096,"Frozen source binding bound");
const binding=parse(refs.source_binding);
keys(binding,["format","source","authority","output","source_outputs_read"],"Exact binding fields");
ok(binding.format==="RETIMING44-SOURCE-BINDING-V2"&&binding.source_outputs_read===false,"Pre-output binding");
eq(binding.authority,A,"Binding authority");
const S=binding.source;
keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Exact source fields");
for(const k of ["run_id","job_id","run_attempt"])integer(S[k],1,Number.MAX_SAFE_INTEGER,"Source integer");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===".github/workflows/retiming44_adapter002.yml","Source workflow/head");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(binding.output,OUT,"Original output directory");
for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed original source "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="RETIMING44-STREAMED-FILES-V2"&&t.sourceCompletionAccepted===false,"Transport-only input");
eq(t.source,S,"Original transport identity");eq(t.sourceBinding,pin(refs.source_binding),"Frozen source binding");eq(t.sourceJobSuccess,success,"Observed source success");
const roles=["main60","direct","finite26","finite22"],expectedCounts={main60:843,direct:45,finite26:65,finite22:63},boundaries={},deps={};
keys(refs.dependencies,roles,"Four exact raw dependency records");
for(const role of roles){
 const raw=refs.dependencies[role],p=a.providers[role].dependency,d=parse(raw);
 eq(pin(raw),part(p),"Dependency bytes "+role);eq(part(a.files[p.path]),part(p),"Dependency is an initial input");
 ok(d.format==="RETIMING44-COMPLETED-H7-PREMISE-V2"&&d.role===role&&d.accepted_completed_source===true,"Completed dependency");
 eq([d.prefix,d.module],[a.providers[role].prefix,a.providers[role].module],"Exact provider entry");
 const child=map(d.proof_inputs);ok(Object.keys(child).length===expectedCounts[role],"Complete child boundary count");
 for(const[name,pin0]of Object.entries(a.providers[role].code))eq(child[name],part(pin0),"Exact inherited code");
 for(const field of ["authority","default_descriptor","receipt"])eq(child[d[field].path],part(d[field]),"Child metadata self binding");
 boundaries[role]=child;deps[role]=d;
}
const childUnion=merge(...roles.map(role=>boundaries[role]));ok(Object.keys(childUnion).length===963,"Exact child union");
const statics=map(a.files);ok(Object.keys(statics).length===355,"Exact pre-restore file count");
const initial=merge(statics,{[P+"/authority.json"]:A},childUnion);ok(Object.keys(initial).length===1271,"Exact runtime union");
for(const role of ["main60","finite26","finite22"]){
 const root=deps[role].receipt.path.slice(0,-"/verified.json".length),name=root+(role==="main60"?"/index.json":"/finite.index.json");
 eq(initial[name],expectedHandoffs.child_index_pins[role],"Accepted index matches independent depth derivation");
}
const baseline={format:"RETIMING44-INDEPENDENT-RECOVERY-V2",source:S,source_binding:pin(refs.source_binding),authority:A,source_job_success:success,sourceCompletionAccepted:false,
 complete_local_H6_controller:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 child_certificates_replayed:false,python_or_native_execution:false,original_log:part(t.original_log)};
const diagnostics=[];
if(!success)diagnostics.push("original_job_not_success");
if(!t.hasManifest)diagnostics.push("no_manifest");
if(!t.manifestClaimsComplete)diagnostics.push("manifest_not_complete");
if(!t.allFilesHashChecked)diagnostics.push("original_files_incomplete");
if(t.missingFiles.length)diagnostics.push("missing_original_files");
if(t.unreferencedObjects.length)diagnostics.push("unreferenced_original_objects");
if(diagnostics.length)return{...baseline,status:"RECOVERED_DIAGNOSTICS_ONLY",diagnostics,verified_files:Object.keys(t.filePins).length};
const runNames=["geometry.json","runtime.json","verified.json","default_contract.json","performance.json","driver_report.json","child_restore.log","verify.log","termination_preflight.json"];
const expectedNames=[P+"/complete.json",...runNames.map(n=>OUT+"/"+n)].sort();
eq(Object.keys(t.filePins).sort(),expectedNames,"All ten exact original files");
eq(Object.keys(t.captured).sort(),expectedNames,"All exact text bytes captured");
function read(name){const full=name==="complete.json"?P+"/complete.json":OUT+"/"+name;const raw=t.captured[full];ok(typeof raw==="string","Captured text");eq(pin(raw),t.filePins[full],"Original text pin");return parse(raw);}
eq(t.manifest.value.authority,A,"Manifest authority after streaming");eq(t.manifest.value.frame,a.frame,"Manifest exact local frame");
eq(t.manifest.value.child_restore_manifest,a.main60_restore.manifest,"Inherited permanent main60 archive");
const stopped=read("driver_report.json"),phases=stopped.phases;
ok(stopped.format==="RETIMING44-DRIVER-V2"&&stopped.failed===false&&stopped.complete_local_H6_controller===true,"Successful original driver");
eq(stopped.frame,a.frame,"Driver frame");
ok(stopped.all_managed_children_stopped_before_export===true,"All managed children stopped");eq(stopped.unreaped_children,[],"No unreaped child");
ok(stopped.artifact_downloads===0&&stopped.child_certificates_replayed===false&&stopped.main60_archive_restored===true,"Exact inherited restoration semantics");
ok(stopped.whole_H6_router_complete===false&&stopped.ordinary_opening_complete===false,"Driver local scope");
eq(phases.map(p=>p.name),["child_restore","verify"],"Two isolated successful phases");
finite(stopped.seconds,0,4900,"Driver time bound");
for(let i=0;i<phases.length;i++){const p=phases[i];ok(p.returncode===0&&p.failed!==true,"Original phase success");finite(p.seconds,0,4900,"Phase elapsed time");finite(p.limit_seconds,0,i===0?900:3600,"Phase budget");eq(p.log,t.filePins[OUT+"/"+p.name+".log"],"Exact original phase log");ok(Array.isArray(p.argv)&&p.argv.every(x=>typeof x==="string"),"Recorded process arguments");}
const verifyArgs=phases[1].argv;
ok(verifyArgs.length===8&&verifyArgs[1]==="-B"&&verifyArgs[2]==="-u"&&verifyArgs[3].endsWith("/"+P+"/verify.py"),"Exact isolated verifier entry");
const cwd=verifyArgs[3].slice(0,-(P+"/verify.py").length);
ok(cwd.startsWith("/")&&cwd.endsWith("/"),"Absolute checkout path");
eq(verifyArgs.slice(4),["--authority-sha256",A.sha256,"--output",cwd+OUT],"Exact verifier authority/output");
const restoreArgs=phases[0].argv;eq(restoreArgs[0],verifyArgs[0],"Same private Python");
eq(restoreArgs.slice(1),["-B","-u",cwd+a.providers.main60.prefix+"/durable.py","restore","--authority-sha256",deps.main60.authority.sha256,
 "--manifest",cwd+a.main60_restore.manifest.path,"--manifest-sha256",a.main60_restore.manifest.sha256],"Exact completed main60 restoration");
eq(read("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real-signal preflight");

const geometry=read("geometry.json");
eq(geometry,{...expectedGeometry,independent_endpoint_lines_match:true,proof_inputs:initial},"Fresh exact geometry receipt");
const rt=read("runtime.json");
keys(rt,["format","frame","runtime_H6_starts","runtime_X7_interfaces","role_handoffs","remaining_counts","nested_decrements","max_start_remaining","handoff_sha256","ordinary_fixtures","ordinary_terminal_kinds","mutation_rejections","guard_rejections","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","ordinary_terminal_timing_checked","premature_DRAW_rejected","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception","loaded_repository_python","proof_inputs"],"Exact runtime fields");
ok(rt.format==="RETIMING44-ORDINARY-RUNTIME-V2"&&rt.runtime_H6_starts===44&&rt.runtime_X7_interfaces===4972&&rt.max_start_remaining===3,"Runtime exact local scope");
eq(rt.frame,a.frame,"Runtime frame");eq(rt.role_handoffs,{main60:4928,direct:2,finite26:20,finite22:22},"All4972 role handoffs");
eq(rt.remaining_counts,expectedHandoffs.role_remaining_counts,"Actual accepted child depths");
eq(rt.nested_decrements,{main60:[2,1,0],finite26:[2,1,0],finite22:[2,1,0]},"All nested decrement probes");
eq(rt.handoff_sha256,expectedHandoffs.handoff_transcript.sha256,"Exact actual child identity transcript");
eq(rt.proof_inputs,initial,"Runtime exact original initial closure");
for(const flag of ["all_child_payload_identities_preserved","inherited_policy_methods_unchanged","ordinary_terminal_timing_checked","premature_DRAW_rejected","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception"])ok(rt[flag]===true,"Runtime guard "+flag);
const mutations=[];
for(const role of ["direct","finite22","finite26","main60"])for(const label of ["equal_value_policy_replacement",role.startsWith("finite")?"finite_reply_mutation":"pure_mask_mutation","nested_container_identity","outer_field_mutation","child_field_mutation"])mutations.push(role+":"+label);
eq(rt.mutation_rejections,mutations,"All20 pre-public payload/state mutation probes");
eq(rt.guard_rejections,["foreign_state","fabricated_issued_owner","wrong_state_type","illegal_X_move","outside_literal_start_domain","premature_DRAW","cached_public_unbound_module"],"Exact input and cache guard probes");
const loaded=rt.loaded_repository_python;
ok(Array.isArray(loaded)&&loaded.length>0&&loaded.every(n=>typeof n==="string"&&n.endsWith(".py")&&Object.hasOwn(initial,n)),"Every loaded repository module bound");
eq(loaded,[...new Set(loaded)].sort(),"Unique sorted loaded modules");
const required=[P+"/verify.py",P+"/source.py",P+"/common.py",P+"/domains.py",...roles.map(r=>a.providers[r].prefix+"/"+a.providers[r].module+".py"),a.providers.direct.prefix+"/source.py"];
for(const name of required)ok(loaded.includes(name),"Actual verifier and all child entry modules loaded");
const fixtures=rt.ordinary_fixtures;
ok(Array.isArray(fixtures)&&fixtures.length===88,"All88 ordinary fixtures");
const fixtureCounts={main60:0,direct:0,finite26:0,finite22:0},terminalCounts={};
for(let i=0;i<fixtures.length;i++){
 const f=fixtures[i];keys(f,["H6_index","first_X7","reverse","role","calls","result"],"Exact ordinary fixture record");
 eq({H6_index:f.H6_index,first_X7:f.first_X7,reverse:f.reverse,role:f.role},fixturePlan[i],"Actual planned start/orientation/role");
 integer(f.calls,1,57,"Ordinary fixture call bound");ok((f.result==="DRAW"&&f.calls===57)||(f.result==="OWIN"&&f.calls<=56),"Actual ordinary terminal timing");
 fixtureCounts[f.role]++;terminalCounts[f.result]=(terminalCounts[f.result]||0)+1;
}
eq(fixtureCounts,{main60:44,direct:2,finite26:20,finite22:22},"Every special and regular fixture");
const terminalKinds=Object.keys(terminalCounts).sort();eq(rt.ordinary_terminal_kinds,terminalKinds,"Only observed terminal kinds");
const gateOutputs=Object.fromEntries(["geometry.json","runtime.json"].map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]]));
const receiptInputs=merge(initial,gateOutputs);ok(Object.keys(receiptInputs).length===1273,"Exact receipt closure");
const flags=["exact_actual_virtual_board_equalities","all_earlier_terminals_checked","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception","completed_children_required_in_verifier","ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected","all_role_hooks_authenticated","cached_public_access_rechecks_loaded_modules","all_special_indices_bound","nested_finite_decrements_checked","fresh_explicit_and_default_constructors_checked"];
const expectedReceipt={format:"RETIMING44-ORDINARY-H6-COMPLETE-V2",complete_local_H6_controller:true,
 frame:a.frame,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 runtime_H6_starts:44,runtime_X7_interfaces:4972,role_handoffs:{main60:4928,direct:2,finite26:20,finite22:22},
 max_start_remaining:3,ordinary_fixture_count:88,completed_child_inputs:boundaries,child_validity_inherited_from_completed_receipts:true,
 child_certificates_replayed:false,gate_outputs:gateOutputs,handoff_sha256:expectedHandoffs.handoff_transcript.sha256,
 ordinary_fixtures:fixtures,ordinary_terminal_kinds:terminalKinds,mutation_rejection_count:20,proof_inputs:receiptInputs,
 ...Object.fromEntries(flags.map(f=>[f,true]))};
const verified=read("verified.json");eq(verified,expectedReceipt,"Exact complete original controller receipt");
const verifiedPin=t.filePins[OUT+"/verified.json"],explicit=merge(receiptInputs,{[OUT+"/verified.json"]:verifiedPin});
ok(Object.keys(explicit).length===1274,"Exact explicit constructor boundary");
eq(read("complete.json"),{format:"RETIMING44-ORDINARY-DEFAULT-V2",root:OUT,authority:A,verified:verifiedPin},"Exact original default descriptor");
const defaults=merge(explicit,{[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===1275,"Exact default closure");
eq(read("default_contract.json"),{format:"RETIMING44-ORDINARY-DEFAULT-CHECK-V2",actual_explicit_constructor_checked:true,
 actual_no_argument_constructor_checked:true,starts_checked:44,receipt:verifiedPin,proof_inputs:defaults,ordinary_opening_complete:false,concrete_Lean_instance:false},"Actual explicit and no-argument default boundary");
const performance=read("performance.json");
keys(performance,["format","seconds","rss_kib","fresh_explicit_default_passed","fresh_no_argument_default_passed","runtime_restored","child_certificates_replayed"],"Exact performance fields");
ok(performance.format==="RETIMING44-ORDINARY-PERFORMANCE-V2"&&performance.fresh_explicit_default_passed===true&&performance.fresh_no_argument_default_passed===true&&performance.runtime_restored===true&&performance.child_certificates_replayed===false,"Actual bounded gate/default checks");
finite(performance.seconds,0,4800,"Gate elapsed time");integer(performance.rss_kib,1,245760,"Resident-memory bound");
return {...baseline,status:"ACCEPT_COMPLETE_PRODUCER_RETIMING44_CONTROLLER",sourceCompletionAccepted:true,complete_local_H6_controller:true,
 roots:44,interfaces:4972,role_handoffs:rt.role_handoffs,remaining_counts:rt.remaining_counts,
 handoff_sha256:rt.handoff_sha256,ordinary_fixture_count:88,ordinary_terminal_kinds:terminalKinds,ordinary_terminal_counts:terminalCounts,
 mutation_rejection_count:20,child_input_counts:expectedCounts,child_union_count:963,initial_input_count:1271,
 receipt_input_count:1273,explicit_input_count:1274,default_input_count:1275,default_inputs:defaults,
 all_current_input_pins_bound:true,child_policy_methods_inherited:true,
 original_files:10,original_raw_bytes:t.objectSummary.verified_raw_file_bytes,
 original_gzip_objects:t.objectSummary.unique_objects,original_gzip_bytes:t.objectSummary.unique_gzip_bytes,
 restoration_manifest:part(t.manifest.pin),phase_receipts:2,all_managed_children_stopped:true,
 seconds:performance.seconds,rss_kib:performance.rss_kib};
function deriveRetiming44Expected(u,g,peer){
"use strict";
const {ok,same,encoded,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m);
ok(peer.format==="RETIMING44-ROLE-INTERFACE-GEOMETRY-V1"&&peer.roots===44&&peer.interfaces===4972,"Peer geometry contract");
const base=[0,1,120],before=[4,31,33,62,91],mainBefore=g.sort([...before,60]),broadBase=g.sort([...base,60]),broadBefore=g.sort([...before,30]);
const roles={main60:4928,direct:2,finite26:20,finite22:22};
const special={direct:[243,48873],finite26:[317,494,703,847,897,902,51129,55798,104270,108053,122453,123718,126593,127881,127903,139473,140853,198066,203837,240463],finite22:[748,753,1369,1438,1444,38578,42546,103098,104248,106877,108032,123740,140876,171301,181797,197571,198061,203431,203833,246791,246903,246904]};
const frame={base_x6:base,before_o5:before,reply_o6:"unique_winning_hole",admitted_H6:44,legal_X7_interfaces:4972,main60_handoffs:4928,special_handoffs:44,role_handoffs:roles,special_indices:special,local_H6_only:true,whole_H6_router_complete:false};
const choose=(n,k)=>{if(n<k)return 0;let r=1;for(let j=1;j<=k;j++)r=r*(n-j+1)/j;ok(Number.isSafeInteger(r),"Exact colex");return r;};
function index(x,b,o,k){const v=g.B.filter(p=>!b.includes(p)&&!o.includes(p)),a=x.filter(p=>!b.includes(p));ok(a.length===k&&b.every(p=>x.includes(p))&&!x.some(p=>o.includes(p)),"Frame");return a.reduce((s,p,j)=>s+choose(v.indexOf(p),j+1),0);}
const parents=[],exceptional=[],regular=[],roleRows=[],mainIndices=[],fixtures=[];
const counts={main60:0,direct:0,finite26:0,finite22:0};let previous=-1;
for(const parent of peer.parents){
 const i=parent.H6_index,x=parent.x6,q=parent.reply_O6;
 ok(i>previous&&index(x,base,before,3)===i,"Ordered literal parent");previous=i;
 eq(g.status(x,before).holes,[q],"Forced actual O6");ok(!g.won(x)&&!g.won([...before,q]),"Earlier actual terminals");
 parents.push([i,x,q]);const moves=g.B.filter(p=>!x.includes(p)&&!before.includes(p)&&p!==q);
 ok(moves.length===113,"113 children");let first=null;
 for(const xp of moves){
  const xx=g.sort([...x,xp]),isSpecial=xp===60,v=isSpecial?broadBefore:mainBefore,b=isSpecial?broadBase:base;
  const ci=index(xx,b,v,isSpecial?3:4),answer=isSpecial?30:60;
  const role=isSpecial?Object.keys(special).find(r=>special[r].includes(ci)):"main60";
  ok(role&&!g.won(xx)&&!g.won(v),"Safe child frame");eq(g.status(xx,v).holes,[q],"Unique virtual reply");
  eq(g.status(v,xx).holes,[],"No prior O win on next move");eq(g.sort([...v,q]),g.sort([...before,q,answer]),"Exact actual/virtual board equality");
  counts[role]++;roleRows.push([i,xp,role,ci,q,answer]);
  const row=[i,xp,ci,q,answer];if(isSpecial)exceptional.push(row);else{regular.push(row);mainIndices.push(ci);if(first===null)first=xp;}
 }
 fixtures.push({H6_index:i,first_X7:first,reverse:false,role:"main60"},{H6_index:i,first_X7:60,reverse:true,role:parent.special.role});
}
eq(counts,roles,"Exact role counts");ok(new Set(mainIndices).size===4928,"Unique main60 indices");mainIndices.sort((a,b)=>a-b);
const regularPin=rawMeta(bytes(encoded(regular))),rolePin=rawMeta(bytes(encoded(roleRows)));
eq(regularPin,peer.original_regular_transcript,"Prior exact regular transcript");eq(rolePin,peer.role_transcript,"Independent exact four-role transcript");
const geometry={format:"RETIMING44-GEOMETRY-V2",frame,parents,exceptional,main60_indices:mainIndices,
 regular_transcript:regularPin,role_transcript:rolePin,role_handoffs:roles,all_special_indices_bound:true,
 all_actual_and_virtual_X7_nonwinning:true,all_earlier_O_boards_nonwinning:true,all_forced_replies_unique:true,all_handoff_boards_identical:true};
return {geometry,fixture_plan:fixtures,geometry_bytes:rawMeta(bytes(encoded(geometry))),source_execution_claimed:false,accepted_finite22_required:true};
}


function retimingGeometry(){
 const B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),L=[],sort=a=>a.slice().sort((a,b)=>a-b);
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
  const step=C[b].map((v,j)=>(v-C[a][j])/4);
  if(step.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;
  L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*step[0])+5*(C[a][1]+k*step[1])+C[a][2]+k*step[2]));
 }
 ok(L.length===109&&new Set(L.map(l=>sort(l).join(","))).size===109,"Independent endpoint geometry");
 const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));};
 const status=(x,o)=>{const xs=new Set(x),os=new Set(o),holes=new Set();let live_max=0;
  for(const l of L){if(l.some(p=>os.has(p)))continue;const live=l.filter(p=>!xs.has(p));live_max=Math.max(live_max,5-live.length);if(live.length===1)holes.add(live[0]);}
  return{live_max,holes:sort([...holes])};
 };
 return{B,L,sort,won,status};
}
}
