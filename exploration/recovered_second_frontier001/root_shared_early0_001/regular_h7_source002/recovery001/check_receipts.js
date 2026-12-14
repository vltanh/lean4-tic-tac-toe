function checkRegularH7Source002Recovery(t,u,refs,observed){
"use strict";const M=1024*1024,P="exploration/recovered_second_frontier001/root_shared_early0_001/regular_h7_source002",A={bytes:25447,sha256:"39ac5fdc2c75c2e7c65736a3e70ce67192e36942a52bb338298fd19d97ded643"},C={bytes:35377,sha256:"fea54a86153dd3334587d03022d5ffdb65b4daa87882358f69b9e17d067318e6"};
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),keys=(o,ks,s)=>ok(u.object(o)&&u.same(Object.keys(o).sort(),ks.slice().sort()),s),pin=s=>u.rawMeta(u.bytes(s)),integer=(x,lo,hi,s)=>ok(Number.isSafeInteger(x)&&x>=lo&&x<=hi,s);
const map=m=>{ok(u.object(m),"Pin map");const r={};for(const[k,v]of Object.entries(m)){ok(k&&!k.startsWith("/")&&!k.includes("\\")&&!k.split("/").some(q=>!q||q==="."||q===".."),"Safe pin path");u.pinShape(v,32*M);r[k]=u.pin(v);}return r;};
const merge=(...ms)=>{const out={};for(const m of ms)for(const[k,v]of Object.entries(m)){if(Object.hasOwn(out,k))eq(out[k],v,"Consistent pin union");out[k]=v;}return out;};
keys(refs,["authority","candidates","origins","seed","library","residual","source_binding"],"External frozen references");
for(const[k,p]of [["authority",A],["candidates",C]]){ok(typeof refs[k]==="string","Reference text");eq(pin(refs[k]),p,"Frozen reference "+k);}
const originSpec=u.parse(refs.authority),originPins={origins:originSpec.origins_input,seed:originSpec.book_inputs.seed,library:originSpec.book_inputs.library};
for(const[k,p]of Object.entries(originPins)){ok(typeof refs[k]==="string","Origin reference text");eq(pin(refs[k]),u.pin(p),"Frozen origin "+k);}
ok(typeof refs.source_binding==="string"&&u.bytes(refs.source_binding).length<=4096,"Metadata binding bound");
const launch=u.parse(refs.source_binding);keys(launch,["format","source","authority","output","source_outputs_read"],"Binding fields");
ok(launch.format==="REGULAR-H7-FINITE-SOURCE-BINDING-V1","Binding format");
ok(launch.source_outputs_read===false,"Source metadata frozen before output read");eq(launch.authority,A,"Binding authority");
const S=launch.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Source fields");
for(const k of ["run_id","job_id","run_attempt"])integer(S[k],1,Number.MAX_SAFE_INTEGER,"Source integer");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===".github/workflows/regular_h7_source002.yml","Exact source workflow");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(launch.output,OUT,"Source output");
for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed source "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="REGULAR-H7-FINITE-STREAMED-FILES-V1"&&t.sourceCompletionAccepted===false,"Transport boundary");
eq(t.source,S,"Transport source");eq(t.sourceBinding,pin(refs.source_binding),"Transport binding");eq(t.sourceJobSuccess,success,"Transport status");
const a=u.parse(refs.authority),candidate=u.parse(refs.candidates),statics=map(a.files);
ok(a.format==="REGULAR-H7-FINITE-AUTHORITY-V1"&&a.prefix===P&&Object.keys(statics).length===33,"Exact authority domain");
const initial=merge(statics,{[P+"/authority.json"]:A}),ids=a.scope.literal_indices,phases=["assemble","native",...ids.map(i=>"public-"+i),"runtime","aggregate"];
eq(ids,[52621,142524,240757,244563],"Literal4 domain");
const provenance=reconstructRegularH7Source002Candidates(u,refs);
ok(provenance.root_count===4&&provenance.selected_H9_bindings===436&&provenance.actual_flat_rows===178&&provenance.first_fit_checks===14112&&provenance.candidate_validity_inherited===false,"Exact donor reconstruction");
const baseline={format:"REGULAR-H7-FINITE-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),authority:A,source_job_success:success,sourceCompletionAccepted:false,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,public_local_games_replayed:false,python_or_native_execution:false,original_log:u.pin(t.original_log)};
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
const raw=n=>t.captured[OUT+"/"+n],read=n=>u.parse(raw(n)),data=deriveRegularH7Source002Data(refs.candidates,refs.authority,u),ob=deriveRegularH7Source002Obligations(refs.candidates,u);
for(const n of dataNames)eq(raw(n),data.files[n],"Exact assembled data "+n);
eq(data.statistics,a.statistics,"Data census");eq(ob.statistics,a.statistics,"Independent actual-interface census");
const dataPins=Object.fromEntries(dataNames.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])),prepared=merge(initial,dataPins);
ok(Object.keys(initial).length===34&&Object.keys(prepared).length===38,"Prepared closure");
const loadBound=list=>{ok(Array.isArray(list)&&list.length>0,"Loaded module list");eq(list,Array.from(new Set(list)).sort(),"Unique sorted loaded modules");for(const name of list)ok(Object.hasOwn(prepared,name)&&name.endsWith(".py"),"Bound loaded module");for(const name of [P+"/source.py",P+"/common.py",P+"/domains.py",P+"/policy.py",P+"/verify.py","ordinary-5x5x5/three_round/verify.py","ordinary-5x5x5/last4_early104_guards/runtime.py"])ok(list.includes(name),"Required loaded module");};
const assembly=read("assembly.json");
eq(assembly,{format:"REGULAR-H7-FINITE-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope:a.scope,proof_inputs:initial,statistics:a.statistics,data:dataPins,all_adaptive_books_reconstructed:true,all_selected_H9_rows_reconstructed:true,all_donor_selectors_fresh:true,fresh_donor_priority_match_attempts:14112,candidate_validity_inherited:false},"Exact assembly receipt");
const nv=read("native.json");
eq(nv,{format:"REGULAR-H7-FINITE-NATIVE-RECEIPT-V1",scope:a.scope,native:{format:"REGULAR-H7-FINITE-NATIVE-V1",root_count:4,lines:109,finite_nodes:8,callbacks:880,terminals:876,pure_terminals:436,OWIN_terminals:440,max_remaining:2,fresh_actual_matchings:436,all_actual_X_moves_nonwinning:true,all_OWIN_leaves_actual:true,saved_matching_truth_used:false,local_games_checked:false,roots:ob.native_roots},serialized_actual_books_reconstructed:true,proof_inputs:prepared},"Exact native receipt");
for(const index of ids){const p=read("public-"+index+".json"),e=ob.publics[index];loadBound(p.loaded_repository_python);eq(p,{format:"REGULAR-H7-FINITE-PUBLIC-ROOT-V1",scope:a.scope,index,...e,all_leaves_public_checked:true,all_OWIN_leaves_actual:true,candidate_validity_inherited:false,bounded_runtime_restored:true,proof_inputs:prepared,loaded_repository_python:p.loaded_repository_python},"Exact public root receipt "+index);}
const rt=read("runtime.json");loadBound(rt.loaded_repository_python);ok(Array.isArray(rt.ordinary_plays)&&rt.ordinary_plays.length===178,"178 ordinary fixtures");
let responses=0;for(let i=0;i<178;i++){const play=rt.ordinary_plays[i],e=ob.fixtures[i];keys(play,["source_index","finite_path","initial_X_marks","ordinary_steps","ordinary_result","terminal_board_sha256"],"Fixture fields");for(const[k,v]of Object.entries(e))eq(play[k],v,"Exact fixture binding");ok(["OWIN","DRAW"].includes(play.ordinary_result),"Observed terminal kind");integer(play.ordinary_steps,1,63-e.initial_X_marks,"Ordinary steps");if(play.ordinary_result==="DRAW")ok(play.ordinary_steps===63-e.initial_X_marks,"Full-board DRAW timing");else ok(play.ordinary_steps<=62-e.initial_X_marks,"Ordinary OWIN timing");ok(/^[0-9a-f]{64}$/.test(play.terminal_board_sha256),"Terminal board pin");responses+=play.ordinary_steps-(play.ordinary_result==="DRAW"?1:0);}
const kinds=Array.from(new Set(rt.ordinary_plays.map(p=>p.ordinary_result))).sort();
eq(rt,{format:"REGULAR-H7-FINITE-RUNTIME-V1",scope:a.scope,statistics:a.statistics,source_replies:4,finite_callbacks:880,finite_terminals:876,pure_terminals:436,OWIN_terminals:440,opaque_public_payloads:617+responses,callback_sha256:ob.callback_sha256,terminal_sha256:ob.terminal_sha256,unique_flat_rows:178,ordinary_plays:rt.ordinary_plays,ordinary_terminal_kinds:kinds,all_child_payload_identities_preserved:true,all_source_states_issued:true,parent_policies_unmodified:true,closed_and_foreign_states_rejected:true,ordinary_OWIN_stops:true,full_board_DRAW_guard_checked:true,issued_state_mutations_rejected:true,runtime_restored_after_nested_exception:true,loaded_repository_python:rt.loaded_repository_python,proof_inputs:prepared},"Exact runtime receipt");
const proof=merge(prepared,Object.fromEntries(results.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])));
ok(Object.keys(proof).length===44,"44 receipt inputs");
const report=read("verified.json");
eq(report,{format:"REGULAR-H7-FINITE-COMPLETE-V1",complete_source:true,complete_declared_domain:true,scope:a.scope,statistics:a.statistics,local_H7_only:true,base_x:[0,1,60,120],before_o6:[4,30,31,33,62,91],runtime_source_replies:4,runtime_finite_callbacks:880,runtime_finite_terminals:876,max_reply_remaining:2,all_native_interfaces_fresh:true,all_native_matchings_fresh:true,all_pure_leaves_public_checked:true,all_OWIN_leaves_actual:true,all_runtime_callbacks_replayed:true,all_child_payload_identities_preserved:true,ordinary_OWIN_stops:true,full_board_DRAW_guard_checked:true,runtime_restored_after_nested_exception:true,all_adaptive_books_reconstructed:true,all_selected_H9_rows_reconstructed:true,all_donor_selectors_fresh:true,fresh_donor_priority_match_attempts:14112,closed_and_foreign_states_rejected:true,issued_state_mutations_rejected:true,candidate_validity_inherited:false,public_pure_leaf_checks:436,public_OWIN_leaf_checks:440,unique_flat_rows:178,ordinary_fixture_count:178,ordinary_terminal_kinds:kinds,callback_sha256:ob.callback_sha256,terminal_sha256:ob.terminal_sha256,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:proof},"Exact complete source receipt");
const desc=u.parse(t.captured[P+"/complete.json"]);eq(desc,{format:"REGULAR-H7-FINITE-DEFAULT-V1",root:OUT,authority:A,verified:t.filePins[OUT+"/verified.json"]},"Exact no-argument descriptor");
const defaults=merge(proof,{[OUT+"/verified.json"]:t.filePins[OUT+"/verified.json"],[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===46,"46 default inputs");
const performance=read("performance.json");integer(performance.rss_kib,1,245760,"RSS ceiling");eq(performance,{fresh_explicit_and_no_argument_defaults_passed:true,constructor_probes:Object.fromEntries(["explicit","no_argument"].flatMap(label=>["root_replies","offhole_OWIN","forced_X8_handoffs","adaptive_X9_handoffs","pure_steps"].map(kind=>[label+"_"+kind,4]))),proof_inputs:44,explicit_proof_inputs:45,default_proof_inputs:46,rss_kib:performance.rss_kib},"Actual default construction receipt");
eq(read("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Termination preflight");
const driver=read("driver_report.json");eq(driver.phases.map(p=>p.name),phases,"All8 actual phases");
const first=driver.phases[0].argv;ok(Array.isArray(first)&&typeof first[0]==="string"&&first[0].startsWith("/")&&first[3].endsWith("/"+P+"/assemble.py"),"Absolute producer argv");const python=first[0],root=first[3].slice(0,-(P+"/assemble.py").length);ok(root.startsWith("/")&&root.endsWith("/")&&!root.split("/").includes(".."),"Exact checkout root");
for(let i=0;i<phases.length;i++){const name=phases[i],r=driver.phases[i],isPublic=name.startsWith("public-"),phase=isPublic?"public":name,maximum=name==="assemble"?120:name==="runtime"?1800:300;
 const argv=[python,"-B","-u",root+P+"/"+(name==="assemble"?"assemble.py":"verify.py"),"--authority-sha256",A.sha256,"--output",root+OUT];if(name!=="assemble")argv.push("--phase",phase);if(isPublic)argv.push("--index",name.slice(7));
 eq(r.argv,argv,"Exact phase argv");ok(Number.isFinite(r.limit_seconds)&&r.limit_seconds>0&&r.limit_seconds<=maximum&&Number.isFinite(r.seconds)&&r.seconds>=0,"Bounded phase timing");eq(r,{name,argv,limit_seconds:r.limit_seconds,returncode:0,seconds:r.seconds,log:t.filePins[OUT+"/"+name+".log"]},"Successful phase receipt");ok(r.log.bytes<=524288,"Bounded phase log");}
ok(Number.isFinite(driver.seconds)&&driver.seconds>=0&&driver.seconds<=3750,"Overall duration");
eq(driver,{format:"REGULAR-H7-FINITE-DRIVER-V1",scope:a.scope,complete_source:true,complete_declared_domain:true,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,phases:driver.phases,artifact_downloads:0,candidate_validity_inherited:false,failed:false,seconds:driver.seconds,all_managed_children_stopped_before_export:true,unreaped_children:[]},"Exact stopped driver receipt");
return{...baseline,status:"ACCEPT_COMPLETE_PRODUCER_REGULAR_H7_SOURCE",sourceCompletionAccepted:true,complete_declared_domain:true,scope:a.scope,statistics:a.statistics,phase_receipts:8,original_files:24,original_raw_bytes:t.objectSummary.verified_raw_file_bytes,original_gzip_objects:t.objectSummary.unique_objects,original_gzip_bytes:t.objectSummary.unique_gzip_bytes,all_current_input_pins_bound:true,receipt_inputs:44,default_inputs:defaults,default_input_count:46,ordinary_fixture_count:178,ordinary_terminal_kinds:kinds,callback_sha256:ob.callback_sha256,terminal_sha256:ob.terminal_sha256,independent_fresh_crossings:436,all_adaptive_books_reconstructed:true,all_selected_H9_rows_reconstructed:true,all_donor_selectors_fresh:true,fresh_donor_priority_match_attempts:14112,restoration_manifest:u.pin(t.manifest.pin)};


function deriveRegularH7Source002Data(candidateRaw,authorityRaw,u){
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
const policies=chunks.join(""),index={format:"REGULAR-H7-FINITE-INDEX-V1",candidate_only:true,complete_source:false,scope:spec.scope,root_count:entries.length,statistics:combined,policies:pin(policies),entries};
const description={format:"REGULAR-H7-FINITE-DATA-V1",candidate_only:true,complete_source:false,scope:spec.scope,proof_inputs:initial,statistics:combined,origins_input:part(spec.origins_input),book_inputs:Object.fromEntries(Object.entries(spec.book_inputs).map(([key,pin])=>[key,part(pin)]))};
const lines=["REGULAR_H7_FINITE_V1 "+roots.length+" "+nodes.length,...roots.map(r=>"R "+r.join(" "))];
for(let id=0;id<nodes.length;id++){const{node,edges}=nodes[id];lines.push("N "+[id,node.x.length,...node.x,node.o.length,...node.o,edges.length].join(" "));for(const e of edges)lines.push("E "+e.join(" "));}
const files={"source.json":encoded(description),"finite.index.json":encoded(index),"finite.policies.jsonl":policies,"source.txt":lines.join("\n")+"\n"};
return{files,pins:Object.fromEntries(Object.entries(files).map(([name,raw])=>[name,pin(raw)])),statistics:combined,phase_names:["assemble","native",...spec.scope.literal_indices.map(i=>"public-"+i),"runtime","aggregate"],source_validity_inherited:false};
}


function deriveRegularH7Source002Obligations(candidateRaw,u){
"use strict";const C=u.parse(candidateRaw),ids=[52621,142524,240757,244563],B=Array.from({length:125},(_,i)=>i),BASE=[0,1,60,120],O=[4,30,31,33,62,91],V=B.filter(p=>!BASE.includes(p)&&!O.includes(p));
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
eq(total,{roots:4,root_child_bindings:444,finite_nodes:8,callbacks:880,terminals:876,pure_terminals:436,OWIN_terminals:440,max_remaining:2},"Exact finite census");ok(cache.size===178&&fixtures.size===178&&tools.attempts()===436,"Pure rows and crossings");
return{statistics:total,publics,native_roots:nativeRoots,callback_sha256:hash(callback.join("")),terminal_sha256:hash(terminal.join("")),fixtures:Array.from(fixtures.values()),fresh_actual_crossing_checks:436,unique_flat_rows:178,public_local_games_replayed:false};
}


function reconstructRegularH7Source002Candidates(u,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m);
const spec=u.parse(refs.authority);
eq(Object.keys(spec.book_inputs).sort(),["library","seed"],"exact adaptive book inputs");
for(const[k,p]of Object.entries({candidates:spec.candidate_input,origins:spec.origins_input,seed:spec.book_inputs.seed,library:spec.book_inputs.library})){ok(typeof refs[k]==="string","raw adaptive reference "+k);u.checked(u.bytes(refs[k]),u.pin(p),2<<20);}
const candidate=u.parse(refs.candidates),origins=u.parse(refs.origins);
const g=(function remainingBroadGeometry(){
const B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),L=[],sort=a=>a.slice().sort((a,b)=>a-b);
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const v=C[b].map((c,i)=>(c-C[a][i])/4);if(v.some(c=>!Number.isInteger(c)||Math.abs(c)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*v[0])+5*(C[a][1]+k*v[1])+C[a][2]+k*v[2]));}
if(L.length!==109)throw Error("Geometry");
const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));},status=(x,o)=>{const xs=new Set(x),os=new Set(o),live=L.filter(l=>!l.some(p=>os.has(p))),counts=live.map(l=>l.filter(p=>xs.has(p)).length),holes=sort([...new Set(live.filter((l,i)=>counts[i]===4).map(l=>l.find(p=>!xs.has(p))))]),tails=live.filter((l,i)=>counts[i]===3).map(l=>l.filter(p=>!xs.has(p)));return{live_max:Math.max(...counts),holes,fork:tails.some((t,i)=>tails.slice(0,i).some(s=>t.some(p=>s.includes(p))&&t.join(",")!==s.join(",")))};};
const xy=p=>25*C[p][1]+5*C[p][0]+C[p][2];
function transform(row){const[o,axis,m]=row,a=axis===0?1:axis===1?0:2,ms=[0,0,0,0,0];for(const p of B){const ij=C[p].filter((_,k)=>k!==axis);if(m[C[p][axis]]&(1<<(5*ij[0]+ij[1]))){const q=xy(p),uv=C[q].filter((_,k)=>k!==a);ms[C[q][a]]|=1<<(5*uv[0]+uv[1]);}}return[sort(o.map(xy)),a,ms];}
function prepare(row,base,before){if(!Array.isArray(row)||row.length!==3)return null;const[o,a,m]=row;if(![0,1,2].includes(a)||m.length!==5||o.length!==before.length+1||new Set(o).size!==o.length||!before.every(p=>o.includes(p))||base.some(p=>o.includes(p)))return null;
const layer=C.map(c=>c[a]),excluded=B.map(p=>{const ij=C[p].filter((_,k)=>k!==a);return o.includes(p)||!!(m[layer[p]]&(1<<(5*ij[0]+ij[1])));});
if(base.some(p=>excluded[p]))return null;for(const p of o){const ij=C[p].filter((_,k)=>k!==a);if(m[layer[p]]&(1<<(5*ij[0]+ij[1])))return null;}
const slots=L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>layer[p]===layer[l[0]])).map(l=>l.filter(p=>!base.includes(p)&&!excluded[p])).sort((a,b)=>a.length-b.length).flatMap(l=>[l,l]);return{row,excluded,slots};}
function match(prep,x){if(!prep||x.some(p=>prep.excluded[p])||won(x))return false;const xs=new Set(x),slots=prep.slots;if(slots.some(s=>s.filter(p=>!xs.has(p)).length<2))return false;
const own=new Int16Array(125);own.fill(-1);const seen=new Int16Array(125);let stamp=0;function aug(i){for(const p of slots[i])if(!xs.has(p)&&seen[p]!==stamp){seen[p]=stamp;if(own[p]<0||aug(own[p])){own[p]=i;return true;}}return false;}for(let i=0;i<slots.length;i++){stamp++;if(!aug(i))return false;}
const assigned=new Uint8Array(slots.length);for(const p of B)if(own[p]>=0){const i=own[p];if(xs.has(p)||prep.excluded[p]||!slots[i].includes(p))throw Error("Matching witness");assigned[i]++;}if(!assigned.every(n=>n===1))throw Error("Matching slot");return true;}
return{B,C,L,sort,won,status,xy,transform,prepare,match};
})(),seed=u.parse(refs.seed),lib=u.parse(refs.library),B=Array.from({length:125},(_,i)=>i),sort=a=>a.slice().sort((a,b)=>a-b);
const XBASE=[0,1,60,120],BEFORE=[4,30,31,33,62,91],O7=sort([...BEFORE,32]),H8BASE=[0,1,34,60,120];
const scopes=[[[20,24,77],52621,48132,2,"canonical"],[[17,100,104],142524,133696,2,"reflected"],[[20,27,124],240757,228213,2,"canonical"],[[7,100,124],244563,231840,2,"reflected"]];
const residualPin=spec.residual_input;
ok(residualPin.path===spec.prefix+"/residual141.json"&&residualPin.git_blob==="534cb5c84491fab91f176bb1ab8e18446362d28c","Exact residual input");
eq(u.pin(spec.files[residualPin.path]),u.pin(residualPin),"Residual included in static closure");
u.checked(u.bytes(refs.residual),u.pin(residualPin),2<<20);
const residual=u.parse(refs.residual),exclusion={accepted_source_git_blob:"8f1920c73b25facc3cc9ba31631e4808069a5f81",H7:[123213,124583,124905,125507,219932],H8:[115177,116507,116821,117409,208089],source_validity_inherited:false},exclusion2={accepted_source_git_blob:"f0036d222462a575467b2fbc37b5a2c6ccdcf13b",H7:[121692,121998,122168,122828,122987,123272,124277,124662,124988,138156],H8:[113771,114016,114176,114806,114959,115234,116209,116584,116902,129513],source_validity_inherited:false};
const exclusion3={accepted_source_git_blob:"207774e67401cb2236bafe62881b9fb57cc9b794",H7:[2251,142514],H8:[2251,133686],source_validity_inherited:false};
eq(spec.accepted_regular001_exclusion,exclusion3,"Frozen accepted regular001 exclusion");
eq(seed.accepted_regular001_exclusion,exclusion3,"Seed accepted regular001 exclusion");
eq(spec.accepted001_exclusion,exclusion,"Frozen accepted001 exclusion");
eq(seed.accepted001_exclusion,exclusion,"Seed accepted001 exclusion");
eq(spec.accepted002_exclusion,exclusion2,"Frozen accepted002 exclusion");
eq(seed.accepted002_exclusion,exclusion2,"Seed accepted002 exclusion");
ok(residual.format==="PRIMARY-H7-RESIDUAL141-V1"&&residual.accepted_positions_are_external_premises===true&&residual.accepted_sources_revalidated_here===false,"Residual premise boundary");
eq([residual.target_count,residual.regular_query_count,residual.hard_pair_count,residual.accepted_primary_positions,residual.full_primary_positions],[141,68,73,60254,60395],"Residual scope counts");
eq(residual.accepted_sources.slice(-3).map(p=>p.git_blob),[exclusion.accepted_source_git_blob,exclusion2.accepted_source_git_blob,exclusion3.accepted_source_git_blob],"Three accepted source premise identities");
eq(residual.hard_pair,[20,100],"Residual hard-pair domain");
const variables=B.filter(p=>!H8BASE.includes(p)&&!O7.includes(p));
eq(residual.frame,{name:"alternate30_counter32_h8",base_x:H8BASE,before_o:O7,degree:3,variables,raw:234136},"Literal residual frame");
const mask=residual.target_mask;
ok(mask.encoding==="LSB0-COLEX-BITSET-V1"&&mask.universe===234136&&mask.bytes===29267,"Residual mask shape");
const bytes=u.b64decode(mask.base64);eq(u.b64encode(bytes),mask.base64,"Canonical residual base64");u.checked(bytes,{bytes:29267,sha256:"91bfd9f03c760f25e43b57b3ea387c44db6828b6c4907e0a6097bd59eaf09da3"},29267);eq(mask.sha256,u.sha(bytes),"Residual mask digest");
const indices=[];for(let j=0;j<bytes.length;j++)for(let bit=0;bit<8;bit++)if(bytes[j]&(1<<bit))indices.push(8*j+bit);
eq(indices.length,141,"Whole residual cardinality");let hard=0;
for(const n of indices){ok(n<234136,"Residual tail padding");let k=2;while((k+1)*k*(k-1)/6<=n)k++;let left=n-k*(k-1)*(k-2)/6,j=1;while((j+1)*j/2<=left)j++;const i=left-j*(j-1)/2;ok(0<=i&&i<j&&j<k&&k<variables.length,"Residual colex ranks");const triple=[variables[i],variables[j],variables[k]];if(triple.includes(20)&&triple.includes(100))hard++;}
eq([hard,indices.length-hard],[73,68],"Independent hard and regular split");
ok(scopes.every(s=>indices.includes(s[2])&&!(s[0].includes(20)&&s[0].includes(100))&&[exclusion,exclusion2,exclusion3].every(e=>!e.H7.includes(s[1])&&!e.H8.includes(s[2])))&&[exclusion,exclusion2,exclusion3].every(e=>!e.H8.some(i=>indices.includes(i))),"Four regular roots are residual and disjoint from all three accepted sources");
eq([seed.current_residual_git_blob,seed.current_residual_count,seed.accepted_primary_positions,seed.library_git_blob,seed.library_row_count,seed.root_count,seed.support_row_count,seed.first_fit_checks,seed.first_counter_X8_callbacks,seed.immediate_OWIN_X8_callbacks,seed.forced_X8_branches,seed.selected_adaptive_X9_callbacks],["534cb5c84491fab91f176bb1ab8e18446362d28c",141,60254,spec.book_inputs.library.git_blob,89,4,178,14112,444,440,4,436],"Frozen seed scope and provenance");
ok(seed.whole_primary_frame_complete===false&&seed.original_endpoints_read===0,"Candidate-only seed claims");
eq(seed.H7,scopes.map(s=>s[1]),"literal four H7");eq(seed.H8,scopes.map(s=>s[2]),"literal four H8");eq(seed.O8,scopes.map(s=>s[3]),"literal four O8");
eq(seed.roots.length,4,"four distinct roots");eq(lib.rows.length,89,"89 library rows");eq(seed.support_rows.length,178,"178 actual support rows");
eq([seed.compact_seed_git_blob,lib.compact_seed_git_blob],["fe1388643110d42232f35d0433b26e26dda18b77","fe1388643110d42232f35d0433b26e26dda18b77"],"Frozen discovery provenance");
ok(seed.format==="REGULAR-H7-CANDIDATE-SEED-V1"&&seed.candidate_only===true&&seed.source_admission===false&&seed.native_source_execution===false,"candidate seed boundary");
ok(lib.format==="REGULAR-H7-DISCOVERY-LIBRARY-V1"&&lib.candidate_only===true&&lib.source_admission===false&&lib.row_count===89,"candidate donor boundary");
function cmp(a,b){for(let i=0;i<Math.min(a.length,b.length);i++){const d=Array.isArray(a[i])?cmp(a[i],b[i]):a[i]-b[i];if(d)return d;}return a.length-b.length;}
eq(seed.support_rows,seed.support_rows.slice().sort(cmp),"numeric sorted actual support tokens");
const allUnique=new Set(seed.support_rows.map(r=>JSON.stringify(r)));eq(allUnique.size,178,"distinct support row identities");
function canonicalCells(a,n,m){ok(Array.isArray(a)&&a.length===n&&new Set(a).size===n&&a.every(p=>Number.isSafeInteger(p)&&p>=0&&p<125),m);eq(a,sort(a),m+" canonical");}
function live(x,o){ok(!x.some(p=>o.includes(p))&&!g.won(x)&&!g.won(o),"ordinary live board");}
function index(x,base,before){const vars=B.filter(p=>!base.includes(p)&&!before.includes(p)),tail=x.filter(p=>!base.includes(p)).map(p=>vars.indexOf(p)).sort((a,b)=>a-b);eq(tail.length,3,"colex degree3");ok(tail[0]>=0&&tail[0]<tail[1]&&tail[1]<tail[2],"colex ranks");const[i,j,k]=tail;return i+j*(j-1)/2+k*(k-1)*(k-2)/6;}
function matching(prep,x){
 if(!prep||g.won(x)||x.some(p=>prep.excluded[p]))return false;
 const xs=new Set(x),slots=prep.slots.map(s=>s.filter(p=>!xs.has(p)));
 if(slots.some(s=>s.length<2))return false;
 const cellOwner=new Int16Array(125);cellOwner.fill(-1);const assigned=new Int16Array(slots.length);assigned.fill(-1);
 for(let start=0;start<slots.length;start++){
  const prevSlot=new Int16Array(slots.length);prevSlot.fill(-2);prevSlot[start]=-1;
  const viaCell=new Int16Array(slots.length);viaCell.fill(-1);const seenCell=new Uint8Array(125),queue=[start];let endSlot=-1,endCell=-1;
  for(let head=0;head<queue.length&&endCell<0;head++){const s=queue[head];for(const cell of slots[s])if(!seenCell[cell]){seenCell[cell]=1;const owner=cellOwner[cell];if(owner<0){endSlot=s;endCell=cell;break;}if(prevSlot[owner]===-2){prevSlot[owner]=s;viaCell[owner]=cell;queue.push(owner);}}}
  if(endCell<0)return false;let s=endSlot,c=endCell;
  while(s>=0){cellOwner[c]=s;assigned[s]=c;const prev=prevSlot[s];c=viaCell[s];s=prev;}
 }
 const used=new Set();for(let s=0;s<assigned.length;s++){const p=assigned[s];ok(p>=0&&slots[s].includes(p)&&cellOwner[p]===s&&!used.has(p),"fresh BFS witness");used.add(p);}return true;
}
const canonical=lib.rows,reflected=canonical.map(g.transform);for(let i=0;i<canonical.length;i++)eq(g.transform(reflected[i]),canonical[i],"XY row involution");
const callbacks=[],terminals=[],fixtures=[],seenFixtures=new Set(),rootReports=[],supportUsed=new Set(),records=[],observedOrigins=new Map();
let firstFitChecks=0,selectedMatchingChecks=0,owin=0,pure=0;
for(let ri=0;ri<4;ri++){
 const root=seed.roots[ri],[v,H7,H8,q8,projection]=scopes[ri];eq(root.root,ri,"root ordinal");eq([root.variables,root.H7,root.H8,root.O7,root.forced_X8,root.O8,root.projection],[v,H7,H8,32,34,q8,projection],"root address");
 const x=sort([...XBASE,...v]);canonicalCells(x,7,"H7");eq(root.X7,x,"literal X7");eq(root.before_O7,BEFORE,"literal O6");eq(index(x,XBASE,BEFORE),H7,"H7 colex");live(x,BEFORE);eq(g.status(x,BEFORE).holes,[],"zero entry X threats");ok(!x.includes(32)&&!BEFORE.includes(32),"O7 legal");live(x,O7);
 const x8=sort([...x,34]),o8=sort([...O7,q8]);eq(index(x8,H8BASE,O7),H8,"H8 colex");eq(root.frame,{x:x8,o:o8},"forced frame");live(x8,o8);
 const legal8=B.filter(p=>!x.includes(p)&&!O7.includes(p));eq(legal8.length,111,"111 X8");eq(125-x.length-O7.length,111,"actual free111");
 const legal9=B.filter(p=>!x8.includes(p)&&!o8.includes(p));eq(legal9.length,109,"109 X9");eq(root.selectors.map(s=>s[0]),legal9,"ordered selected X9");eq(root.library_selectors.map(s=>s[0]),legal9,"ordered library X9");
 const library=projection==="canonical"?canonical:reflected,prepared=library.map(r=>g.prepare(r,x8,o8)),nested={x:x8,o:o8,book:{},unknown:[]},book={};
 let localO=0,localP=0;
 for(const xp of legal8){
  const xx=sort([...x,xp]);ok(!g.won(xx),"X8 wins before O8 forbidden");
  if(xp!==34){ok(!xx.includes(34)&&!O7.includes(34),"offhole O8 legal");const oo=sort([...O7,34]);ok(g.won(oo),"actual offhole OWIN");callbacks.push([H7,[xp],34,"OWIN",0]);terminals.push([H7,[xp],xx,oo,"OWIN"]);book[xp]=[34,"OWIN"];owin++;localO++;continue;}
  ok(!xx.includes(q8)&&!O7.includes(q8),"forced O8 legal");callbacks.push([H7,[34],q8,"finite",1]);book[34]=[q8,nested];
  for(let j=0;j<legal9.length;j++){
   const x9=legal9[j],xxx=sort([...xx,x9]),sel=root.selectors[j],lsel=root.library_selectors[j],[_,token,q]=sel;
   ok(Number.isSafeInteger(token)&&token>=1&&token<=178,"strict support token");ok(Number.isSafeInteger(q)&&q>=0&&q<125&&!xxx.includes(q)&&!o8.includes(q),"X9 response legal");ok(!g.won(xxx),"X9 wins before O9 forbidden");
   const row=seed.support_rows[token-1],oo=sort([...o8,q]);eq(row[0],oo,"exact final O9 board");canonicalCells(row[0],9,"O9");ok(!g.won(oo),"pure handoff is not OWIN");eq(125-xxx.length-oo.length,107,"actual pure free107");
   let first=-1;for(let k=0;k<library.length;k++){firstFitChecks++;if(matching(prepared[k],xxx)){first=k;break;}}ok(first>=0,"fresh library coverage");eq(lsel,[x9,first+1,q],"first-compatible library selector");eq(library[first],row,"support token matches actual selected row");ok(matching(g.prepare(row,xx,o8),xxx),"fresh selected BFS matching");selectedMatchingChecks++;supportUsed.add(token);nested.book[x9]=[q,row.slice(1)];if(!observedOrigins.has(token))observedOrigins.set(token,new Set());observedOrigins.get(token).add(projection+":"+(first+1));
   callbacks.push([H7,[34,x9],q,"pure",0]);terminals.push([H7,[34,x9],xxx,oo,row.slice(1)]);pure++;localP++;
   const key=JSON.stringify(row);if(!seenFixtures.has(key)){seenFixtures.add(key);fixtures.push({ordinal:fixtures.length,source_index:H7,finite_path:[34,x9],row_token:token,initial_X_marks:9,parity:fixtures.length%2});}
  }
 }
 eq([localO,localP],[110,109],"per-root terminal partition");eq(root.selected_support_tokens,sort([...new Set(root.selectors.map(s=>s[1]))]),"per-root support use");records.push({index:H7,reply:32,node:{x,o:O7,book,unknown:[]}});
 rootReports.push({H7,H8,O7:32,O8:q8,initial_X_threats:0,finite_nodes:2,root_callbacks:111,adaptive_callbacks:109,OWIN_terminals:localO,pure_terminals:localP,actual_free:[111,109,107],finite_remaining:[2,1,0]});
}
eq([owin,pure,callbacks.length,terminals.length,fixtures.length,supportUsed.size],[440,436,880,876,178,178],"four-root census");
const hashRecords=a=>{const chunks=a.map(r=>u.encoded(r));return u.sha(u.bytes(chunks.join("")));};
eq(firstFitChecks,14112,"exact first-compatible donor attempts");eq(selectedMatchingChecks,436,"all selected actual matchings");
eq(seed.support_origins,Array.from({length:178},(_,i)=>({token:i+1,origins:[...observedOrigins.get(i+1)].sort().map(s=>{const[p,t]=s.split(":");return{projection:p,library_token:Number(t)};})})),"all actual support provenance");
eq(origins,{format:"REGULAR-H7-BOOK-ORIGINS-V1",candidate_only:true,complete_source:false,root_routes:scopes.map(s=>({H7_index:s[1],O8:s[3],book:"shared",motion:s[4]})),library_git_blob:spec.book_inputs.library.git_blob,seed_git_blob:spec.book_inputs.seed.git_blob,selection_policy:"Fresh first-fit in89-row discovery order; exact actual support remapping and first-occurrence fixture witnesses."},"exact candidate origins");
eq(candidate,{format:"REGULAR-H7-FINITE-CANDIDATES-V1",candidate_only:true,complete_source:false,base_x:XBASE,before_o6:BEFORE,literal_indices:scopes.map(s=>s[1]),unknown_indices:[],entries:records,current_residual_input:{...u.pin(spec.residual_input),git_blob:spec.residual_input.git_blob},disjoint_from_accepted001:spec.accepted001_exclusion,disjoint_from_accepted002:spec.accepted002_exclusion,disjoint_from_accepted_regular001:spec.accepted_regular001_exclusion,source_execution_claimed:false},"exact four regular books");
return{records,root_count:4,selected_H9_bindings:436,actual_flat_rows:178,first_fit_checks:firstFitChecks,all_adaptive_books_reconstructed:true,all_selected_H9_rows_reconstructed:true,all_donor_selectors_fresh:true,fresh_donor_priority_match_attempts:firstFitChecks,candidate_validity_inherited:false,callback_sha256:hashRecords(callbacks),terminal_sha256:hashRecords(terminals)};
}

}