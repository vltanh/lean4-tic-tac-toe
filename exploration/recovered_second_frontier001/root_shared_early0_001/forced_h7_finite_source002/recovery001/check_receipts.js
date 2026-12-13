function checkForcedH7FiniteRecovery(t,u,refs,observed){
"use strict";const M=1024*1024,P="exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source002",A={bytes:24835,sha256:"9263fc7b91d193620c65035ccfb1246d8af6cba68dfdd5ef6a2f340f51f3f42f"},C={bytes:376020,sha256:"f8e2d316c0d2ff9e0123779ce9e68764e1cc989eb0c5ef9749b958b57f407e18"},OLD={bytes:27383,sha256:"87042d2214c4df09ffc54e74b38ebce03cafdd26e26311bd7b882969c9204328"},O13={bytes:231002,sha256:"38f2917f631f397e2dd63726605fdc1cfe3d543d436dcfc1236395dc10ecc717"},O15={bytes:82799,sha256:"80399f5733301171b134b2c7437cb5d232a17fbd45d135fa4f9eadfb25fdb9d6"};
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),keys=(o,ks,s)=>ok(u.object(o)&&u.same(Object.keys(o).sort(),ks.slice().sort()),s),pin=s=>u.rawMeta(u.bytes(s)),integer=(x,lo,hi,s)=>ok(Number.isSafeInteger(x)&&x>=lo&&x<=hi,s);
const map=m=>{ok(u.object(m),"Pin map");const r={};for(const[k,v]of Object.entries(m)){ok(k&&!k.startsWith("/")&&!k.includes("\\")&&!k.split("/").some(q=>!q||q==="."||q===".."),"Safe pin path");u.pinShape(v,32*M);r[k]=u.pin(v);}return r;};
const merge=(...ms)=>{const out={};for(const m of ms)for(const[k,v]of Object.entries(m)){if(Object.hasOwn(out,k))eq(out[k],v,"Consistent pin union");out[k]=v;}return out;};
keys(refs,["authority","candidates","preserved","original013","original015","source_binding"],"External frozen references");
for(const[k,p]of [["authority",A],["candidates",C],["preserved",OLD],["original013",O13],["original015",O15]]){ok(typeof refs[k]==="string","Reference text");eq(pin(refs[k]),p,"Frozen reference "+k);}
ok(typeof refs.source_binding==="string"&&u.bytes(refs.source_binding).length<=4096,"Metadata binding bound");
const launch=u.parse(refs.source_binding);keys(launch,["format","source","authority","output","source_outputs_read"],"Binding fields");
ok(launch.format==="FORCED-H7-FINITE-SOURCE-BINDING-V1","Binding format");
ok(launch.source_outputs_read===false,"Source metadata frozen before output read");eq(launch.authority,A,"Binding authority");
const S=launch.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Source fields");
for(const k of ["run_id","job_id","run_attempt"])integer(S[k],1,Number.MAX_SAFE_INTEGER,"Source integer");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===".github/workflows/forced_h7_finite_source002.yml","Exact source workflow");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(launch.output,OUT,"Source output");
for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed source "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="FORCED-H7-FINITE-STREAMED-FILES-V1"&&t.sourceCompletionAccepted===false,"Transport boundary");
eq(t.source,S,"Transport source");eq(t.sourceBinding,pin(refs.source_binding),"Transport binding");eq(t.sourceJobSuccess,success,"Transport status");
const a=u.parse(refs.authority),candidate=u.parse(refs.candidates),old=u.parse(refs.preserved),statics=map(a.files);
ok(a.format==="FORCED-H7-FINITE-AUTHORITY-V1"&&a.prefix===P&&Object.keys(statics).length===32,"Exact authority domain");
const initial=merge(statics,{[P+"/authority.json"]:A}),ids=a.scope.literal_indices,phases=["assemble","native",...ids.map(i=>"public-"+i),"runtime","aggregate"];
eq(ids,[748,753,1369,1438,1444,38578,42546,103098,104248,106877,108032,123740,140876,171301,181797,197571,198061,203431,203833,246791,246903,246904],"Literal22 domain");
eq(old.entries.map(e=>e.index),[748,1369,1438,246903],"Preserved four");
for(const row of old.entries)eq(row,candidate.entries.find(e=>e.index===row.index),"Preserved exact policy values");
eq(candidate,buildForcedTwentyTwoCandidates(u,{preserved4:refs.preserved,original013:refs.original013,original015:refs.original015}).candidate,"All21 original values and whole-tree XY123740 to753");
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
const paths=names.map(n=>OUT+"/"+n).concat(P+"/complete.json").sort();ok(paths.length===60,"60 complete files");
eq(Object.keys(t.filePins).sort(),paths,"Exact complete file roster");eq(Object.keys(t.captured).sort(),paths,"Exact text capture roster");eq(Object.keys(t.manifest.value.files).sort(),paths,"Exact original manifest roster");
for(const name of paths){eq(pin(t.captured[name]),t.filePins[name],"Exact original bytes "+name);eq(t.filePins[name],t.manifest.value.files[name].raw,"Manifest original pin");}
ok(t.objectSummary.unique_objects===t.objectSummary.raw_objects_checked&&t.objectSummary.captured_binary_bytes===0,"All original objects checked");
ok(t.objectSummary.verified_raw_file_bytes===t.manifest.value.total_raw_bytes&&t.objectSummary.captured_metadata_bytes===t.manifest.value.total_raw_bytes,"All original raw bytes checked");
eq(t.objectSummary.unique_objects,t.manifest.value.objects,"Exact original object count");
eq(t.objectSummary.unique_gzip_bytes,t.manifest.value.emission.gzip_bytes,"Exact gzip bytes");
const objectPins={};for(const file of Object.values(t.manifest.value.files))for(const part of file.parts){if(Object.hasOwn(objectPins,part.file))eq(objectPins[part.file],part.raw,"Consistent raw part");objectPins[part.file]=part.raw;}
eq(t.objectSummary.raw_part_pins,objectPins,"Every original raw part checked");
const raw=n=>t.captured[OUT+"/"+n],read=n=>u.parse(raw(n)),data=deriveForcedH7Finite22Data(refs.candidates,refs.authority,u),ob=deriveForcedH7FiniteObligations(refs.candidates,u);
for(const n of dataNames)eq(raw(n),data.files[n],"Exact assembled data "+n);
eq(data.statistics,a.statistics,"Data census");eq(ob.statistics,a.statistics,"Independent actual-interface census");
const dataPins=Object.fromEntries(dataNames.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])),prepared=merge(initial,dataPins);
ok(Object.keys(initial).length===33&&Object.keys(prepared).length===37,"Prepared closure");
const loadBound=list=>{ok(Array.isArray(list)&&list.length>0,"Loaded module list");eq(list,Array.from(new Set(list)).sort(),"Unique sorted loaded modules");for(const name of list)ok(Object.hasOwn(prepared,name)&&name.endsWith(".py"),"Bound loaded module");for(const name of [P+"/source.py",P+"/common.py",P+"/domains.py",P+"/policy.py",P+"/verify.py","ordinary-5x5x5/three_round/verify.py","ordinary-5x5x5/last4_early104_guards/runtime.py"])ok(list.includes(name),"Required loaded module");};
const assembly=read("assembly.json");
eq(assembly,{format:"FORCED-H7-FINITE-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope:a.scope,proof_inputs:initial,statistics:a.statistics,data:dataPins,original21_values_unchanged:true,whole_tree_XY_123740_to753:true,candidate_validity_inherited:false},"Exact assembly receipt");
const nv=read("native.json");
eq(nv,{format:"FORCED-H7-FINITE-NATIVE-RECEIPT-V1",scope:a.scope,native:{format:"FORCED-H7-FINITE-NATIVE-V1",root_count:22,lines:109,finite_nodes:139,callbacks:15195,terminals:15078,pure_terminals:2442,OWIN_terminals:12636,max_remaining:2,fresh_actual_matchings:2442,all_actual_X_moves_nonwinning:true,all_OWIN_leaves_actual:true,saved_matching_truth_used:false,local_games_checked:false,roots:ob.native_roots},serialized_actual_books_reconstructed:true,proof_inputs:prepared},"Exact native receipt");
for(const index of ids){const p=read("public-"+index+".json"),e=ob.publics[index];loadBound(p.loaded_repository_python);eq(p,{format:"FORCED-H7-FINITE-PUBLIC-ROOT-V1",scope:a.scope,index,...e,all_leaves_public_checked:true,all_OWIN_leaves_actual:true,candidate_validity_inherited:false,bounded_runtime_restored:true,proof_inputs:prepared,loaded_repository_python:p.loaded_repository_python},"Exact public root receipt "+index);}
const rt=read("runtime.json");loadBound(rt.loaded_repository_python);ok(Array.isArray(rt.ordinary_plays)&&rt.ordinary_plays.length===688,"688 ordinary fixtures");
let responses=0;for(let i=0;i<688;i++){const play=rt.ordinary_plays[i],e=ob.fixtures[i];keys(play,["source_index","finite_path","initial_X_marks","ordinary_steps","ordinary_result","terminal_board_sha256"],"Fixture fields");for(const[k,v]of Object.entries(e))eq(play[k],v,"Exact fixture binding");ok(["OWIN","DRAW"].includes(play.ordinary_result),"Observed terminal kind");integer(play.ordinary_steps,1,63-e.initial_X_marks,"Ordinary steps");if(play.ordinary_result==="DRAW")ok(play.ordinary_steps===63-e.initial_X_marks,"Full-board DRAW timing");else ok(play.ordinary_steps<=62-e.initial_X_marks,"Ordinary OWIN timing");ok(/^[0-9a-f]{64}$/.test(play.terminal_board_sha256),"Terminal board pin");responses+=play.ordinary_steps-(play.ordinary_result==="DRAW"?1:0);}
const kinds=Array.from(new Set(rt.ordinary_plays.map(p=>p.ordinary_result))).sort();
eq(rt,{format:"FORCED-H7-FINITE-RUNTIME-V1",scope:a.scope,statistics:a.statistics,source_replies:22,finite_callbacks:15195,finite_terminals:15078,pure_terminals:2442,OWIN_terminals:12636,opaque_public_payloads:3135+responses,callback_sha256:ob.callback_sha256,terminal_sha256:ob.terminal_sha256,unique_flat_rows:688,ordinary_plays:rt.ordinary_plays,ordinary_terminal_kinds:kinds,all_child_payload_identities_preserved:true,all_source_states_issued:true,parent_policies_unmodified:true,closed_and_foreign_states_rejected:true,ordinary_OWIN_stops:true,full_board_DRAW_guard_checked:true,issued_state_mutations_rejected:true,runtime_restored_after_nested_exception:true,loaded_repository_python:rt.loaded_repository_python,proof_inputs:prepared},"Exact runtime receipt");
const proof=merge(prepared,Object.fromEntries(results.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])));
ok(Object.keys(proof).length===61,"61 receipt inputs");
const report=read("verified.json");
eq(report,{format:"FORCED-H7-FINITE-COMPLETE-V1",complete_source:true,complete_declared_domain:true,scope:a.scope,statistics:a.statistics,local_H7_only:true,base_x:[0,1,60,120],before_o6:[4,30,31,33,62,91],runtime_source_replies:22,runtime_finite_callbacks:15195,runtime_finite_terminals:15078,max_reply_remaining:2,all_native_interfaces_fresh:true,all_native_matchings_fresh:true,all_pure_leaves_public_checked:true,all_OWIN_leaves_actual:true,all_runtime_callbacks_replayed:true,all_child_payload_identities_preserved:true,ordinary_OWIN_stops:true,full_board_DRAW_guard_checked:true,runtime_restored_after_nested_exception:true,original21_values_unchanged:true,whole_tree_XY_123740_to753:true,closed_and_foreign_states_rejected:true,issued_state_mutations_rejected:true,candidate_validity_inherited:false,public_pure_leaf_checks:2442,public_OWIN_leaf_checks:12636,unique_flat_rows:688,ordinary_fixture_count:688,ordinary_terminal_kinds:kinds,callback_sha256:ob.callback_sha256,terminal_sha256:ob.terminal_sha256,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:proof},"Exact complete source receipt");
const desc=u.parse(t.captured[P+"/complete.json"]);eq(desc,{format:"FORCED-H7-FINITE-DEFAULT-V1",root:OUT,authority:A,verified:t.filePins[OUT+"/verified.json"]},"Exact no-argument descriptor");
const defaults=merge(proof,{[OUT+"/verified.json"]:t.filePins[OUT+"/verified.json"],[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===63,"63 default inputs");
const performance=read("performance.json");integer(performance.rss_kib,1,245760,"RSS ceiling");eq(performance,{fresh_explicit_and_no_argument_defaults_passed:true,proof_inputs:61,explicit_proof_inputs:62,default_proof_inputs:63,rss_kib:performance.rss_kib},"Actual default construction receipt");
eq(read("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Termination preflight");
const driver=read("driver_report.json");eq(driver.phases.map(p=>p.name),phases,"All26 actual phases");
const first=driver.phases[0].argv;ok(Array.isArray(first)&&typeof first[0]==="string"&&first[0].startsWith("/")&&first[3].endsWith("/"+P+"/assemble.py"),"Absolute producer argv");const python=first[0],root=first[3].slice(0,-(P+"/assemble.py").length);ok(root.startsWith("/")&&root.endsWith("/")&&!root.split("/").includes(".."),"Exact checkout root");
for(let i=0;i<phases.length;i++){const name=phases[i],r=driver.phases[i],isPublic=name.startsWith("public-"),phase=isPublic?"public":name,maximum=name==="assemble"?120:name==="runtime"?1800:300;
 const argv=[python,"-B","-u",root+P+"/"+(name==="assemble"?"assemble.py":"verify.py"),"--authority-sha256",A.sha256,"--output",root+OUT];if(name!=="assemble")argv.push("--phase",phase);if(isPublic)argv.push("--index",name.slice(7));
 eq(r.argv,argv,"Exact phase argv");ok(Number.isFinite(r.limit_seconds)&&r.limit_seconds>0&&r.limit_seconds<=maximum&&Number.isFinite(r.seconds)&&r.seconds>=0,"Bounded phase timing");eq(r,{name,argv,limit_seconds:r.limit_seconds,returncode:0,seconds:r.seconds,log:t.filePins[OUT+"/"+name+".log"]},"Successful phase receipt");ok(r.log.bytes<=524288,"Bounded phase log");}
ok(Number.isFinite(driver.seconds)&&driver.seconds>=0&&driver.seconds<=6150,"Overall duration");
eq(driver,{format:"FORCED-H7-FINITE-DRIVER-V1",scope:a.scope,complete_source:true,complete_declared_domain:true,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,phases:driver.phases,artifact_downloads:0,candidate_validity_inherited:false,failed:false,seconds:driver.seconds,all_managed_children_stopped_before_export:true,unreaped_children:[]},"Exact stopped driver receipt");
return{...baseline,status:"ACCEPT_COMPLETE_PRODUCER_FORCED_H7_SOURCE",sourceCompletionAccepted:true,complete_declared_domain:true,scope:a.scope,statistics:a.statistics,phase_receipts:26,original_files:60,original_raw_bytes:t.objectSummary.verified_raw_file_bytes,original_gzip_objects:t.objectSummary.unique_objects,original_gzip_bytes:t.objectSummary.unique_gzip_bytes,all_current_input_pins_bound:true,receipt_inputs:61,default_inputs:defaults,default_input_count:63,ordinary_fixture_count:688,ordinary_terminal_kinds:kinds,callback_sha256:ob.callback_sha256,terminal_sha256:ob.terminal_sha256,independent_fresh_crossings:2442,original21_values_unchanged:true,whole_tree_XY_123740_to753:true,restoration_manifest:u.pin(t.manifest.pin)};


function deriveForcedH7Finite22Data(candidateRaw,authorityRaw,u){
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
const description={format:"FORCED-H7-FINITE-DATA-V1",candidate_only:true,complete_source:false,scope:spec.scope,proof_inputs:initial,statistics:combined,preserved_input:part(spec.preserved_input),origin_inputs:Object.fromEntries(Object.entries(spec.origin_inputs).map(([key,pin])=>[key,part(pin)]))};
const lines=["FORCED_H7_FINITE_V1 "+roots.length+" "+nodes.length,...roots.map(r=>"R "+r.join(" "))];
for(let id=0;id<nodes.length;id++){const{node,edges}=nodes[id];lines.push("N "+[id,node.x.length,...node.x,node.o.length,...node.o,edges.length].join(" "));for(const e of edges)lines.push("E "+e.join(" "));}
const files={"source.json":encoded(description),"finite.index.json":encoded(index),"finite.policies.jsonl":policies,"source.txt":lines.join("\n")+"\n"};
return{files,pins:Object.fromEntries(Object.entries(files).map(([name,raw])=>[name,pin(raw)])),statistics:combined,phase_names:["assemble","native",...spec.scope.literal_indices.map(i=>"public-"+i),"runtime","aggregate"],source_validity_inherited:false};
}

function deriveForcedH7FiniteObligations(candidateRaw,u){
"use strict";const C=u.parse(candidateRaw),ids=[748,753,1369,1438,1444,38578,42546,103098,104248,106877,108032,123740,140876,171301,181797,197571,198061,203431,203833,246791,246903,246904],B=Array.from({length:125},(_,i)=>i),BASE=[0,1,60,120],O=[4,30,31,33,62,91],V=B.filter(p=>!BASE.includes(p)&&!O.includes(p));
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
 const s=empty();s.roots=1;const per=[],simple=[],localRows=new Set(),remaining=[748,1369,1438,246903].includes(index)?1:2;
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
eq(total,{roots:22,root_child_bindings:2442,finite_nodes:139,callbacks:15195,terminals:15078,pure_terminals:2442,OWIN_terminals:12636,max_remaining:2},"Exact finite census");ok(cache.size===688&&fixtures.size===688&&tools.attempts()===2442,"Pure rows and crossings");
return{statistics:total,publics,native_roots:nativeRoots,callback_sha256:hash(callback.join("")),terminal_sha256:hash(terminal.join("")),fixtures:Array.from(fixtures.values()),fresh_actual_crossing_checks:2442,unique_flat_rows:688,public_local_games_replayed:false};
}

function buildForcedTwentyTwoCandidates(u,raws){
"use strict";
const pins={preserved4:{bytes:27383,sha256:"87042d2214c4df09ffc54e74b38ebce03cafdd26e26311bd7b882969c9204328"},original013:{bytes:231002,sha256:"38f2917f631f397e2dd63726605fdc1cfe3d543d436dcfc1236395dc10ecc717"},original015:{bytes:82799,sha256:"80399f5733301171b134b2c7437cb5d232a17fbd45d135fa4f9eadfb25fdb9d6"}};
const data={};for(const[k,p]of Object.entries(pins)){u.checked(u.bytes(raws[k]),p,1048576);data[k]=u.parse(raws[k]);}
const expected={preserved4:[748,1369,1438,246903],original013:[1444,38578,42546,103098,104248,140876,171301,181797,197571,198061,246791,246904],original015:[106877,108032,123740,203431,203833]},ids=[748,753,1369,1438,1444,38578,42546,103098,104248,106877,108032,123740,140876,171301,181797,197571,198061,203431,203833,246791,246903,246904],sort=a=>a.slice().sort((a,b)=>a-b),xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5,xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5];
const B=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],before=[4,30,31,33,62,91],variables=B.filter(p=>!base.includes(p)&&!before.includes(p)),frame={name:"alternate30_h7",base_x:base,before_o:before,degree:3,variables,raw:246905};
const eq=(a,b,m)=>u.ok(u.same(a,b),m);eq(sort(base.map(xy)),base,"XY base");eq(sort(before.map(xy)),before,"XY O6");
const lines=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=xyz(a),y=xyz(b),d=y.map((v,i)=>(v-x[i])/4);if(d.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;lines.push(B.slice(0,5).map(k=>25*(x[0]+k*d[0])+5*(x[1]+k*d[1])+x[2]+k*d[2]));}
u.ok(lines.length===109,"Independent109 lines");const lineSet=new Set(lines.map(l=>sort(l).join(",")));for(const l of lines)u.ok(lineSet.has(sort(l.map(xy)).join(",")),"Every line preserved by XY");
function flat(cert){u.ok(Array.isArray(cert)&&cert.length===2&&Number.isInteger(cert[0])&&cert[0]>=0&&cert[0]<3&&Array.isArray(cert[1])&&cert[1].length===5,"Flat transform shape");const[a,m]=cert,axis=a===0?1:a===1?0:2,out=[0,0,0,0,0];for(const v of m)u.ok(Number.isInteger(v)&&v>=0&&v<33554432,"Mask integer");for(const p of B){const c=xyz(p),ij=c.filter((_,i)=>i!==a);if(m[c[a]]&(1<<(5*ij[0]+ij[1]))){const q=xyz(xy(p)),ijq=q.filter((_,i)=>i!==axis);out[q[axis]]|=1<<(5*ijq[0]+ijq[1]);}}return[axis,out];}
function node(n){eq(Object.keys(n).sort(),["book","o","unknown","x"],"Node schema");eq(n.unknown,[],"Complete source node");const book={};for(const[k,v]of Object.entries(n.book)){const xp=Number(k);u.ok(String(xp)===k&&Number.isInteger(xp)&&xp>=0&&xp<125&&Array.isArray(v)&&v.length===2&&Number.isInteger(v[0])&&v[0]>=0&&v[0]<125,"Legal transform pair");const child=v[1];book[String(xy(xp))]=[xy(v[0]),child==="OWIN"?"OWIN":Array.isArray(child)?flat(child):node(child)];}return{x:sort(n.x.map(xy)),o:sort(n.o.map(xy)),book,unknown:[]};}
const records=[],origins=[];
for(const name of Object.keys(expected)){const d=data[name];u.ok(d.format==="ALTERNATE30-FORCED-FINITE-CANDIDATES-V1"&&d.candidate_only===true&&d.complete_source===false,"Original candidate scope");eq(d.frame,frame,"Exact original frame");eq(d.entries.map(e=>e.index),expected[name],"Exact original root roster");for(const row of d.entries){records.push(row);origins.push({index:row.index,source:name,source_index:row.index,XY:false});}}
const donor=data.original015.entries.find(e=>e.index===123740);u.ok(donor,"Whole completed123740 donor");const mapped={index:753,reply:xy(donor.reply),node:node(donor.node)};eq(node(mapped.node),donor.node,"Whole-tree XY involution");
const variableIndices=mapped.node.x.filter(p=>!base.includes(p)).map(p=>variables.indexOf(p)).sort((a,b)=>a-b);u.ok(variableIndices.length===3&&variableIndices.every(i=>i>=0),"Mapped board variables");const[i,j,k]=variableIndices;u.ok(i+j*(j-1)/2+k*(k-1)*(k-2)/6===753,"Actual mapped colex root");
records.push(mapped);origins.push({index:753,source:"original015",source_index:123740,XY:true});records.sort((a,b)=>a.index-b.index);origins.sort((a,b)=>a.index-b.index);eq(records.map(e=>e.index),ids,"Exact complete22 domain");
for(const name of Object.keys(expected))for(const old of data[name].entries)eq(records.find(e=>e.index===old.index),old,"Original21 book values unchanged");
return{candidate:{format:"ALTERNATE30-FORCED-FINITE-CANDIDATES-V1",candidate_only:true,complete_source:false,frame,entries:records,target_indices:ids,unknown:[],source_inputs:pins,source_origins:origins,saved_selectors_used:false,complete_local_retiming_controller:false,ordinary_opening_complete:false,concrete_Lean_instance:false},origins,original21_values_unchanged:true,whole_tree_XY_123740_to753:true,all109_lines_XY_invariant:true,source_validity_inherited:false};
}

}