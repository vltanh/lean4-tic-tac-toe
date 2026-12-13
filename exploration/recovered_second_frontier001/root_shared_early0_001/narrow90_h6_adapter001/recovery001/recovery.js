function createNarrow90H6Recovery(u){
"use strict";
const references=(function narrow90RecoveryReferences(refs,u,observed){
"use strict";
const ok=u.ok,P="exploration/recovered_second_frontier001/root_shared_early0_001/narrow90_h6_adapter001",W=".github/workflows/narrow90_h6_adapter001.yml",M=1024*1024;
const pins={
authority:{bytes:3462,sha256:"36a97a2326e34ca0beb06fc05162c6b281932a38b02322278ae3a5a2805a1db3"},
launch:{bytes:1323,sha256:"8daaeedb3f0bd1d45b532844f3e0af67c9972ff01246fac633a536fef1930932"},
dependency:{bytes:5478,sha256:"95140eaa3e8bcc9be2096dc66d336f63df39e2406813eb51c60f0221a396e197"},
child_receipt:{bytes:6306,sha256:"701d919d9328e267e2e63ea52ee6768c8cad0c64a60fe8b2265d931200e84ec6"}};
const parsed={};for(const[k,p]of Object.entries(pins)){ok(typeof refs[k]==="string","Reference text "+k);u.checked(u.bytes(refs[k]),p,M);parsed[k]=u.parse(refs[k]);}
ok(typeof refs.source_binding==="string"&&u.bytes(refs.source_binding).length<=4096,"Source binding bound");
const binding=u.parse(refs.source_binding),bindingPin=u.rawMeta(u.bytes(refs.source_binding));
ok(u.same(Object.keys(binding).sort(),["format","source","output","authority","launch","source_outputs_read"].sort()),"Binding exact fields");
ok(binding.format==="NARROW90-H6-SOURCE-BINDING-V1"&&binding.source_outputs_read===false,"Pre-output source binding");
ok(u.same(binding.authority,pins.authority)&&u.same(binding.launch,pins.launch),"Frozen launch identities");
const source=binding.source;
ok(u.same(Object.keys(source).sort(),["run_id","job_id","head_sha","run_attempt","workflow_path"].sort()),"Source fields");
for(const k of ["run_id","job_id","run_attempt"])ok(Number.isSafeInteger(source[k])&&source[k]>0,"Source integer "+k);
ok(/^[a-f0-9]{40}$/.test(source.head_sha)&&source.workflow_path===W,"Source path/head");
for(const[k,v]of Object.entries(source))ok(observed[k]===v,"Observed source "+k);
ok(observed.job_status==="completed"&&["success","failure","cancelled","timed_out","action_required","neutral","skipped","stale"].includes(observed.job_conclusion),"Completed observed original job");
const output=P+"/runs/actions-"+source.run_id+"-"+source.run_attempt;
ok(binding.output===output,"Original run output");
const frame={base_x6:[0,1,30,60,120],before_o5:[4,31,33,62,91],reply_o6:90,raw_H6:115,admitted_H6:114,legal_X7_interfaces:12882,child_H7:6441,each_child_multiplicity:2,local_H6_only:true,whole_H6_router_complete:false};
const sourceRecord={format:"NARROW90-H6-SOURCE-RUN-V1",run_id:source.run_id,run_attempt:source.run_attempt,head_sha:source.head_sha,workflow_path:W,output,authority:pins.authority,launch:pins.launch,frame,completed_child_required:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
const limits={files:12,file_bytes:M,member_bytes:4*M,bundle_bytes:6*M,gzip_bytes:2*M,base64_characters:3*M,chunk_characters:8192};
const A=parsed.authority,L=parsed.launch,D=parsed.dependency,C=parsed.child_receipt;
ok(A.format==="NARROW90-ORDINARY-H6-AUTHORITY-V1"&&A.prefix===P&&u.same(A.frame,frame),"Authority scope");
ok(L.format==="NARROW90-H6-LAUNCH-V1"&&L.prefix===P&&L.basis===A.basis&&L.workflow_path===W&&u.same(L.authority,pins.authority),"Launch contract");
ok(u.same(L.export_limits,limits)&&u.same(L.input_counts,{initial:34,receipt:36,default:37}),"Bound limits/closure");
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(A[k]===false&&L[k]===false,"Local scope "+k);
ok(D.format==="NARROW90-H6-COMPLETED-CHILD-V1"&&D.accepted_completed_source===true&&D.max_reply_remaining===1,"Accepted child premise");
ok(C.format==="B30-EARLY0-H7-FRAME-VERIFIED-V1"&&C.complete_source===true&&u.same(C.frame,D.frame),"Child receipt scope");
ok(C.raw_positions===6441&&C.nonwinning_positions===6441&&C.direct_positions===6440&&C.finite_positions===1&&C.local_originals===788&&C.max_reply_remaining===1,"Child receipt counts");
const part=p=>({bytes:p.bytes,sha256:p.sha256});
function merge(...maps){const out={};for(const map of maps)for(const[n,p]of Object.entries(map)){u.pinShape(p,512*M);const v=part(p);ok(!(n in out)||u.same(out[n],v),"Input conflict "+n);out[n]=v;}return out;}
ok(u.same(part(D.receipt),pins.child_receipt)&&u.same(D.proof_inputs,merge(C.proof_inputs,{[D.receipt.path]:pins.child_receipt}))&&Object.keys(D.proof_inputs).length===27,"Exact accepted child closure");
const initial=merge(A.files,D.proof_inputs,{[P+"/authority.json"]:pins.authority});
ok(Object.keys(A.files).length===6&&Object.keys(A.code).length===5&&Object.keys(initial).length===34,"Exact initial closure");
const names=["geometry.json","runtime.json","default_contract.json","verified.json","source.json","driver_report.json","termination_preflight.json","verify.log"];
const normal=names.map(n=>output+"/"+n).concat(P+"/verified.json").sort(),allowed=normal.concat(output+"/failure.txt");
return {P,W,M,pins,A,L,D,C,source,binding,bindingPin,sourceRecord,sourceJobSuccess:observed.job_conclusion==="success",output,frame,limits,initial,part,merge,names,normal,allowed};
}
);
const geometry=(function narrow90Geometry(u){
 const B=[0,1,30,60,120],O5=[4,31,33,62,91],O6=[4,31,33,62,90,91],Q=Array.from({length:125},(_,i)=>i),V=Q.filter(p=>!B.includes(p)&&!O6.includes(p)),L=[];
 const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],sort=x=>x.slice().sort((a,b)=>a-b);
 for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const x=xyz(a),y=xyz(z),d=y.map((v,j)=>v-x[j]);if(d.some(v=>v%4))continue;const step=d.map(v=>v/4);if(step.some(v=>Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2]));}
 u.ok(L.length===109&&V.length===114,"Independent geometry");
 const won=x=>L.some(l=>l.every(p=>x.includes(p))),holes=(x,o)=>sort([...new Set(L.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))]);
 const parents=[],edges=[],counts=new Uint8Array(6441),globalV=Q.filter(p=>![0,1,120].includes(p)&&!O5.includes(p)),idx=x=>{const a=sort(x.filter(p=>![0,1,120].includes(p)).map(p=>globalV.indexOf(p)));return a[0]+a[1]*(a[1]-1)/2+a[2]*(a[2]-1)*(a[2]-2)/6;};
 for(let i=0;i<114;i++){const x=sort(B.concat(V[i])),hi=idx(x);u.ok(!won(x)&&u.same(holes(x,O5),[90])&&!won(O6)&&holes(x,O6).length===0,"Actual O6 guard");parents.push([hi,x,V[i]]);let n=0;
  for(const p of Q.filter(p=>!x.includes(p)&&!O6.includes(p))){const xx=sort(x.concat(p));u.ok(!won(xx)&&holes(xx,O6).length===0,"Safe quiet X7 interface");const j=V.indexOf(p),lo=Math.min(i,j),high=Math.max(i,j),ci=lo+high*(high-1)/2;counts[ci]++;edges.push([hi,p,ci]);n++;}
  u.ok(n===113,"113 legal X7 moves");
 }
 u.ok(parents.length===114&&edges.length===12882&&Array.from(counts).every(v=>v===2),"Exact H6/H7 double cover");
 return{format:"NARROW90-H6-GEOMETRY-V1",base_x6:B,before_o5:O5,reply_o6:90,raw_H6:115,excluded_X6_win:[0,1,30,60,90,120],admitted_H6:114,child_H7:6441,legal_X7_interfaces:12882,every_child_multiplicity:2,all_starts_have_unique_winning_hole90:true,all_after_O6_and_X7_nonwinning:true,all_X7_quiet:true,roots:parents,admission:u.rawMeta(u.bytes(u.encoded(parents))),interfaces:u.rawMeta(u.bytes(u.encoded(edges))),multiplicity:u.rawMeta(counts),finite_child_index:14,finite_parent_interfaces:edges.filter(r=>r[2]===14),candidate_only:true,complete_local_H6_controller:false,child_validity_inherited_only_after_completed_contract:true,python_or_native_replayed:false};
});
function decodeNarrow90H6Log(log,refs,observed){
"use strict";
const R=references(refs,u,observed),ok=u.ok,T="NARROW90_H6",M=R.M;
ok(typeof log==="string"&&u.bytes(log).length<=8*M,"Original log bound");
let header=null,ended=false,parts=[];
for(const line of u.logLines(log)){
 if(line.startsWith(T+"_BEGIN ")){
  ok(!header&&!ended,"One envelope");header=u.parse(line.slice((T+"_BEGIN ").length));
  ok(header.format==="NARROW90-H6-EXPORT-LOG-V1"&&header.chunk_characters===8192&&typeof header.complete_local_H6_controller==="boolean","Header scope");
  u.pinShape(header.gzip,2*M);u.pinShape(header.raw,6*M);ok(header.gzip.bytes>=18,"Gzip minimum");
  ok(Number.isSafeInteger(header.members)&&header.members>=0&&header.members<=12&&Number.isSafeInteger(header.member_bytes)&&header.member_bytes>=0&&header.member_bytes<=4*M,"Header accounting bounds");
 }else if(line.startsWith(T+"_CHUNK ")){
  ok(header&&!ended,"Chunk inside envelope");const q=line.slice((T+"_CHUNK ").length),at=q.indexOf(" ");
  ok(at>0&&q.slice(0,at)===String(parts.length),"Exact chunk ordinal");
  const p=q.slice(at+1),total=4*Math.ceil(header.gzip.bytes/3);
  ok(p.length===Math.min(8192,total-parts.length*8192)&&p.length>0&&p.length%4===0&&/^[A-Za-z0-9+/]+={0,2}$/.test(p),"Exact chunk shape");
  if(parts.length*8192+p.length<total)ok(!p.includes("="),"No early padding");parts.push(p);
 }else if(line.startsWith(T+"_END")){
  ok(header&&!ended&&line===T+"_END "+header.gzip.sha256,"Exact end");ended=true;
 }else ok(!/^NARROW90_H6_(BEGIN|CHUNK|END)/.test(line),"Malformed envelope line");
}
const base={source:R.source,sourceBinding:R.bindingPin,sourceJobSuccess:R.sourceJobSuccess,
 original_log:u.rawMeta(u.bytes(log)),sourceCompletionAccepted:false};
if(!header&&!ended)return {...base,hasManifest:false,manifest:null,filePins:{},captured:{},missingFiles:[],allFilesHashChecked:false};
ok(header&&ended,"Complete envelope");
const text=parts.join(""),packed=u.b64decode(text);
ok(u.b64encode(packed)===text,"Canonical gzip base64");u.checked(packed,header.gzip,2*M);
ok(packed[0]===31&&packed[1]===139&&packed[2]===8,"Gzip header");
const n=packed.length,z=(packed[n-4]|packed[n-3]<<8|packed[n-2]<<16|packed[n-1]<<24)>>>0;
ok(z===header.raw.bytes&&z<=6*M,"ISIZE checked before inflation");
const raw=u.gunzip64(text);u.checked(raw,header.raw,6*M);
const bundle=u.parse(u.utf8decode(raw));
ok(bundle.format==="NARROW90-H6-EXPORT-BUNDLE-V1"&&u.object(bundle.manifest)&&u.object(bundle.members),"Bundle shape");
const manifest=bundle.manifest;
ok(manifest.format==="NARROW90-H6-EXPORT-MANIFEST-V1"&&u.same(manifest.source,R.sourceRecord),"Manifest source identity");
ok(u.same(manifest.authority,R.pins.authority)&&u.same(manifest.launch,R.pins.launch)&&manifest.output===R.output,"Manifest authority/output");
ok(u.same(manifest.export_limits,R.limits)&&manifest.initial_inputs===34&&manifest.receipt_inputs===36&&manifest.default_inputs===37,"Manifest frozen limits/closure");
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(manifest[k]===false,"Manifest local scope "+k);
ok(typeof manifest.complete_local_H6_controller==="boolean"&&manifest.complete_local_H6_controller===header.complete_local_H6_controller,"Completion flag agreement");
ok(manifest.validation_error===null||u.object(manifest.validation_error),"Validation state");
ok(u.object(manifest.files)&&u.same(Object.keys(manifest.files).sort(),Object.keys(bundle.members).sort()),"Exact file union");
ok(Object.keys(bundle.members).length===header.members,"Member count");
const filePins={},captured={},invalidUtf8=[];let total=0;
for(const[name,p]of Object.entries(bundle.members)){
 ok(R.allowed.includes(name),"Exact member domain "+name);
 ok(u.same(Object.keys(p).sort(),["base64","bytes","sha256"]),"Member fields");
 u.pinShape(p,M);ok(typeof p.base64==="string"&&p.base64.length===4*Math.ceil(p.bytes/3),"Bounded member base64");
 const bytes=p.base64===""?new Uint8Array(0):u.b64decode(p.base64);
 ok(u.b64encode(bytes)===p.base64,"Canonical member base64");u.checked(bytes,p,M);
 ok(u.same(manifest.files[name],R.part(p)),"Manifest member pin");
 total+=bytes.length;ok(total<=4*M,"Aggregate raw member bound");filePins[name]=R.part(p);
 try{captured[name]=u.utf8decode(bytes);}catch(_){invalidUtf8.push(name);}
}
ok(total===header.member_bytes&&total===manifest.member_bytes,"Exact member accounting");
if(manifest.complete_local_H6_controller){
 ok(manifest.validation_error===null&&u.same(Object.keys(filePins).sort(),R.normal)&&invalidUtf8.length===0,"Exact nine complete files");
}else ok(!(R.P+"/verified.json" in filePins),"No global default receipt in partial export");
const manifestText=u.encoded(manifest);
return {...base,hasManifest:true,manifest:{value:manifest,rawText:manifestText,pin:u.rawMeta(u.bytes(manifestText))},
 filePins,captured,missingFiles:[],allFilesHashChecked:true,manifestClaimsComplete:manifest.complete_local_H6_controller,
 invalidUtf8,unreferencedObjects:[],objectSummary:{envelopes:1,members:header.members,raw_member_bytes:total,gzip:header.gzip,bundle:header.raw},
 header,bundle_pin:header.raw};
}

