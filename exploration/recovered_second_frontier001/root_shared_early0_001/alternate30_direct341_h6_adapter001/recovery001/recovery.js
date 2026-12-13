function createAdditional341H6Recovery(u){
"use strict";
const references=(function additional341RecoveryReferences(refs,u,observed){
"use strict";
const ok=u.ok,P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_direct341_h6_adapter001",W=".github/workflows/alternate30_direct341_h6_adapter001.yml",M=1024*1024;
const pins={"authority":{"bytes":5631,"sha256":"ea2195e6258df4d3d02f4c897520497ce1ee5a1a37f38a4a002d18b955bcf3b0"},"launch":{"bytes":1389,"sha256":"4c333d47d860c782897db1c20fa93ad3aa66eacd3ec89d5e0c2c1550c854325c"},"dependency":{"bytes":10161,"sha256":"104fd0f6212ac3e79b58cd40e4615f275273cc5b4621d95ab5dc50a3a3a8a1cf"},"child_receipt":{"bytes":283412,"sha256":"18ee917dd17d5a98fc84a93b6ceea0f13dd63a6639ed70ffda2c5a2c919d349b"},"child_descriptor":{"bytes":386,"sha256":"b927b7214ae85586561819918f2663b7417fdafd559df5e32dd3105e90e9b6f7"},"child_accepted":{"bytes":15616,"sha256":"59c871d09585f179268f3b0066ea2588a903f302f89f7e8d23cfe0035ec9c30a"},"mask_document":{"bytes":41351,"sha256":"ce5ef2f3527ad026750a73cbe8973869f44282c5aeb688f9b8eb022a899be7d7"}};
const parsed={};for(const[k,p]of Object.entries(pins)){ok(typeof refs[k]==="string","Reference text "+k);u.checked(u.bytes(refs[k]),p,M);parsed[k]=u.parse(refs[k]);}
ok(typeof refs.source_binding==="string"&&u.bytes(refs.source_binding).length<=4096,"Source binding bound");
const binding=u.parse(refs.source_binding),bindingPin=u.rawMeta(u.bytes(refs.source_binding));
ok(u.same(Object.keys(binding).sort(),["format","source","output","authority","launch","source_outputs_read"].sort()),"Binding exact fields");
ok(binding.format==="ALTERNATE30-DIRECT341-H6-SOURCE-BINDING-V1"&&binding.source_outputs_read===false,"Pre-output source binding");
ok(u.same(binding.authority,pins.authority)&&u.same(binding.launch,pins.launch),"Frozen launch identities");
const source=binding.source;
ok(u.same(Object.keys(source).sort(),["run_id","job_id","head_sha","run_attempt","workflow_path"].sort()),"Source fields");
for(const k of ["run_id","job_id","run_attempt"])ok(Number.isSafeInteger(source[k])&&source[k]>0,"Source integer "+k);
ok(/^[a-f0-9]{40}$/.test(source.head_sha)&&source.workflow_path===W,"Source path/head");
for(const[k,v]of Object.entries(source))ok(observed[k]===v,"Observed source "+k);
ok(observed.job_status==="completed"&&["success","failure","cancelled","timed_out","action_required","neutral","skipped","stale"].includes(observed.job_conclusion),"Completed observed original job");
const output=P+"/runs/actions-"+source.run_id+"-"+source.run_attempt;
ok(binding.output===output,"Original run output");
const frame={"admitted_H6":341,"base_x6":[0,1,60,120],"before_o5":[4,31,33,62,91],"child_scope":{"frame":{"base_x":[0,1,60,120],"before_o":[4,30,31,33,62,91],"degree":3,"name":"alternate30_h7","raw":246905,"variables":[2,3,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,32,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53,54,55,56,57,58,59,61,63,64,65,66,67,68,69,70,71,72,73,74,75,76,77,78,79,80,81,82,83,84,85,86,87,88,89,90,92,93,94,95,96,97,98,99,100,101,102,103,104,105,106,107,108,109,110,111,112,113,114,115,116,117,118,119,121,122,123,124]},"literal_selected_domain_only":true,"selected_mask":{"bytes":30864,"sha256":"78fb1f5ffe15a4130014c201d246cef9fa1aafb2b05f8d8269f95ae514d2ee36"},"selected_positions":186095},"concrete_Lean_instance":false,"exclude_owned90":true,"legal_X7_interfaces":38533,"max_start_remaining":1,"ordinary_opening_complete":false,"raw_guard_H6":6555,"reply_o6":30,"whole_H6_router_complete":false};
const sourceRecord={format:"ALTERNATE30-DIRECT341-H6-SOURCE-RUN-V1",run_id:source.run_id,run_attempt:source.run_attempt,head_sha:source.head_sha,workflow_path:W,output,authority:pins.authority,launch:pins.launch,frame,completed_child_required:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
const limits={files:12,file_bytes:M,member_bytes:4*M,bundle_bytes:6*M,gzip_bytes:2*M,base64_characters:3*M,chunk_characters:8192};
const A=parsed.authority,L=parsed.launch,D=parsed.dependency,C=parsed.child_receipt,CD=parsed.child_descriptor,CA=parsed.child_accepted;
ok(A.format==="ALTERNATE30-DIRECT341-H6-AUTHORITY-V1"&&A.prefix===P&&u.same(A.frame,frame),"Authority scope");
ok(L.format==="ALTERNATE30-DIRECT341-H6-LAUNCH-V1"&&L.prefix===P&&L.basis===A.basis&&L.workflow_path===W&&u.same(L.authority,pins.authority),"Launch contract");
ok(u.same(L.export_limits,limits)&&u.same(L.input_counts,{initial:52,receipt:54,default:55}),"Bound limits/closure");
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(A[k]===false&&L[k]===false,"Local scope "+k);
const CP="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_direct_h7_source001",CO=CP+"/runs/actions-49088580528-1";
ok(D.format==="ALTERNATE30-DIRECT341-H6-COMPLETED-CHILD-V1"&&D.accepted_completed_source===true&&D.max_reply_remaining===0&&D.provider_prefix===CP,"Accepted ordinary child premise");
ok(u.same(D.scope,frame.child_scope)&&u.same(A.child_authority,D.authority),"Child domain/authority");
ok(C.format==="ALTERNATE30-DIRECT-H7-COMPLETE-V1"&&C.complete_source===true&&C.complete_ordinary_H7===true&&u.same(C.scope,D.scope),"Completed ordinary child");
ok(C.raw_positions===246905&&C.selected_positions===186095&&C.direct_positions===186095&&C.excluded_positions===60810&&C.max_reply_remaining===0,"Completed child counts");
ok(CA.status==="ACCEPT_COMPLETE_PRODUCER_LITERAL_ORDINARY_H7_SOURCE"&&CA.sourceCompletionAccepted===true&&CA.complete_ordinary_H7===true&&CA.max_reply_remaining===0,"Actual accepted child");
ok(u.same(CA.source,D.original_source)&&u.same(CA.authority,D.authority)&&CA.output===CO,"Accepted child provenance");
ok(u.same(CA.accepted_verified,pins.child_receipt)&&u.same(CA.accepted_descriptor,pins.child_descriptor)&&u.same(CA.literal_mask_document,pins.mask_document),"Accepted exact child originals");
ok(u.same(D.source_completion_acceptance,{status:CA.status,receipt:pins.child_accepted}),"Acceptance pin");
ok(u.same(CD,{format:"ALTERNATE30-DIRECT-H7-DEFAULT-V1",root:CO,authority:D.authority,verified:pins.child_receipt}),"Child actual default descriptor");
const part=p=>({bytes:p.bytes,sha256:p.sha256});
function merge(...maps){const out={};for(const map of maps)for(const[n,p]of Object.entries(map)){u.pinShape(p,512*M);const v=part(p);ok(!(n in out)||u.same(out[n],v),"Input conflict "+n);out[n]=v;}return out;}
ok(D.receipt.path===CO+"/verified.json"&&D.descriptor.path===CP+"/complete.json","Exact child boundary paths");
ok(u.same(part(D.receipt),pins.child_receipt)&&u.same(part(D.descriptor),pins.child_descriptor),"Child boundary pins");
ok(Object.keys(C.proof_inputs).length===43&&Object.keys(D.proof_inputs).length===45,"43-to45 child closure");
ok(u.same(D.proof_inputs,merge(C.proof_inputs,{[D.receipt.path]:pins.child_receipt,[D.descriptor.path]:pins.child_descriptor}))&&u.same(D.proof_inputs,CA.accepted_default_proof_inputs),"Exact accepted45 input union");
ok(u.same(part(A.completed_child),pins.dependency)&&A.completed_child_required===true,"Bound completed dependency");
ok(u.same(A.expected,{"initial_inputs":52,"geometry_transcript":{"bytes":623758,"sha256":"f85ae6c64df534bb821a3a49c15339b1379395cfa36d560725c6a661242f926f"},"handoff_sha256":"b909303ee9b17434cc37a4e6db3d0664f0fb3ee2f9ea1cc04914e0830ed0cb88"}),"Independent actual handoff expectation");
ok(u.same(L.gate_limits,{wall_seconds:1860,process_group_rss_kib:245760,address_bytes:512*M,log_bytes:512*1024}),"Gate process limits");
const initial=merge(A.files,D.proof_inputs,{[P+"/authority.json"]:pins.authority});
ok(Object.keys(A.files).length===6&&Object.keys(A.code).length===5&&Object.keys(initial).length===52,"Exact initial closure");
const names=["geometry.json","runtime.json","default_contract.json","verified.json","source.json","driver_report.json","termination_preflight.json","verify.log"];
const normal=names.map(n=>output+"/"+n).concat(P+"/verified.json").sort(),allowed=normal.concat(output+"/failure.txt");
return {P,W,M,pins,A,L,D,C,CD,CA,source,binding,bindingPin,sourceRecord,sourceJobSuccess:observed.job_conclusion==="success",output,frame,limits,initial,part,merge,names,normal,allowed};
});
const geometry=(function additional341Geometry(u,maskText){
"use strict";
const eq=(a,b,s)=>u.ok(u.same(a,b),s),B=[0,1,60,120],O5=[4,31,33,62,91],O6=[4,30,31,33,62,91],Q=Array.from({length:125},(_,i)=>i);
u.checked(u.bytes(maskText),{bytes:41351,sha256:"ce5ef2f3527ad026750a73cbe8973869f44282c5aeb688f9b8eb022a899be7d7"},65536);
const doc=u.parse(maskText),MASK={bytes:30864,sha256:"78fb1f5ffe15a4130014c201d246cef9fa1aafb2b05f8d8269f95ae514d2ee36"},mask=u.b64decode(doc.base64);
eq(Object.keys(doc).sort(),["base64","bytes","encoding","set_bits","sha256","universe"],"Exact literal-mask fields");
eq([doc.encoding,doc.universe,doc.bytes,doc.sha256,doc.set_bits],["LSB0-COLEX-BITSET-V1",246905,30864,MASK.sha256,186095],"Literal-mask scope");
eq(u.rawMeta(mask),MASK,"Exact mask bytes");eq(u.b64encode(mask),doc.base64,"Canonical mask");u.ok(mask[mask.length-1]>>>1===0,"Mask padding");
const selected=i=>!!(mask[i>>>3]&(1<<(i&7))),V=Q.filter(p=>!B.includes(p)&&!O6.includes(p)),rank=new Map(V.map((p,i)=>[p,i])),L=[];
const C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6,sort=x=>x.slice().sort((a,b)=>a-b),xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const x=xyz(a),y=xyz(z),d=y.map((v,j)=>v-x[j]);if(d.some(v=>v%4))continue;const step=d.map(v=>v/4);if(step.some(v=>Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2]));}
u.ok(L.length===109&&V.length===115&&C2(115)===6555&&C3(115)===246905,"Independent geometry");
const won=x=>L.some(l=>l.every(p=>x.includes(p))),holes=(x,o)=>sort([...new Set(L.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))]);
u.ok(!won(O5)&&!won(O6),"No previous O win");
eq(Math.max(...L.filter(l=>!l.some(p=>O6.includes(p))).map(l=>l.filter(p=>B.includes(p)).length)),1,"Fixed X live-line maximum");
u.ok(Math.max(...L.filter(l=>!l.some(p=>B.includes(p))).map(l=>l.filter(p=>O6.includes(p)).length))<=3,"No initial O7 win");
const roots=[],edges=[],forced=[],counts=new Uint8Array(246905),ci=(i,j,p)=>{const a=sort([i,j,rank.get(p)]);return a[0]+C2(a[1])+C3(a[2]);};
for(let j=1;j<115;j++)for(let i=0;i<j;i++){
 const index=i+C2(j),x=sort(B.concat(V[i],V[j]));if(x.includes(90))continue;
 const moves=Q.filter(p=>!x.includes(p)&&!O6.includes(p));u.ok(moves.length===113,"113 legal X7 moves");
 if(moves.some(p=>!selected(ci(i,j,p))))continue;
 u.ok(!won(x)&&holes(x,O5).length===0&&!x.includes(30),"Actual O6 guard");roots.push([index,x]);
 for(const p of moves){
  const xx=sort(x.concat(p)),child=ci(i,j,p),hs=holes(xx,O6);
  u.ok(!won(xx)&&hs.length<=1,"Every actual X7 nonwinning with at most one hole");
  if(hs.length)forced.push([index,p,child,hs[0]]);
  edges.push([index,p,child]);counts[child]++;
 }
}
eq([roots.length,edges.length],[341,38533],"Exact additional341 domain");
const hist={"0":0,"1":0,"2":0,"3":0};for(const n of counts){u.ok(n<=3,"Predecessor bound");hist[n]++;}
eq(hist,{"0":222588,"1":10540,"2":13338,"3":439},"Exact child multiplicities");
const transcript=u.rawMeta(u.bytes(u.encoded(edges)));
eq(transcript,{bytes:623758,sha256:"f85ae6c64df534bb821a3a49c15339b1379395cfa36d560725c6a661242f926f"},"Frozen whole interface transcript");
return {roots,admitted_indices:roots.map(r=>r[0]),forced_interfaces:forced,child_multiplicity:hist,interface_transcript:transcript};
}
);
function decodeAdditional341H6Log(log,refs,observed){
"use strict";
const R=references(refs,u,observed),ok=u.ok,T="DIRECT341_H6",M=R.M;
ok(typeof log==="string"&&u.bytes(log).length<=8*M,"Original log bound");
let header=null,ended=false,parts=[];
for(const line of u.logLines(log)){
 if(line.startsWith(T+"_BEGIN ")){
  ok(!header&&!ended,"One envelope");header=u.parse(line.slice((T+"_BEGIN ").length));
  ok(header.format==="ALTERNATE30-DIRECT341-H6-EXPORT-LOG-V1"&&header.chunk_characters===8192&&typeof header.complete_local_H6_controller==="boolean","Header scope");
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
 }else ok(!/^DIRECT341_H6_(BEGIN|CHUNK|END)/.test(line),"Malformed envelope line");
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
ok(bundle.format==="ALTERNATE30-DIRECT341-H6-EXPORT-BUNDLE-V1"&&u.object(bundle.manifest)&&u.object(bundle.members),"Bundle shape");
const manifest=bundle.manifest;
ok(manifest.format==="ALTERNATE30-DIRECT341-H6-EXPORT-MANIFEST-V1"&&u.same(manifest.source,R.sourceRecord),"Manifest source identity");
ok(u.same(manifest.authority,R.pins.authority)&&u.same(manifest.launch,R.pins.launch)&&manifest.output===R.output,"Manifest authority/output");
ok(u.same(manifest.export_limits,R.limits)&&manifest.initial_inputs===52&&manifest.receipt_inputs===54&&manifest.default_inputs===55,"Manifest frozen limits/closure");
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

function checkAdditional341H6Recovery(t,refs,observed){
"use strict";
const R=references(refs,u,observed),ok=u.ok,eq=(a,b,label)=>ok(u.same(a,b),label),P=R.P,O=R.output;
eq(t.source,R.source,"Transport original source");eq(t.sourceBinding,R.bindingPin,"Transport binding");
ok(t.sourceCompletionAccepted===false&&t.sourceJobSuccess===R.sourceJobSuccess,"Recovery trust boundary");
u.pinShape(t.original_log,8*R.M);
const diagnostic=reason=>({format:"ALTERNATE30-DIRECT341-H6-INDEPENDENT-RECOVERY-V1",status:"DIAGNOSTIC_ONLY",reason,source:R.source,source_binding:R.bindingPin,original_log:t.original_log,sourceCompletionAccepted:false,complete_local_H6_controller:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false});
if(t.hasManifest!==true||!t.manifest)return diagnostic("No complete authenticated export envelope");
if(t.allFilesHashChecked!==true)return diagnostic("Incomplete file authentication");
const wrapper=t.manifest,manifest=u.parse(wrapper.rawText);
u.checked(u.bytes(wrapper.rawText),wrapper.pin,R.M);eq(manifest,wrapper.value,"Manifest bytes/object");
eq(manifest.source,R.sourceRecord,"Manifest original source");eq(manifest.authority,R.pins.authority,"Manifest authority");eq(manifest.launch,R.pins.launch,"Manifest launch");
eq(manifest.export_limits,R.limits,"Manifest export limits");
ok(manifest.format==="ALTERNATE30-DIRECT341-H6-EXPORT-MANIFEST-V1"&&manifest.output===O,"Manifest scope");
ok(manifest.initial_inputs===52&&manifest.receipt_inputs===54&&manifest.default_inputs===55,"Manifest closure counts");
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
eq(F("source.json"),R.sourceRecord,"Source receipt exact");
const global=P+"/verified.json",report=read(global);
ok(t.captured[global]===t.captured[O+"/verified.json"],"Exact global/run receipt bytes");
const G=geometry(u,refs.mask_document),g=F("geometry.json");
const expectedGeometry={format:"ALTERNATE30-DIRECT341-H6-GEOMETRY-V1",frame:R.frame,
admitted_indices:G.admitted_indices,raw_guard_positions:6555,admitted_positions:341,outside_guard_domain:6214,
X7_interfaces:38533,actual_X6_wins:0,actual_X7_wins:0,actual_prior_O_wins:0,
all_O6_replies_legal:true,all_H6_initial_X_threats_empty:true,all_X7_children_selected:true,
forced_X7_interfaces:G.forced_interfaces.length,child_multiplicity:G.child_multiplicity,
interface_transcript:G.interface_transcript,independent_endpoint_lines_match:true,proof_inputs:R.initial};
eq(g,expectedGeometry,"Independent complete geometry contract");
const runtime=F("runtime.json"),outputPins={[O+"/geometry.json"]:t.filePins[O+"/geometry.json"],[O+"/runtime.json"]:t.filePins[O+"/runtime.json"]};
const receiptInputs=R.merge(R.initial,outputPins);
ok(Object.keys(receiptInputs).length===54,"Receipt input count");
ok(report.format==="ALTERNATE30-DIRECT341-H6-COMPLETE-V1"&&report.complete_local_H6_controller===true,"Completed wrapper report");
eq(report.frame,R.frame,"Report frame");eq(report.completed_child_inputs,R.D.proof_inputs,"Exact accepted45 child boundary");
eq(report.gate_outputs,outputPins,"Exact generated outputs");eq(report.proof_inputs,receiptInputs,"Exact receipt proof closure");
const counts={runtime_H6_starts:341,runtime_X7_interfaces:38533,direct_interfaces:38533,runtime_outside_domain_rejections:6214,max_start_remaining:1,first_interface_OWIN:0};
for(const[k,v]of Object.entries(counts))ok(report[k]===v&&runtime[k]===v,"Exact runtime count "+k);
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","child_certificates_replayed"])ok(report[k]===false,"Report local scope "+k);
const guards=["all_child_payload_identities_preserved","ordinary_terminal_timing_checked","premature_DRAW_rejected","actual_X_win_rejected_before_child_reply","mutated_payload_rejected","closed_foreign_and_fabricated_states_rejected","authenticated_parent_bridge_checked","runtime_restored_after_nested_exception"];
for(const k of guards)ok(report[k]===true&&runtime[k]===true,"Fresh runtime guard "+k);
for(const k of ["completed_child_required_in_verifier","child_validity_inherited_from_completed_receipt"])ok(report[k]===true,"Inherited premise "+k);
ok(runtime.format==="ALTERNATE30-DIRECT341-H6-RUNTIME-V1","Runtime receipt");
eq(runtime.frame,R.frame,"Runtime frame");eq(runtime.proof_inputs,R.initial,"Runtime initial proof closure");
eq(runtime.forced_interfaces,G.forced_interfaces,"Exact forced-interface transcript");
ok(runtime.source_opaque_public_payloads===38533,"Every direct handoff creates one public payload");
for(const target of [report,runtime]){
 eq(target.geometry_transcript,G.interface_transcript,"Independent geometry transcript");
 ok(target.handoff_sha256==="b909303ee9b17434cc37a4e6db3d0664f0fb3ee2f9ea1cc04914e0830ed0cb88","Independent actual child handoff digest");
 ok(typeof target.fixture_step_sha256==="string"&&/^[0-9a-f]{64}$/.test(target.fixture_step_sha256),"Authenticated producer fixture digest shape");
}
eq(report.fixture_step_sha256,runtime.fixture_step_sha256,"Producer fixture digest consistency");
const loaded=runtime.loaded_repository_python;
ok(Array.isArray(loaded)&&loaded.length>0&&loaded.every(n=>typeof n==="string"&&n.endsWith(".py")&&Object.hasOwn(R.initial,n)),"Bound loaded modules");
eq(loaded,[...new Set(loaded)].sort(),"Unique sorted module set");
for(const n of ["domains.py","common.py","source.py","verify.py"])ok(loaded.includes(P+"/"+n),"Own loaded module "+n);
for(const n of ["ordinary.py","source.py","common.py","domains.py"])ok(loaded.includes(R.D.provider_prefix+"/"+n),"Actual child loaded module "+n);
const plans=[],B=Array.from({length:125},(_,i)=>i),after=[4,30,31,33,62,91];
for(let ordinal=0;ordinal<32;ordinal++){const[index,x]=G.roots[Math.floor(ordinal*341/32)],reverse=!!(ordinal%2),free=B.filter(p=>!x.includes(p)&&!after.includes(p));plans.push({H6_index:index,first_X7:reverse?free[free.length-1]:free[0],reverse});}
const fixtures=runtime.ordinary_fixtures;
ok(Array.isArray(fixtures)&&fixtures.length===32,"Thirty-two ordinary fixtures");eq(report.ordinary_fixtures,fixtures,"Fixture receipt equality");
let payloads=0;
for(let i=0;i<32;i++){
 const f=fixtures[i];eq(Object.keys(f).sort(),["H6_index","first_X7","reverse","calls","result"].sort(),"Fixture fields");
 eq({H6_index:f.H6_index,first_X7:f.first_X7,reverse:f.reverse},plans[i],"Exact fixture plan "+i);
 ok(Number.isSafeInteger(f.calls)&&((f.result==="OWIN"&&f.calls>=2&&f.calls<=56)||(f.result==="DRAW"&&f.calls===57)),"Actual terminal timing "+i);
 payloads+=f.calls-(f.result==="DRAW"?1:0);
}
ok(runtime.fixture_opaque_public_payloads===payloads,"Exact fixture opaque-public payload count");
eq(Object.keys(report).sort(),Object.keys(counts).concat(guards,["format","complete_local_H6_controller","frame","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","completed_child_inputs","geometry_transcript","handoff_sha256","ordinary_fixtures","fixture_step_sha256","completed_child_required_in_verifier","child_validity_inherited_from_completed_receipt","child_certificates_replayed","gate_outputs","proof_inputs"]).sort(),"Exact completed report fields");
eq(Object.keys(runtime).sort(),Object.keys(counts).concat(guards,["format","frame","source_opaque_public_payloads","fixture_opaque_public_payloads","geometry_transcript","handoff_sha256","forced_interfaces","ordinary_fixtures","fixture_step_sha256","loaded_repository_python","proof_inputs"]).sort(),"Exact runtime report fields");
const def=F("default_contract.json"),finalInputs=R.merge(receiptInputs,{[global]:t.filePins[global]});
ok(Object.keys(finalInputs).length===55,"Default input count");
eq(def,{format:"ALTERNATE30-DIRECT341-H6-DEFAULT-CHECK-V1",actual_no_argument_constructor_checked:true,starts_checked:341,handoffs_checked:1,receipt:t.filePins[global],proof_inputs:finalInputs,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false},"Real no-argument default contract");
const driver=F("driver_report.json"),preflight=F("termination_preflight.json");
eq(preflight,{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real signal preflight");
ok(driver.format==="ALTERNATE30-DIRECT341-H6-DRIVER-V1"&&driver.failed===false&&driver.complete_local_H6_controller===true,"Successful bounded driver");
eq(driver.source,R.sourceRecord,"Driver source");eq(driver.frame,R.frame,"Driver frame");
ok(driver.artifact_downloads===0&&driver.child_archives_replayed===false,"No additional child replay");
ok(driver.whole_H6_router_complete===false&&driver.ordinary_opening_complete===false,"Driver local scope");
ok(driver.all_managed_children_stopped_before_export===true,"Stopped before export");eq(driver.unreaped_children,[],"No unreaped child");
ok(Number.isFinite(driver.seconds)&&driver.seconds>=0&&driver.seconds<=2040,"Driver time bound");
ok(Array.isArray(driver.phases)&&driver.phases.length===1,"One verifier phase");
const phase=driver.phases[0],expectedPhase={name:"verify",wall_cap_seconds:1860,rss_cap_kib:245760,address_cap_bytes:512*R.M,log_cap_bytes:512*1024,returncode:0,stop_reason:null,all_children_stopped:true};
for(const[k,v]of Object.entries(expectedPhase))ok(phase[k]===v,"Successful bounded process "+k);
ok(Number.isFinite(phase.seconds)&&phase.seconds>=0&&phase.seconds<=1890,"Verifier elapsed bound");
ok(Number.isSafeInteger(phase.peak_process_group_rss_kib)&&phase.peak_process_group_rss_kib>=0&&phase.peak_process_group_rss_kib<=245760,"Group RSS bound");
eq(phase.log,t.filePins[O+"/verify.log"],"Exact verifier log");ok(phase.log.bytes<=512*1024,"Verifier log cap");
eq(Object.keys(phase).sort(),Object.keys(expectedPhase).concat(["seconds","peak_process_group_rss_kib","log"]).sort(),"Exact phase fields");
eq(Object.keys(driver).sort(),["format","source","frame","phases","failed","complete_local_H6_controller","artifact_downloads","child_archives_replayed","whole_H6_router_complete","ordinary_opening_complete","seconds","all_managed_children_stopped_before_export","unreaped_children"].sort(),"Exact driver fields");
const lines=t.captured[O+"/verify.log"].trimEnd().split("\n");
eq(u.parse(lines[lines.length-1]),{format:report.format,runtime_H6_starts:341,runtime_X7_interfaces:38533,complete_local_H6_controller:true,whole_H6_router_complete:false,ordinary_opening_complete:false},"Verifier success stdout");
return {format:"ALTERNATE30-DIRECT341-H6-INDEPENDENT-RECOVERY-V1",status:"ACCEPT_COMPLETE_PRODUCER_H6_CONTROLLER",
source:R.source,source_binding:R.bindingPin,original_log:t.original_log,manifest:wrapper.pin,
sourceCompletionAccepted:true,complete_local_H6_controller:true,starts:341,interfaces:38533,direct_interfaces:38533,
ordinary_fixtures:32,ordinary_fixture_kinds:[...new Set(fixtures.map(f=>f.result))].sort(),
initial_inputs:52,receipt_inputs:54,default_inputs:55,complete_members:9,verified_receipt:t.filePins[global],default_contract:t.filePins[O+"/default_contract.json"],
accepted_default_proof_inputs:finalInputs,accepted_output_files:t.filePins,
geometry_independently_rederived:true,geometry_transcript:G.interface_transcript,handoff_sha256:report.handoff_sha256,
child_validity_inherited_from_exact_completed_receipt:true,child_acceptance:R.pins.child_accepted,
wrapper_runtime_validity:"Fresh isolated producer gate; independent receipt/byte recovery",
fixture_trace_replayed_by_recovery:false,native_or_Python_replayed_by_recovery:false,
whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}

return {decodeAdditional341H6Log,checkAdditional341H6Recovery};
}
