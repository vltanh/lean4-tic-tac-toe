function checkForcedH7FiniteRecovery(t,u,refs,observed){
"use strict";const M=1024*1024,P="exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source003",A={bytes:28635,sha256:"24236c7db5dd17ac0cd509146ce0b364c4efda505004ff7dc2a19f4e2f57e990"},C={bytes:89289,sha256:"338a693a6c3137c41504ff5df26bd7d92b2c9215fc03106443ba0b2c0cc24687"};
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),keys=(o,ks,s)=>ok(u.object(o)&&u.same(Object.keys(o).sort(),ks.slice().sort()),s),pin=s=>u.rawMeta(u.bytes(s)),integer=(x,lo,hi,s)=>ok(Number.isSafeInteger(x)&&x>=lo&&x<=hi,s);
const map=m=>{ok(u.object(m),"Pin map");const r={};for(const[k,v]of Object.entries(m)){ok(k&&!k.startsWith("/")&&!k.includes("\\")&&!k.split("/").some(q=>!q||q==="."||q===".."),"Safe pin path");u.pinShape(v,32*M);r[k]=u.pin(v);}return r;};
const merge=(...ms)=>{const out={};for(const m of ms)for(const[k,v]of Object.entries(m)){if(Object.hasOwn(out,k))eq(out[k],v,"Consistent pin union");out[k]=v;}return out;};
keys(refs,["authority","candidates","retained","origins","original39460","original122063","original124058","original169583","pool012","pool016","source_binding"],"External frozen references");
for(const[k,p]of [["authority",A],["candidates",C]]){ok(typeof refs[k]==="string","Reference text");eq(pin(refs[k]),p,"Frozen reference "+k);}
const originSpec=u.parse(refs.authority),originPins={retained:originSpec.retained_input,origins:originSpec.origins_input,...originSpec.origin_inputs};
for(const[k,p]of Object.entries(originPins)){ok(typeof refs[k]==="string","Origin reference text");eq(pin(refs[k]),u.pin(p),"Frozen origin "+k);}
ok(typeof refs.source_binding==="string"&&u.bytes(refs.source_binding).length<=4096,"Metadata binding bound");
const launch=u.parse(refs.source_binding);keys(launch,["format","source","authority","output","source_outputs_read"],"Binding fields");
ok(launch.format==="FORCED-H7-FINITE-SOURCE-BINDING-V1","Binding format");
ok(launch.source_outputs_read===false,"Source metadata frozen before output read");eq(launch.authority,A,"Binding authority");
const S=launch.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Source fields");
for(const k of ["run_id","job_id","run_attempt"])integer(S[k],1,Number.MAX_SAFE_INTEGER,"Source integer");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===".github/workflows/forced_h7_finite_source003.yml","Exact source workflow");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(launch.output,OUT,"Source output");
for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed source "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="FORCED-H7-FINITE-STREAMED-FILES-V1"&&t.sourceCompletionAccepted===false,"Transport boundary");
eq(t.source,S,"Transport source");eq(t.sourceBinding,pin(refs.source_binding),"Transport binding");eq(t.sourceJobSuccess,success,"Transport status");
const a=u.parse(refs.authority),candidate=u.parse(refs.candidates),statics=map(a.files);
ok(a.format==="FORCED-H7-FINITE-AUTHORITY-V1"&&a.prefix===P&&Object.keys(statics).length===37,"Exact authority domain");
const initial=merge(statics,{[P+"/authority.json"]:A}),ids=a.scope.literal_indices,phases=["assemble","native",...ids.map(i=>"public-"+i),"runtime","aggregate"];
eq(ids,[39460,122063,124058,169583],"Literal4 domain");
const provenance=reconstructForcedFourCandidates(u,refs);
ok(provenance.original_H8_rows_reconstructed===116&&provenance.H9_rows_reconstructed===32&&provenance.candidate_validity_inherited===false,"Exact donor reconstruction");
const baseline={format:"FORCED-H7-FINITE-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),authority:A,source_job_success:success,sourceCompletionAccepted:false,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,public_local_games_replayed:false,python_or_native_execution:false,original_log:u.pin(t.original_log)};
const diagnostics=[];
if(!success)diagnostics.push("original_job_not_success");
if(!t.hasManifest)diagnostics.push("no_manifest");
if(!t.manifestClaimsComplete)diagnostics.push("manifest_not_complete");
if(!t.allFilesHashChecked)diagnostics.push("original_files_incomplete");
if(t.missingFiles.length)diagnostics.push("missing_original_files");
if(t.unreferencedObjects.length)diagnostics.push("unreferenced_original_objects");
if(diagnostics.length)return{...baseline,status:"RECOVERED_DIAGNOSTICS_ONLY",diagnostics,verified_files:Object.keys(t.filePins).length};
ok(t.manifest&&t.manifest.value.complete_source===true&&t.manifest.value.complete_declared_domain===true,"Completed manifest");
u.checked(u.bytes(t.manifest.rawText),t.manifest.pin,2*M);eq(u.parse(t.manifest.rawText),t.manifest.value,"Exact raw manifest");
eq(t.manifest.value.authority,A,"Manifest frozen authority");eq(t.manifest.value.scope,a.scope,"Manifest scope");
eq([t.manifest.value.source_run,t.manifest.value.source_attempt,t.manifest.value.source_head,t.manifest.value.output],[String(S.run_id),String(S.run_attempt),S.head_sha,OUT],"Manifest original identity");
eq(t.binaryBase64,{},"No binary exports");eq(t.binarySummaries,{},"No binary summaries");eq(t.diagnostic_failures,[],"No transport failures");
const dataNames=["source.json","finite.index.json","finite.policies.jsonl","source.txt"],results=["native.json",...ids.map(i=>"public-"+i+".json"),"runtime.json"],names=[...dataNames,...results,"assembly.json","verified.json","performance.json","driver_report.json","termination_preflight.json",...phases.map(s=>s+".log")];
const paths=names.map(n=>OUT+"/"+n).concat(P+"/complete.json").sort();ok(paths.length===24,"24 complete files");
eq(Object.keys(t.filePins).sort(),paths,"Exact complete file roster");eq(Object.keys(t.captured).sort(),paths,"Exact text capture roster");eq(Object.keys(t.manifest.value.files).sort(),paths,"Exact original manifest roster");
for(const name of paths){eq(pin(t.captured[name]),t.filePins[name],"Exact original bytes "+name);eq(t.filePins[name],t.manifest.value.files[name].raw,"Manifest original pin");}
ok(t.objectSummary.unique_objects===t.objectSummary.raw_objects_checked&&t.objectSummary.captured_binary_bytes===0,"All original objects checked");
ok(t.objectSummary.verified_raw_file_bytes===t.manifest.value.total_raw_bytes&&t.objectSummary.captured_metadata_bytes===t.manifest.value.total_raw_bytes,"All original raw bytes checked");
eq(t.objectSummary.unique_objects,t.manifest.value.objects,"Exact original object count");
eq(t.objectSummary.unique_gzip_bytes,t.manifest.value.emission.gzip_bytes,"Exact gzip bytes");
const objectPins={};for(const file of Object.values(t.manifest.value.files))for(const part of file.parts){if(Object.hasOwn(objectPins,part.file))eq(objectPins[part.file],part.raw,"Consistent raw part");objectPins[part.file]=part.raw;}
eq(t.objectSummary.raw_part_pins,objectPins,"Every original raw part checked");
const raw=n=>t.captured[OUT+"/"+n],read=n=>u.parse(raw(n)),data=deriveForcedH7Finite4Data(refs.candidates,refs.authority,u),ob=deriveForcedH7FiniteObligations(refs.candidates,u);
for(const n of dataNames)eq(raw(n),data.files[n],"Exact assembled data "+n);
eq(data.statistics,a.statistics,"Data census");eq(ob.statistics,a.statistics,"Independent actual-interface census");
const dataPins=Object.fromEntries(dataNames.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])),prepared=merge(initial,dataPins);
ok(Object.keys(initial).length===38&&Object.keys(prepared).length===42,"Prepared closure");
const loadBound=list=>{ok(Array.isArray(list)&&list.length>0,"Loaded module list");eq(list,Array.from(new Set(list)).sort(),"Unique sorted loaded modules");for(const name of list)ok(Object.hasOwn(prepared,name)&&name.endsWith(".py"),"Bound loaded module");for(const name of [P+"/source.py",P+"/common.py",P+"/domains.py",P+"/policy.py",P+"/verify.py","ordinary-5x5x5/three_round/verify.py","ordinary-5x5x5/last4_early104_guards/runtime.py"])ok(list.includes(name),"Required loaded module");};
const assembly=read("assembly.json");
eq(assembly,{format:"FORCED-H7-FINITE-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope:a.scope,proof_inputs:initial,statistics:a.statistics,data:dataPins,all_original_H8_rows_reconstructed:true,all_H9_rows_reconstructed:true,candidate_validity_inherited:false},"Exact assembly receipt");
const nv=read("native.json");
eq(nv,{format:"FORCED-H7-FINITE-NATIVE-RECEIPT-V1",scope:a.scope,native:{format:"FORCED-H7-FINITE-NATIVE-V1",root_count:4,lines:109,finite_nodes:36,callbacks:3932,terminals:3900,pure_terminals:444,OWIN_terminals:3456,max_remaining:2,fresh_actual_matchings:444,all_actual_X_moves_nonwinning:true,all_OWIN_leaves_actual:true,saved_matching_truth_used:false,local_games_checked:false,roots:ob.native_roots},serialized_actual_books_reconstructed:true,proof_inputs:prepared},"Exact native receipt");
for(const index of ids){const p=read("public-"+index+".json"),e=ob.publics[index];loadBound(p.loaded_repository_python);eq(p,{format:"FORCED-H7-FINITE-PUBLIC-ROOT-V1",scope:a.scope,index,...e,all_leaves_public_checked:true,all_OWIN_leaves_actual:true,candidate_validity_inherited:false,bounded_runtime_restored:true,proof_inputs:prepared,loaded_repository_python:p.loaded_repository_python},"Exact public root receipt "+index);}
const rt=read("runtime.json");loadBound(rt.loaded_repository_python);ok(Array.isArray(rt.ordinary_plays)&&rt.ordinary_plays.length===148,"148 ordinary fixtures");
let responses=0;for(let i=0;i<148;i++){const play=rt.ordinary_plays[i],e=ob.fixtures[i];keys(play,["source_index","finite_path","initial_X_marks","ordinary_steps","ordinary_result","terminal_board_sha256"],"Fixture fields");for(const[k,v]of Object.entries(e))eq(play[k],v,"Exact fixture binding");ok(["OWIN","DRAW"].includes(play.ordinary_result),"Observed terminal kind");integer(play.ordinary_steps,1,63-e.initial_X_marks,"Ordinary steps");if(play.ordinary_result==="DRAW")ok(play.ordinary_steps===63-e.initial_X_marks,"Full-board DRAW timing");else ok(play.ordinary_steps<=62-e.initial_X_marks,"Ordinary OWIN timing");ok(/^[0-9a-f]{64}$/.test(play.terminal_board_sha256),"Terminal board pin");responses+=play.ordinary_steps-(play.ordinary_result==="DRAW"?1:0);}
const kinds=Array.from(new Set(rt.ordinary_plays.map(p=>p.ordinary_result))).sort();
eq(rt,{format:"FORCED-H7-FINITE-RUNTIME-V1",scope:a.scope,statistics:a.statistics,source_replies:4,finite_callbacks:3932,finite_terminals:3900,pure_terminals:444,OWIN_terminals:3456,opaque_public_payloads:597+responses,callback_sha256:ob.callback_sha256,terminal_sha256:ob.terminal_sha256,unique_flat_rows:148,ordinary_plays:rt.ordinary_plays,ordinary_terminal_kinds:kinds,all_child_payload_identities_preserved:true,all_source_states_issued:true,parent_policies_unmodified:true,closed_and_foreign_states_rejected:true,ordinary_OWIN_stops:true,full_board_DRAW_guard_checked:true,issued_state_mutations_rejected:true,runtime_restored_after_nested_exception:true,loaded_repository_python:rt.loaded_repository_python,proof_inputs:prepared},"Exact runtime receipt");
const proof=merge(prepared,Object.fromEntries(results.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])));
ok(Object.keys(proof).length===48,"48 receipt inputs");
const report=read("verified.json");
eq(report,{format:"FORCED-H7-FINITE-COMPLETE-V1",complete_source:true,complete_declared_domain:true,scope:a.scope,statistics:a.statistics,local_H7_only:true,base_x:[0,1,60,120],before_o6:[4,30,31,33,62,91],runtime_source_replies:4,runtime_finite_callbacks:3932,runtime_finite_terminals:3900,max_reply_remaining:2,all_native_interfaces_fresh:true,all_native_matchings_fresh:true,all_pure_leaves_public_checked:true,all_OWIN_leaves_actual:true,all_runtime_callbacks_replayed:true,all_child_payload_identities_preserved:true,ordinary_OWIN_stops:true,full_board_DRAW_guard_checked:true,runtime_restored_after_nested_exception:true,all_original_H8_rows_reconstructed:true,all_H9_rows_reconstructed:true,closed_and_foreign_states_rejected:true,issued_state_mutations_rejected:true,candidate_validity_inherited:false,public_pure_leaf_checks:444,public_OWIN_leaf_checks:3456,unique_flat_rows:148,ordinary_fixture_count:148,ordinary_terminal_kinds:kinds,callback_sha256:ob.callback_sha256,terminal_sha256:ob.terminal_sha256,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:proof},"Exact complete source receipt");
const desc=u.parse(t.captured[P+"/complete.json"]);eq(desc,{format:"FORCED-H7-FINITE-DEFAULT-V1",root:OUT,authority:A,verified:t.filePins[OUT+"/verified.json"]},"Exact no-argument descriptor");
const defaults=merge(proof,{[OUT+"/verified.json"]:t.filePins[OUT+"/verified.json"],[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===50,"50 default inputs");
const performance=read("performance.json");integer(performance.rss_kib,1,245760,"RSS ceiling");eq(performance,{fresh_explicit_and_no_argument_defaults_passed:true,proof_inputs:48,explicit_proof_inputs:49,default_proof_inputs:50,rss_kib:performance.rss_kib},"Actual default construction receipt");
eq(read("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Termination preflight");
const driver=read("driver_report.json");eq(driver.phases.map(p=>p.name),phases,"All8 actual phases");
const first=driver.phases[0].argv;ok(Array.isArray(first)&&typeof first[0]==="string"&&first[0].startsWith("/")&&first[3].endsWith("/"+P+"/assemble.py"),"Absolute producer argv");const python=first[0],root=first[3].slice(0,-(P+"/assemble.py").length);ok(root.startsWith("/")&&root.endsWith("/")&&!root.split("/").includes(".."),"Exact checkout root");
for(let i=0;i<phases.length;i++){const name=phases[i],r=driver.phases[i],isPublic=name.startsWith("public-"),phase=isPublic?"public":name,maximum=name==="assemble"?120:name==="runtime"?1800:300;
 const argv=[python,"-B","-u",root+P+"/"+(name==="assemble"?"assemble.py":"verify.py"),"--authority-sha256",A.sha256,"--output",root+OUT];if(name!=="assemble")argv.push("--phase",phase);if(isPublic)argv.push("--index",name.slice(7));
 eq(r.argv,argv,"Exact phase argv");ok(Number.isFinite(r.limit_seconds)&&r.limit_seconds>0&&r.limit_seconds<=maximum&&Number.isFinite(r.seconds)&&r.seconds>=0,"Bounded phase timing");eq(r,{name,argv,limit_seconds:r.limit_seconds,returncode:0,seconds:r.seconds,log:t.filePins[OUT+"/"+name+".log"]},"Successful phase receipt");ok(r.log.bytes<=524288,"Bounded phase log");}
ok(Number.isFinite(driver.seconds)&&driver.seconds>=0&&driver.seconds<=3750,"Overall duration");
eq(driver,{format:"FORCED-H7-FINITE-DRIVER-V1",scope:a.scope,complete_source:true,complete_declared_domain:true,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,phases:driver.phases,artifact_downloads:0,candidate_validity_inherited:false,failed:false,seconds:driver.seconds,all_managed_children_stopped_before_export:true,unreaped_children:[]},"Exact stopped driver receipt");
return{...baseline,status:"ACCEPT_COMPLETE_PRODUCER_FORCED_H7_SOURCE",sourceCompletionAccepted:true,complete_declared_domain:true,scope:a.scope,statistics:a.statistics,phase_receipts:8,original_files:24,original_raw_bytes:t.objectSummary.verified_raw_file_bytes,original_gzip_objects:t.objectSummary.unique_objects,original_gzip_bytes:t.objectSummary.unique_gzip_bytes,all_current_input_pins_bound:true,receipt_inputs:48,default_inputs:defaults,default_input_count:50,ordinary_fixture_count:148,ordinary_terminal_kinds:kinds,callback_sha256:ob.callback_sha256,terminal_sha256:ob.terminal_sha256,independent_fresh_crossings:444,all_original_H8_rows_reconstructed:true,all_H9_rows_reconstructed:true,restoration_manifest:u.pin(t.manifest.pin)};


function deriveForcedH7Finite4Data(candidateRaw,authorityRaw,u){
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
const policies=chunks.join(""),index={format:"FORCED-H7-FINITE-INDEX-V1",candidate_only:true,complete_source:false,scope:spec.scope,root_count:entries.length,statistics:combined,policies:pin(policies),entries};
const description={format:"FORCED-H7-FINITE-DATA-V1",candidate_only:true,complete_source:false,scope:spec.scope,proof_inputs:initial,statistics:combined,retained_input:part(spec.retained_input),origins_input:part(spec.origins_input),origin_inputs:Object.fromEntries(Object.entries(spec.origin_inputs).map(([key,pin])=>[key,part(pin)]))};
const lines=["FORCED_H7_FINITE_V1 "+roots.length+" "+nodes.length,...roots.map(r=>"R "+r.join(" "))];
for(let id=0;id<nodes.length;id++){const{node,edges}=nodes[id];lines.push("N "+[id,node.x.length,...node.x,node.o.length,...node.o,edges.length].join(" "));for(const e of edges)lines.push("E "+e.join(" "));}
const files={"source.json":encoded(description),"finite.index.json":encoded(index),"finite.policies.jsonl":policies,"source.txt":lines.join("\n")+"\n"};
return{files,pins:Object.fromEntries(Object.entries(files).map(([name,raw])=>[name,pin(raw)])),statistics:combined,phase_names:["assemble","native",...spec.scope.literal_indices.map(i=>"public-"+i),"runtime","aggregate"],source_validity_inherited:false};
}


function deriveForcedH7FiniteObligations(candidateRaw,u){
"use strict";const C=u.parse(candidateRaw),ids=[39460,122063,124058,169583],B=Array.from({length:125},(_,i)=>i),BASE=[0,1,60,120],O=[4,30,31,33,62,91],V=B.filter(p=>!BASE.includes(p)&&!O.includes(p));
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
 eq(hole(x,O),[row.reply],"Unique forced root reply");const oo=sort(O.concat(row.reply));eq(row.node.o,oo,"Root O7");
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
eq(total,{roots:4,root_child_bindings:444,finite_nodes:36,callbacks:3932,terminals:3900,pure_terminals:444,OWIN_terminals:3456,max_remaining:2},"Exact finite census");ok(cache.size===148&&fixtures.size===148&&tools.attempts()===444,"Pure rows and crossings");
return{statistics:total,publics,native_roots:nativeRoots,callback_sha256:hash(callback.join("")),terminal_sha256:hash(terminal.join("")),fixtures:Array.from(fixtures.values()),fresh_actual_crossing_checks:444,unique_flat_rows:148,public_local_games_replayed:false};
}


function reconstructForcedFourCandidates(u,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),B=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],before=[4,30,31,33,62,91],ids=[39460,122063,124058,169583],sort=a=>a.slice().sort((a,b)=>a-b),xyz=p=>[p/25|0,(p/5|0)%5,p%5],xy=p=>25*((p/5|0)%5)+5*(p/25|0)+p%5;
const keys=(o,n,m)=>ok(u.object(o)&&u.same(Object.keys(o).sort(),n.slice().sort()),m);
const cells=(a,n)=>{ok(Array.isArray(a)&&a.length===n&&a.every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(i===0||a[i-1]<p)),"Canonical cells");return a;};
const lines=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=xyz(a),y=xyz(b),d=y.map((v,i)=>(v-x[i])/4);if(d.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*d[0])+5*(x[1]+k*d[1])+x[2]+k*d[2]));}
ok(lines.length===109,"Independent109 lines");
const ls=new Set(lines.map(l=>sort(l).join(",")));for(const l of lines)ok(ls.has(sort(l.map(xy)).join(",")),"Every line preserved byXY");eq(sort(base.map(xy)),base,"XYbase");eq(sort(before.map(xy)),before,"XYbefore");
const variables=B.filter(p=>!base.includes(p)&&!before.includes(p)),choose=(n,k)=>k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
function decode(index){let k=2;while(choose(k+1,3)<=index)k++;let remainder=index-choose(k,3),j=1;while(choose(j+1,2)<=remainder)j++;const i=remainder-choose(j,2);ok(i<j&&j<k&&k<variables.length,"Colex decode");return sort(base.concat(variables[i],variables[j],variables[k]));}
function flat(cert){ok(Array.isArray(cert)&&cert.length===2&&Number.isInteger(cert[0])&&cert[0]>=0&&cert[0]<3&&Array.isArray(cert[1])&&cert[1].length===5&&cert[1].every(m=>Number.isInteger(m)&&m>=0&&m<33554432),"Flat shape");return cert;}
function row(r){ok(Array.isArray(r)&&r.length===3,"Row shape");cells(r[0],8);flat(r.slice(1));return r;}
function moved(r,motion){row(r);ok(motion==="identity"||motion==="XY","Motion");if(motion==="identity")return r;const axis=[1,0,2][r[1]],m=[0,0,0,0,0];for(const p of B){const c=xyz(p),ij=c.filter((_,i)=>i!==r[1]);if(r[2][c[r[1]]]&(1<<(5*ij[0]+ij[1]))){const q=xyz(xy(p)),ijq=q.filter((_,i)=>i!==axis);m[q[axis]]|=1<<(5*ijq[0]+ijq[1]);}}return[sort(r[0].map(xy)),axis,m];}
const won=x=>lines.some(l=>l.every(p=>x.includes(p))),holes=(x,o)=>sort([...new Set(lines.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))]);
const retained=u.parse(refs.retained),origins=u.parse(refs.origins),candidate=u.parse(refs.candidates);
ok(retained.format==="ALTERNATE30-REMAINING-FOUR-H8-CANDIDATES-V1"&&origins.format==="FORCED-H7-FOUR-CANDIDATE-ORIGINS-V1","Input formats");
for(const v of [retained,origins,candidate])ok(v.candidate_only===true&&v.complete_source===false,"Candidate-only input");
ok(candidate.format==="FORCED-H7-FOUR-FINITE-CANDIDATES-V1"&&candidate.source_validity_inherited===false,"Finite candidate scope");
eq(candidate.base_x,base,"Candidatebase");eq(candidate.before_o6,before,"CandidateO6");eq(candidate.literal_indices,ids,"Candidateroster");eq(candidate.unknown_indices,[],"No unknown");
eq(retained.entries.map(f=>f.H7_index),ids,"Retainedroster");eq(origins.H8_retained_origins,retained.entries.map(f=>({H7_index:f.H7_index,origins:f.origins})),"ExactH8 origin roster");
const donors={};for(const key of ["original39460","original122063","original124058","original169583","pool012","pool016"]){const d=u.parse(refs[key]);ok(d.candidate_only===true&&d.complete_source===false&&d.format===(key==="pool016"?"PRIMARY012014-COMPACT-PROPOSALS-V1":"COMPANION-PURE-COMPACT-CANDIDATES-V1")&&Array.isArray(d.supports),"Donor format/scope");donors[key]=d.supports;}
ok(donors.pool012.length===3540&&donors.pool016.length===3388,"Exactpoollengths");
const by=new Map(retained.entries.map(f=>[f.H7_index,f]));let h8=0,h9=0;const continuation=new Map(),used=new Set(),records=[];
for(const e of origins.H9_continuations){keys(e,["H7_index","historical_X8","O8","forced_X9","x9","before_o8","row","origin"],"H9keys");ok(ids.includes(e.H7_index)&&Number.isInteger(e.historical_X8),"H9index");const key=e.H7_index+":"+e.historical_X8;ok(!continuation.has(key),"UniqueH9target");continuation.set(key,e);}
ok(continuation.size===32,"Exact32H9targets");
for(const f of retained.entries){
 const index=f.H7_index,x=decode(index),hole=holes(x,before);ok(!won(x)&&hole.length===1&&f.forced_O7===hole[0],"Unique actual forcedO7");const q=hole[0],o=sort(before.concat(q)),vars=B.filter(p=>!x.includes(p)&&!o.includes(p));
 eq(f.frame.base_x,x,"H8fixedX");eq(f.frame.before_o,o,"H8fixedO");eq(f.frame.variables,vars,"H8variables");ok(f.frame.degree===1&&f.frame.raw===111&&vars.length===111,"H8degree");
 ok(f.supports.length===f.origins.length,"H8origin count");
 for(let j=0;j<f.supports.length;j++){const origin=f.origins[j];keys(origin,["H7_index","kind","motion","row_index"],"H8originfields");ok(origin.kind==="current011"&&ids.includes(origin.H7_index),"Original011 origin");const donor=donors["original"+origin.H7_index],k=origin.row_index;ok(Number.isInteger(k)&&k>=0&&k<donor.length,"Original row index");eq(row(f.supports[j]),moved(donor[k],origin.motion),"Exact transformedH8row");h8++;}
 ok(Array.isArray(f.proposal_selector)&&f.proposal_selector.length===111,"H8selector length");eq(f.unknown_X8,vars.filter((xp,j)=>f.proposal_selector[j]===0),"ExactH8 unknowns");
 const book={};
 for(let j=0;j<vars.length;j++){
  const xp=vars[j],xx=sort(x.concat(xp)),token=f.proposal_selector[j];ok(Number.isInteger(token)&&token>=0&&token<=f.supports.length,"Selector range");
  if(token){const selected=row(f.supports[token-1]),oo=selected[0],extra=oo.filter(p=>!o.includes(p));ok(o.every(p=>oo.includes(p))&&extra.length===1&&!xx.includes(extra[0]),"Actual directO8");book[xp]=[extra[0],selected.slice(1)];continue;}
  const key=index+":"+xp,e=continuation.get(key);ok(e&&!used.has(key),"ExactH9binding");used.add(key);const endpoint=e.O8,forced=e.forced_X9;eq(sort([endpoint,forced]),[32,34],"Counterendpoints");ok(!xx.includes(endpoint)&&!o.includes(endpoint)&&!xx.includes(forced)&&!o.includes(forced),"Free endpoints");
  const oo=sort(o.concat(endpoint)),xxx=sort(xx.concat(forced));eq(e.x9,xxx,"ActualX9");eq(e.before_o8,oo,"ActualO8");
  const origin=e.origin;ok(["pool012","pool016","retained_H8"].includes(origin.source),"H9donor kind");keys(origin,["source","source_row","motion","added_support_cells",...(origin.source==="retained_H8"?["source_parent"]:[])],"H9originfields");
  let donor;if(origin.source==="retained_H8"){ok(ids.includes(origin.source_parent),"H8donor parent");donor=by.get(origin.source_parent).supports;}else donor=donors[origin.source];
  const k=origin.source_row;ok(Number.isInteger(k)&&k>=0&&k<donor.length,"H9donorindex");const proposal=moved(donor[k],origin.motion),finalO=sort([...new Set(proposal[0].concat(oo))]),axis=proposal[1],masks=proposal[2].slice();ok(finalO.length===9,"FinalO9cardinality");
  for(const p of xxx.concat(finalO)){const c=xyz(p),ij=c.filter((_,a)=>a!==axis);masks[c[axis]]&=~(1<<(5*ij[0]+ij[1]));}
  const additions=origin.added_support_cells;cells(additions,additions.length);ok(additions.length<=2,"Boundedmaskrepair");
  for(const p of additions){ok(!xxx.includes(p)&&!finalO.includes(p),"Added free support");const c=xyz(p),ij=c.filter((_,a)=>a!==axis);masks[c[axis]]|=1<<(5*ij[0]+ij[1]);}
  eq(e.row,[finalO,axis,masks],"Exact cropped/repairedH9row");const extra=finalO.filter(p=>!oo.includes(p));ok(extra.length===1&&!xxx.includes(extra[0]),"ActualO9reply");
  const nested={x:xx,o:oo,book:{},unknown:[]};for(const next of B.filter(p=>!xx.includes(p)&&!oo.includes(p)))nested.book[next]=next===forced?[extra[0],[axis,masks]]:[forced,"OWIN"];
  book[xp]=[endpoint,nested];h9++;
 }
 records.push({index,reply:q,node:{x,o,book,unknown:[]}});
}
ok(h8===116&&h9===32&&used.size===continuation.size,"Complete provenance use");
ok(origins.all_H8_rows_original011_or_XY===true&&origins.all_H9_rows_exact_donor_crops_and_repairs===true,"Origin flags");
eq(candidate.entries,records,"Exact four literal candidate books");
return{records,original_H8_rows_reconstructed:116,H9_rows_reconstructed:32,all109_lines_XY_invariant:true,candidate_validity_inherited:false};
}

}