function checkNarrow90H6Recovery(t,refs,observed){
"use strict";
const R=references(refs,u,observed),ok=u.ok,eq=(a,b,label)=>ok(u.same(a,b),label),P=R.P,O=R.output;
eq(t.source,R.source,"Transport original source");eq(t.sourceBinding,R.bindingPin,"Transport binding");
ok(t.sourceCompletionAccepted===false&&t.sourceJobSuccess===R.sourceJobSuccess,"Recovery trust boundary");
u.pinShape(t.original_log,8*R.M);
const diagnostic=reason=>({format:"NARROW90-H6-INDEPENDENT-RECOVERY-V1",status:"DIAGNOSTIC_ONLY",reason,source:R.source,source_binding:R.bindingPin,original_log:t.original_log,sourceCompletionAccepted:false,complete_local_H6_controller:false,ordinary_opening_complete:false,concrete_Lean_instance:false});
if(t.hasManifest!==true||!t.manifest)return diagnostic("No complete authenticated export envelope");
if(t.allFilesHashChecked!==true)return diagnostic("Incomplete file authentication");
const wrapper=t.manifest,manifest=u.parse(wrapper.rawText);
u.checked(u.bytes(wrapper.rawText),wrapper.pin,R.M);eq(manifest,wrapper.value,"Manifest bytes/object");
eq(manifest.source,R.sourceRecord,"Manifest original source");eq(manifest.authority,R.pins.authority,"Manifest authority");eq(manifest.launch,R.pins.launch,"Manifest launch");
eq(manifest.export_limits,R.limits,"Manifest export limits");
ok(manifest.format==="NARROW90-H6-EXPORT-MANIFEST-V1"&&manifest.output===O,"Manifest scope");
ok(manifest.initial_inputs===34&&manifest.receipt_inputs===36&&manifest.default_inputs===37,"Manifest closure counts");
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(manifest[k]===false,"Manifest local scope "+k);
eq(manifest.files,t.filePins,"Transport exact file map");eq(t.missingFiles,[],"No incomplete member");eq(t.unreferencedObjects,[],"No orphan member");
ok(Object.keys(t.filePins).every(n=>R.allowed.includes(n)),"Exact file domain");
let memberBytes=0;
for(const[n,p]of Object.entries(t.filePins)){u.pinShape(p,R.M);memberBytes+=p.bytes;}
ok(memberBytes<=4*R.M&&manifest.member_bytes===memberBytes,"Member accounting");
if(!R.sourceJobSuccess||manifest.complete_local_H6_controller!==true||manifest.validation_error!==null)return diagnostic("Original job or producer export is not complete");
eq(Object.keys(t.filePins).sort(),R.normal,"All nine completed members");
eq(Object.keys(t.captured).sort(),R.normal,"All nine completed UTF-8 members");
eq(t.invalidUtf8,[],"Valid UTF-8 output bytes");ok(t.manifestClaimsComplete===true,"Transport complete flag");
for(const[n,p]of Object.entries(t.filePins)){ok(typeof t.captured[n]==="string","Captured text");u.checked(u.bytes(t.captured[n]),p,R.M);}
const read=name=>u.parse(t.captured[name]),F=name=>read(O+"/"+name);
const source=F("source.json");eq(source,R.sourceRecord,"Source receipt exact");
const global=P+"/verified.json",report=read(global);
ok(t.captured[global]===t.captured[O+"/verified.json"],"Exact global/run receipt bytes");
const G=geometry(u),g=F("geometry.json");
const expectedGeometry={format:"NARROW90-H6-GEOMETRY-COMPLETE-V1",frame:R.frame,admission:G.admission,interfaces:G.interfaces,multiplicity:G.multiplicity,all_after_O6_and_X7_nonwinning:true,all_starts_have_unique_winning_hole90:true,all_X7_quiet:true,excluded_X6_win:[0,1,30,60,90,120],finite_child_index:14,finite_parent_interfaces:[[26590,8,14],[26591,7,14]],independent_endpoint_lines_match:true,proof_inputs:R.initial};
eq(g,expectedGeometry,"Independent complete geometry contract");
const runtime=F("runtime.json"),outputPins={[O+"/geometry.json"]:t.filePins[O+"/geometry.json"],[O+"/runtime.json"]:t.filePins[O+"/runtime.json"]};
const receiptInputs=R.merge(R.initial,outputPins);
ok(Object.keys(receiptInputs).length===36,"Receipt input count");
ok(report.format==="NARROW90-ORDINARY-H6-COMPLETE-V1"&&report.complete_local_H6_controller===true,"Completed wrapper report");
eq(report.frame,R.frame,"Report frame");eq(report.completed_child_inputs,R.D.proof_inputs,"Exact child boundary");
eq(report.gate_outputs,outputPins,"Exact generated outputs");eq(report.proof_inputs,receiptInputs,"Exact receipt proof closure");
const counts={runtime_H6_starts:114,runtime_X7_interfaces:12882,direct_interfaces:12880,finite_interfaces:2,finite_callbacks_checked:222,max_start_remaining:2,first_interface_OWIN:0,finite_interface_OWIN:0};
for(const[k,v]of Object.entries(counts))ok(report[k]===v&&runtime[k]===v,"Exact runtime count "+k);
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","child_certificates_replayed"])ok(report[k]===false,"Report local scope "+k);
for(const k of ["all_child_payload_identities_preserved","ordinary_terminal_timing_checked","closed_foreign_and_fabricated_states_rejected","mutated_legacy_payload_rejected","runtime_restored_after_nested_exception"]){
 ok(report[k]===true&&runtime[k]===true,"Fresh runtime guard "+k);
}
for(const k of ["completed_child_required_in_verifier","child_validity_inherited_from_completed_receipt"])ok(report[k]===true,"Inherited premise "+k);
ok(runtime.format==="NARROW90-ORDINARY-H6-RUNTIME-V1"&&runtime.premature_DRAW_rejected===true,"Runtime receipt");
eq(runtime.frame,R.frame,"Runtime frame");eq(runtime.proof_inputs,R.initial,"Runtime initial proof closure");
for(const[k,v]of Object.entries({handoff_sha256:"fe064a142a7c8c5093a69dfd85d5ba0505fb148dfef33c7e0d19d05b82c64869",finite_callback_sha256:"778ec8fb79112248cdcdf2b058ea2b974ae4cdd5afc8bbeed50f0878ef5332d7"}))ok(report[k]===v&&runtime[k]===v,"Independent actual handoff digest "+k);
const loaded=runtime.loaded_repository_python;
ok(Array.isArray(loaded)&&loaded.length>0&&loaded.every(n=>typeof n==="string"&&n.endsWith(".py")&&Object.hasOwn(R.initial,n)),"Bound loaded modules");
eq(loaded,[...new Set(loaded)].sort(),"Unique sorted module set");
for(const n of ["domains.py","common.py","source.py","verify.py"])ok(loaded.includes(P+"/"+n),"Own loaded module "+n);
ok(loaded.includes(R.D.provider_prefix+"/source.py")&&loaded.includes(R.D.provider_prefix+"/domains.py"),"Actual child modules loaded");
const plans=[],B=Array.from({length:125},(_,i)=>i),after=[4,31,33,62,90,91];
for(let ordinal=0;ordinal<30;ordinal++){const [index,x]=G.roots[Math.floor(ordinal*114/30)],reverse=!!(ordinal%2),free=B.filter(p=>!x.includes(p)&&!after.includes(p));plans.push({H6_index:index,first_X7:reverse?free[free.length-1]:free[0],reverse});}
plans.push({H6_index:26590,first_X7:8,reverse:false},{H6_index:26591,first_X7:7,reverse:true});
const fixtures=runtime.ordinary_fixtures;ok(Array.isArray(fixtures)&&fixtures.length===32,"Thirty-two ordinary fixtures");eq(report.ordinary_fixtures,fixtures,"Fixture receipt equality");
for(let i=0;i<32;i++){const f=fixtures[i];eq(Object.keys(f).sort(),["H6_index","first_X7","reverse","calls","result"].sort(),"Fixture fields");eq({H6_index:f.H6_index,first_X7:f.first_X7,reverse:f.reverse},plans[i],"Exact fixture plan "+i);ok(Number.isSafeInteger(f.calls)&&((f.result==="OWIN"&&f.calls>=(G.finite_parent_interfaces.some(p=>p[0]===f.H6_index&&p[1]===f.first_X7)?3:2)&&f.calls<=56)||(f.result==="DRAW"&&f.calls===57)),"Actual terminal timing "+i);}
const guards=["all_child_payload_identities_preserved","ordinary_terminal_timing_checked","closed_foreign_and_fabricated_states_rejected","mutated_legacy_payload_rejected","runtime_restored_after_nested_exception"];
eq(Object.keys(report).sort(),Object.keys(counts).concat(guards,["format","complete_local_H6_controller","frame","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","completed_child_inputs","completed_child_required_in_verifier","child_validity_inherited_from_completed_receipt","child_certificates_replayed","handoff_sha256","finite_callback_sha256","ordinary_fixtures","gate_outputs","proof_inputs"]).sort(),"Exact completed report fields");
eq(Object.keys(runtime).sort(),Object.keys(counts).concat(guards,["format","frame","handoff_sha256","finite_callback_sha256","ordinary_fixtures","premature_DRAW_rejected","loaded_repository_python","proof_inputs"]).sort(),"Exact runtime report fields");
const def=F("default_contract.json"),finalInputs=R.merge(receiptInputs,{[global]:t.filePins[global]});
ok(Object.keys(finalInputs).length===37,"Default input count");
eq(def,{format:"NARROW90-ORDINARY-DEFAULT-CHECK-V1",actual_no_argument_constructor_checked:true,starts_checked:114,receipt:t.filePins[global],proof_inputs:finalInputs,ordinary_opening_complete:false,concrete_Lean_instance:false},"Real no-argument default contract");
const driver=F("driver_report.json"),preflight=F("termination_preflight.json");
eq(preflight,{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real signal preflight");
ok(driver.format==="NARROW90-H6-DRIVER-V1"&&driver.failed===false&&driver.complete_local_H6_controller===true,"Successful bounded driver");
eq(driver.source,R.sourceRecord,"Driver source");eq(driver.frame,R.frame,"Driver frame");
ok(driver.artifact_downloads===0&&driver.child_archives_replayed===false,"No additional child replay");
ok(driver.whole_H6_router_complete===false&&driver.ordinary_opening_complete===false,"Driver local scope");
ok(driver.all_managed_children_stopped_before_export===true,"Stopped before export");eq(driver.unreaped_children,[],"No unreaped child");
ok(Number.isFinite(driver.seconds)&&driver.seconds>=0&&driver.seconds<=780,"Driver time bound");
ok(Array.isArray(driver.phases)&&driver.phases.length===1,"One verifier phase");
const phase=driver.phases[0],expectedPhase={name:"verify",wall_cap_seconds:600,rss_cap_kib:245760,address_cap_bytes:512*R.M,log_cap_bytes:512*1024,returncode:0,stop_reason:null,all_children_stopped:true};
for(const[k,v]of Object.entries(expectedPhase))ok(phase[k]===v,"Successful bounded process "+k);
ok(Number.isFinite(phase.seconds)&&phase.seconds>=0&&phase.seconds<=630,"Verifier elapsed bound");
ok(Number.isSafeInteger(phase.peak_process_group_rss_kib)&&phase.peak_process_group_rss_kib>=0&&phase.peak_process_group_rss_kib<=245760,"Group RSS bound");
eq(phase.log,t.filePins[O+"/verify.log"],"Exact verifier log");
ok(phase.log.bytes<=512*1024,"Verifier log cap");
eq(Object.keys(phase).sort(),Object.keys(expectedPhase).concat(["seconds","peak_process_group_rss_kib","log"]).sort(),"Exact phase fields");
eq(Object.keys(driver).sort(),["format","source","frame","phases","failed","complete_local_H6_controller","artifact_downloads","child_archives_replayed","whole_H6_router_complete","ordinary_opening_complete","seconds","all_managed_children_stopped_before_export","unreaped_children"].sort(),"Exact driver fields");
const lines=t.captured[O+"/verify.log"].trimEnd().split("\n");
eq(u.parse(lines[lines.length-1]),{format:report.format,runtime_X7_interfaces:12882,complete_local_H6_controller:true,ordinary_opening_complete:false},"Verifier success stdout");
return {format:"NARROW90-H6-INDEPENDENT-RECOVERY-V1",status:"ACCEPT_COMPLETE_PRODUCER_H6_CONTROLLER",source:R.source,source_binding:R.bindingPin,original_log:t.original_log,manifest:wrapper.pin,sourceCompletionAccepted:true,complete_local_H6_controller:true,starts:114,interfaces:12882,direct_interfaces:12880,finite_interfaces:2,finite_callbacks:222,ordinary_fixtures:32,initial_inputs:34,receipt_inputs:36,default_inputs:37,complete_members:9,verified_receipt:t.filePins[global],default_contract:t.filePins[O+"/default_contract.json"],geometry_independently_rederived:true,child_validity_inherited_from_exact_completed_receipt:true,wrapper_runtime_validity:"Fresh isolated producer gate; independent receipt/byte recovery",native_or_Python_replayed_by_recovery:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}

return {decodeNarrow90H6Log,checkNarrow90H6Recovery};
}
