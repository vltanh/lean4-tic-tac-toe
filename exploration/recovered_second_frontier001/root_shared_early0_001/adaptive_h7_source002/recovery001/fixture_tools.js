function makeAdaptiveH7Source002Fixture(refs,u,options){
"use strict";options=options||{};const a=u.parse(refs.authority),P=a.prefix,launch=u.parse(refs.source_binding),S=launch.source,OUT=launch.output,A=u.rawMeta(u.bytes(refs.authority)),data=deriveAdaptiveH7Source002Data(refs.candidates,refs.authority,u),ob=deriveAdaptiveH7Source002Obligations(refs.candidates,u),files={};
const pin=raw=>u.rawMeta(u.bytes(raw)),put=(name,value)=>files[OUT+"/"+name]=u.encoded(value),meta=path=>pin(files[path]),merge=(...maps)=>Object.assign({},...maps);
const initial=Object.fromEntries(Object.entries(a.files).map(([name,p])=>[name,u.pin(p)]));initial[P+"/authority.json"]=A;
for(const[n,raw]of Object.entries(data.files))files[OUT+"/"+n]=raw;
const dataPins=Object.fromEntries(Object.keys(data.files).map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])),prepared=merge(initial,dataPins),loaded=Object.keys(a.files).filter(p=>p.endsWith(".py")).sort();
put("assembly.json",{format:"ADAPTIVE-H7-FINITE-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope:a.scope,proof_inputs:initial,statistics:a.statistics,data:dataPins,all_adaptive_books_reconstructed:true,all_selected_H9_rows_reconstructed:true,all_donor_selectors_fresh:true,fresh_donor_priority_match_attempts:45120,candidate_validity_inherited:false});
put("native.json",{format:"ADAPTIVE-H7-FINITE-NATIVE-RECEIPT-V1",scope:a.scope,native:{format:"ADAPTIVE-H7-FINITE-NATIVE-V1",root_count:10,lines:109,finite_nodes:20,callbacks:2200,terminals:2190,pure_terminals:1090,OWIN_terminals:1100,max_remaining:2,fresh_actual_matchings:1090,all_actual_X_moves_nonwinning:true,all_OWIN_leaves_actual:true,saved_matching_truth_used:false,local_games_checked:false,roots:ob.native_roots},serialized_actual_books_reconstructed:true,proof_inputs:prepared});
for(const index of a.scope.literal_indices)put("public-"+index+".json",{format:"ADAPTIVE-H7-FINITE-PUBLIC-ROOT-V1",scope:a.scope,index,...ob.publics[index],all_leaves_public_checked:true,all_OWIN_leaves_actual:true,candidate_validity_inherited:false,bounded_runtime_restored:true,proof_inputs:prepared,loaded_repository_python:loaded});
const plays=options.referencePlays?u.parse(u.encoded(options.referencePlays)):ob.fixtures.map((f,i)=>{const kind=options.allDraw?"DRAW":i%2?"DRAW":"OWIN";return{...f,ordinary_steps:kind==="DRAW"?63-f.initial_X_marks:1,ordinary_result:kind,terminal_board_sha256:u.sha(u.bytes("synthetic terminal "+i))};}),kinds=Array.from(new Set(plays.map(p=>p.ordinary_result))).sort(),responses=plays.reduce((n,p)=>n+p.ordinary_steps-(p.ordinary_result==="DRAW"?1:0),0);
put("runtime.json",{format:"ADAPTIVE-H7-FINITE-RUNTIME-V1",scope:a.scope,statistics:a.statistics,source_replies:10,finite_callbacks:2200,finite_terminals:2190,pure_terminals:1090,OWIN_terminals:1100,opaque_public_payloads:1235+responses,callback_sha256:ob.callback_sha256,terminal_sha256:ob.terminal_sha256,unique_flat_rows:142,ordinary_plays:plays,ordinary_terminal_kinds:kinds,all_child_payload_identities_preserved:true,all_source_states_issued:true,parent_policies_unmodified:true,closed_and_foreign_states_rejected:true,ordinary_OWIN_stops:true,full_board_DRAW_guard_checked:true,issued_state_mutations_rejected:true,runtime_restored_after_nested_exception:true,loaded_repository_python:loaded,proof_inputs:prepared});
const results=["native.json",...a.scope.literal_indices.map(i=>"public-"+i+".json"),"runtime.json"],proof=merge(prepared,Object.fromEntries(results.map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])));
put("verified.json",{format:"ADAPTIVE-H7-FINITE-COMPLETE-V1",complete_source:true,complete_declared_domain:true,scope:a.scope,statistics:a.statistics,local_H7_only:true,base_x:[0,1,60,120],before_o6:[4,30,31,33,62,91],runtime_source_replies:10,runtime_finite_callbacks:2200,runtime_finite_terminals:2190,max_reply_remaining:2,all_native_interfaces_fresh:true,all_native_matchings_fresh:true,all_pure_leaves_public_checked:true,all_OWIN_leaves_actual:true,all_runtime_callbacks_replayed:true,all_child_payload_identities_preserved:true,ordinary_OWIN_stops:true,full_board_DRAW_guard_checked:true,runtime_restored_after_nested_exception:true,all_adaptive_books_reconstructed:true,all_selected_H9_rows_reconstructed:true,all_donor_selectors_fresh:true,fresh_donor_priority_match_attempts:45120,closed_and_foreign_states_rejected:true,issued_state_mutations_rejected:true,candidate_validity_inherited:false,public_pure_leaf_checks:1090,public_OWIN_leaf_checks:1100,unique_flat_rows:142,ordinary_fixture_count:142,ordinary_terminal_kinds:kinds,callback_sha256:ob.callback_sha256,terminal_sha256:ob.terminal_sha256,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:proof});
put("performance.json",{fresh_explicit_and_no_argument_defaults_passed:true,constructor_probes:Object.fromEntries(["explicit","no_argument"].flatMap(label=>["root_replies","offhole_OWIN","forced_X8_handoffs","adaptive_X9_handoffs","pure_steps"].map(kind=>[label+"_"+kind,10]))),proof_inputs:50,explicit_proof_inputs:51,default_proof_inputs:52,rss_kib:65536});
put("termination_preflight.json",{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
files[P+"/complete.json"]=u.encoded({format:"ADAPTIVE-H7-FINITE-DEFAULT-V1",root:OUT,authority:A,verified:meta(OUT+"/verified.json")});
const phases=data.phase_names.map(name=>{
 files[OUT+"/"+name+".log"]=options.emptyLogs?"":u.encoded({phase:name,synthetic:true});
 const isPublic=name.startsWith("public-"),phase=isPublic?"public":name,argv=["/usr/bin/python3","-B","-u","/synthetic/repo/"+P+"/"+(name==="assemble"?"assemble.py":"verify.py"),"--authority-sha256",A.sha256,"--output","/synthetic/repo/"+OUT];
 if(name!=="assemble")argv.push("--phase",phase);if(isPublic)argv.push("--index",name.slice(7));
 return{name,argv,limit_seconds:name==="assemble"?120:name==="runtime"?1800:300,returncode:0,seconds:0.01,log:meta(OUT+"/"+name+".log")};
});
put("driver_report.json",{format:"ADAPTIVE-H7-FINITE-DRIVER-V1",scope:a.scope,complete_source:true,complete_declared_domain:true,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,phases,artifact_downloads:0,candidate_validity_inherited:false,failed:false,seconds:1,all_managed_children_stopped_before_export:true,unreaped_children:[]});
return{files,refs,observed:{...S,job_status:"completed",job_conclusion:"success"},synthetic_only:true,source_or_native_execution:false};
}

function packAdaptiveH7Source002Fixture(fixture,u,options){
"use strict";options=options||{};const M=1048576,TAG="ADAPTIVE_H7_FINITE_DURABLE",a=u.parse(fixture.refs.authority),launch=u.parse(fixture.refs.source_binding),P=a.prefix,OUT=launch.output,S=launch.source,complete=options.complete!==false,objects={},records={},filePins={},rawPartPins={};let total=0,partInflations=0,maxPart=0;
function primary32SyntheticGzip(raw){
"use strict";
if((!Array.isArray(raw)&&!(raw instanceof Uint8Array))||raw.length>1048576)throw Error("Synthetic gzip part bound");raw=Uint8Array.from(raw);
const n=raw.length,buf=new Uint8Array(n+Math.ceil(n/8)+65536);let at=10,word=0,bits=0;
buf.set([31,139,8,0,0,0,0,0,0,255]);
function put(v,k){word|=v<<bits;bits+=k;while(bits>=8){buf[at++]=word&255;word>>>=8;bits-=8;}}
function rev(v,k){let r=0;for(let j=0;j<k;j++){r=(r<<1)|(v&1);v>>>=1;}return r;}
function sym(s){if(s<144)put(rev(s+48,8),8);else if(s<256)put(rev(s-144+400,9),9);else if(s<280)put(rev(s-256,7),7);else put(rev(s-280+192,8),8);}
const lb=[3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258];
const le=[0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0];
const db=[1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577];
const de=[0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13];
const heads=new Int32Array(65536),prev=new Int32Array(n);heads.fill(-1);prev.fill(-1);
const hash=i=>(raw[i]*251+raw[i+1]*17+raw[i+2])&65535;
function insert(i){if(i+2<n){const h=hash(i);prev[i]=heads[h];heads[h]=i;}}
put(3,3);
for(let i=0;i<n;){
 let best=0,where=-1;
 if(i+2<n){let p=heads[hash(i)],steps=0;const stop=Math.max(0,i-32768),limit=Math.min(258,n-i);
  while(p>=stop&&p>=0&&steps++<64){if(raw[p]===raw[i]&&raw[p+best]===raw[i+best]){let k=0;while(k<limit&&raw[p+k]===raw[i+k])k++;if(k>best){best=k;where=p;if(best===limit)break;}}p=prev[p];}}
 if(best>=3){let li=0;while(li+1<lb.length&&lb[li+1]<=best)li++;sym(257+li);put(best-lb[li],le[li]);const distance=i-where;let di=0;while(di+1<db.length&&db[di+1]<=distance)di++;put(rev(di,5),5);put(distance-db[di],de[di]);for(let j=0;j<best;j++)insert(i+j);i+=best;}
 else{sym(raw[i]);insert(i);i++;}
}
sym(256);if(bits)buf[at++]=word&255;
const table=new Uint32Array(256);for(let j=0;j<256;j++){let c=j;for(let k=0;k<8;k++)c=(c>>>1)^((c&1)?0xedb88320:0);table[j]=c>>>0;}
let crc=0xffffffff;for(const b of raw)crc=table[(crc^b)&255]^(crc>>>8);crc=(crc^0xffffffff)>>>0;
function footer(out,pos){for(let j=0;j<4;j++)out[pos+j]=(crc>>>(8*j))&255;for(let j=0;j<4;j++)out[pos+4+j]=(n>>>(8*j))&255;}
const blocks=Math.max(1,Math.ceil(n/65535)),storedLen=18+5*blocks+n;
if(at+8>storedLen){const out=new Uint8Array(storedLen);out.set(buf.subarray(0,10));let p=10,off=0;for(let j=0;j<blocks;j++){const len=Math.min(65535,n-off);out[p++]=j===blocks-1?1:0;out[p++]=len&255;out[p++]=len>>>8;out[p++]=(~len)&255;out[p++]=((~len)>>>8)&255;out.set(raw.subarray(off,off+len),p);p+=len;off+=len;}footer(out,p);return out;}
footer(buf,at);return buf.slice(0,at+8);
}
const gzip=primary32SyntheticGzip;
function envelope(kind,raw,extra){
 const pin=u.rawMeta(raw),b64=u.b64encode(raw),header={format:"ADAPTIVE-H7-FINITE-DURABLE-LOG-V1",kind,...pin,chunks:Math.ceil(b64.length/4096),...extra};
 let log=TAG+"_BEGIN "+u.encoded(header).slice(0,-1)+"\n";for(let n=0;n<header.chunks;n++)log+=TAG+"_CHUNK "+n+" "+b64.slice(n*4096,(n+1)*4096)+"\n";log+=TAG+"_END "+pin.sha256+"\n";return{log,pin,framedBytes:u.bytes(log).length};
}
for(const name of Object.keys(fixture.files).sort()){
 const raw=u.bytes(fixture.files[name]),pin=u.rawMeta(raw),parts=[];filePins[name]=pin;total+=raw.length;
 for(let offset=0;offset<raw.length;offset+=M){
  const block=raw.subarray(offset,Math.min(offset+M,raw.length)),rawPin=u.rawMeta(block),zipped=gzip(block),zipPin=u.rawMeta(zipped),file="objects/"+zipPin.sha256+".gz";
  parts.push({number:parts.length,offset,raw:rawPin,gzip:zipPin,file});rawPartPins[file]=rawPin;partInflations++;maxPart=Math.max(maxPart,block.length);
  if(!objects[file])objects[file]={bytes:zipped,raw:rawPin,file,...envelope("gzip-part",zipped,{raw:rawPin,file})};
 }records[name]={raw:pin,parts};
}
const gzipBytes=Object.values(objects).reduce((n,o)=>n+o.bytes.length,0),objectBytes=Object.values(objects).reduce((n,o)=>n+o.framedBytes,0);
const m={format:"ADAPTIVE-H7-FINITE-DURABLE-RESTORE-V1",authority:u.rawMeta(u.bytes(fixture.refs.authority)),source_run:String(S.run_id),source_attempt:String(S.run_attempt),source_head:S.head_sha,output:OUT,scope:a.scope,complete_source:complete,complete_declared_domain:complete,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,validation_error:complete?null:"Synthetic incomplete producer",raw_file_count:Object.keys(records).length,total_raw_bytes:total,objects:Object.keys(objects).length,files:records,limits:{max_files:48,max_file_bytes:2*M,max_raw_bytes:8*M,max_objects:48,max_gzip_bytes:4*M,max_stdout_bytes:6*M},artifact_required_for_restoration:false,restore_recipe:{module:P+"/delivery.py",module_pin:u.pin(a.code[P+"/delivery.py"]),mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},emission:{gzip_bytes:gzipBytes,object_stdout_bytes:objectBytes,manifest_stdout_bytes:0,total_application_stdout_bytes:0}};
const extra={complete_source:complete,raw_files:m.raw_file_count};let rawText,e;
for(let n=0;n<8;n++){rawText=u.encoded(m);e=envelope("manifest",u.bytes(rawText),extra);if(e.framedBytes===m.emission.manifest_stdout_bytes)break;m.emission.manifest_stdout_bytes=e.framedBytes;m.emission.total_application_stdout_bytes=objectBytes+e.framedBytes;}
u.ok(e.framedBytes===m.emission.manifest_stdout_bytes,"Synthetic framing fixed point");
const log=Object.values(objects).map(o=>o.log).join("")+e.log,transport={format:"ADAPTIVE-H7-FINITE-STREAMED-FILES-V1",manifest:{pin:e.pin,rawText,value:m,framedBytes:e.framedBytes},filePins,captured:{...fixture.files},binaryBase64:{},binarySummaries:{},missingFiles:[],allFilesHashChecked:true,hasManifest:true,source:S,sourceBinding:u.rawMeta(u.bytes(fixture.refs.source_binding)),sourceJobSuccess:fixture.observed.job_status==="completed"&&fixture.observed.job_conclusion==="success",manifestClaimsComplete:complete,unreferencedObjects:[],original_log:u.rawMeta(u.bytes(log)),objectSummary:{unique_objects:Object.keys(objects).length,raw_objects_checked:Object.keys(objects).length,unique_gzip_bytes:gzipBytes,raw_part_pins:rawPartPins,part_inflations:partInflations,maximum_raw_part_bytes:maxPart,verified_raw_file_bytes:total,captured_metadata_bytes:total,captured_binary_bytes:0},sourceCompletionAccepted:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:[]};
return{transport,log,manifest:m,objects,synthetic_only:true};
}

function deriveAdaptiveH7Source002Data(candidateRaw,authorityRaw,u){
"use strict";
function encoded(value){
 let nodes=0;function visit(v,depth){u.ok(depth<=128&&++nodes<=1000000,"Canonical JSON bound");if(v===null)return"null";if(typeof v==="string")return JSON.stringify(v);if(typeof v==="boolean")return String(v);if(typeof v==="number"){u.ok(Number.isFinite(v),"Finite number");return JSON.stringify(v);}if(Array.isArray(v))return"["+v.map(x=>visit(x,depth+1)).join(",")+"]";u.ok(u.object(v),"Canonical value");return"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+visit(v[k],depth+1)).join(",")+"}";}return visit(value,0)+"\n";
}
u.ok(encoded({"2":0,"10":0})==='{"10":0,"2":0}\n',"Lexical numeric-string keys must match Python sort_keys");
const candidate=u.parse(candidateRaw),spec=u.parse(authorityRaw),prefix=spec.prefix;
const pin=s=>u.rawMeta(u.bytes(s)),initial={},part=p=>({bytes:p.bytes,sha256:p.sha256});
for(const name of Object.keys(spec.files).sort())initial[name]=part(spec.files[name]);
initial[prefix+"/authority.json"]=pin(authorityRaw);
const same=(a,b)=>u.ok(u.same(a,b),"Expected data mismatch"),stats0=()=>({roots:0,root_child_bindings:0,finite_nodes:0,callbacks:0,terminals:0,pure_terminals:0,OWIN_terminals:0,max_remaining:0});
const combined=stats0(),entries=[],chunks=[],roots=[],nodes=[];let offset=0;
function walk(node,stats,leaves,level){
 stats.finite_nodes++;let depth=1;
 for(const xp of Object.keys(node.book).map(Number).sort((a,b)=>a-b)){
  const[q,child]=node.book[xp];stats.callbacks++;if(!level)stats.root_child_bindings++;
  const x=node.x.concat(xp).sort((a,b)=>a-b),o=node.o.concat(q).sort((a,b)=>a-b);
  if(child&&typeof child==="object"&&!Array.isArray(child)){same(child.x,x);same(child.o,o);depth=Math.max(depth,1+walk(child,stats,leaves,level+1));}
  else{stats.terminals++;if(child==="OWIN")stats.OWIN_terminals++;else stats.pure_terminals++;leaves.push(encoded([x,o,child]));}
 }return depth;
}
function nativeNode(node){
 const id=nodes.length;nodes.push(null);const edges=[];
 for(const xp of Object.keys(node.book).map(Number).sort((a,b)=>a-b)){
  const[q,child]=node.book[xp];
  if(child&&typeof child==="object"&&!Array.isArray(child))edges.push([xp,q,0,nativeNode(child)]);
  else if(child==="OWIN")edges.push([xp,q,2]);
  else edges.push([xp,q,1,child[0],...child[1]]);
 }nodes[id]={node,edges};return id;
}
same(candidate.entries.map(e=>e.index),spec.scope.literal_indices);
for(const row of candidate.entries){
 const stats=stats0(),leaves=[];stats.roots=1;stats.max_remaining=walk(row.node,stats,leaves,0);
 const raw=encoded(row),rawPin=pin(raw);u.ok(rawPin.bytes<1<<20,"Single policy bound");
 entries.push({index:row.index,reply:row.reply,remaining:stats.max_remaining,offset,...rawPin,
  statistics:stats,terminal_sha256:u.sha(u.bytes(leaves.join(""))),input:spec.candidate_input.path});
 chunks.push(raw);offset+=rawPin.bytes;
 for(const key of Object.keys(stats))combined[key]=key==="max_remaining"?Math.max(combined[key],stats[key]):combined[key]+stats[key];
 roots.push([row.index,row.reply,nativeNode(row.node)]);
}
same(combined,spec.statistics);
const policies=chunks.join(""),index={format:"ADAPTIVE-H7-FINITE-INDEX-V1",candidate_only:true,complete_source:false,scope:spec.scope,root_count:entries.length,statistics:combined,policies:pin(policies),entries};
const description={format:"ADAPTIVE-H7-FINITE-DATA-V1",candidate_only:true,complete_source:false,scope:spec.scope,proof_inputs:initial,statistics:combined,origins_input:part(spec.origins_input),book_inputs:Object.fromEntries(Object.entries(spec.book_inputs).map(([key,pin])=>[key,part(pin)]))};
const lines=["ADAPTIVE_H7_FINITE_V1 "+roots.length+" "+nodes.length,...roots.map(r=>"R "+r.join(" "))];
for(let id=0;id<nodes.length;id++){const{node,edges}=nodes[id];lines.push("N "+[id,node.x.length,...node.x,node.o.length,...node.o,edges.length].join(" "));for(const e of edges)lines.push("E "+e.join(" "));}
const files={"source.json":encoded(description),"finite.index.json":encoded(index),"finite.policies.jsonl":policies,"source.txt":lines.join("\n")+"\n"};
return{files,pins:Object.fromEntries(Object.entries(files).map(([name,raw])=>[name,pin(raw)])),statistics:combined,phase_names:["assemble","native",...spec.scope.literal_indices.map(i=>"public-"+i),"runtime","aggregate"],source_validity_inherited:false};
}

function deriveAdaptiveH7Source002Obligations(candidateRaw,u){
"use strict";const C=u.parse(candidateRaw),ids=[121692,121998,122168,122828,122987,123272,124277,124662,124988,138156],B=Array.from({length:125},(_,i)=>i),BASE=[0,1,60,120],O=[4,30,31,33,62,91],V=B.filter(p=>!BASE.includes(p)&&!O.includes(p));
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),hash=s=>u.sha(u.bytes(s)),sort=a=>a.slice().sort((a,b)=>a-b),ints=(a,n)=>ok(Array.isArray(a)&&a.length===n&&a.every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(i===0||a[i-1]<p)),"Canonical board");
const L=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=[a/25|0,(a/5|0)%5,a%5],y=[b/25|0,(b/5|0)%5,b%5],s=y.map((v,j)=>(v-x[j])/4);if(s.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(x[0]+k*s[0])+5*(x[1]+k*s[1])+x[2]+k*s[2]));}
ok(L.length===109&&new Set(L.map(e=>e.join(","))).size===109,"Independent line geometry");
const won=x=>L.some(e=>e.every(p=>x.includes(p))),hole=(x,o)=>sort(Array.from(new Set(L.filter(e=>!e.some(p=>o.includes(p))&&e.filter(p=>x.includes(p)).length===4).map(e=>e.find(p=>!x.includes(p))))));
const tools=(function forcedCounterLiftTools(lines){
"use strict";
function crop(row,p){const [old,a,ms]=row,c=[p/25|0,(p/5|0)%5,p%5],ij=c.filter((_,k)=>k!==a),m=ms.slice();m[c[a]]&=~(1<<(5*ij[0]+ij[1]));return[[...old,p].sort((a,b)=>a-b),a,m];}
function prepare(row){const[o,a,m]=row,layer=[],excluded=new Uint8Array(125);for(let p=0;p<125;p++){const c=[p/25|0,(p/5|0)%5,p%5],ij=c.filter((_,k)=>k!==a);layer[p]=c[a];excluded[p]=+(o.includes(p)||!!(m[c[a]]&(1<<(5*ij[0]+ij[1]))));}const slots=lines.filter(e=>!e.some(p=>o.includes(p))&&!e.every(p=>layer[p]===layer[e[0]])).map(e=>e.filter(p=>!excluded[p])).sort((a,b)=>a.length-b.length).flatMap(e=>[e,e]);return {row,excluded,slots};}
const owner=new Int16Array(125),mark=new Uint8Array(125),seen=new Uint32Array(125);let stamp=0,attempts=0;
function match(row,x){attempts++;if(x.some(p=>row.excluded[p]))return false;mark.fill(0);for(const p of x)mark[p]=1;owner.fill(-1);const slots=row.slots;for(let i=0;i<slots.length;i+=2){let n=0;for(const p of slots[i])if(!mark[p])n++;if(n<2)return false;}
function aug(i){for(const p of slots[i])if(!mark[p]&&seen[p]!==stamp){seen[p]=stamp;if(owner[p]<0||aug(owner[p])){owner[p]=i;return true;}}return false;}
for(let i=0;i<slots.length;i++){stamp++;if(!aug(i))return false;}
const counts=new Uint8Array(slots.length);for(let p=0;p<125;p++)if(owner[p]>=0){const i=owner[p];if(mark[p]||!slots[i].includes(p))throw Error("edge");counts[i]++;}if(counts.some(n=>n!==1))throw Error("witness");return true;}
return{crop,prepare,match,attempts:()=>attempts};})(L),cache=new Map(),fixtures=new Map(),publics={},nativeRoots=[],callback=[],terminal=[];
const empty=()=>({roots:0,root_child_bindings:0,finite_nodes:0,callbacks:0,terminals:0,pure_terminals:0,OWIN_terminals:0,max_remaining:0}),total=empty();
eq(C.entries.map(e=>e.index),ids,"Literal root roster");
function pure(x,o,cert){
 ok(Array.isArray(cert)&&cert.length===2&&Number.isInteger(cert[0])&&cert[0]>=0&&cert[0]<3&&Array.isArray(cert[1])&&cert[1].length===5&&cert[1].every(m=>Number.isInteger(m)&&m>=0&&m<33554432),"Flat shape");
 const key=u.encoded([o,...cert]);let prepared=cache.get(key);
 if(!prepared){for(const p of o){const c=[p/25|0,(p/5|0)%5,p%5],ij=c.filter((_,a)=>a!==cert[0]);ok(!(cert[1][c[cert[0]]]&(1<<(5*ij[0]+ij[1]))),"H excludes O");}prepared=tools.prepare([o,...cert]);cache.set(key,prepared);}
 ok(tools.match(prepared,x),"Fresh actual crossing matching");return key;
}
for(const row of C.entries){
 const index=row.index,x=row.node.x;ints(x,7);ok(BASE.every(p=>x.includes(p))&&!x.some(p=>O.includes(p))&&!won(x)&&!won(O),"Actual H7 root");
 const r=sort(x.filter(p=>!BASE.includes(p)).map(p=>V.indexOf(p)));ok(r[0]>=0&&r[0]<r[1]&&r[1]<r[2],"Root ranks");
 ok(r[0]+r[1]*(r[1]-1)/2+r[2]*(r[2]-1)*(r[2]-2)/6===index,"Actual colex binding");
 eq(row.reply,32,"Exact adaptive entry O7");eq(hole(x,O),[],"Zero initial X threats");const oo=sort(O.concat(row.reply));eq(row.node.o,oo,"Root O7");
 const s=empty();s.roots=1;const per=[],simple=[],localRows=new Set(),remaining=2;
 function walk(node,xx,oo,rem,path,level){
  ints(xx,7+level);ints(oo,7+level);ok(!xx.some(p=>oo.includes(p))&&!won(xx)&&!won(oo)&&level<2&&rem>0,"Live finite node");
  eq(Object.keys(node).sort(),["book","o","unknown","x"],"Exact node keys");eq(node.x,xx,"Node X");eq(node.o,oo,"Node O");eq(node.unknown,[],"No unknown");
  const legal=B.filter(p=>!xx.includes(p)&&!oo.includes(p));eq(Object.keys(node.book).sort(),legal.map(String).sort(),"Exact legal children");
  s.finite_nodes++;let depth=1;
  for(const xp of legal){
   const pair=node.book[xp];ok(Array.isArray(pair)&&pair.length===2,"Response pair");const[q,child]=pair,y=sort(xx.concat(xp));
   ok(!won(y)&&Number.isInteger(q)&&q>=0&&q<125&&!y.includes(q)&&!oo.includes(q),"Actual move timing");const z=sort(oo.concat(q)),next=path.concat(xp),finite=child&&typeof child==="object"&&!Array.isArray(child);
   const kind=finite?"finite":child==="OWIN"?"OWIN":"pure",left=finite?rem-1:0;
   callback.push(u.encoded([index,next,q,kind,left]));s.callbacks++;if(!level)s.root_child_bindings++;
   if(finite){ok(!won(z),"Finite node after OWIN");depth=Math.max(depth,1+walk(child,y,z,left,next,level+1));}
   else{
    if(child==="OWIN"){ok(won(z),"Actual OWIN");s.OWIN_terminals++;}
    else{ok(!won(z),"Ordinary pure start");const key=pure(y,z,child);localRows.add(key);if(!fixtures.has(key))fixtures.set(key,{source_index:index,finite_path:next,initial_X_marks:y.length});s.pure_terminals++;}
    s.terminals++;const line=u.encoded([index,next,y,z,child]);per.push(line);terminal.push(line);simple.push(u.encoded([y,z,child]));
   }
  }return depth;
 }
 s.max_remaining=walk(row.node,x,oo,remaining,[],0);ok(s.max_remaining===remaining,"Exact finite depth");
 publics[index]={statistics:s,terminal_sha256:hash(simple.join("")),actual_leaf_sha256:hash(per.join("")),unique_flat_rows:localRows.size};
 nativeRoots.push({index,finite_nodes:s.finite_nodes,callbacks:s.callbacks,pure_terminals:s.pure_terminals,OWIN_terminals:s.OWIN_terminals,max_remaining:s.max_remaining});
 for(const key of Object.keys(total))total[key]=key==="max_remaining"?Math.max(total[key],s[key]):total[key]+s[key];
}
eq(total,{roots:10,root_child_bindings:1110,finite_nodes:20,callbacks:2200,terminals:2190,pure_terminals:1090,OWIN_terminals:1100,max_remaining:2},"Exact finite census");ok(cache.size===142&&fixtures.size===142&&tools.attempts()===1090,"Pure rows and crossings");
return{statistics:total,publics,native_roots:nativeRoots,callback_sha256:hash(callback.join("")),terminal_sha256:hash(terminal.join("")),fixtures:Array.from(fixtures.values()),fresh_actual_crossing_checks:1090,unique_flat_rows:142,public_local_games_replayed:false};
}

