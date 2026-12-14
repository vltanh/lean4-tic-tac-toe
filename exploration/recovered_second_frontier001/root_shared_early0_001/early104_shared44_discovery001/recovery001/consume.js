function consumeSharedEarly104(decoded,observed,refs,u){
"use strict";
const EXPECTED={"pins":{"bytes":8424,"sha256":"57f3f4327075b96864528a706731a1e5672a2c0c510f5f06cb7934cf854939d3"},"seeds":{"bytes":55946,"sha256":"8eec7f137ab8ba820fc532a1924d0a7df07c731cfebdd3e52936600ed0a21234"},"targets":{"bytes":380894,"sha256":"dd20eecb4172b8e2fe4913627015a89e176624ed002eec69e1bc5bbfc9938985"},"schedule":{"bytes":59981,"sha256":"7f57406f0ed0c70f79b7cce1e471bb60d9a615e2338d6fe510e6704cd5a33dba"},"contract":{"bytes":3627,"sha256":"6397e4dda917eed744efd729661d26fbe355065b3ace8d1f61ccd78e843f7ba8"}};

const {ok,parse,bytes,rawMeta,encoded,sha}=u,eq=(a,b,m)=>ok(u.same(a,b),m),M=1048576;
const keys=(o,ks,m)=>ok(u.object(o)&&u.same(Object.keys(o).sort(),ks.slice().sort()),m);
ok(decoded.all_member_hashes_checked===true&&decoded.source_completion_accepted===false,"Decoded candidate envelope");
for(const[k,p]of Object.entries(EXPECTED))u.checked(bytes(refs[k]),p,1<<20);
const P=parse(refs.pins),S=parse(refs.seeds),T=parse(refs.targets),Q=parse(refs.schedule),C=parse(refs.contract),inputPin=EXPECTED.pins,B=decoded.bundle;
const NAMES=["h7","virtual_x32","virtual_x34"],ROLES=["H7_DIRECT","PURE_VIRTUAL_X32","PURE_VIRTUAL_X34"],
 COUNTS=[3982,3850,3850],RAW=[6441,5995,5995],WINS=[1,0,0],IMPORTS=[108,104,66],CAPS=[1132,1128,1090],
 VALUES=[2,3,19,22,23,35,36,38,41,42,43,44,46,48,49,55,56,58,61,63,64,66,71,74,79,81,82,83,84,86,93,95,97,102,103,108,109,111,114,115,117,121,122,123],
 O5=[4,31,33,62,91],bases=[[0,1,20,60,120],[0,1,20,32,60,90,120],[0,1,20,34,60,90,120]],
 befores=[[4,31,33,62,91,104],[4,30,31,33,34,62,91,104],[4,30,31,32,33,62,91,104]],walls={prepare:120,finalize:60,h7:210,virtual_x32:210,virtual_x34:210};
eq(T.family_values,VALUES,"Literal44 family values");eq(T.canonical_base_x,bases[0],"Canonical base");eq(T.before_O5,O5,"O5");
ok(T.format==="EARLY104-SHARED44-TARGETS-V1"&&S.format==="EARLY104-SHARED44-PROPOSALS-V1"&&Q.format==="EARLY104-SHARED44-PILOT-SCHEDULE-V1","Pinned formats");
for(const v of[T,S,Q])ok(v.candidate_only===true&&v.complete_source===false,"No inherited source completion");
ok(T.O6===104&&T.special_X7===90&&T.mandatory_O7===30&&T.rank_semantics==="actual_free_cells","Counter history");eq(T.counter_endpoints,[32,34],"Counter endpoints");
ok(Q.one_active_frame===true&&Q.scheduling_only===true&&Q.no_imported_Coverage===true&&Q.all_selected_targets_remain_eligible===true&&Q.query_scope_from_prior_candidates===false,"Scheduling only");
ok(C.format==="EARLY104-SHARED44-PRODUCER-CONTRACT-V1"&&C.candidate_only===true&&C.complete_source===false,"Producer contract");
eq(C.selected_counts,COUNTS,"Contract targets");eq(C.raw_counts,RAW,"Contract raw");eq(C.support_caps,CAPS,"Contract caps");
eq(P.scope.selected_by_frame,COUNTS,"Input targets");ok(P.scope.distinct_targets===11682&&P.scope.family_pure_interfaces===14520&&P.scope.global_mask_hints===1223,"Input scope");
const BOARD=Array.from({length:125},(_,i)=>i),coords=BOARD.map(p=>[p/25|0,(p/5|0)%5,p%5]),LINES=[],sort=a=>a.slice().sort((a,b)=>a-b);
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const d=coords[z].map((p,j)=>(p-coords[a][j])/4);if(d.some(p=>!Number.isInteger(p)||Math.abs(p)>1))continue;LINES.push(Array.from({length:5},(_,k)=>25*(coords[a][0]+k*d[0])+5*(coords[a][1]+k*d[1])+coords[a][2]+k*d[2]));}
ok(LINES.length===109,"Independent109 lines");
const won=x=>LINES.some(l=>l.every(p=>x.includes(p))),holes=(x,o)=>sort([...new Set(LINES.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))]);
const F=new Set(VALUES),specs=[],projection=[];
function h6Index(x){const vars=BOARD.filter(p=>![0,1,120,...O5].includes(p)),[i,j,k]=x.filter(p=>![0,1,120].includes(p)).map(p=>vars.indexOf(p)).sort((a,b)=>a-b);ok(i>=0&&i<j&&j<k,"H6 index domain");return i+j*(j-1)/2+k*(k-1)*(k-2)/6;}
const xy=x=>sort(x.map(p=>25*coords[p][1]+5*coords[p][0]+coords[p][2]));
for(let fi=0;fi<3;fi++){
 const name=NAMES[fi],target=T.frames[fi],f={name:"early104_shared44_"+name,base_x:bases[fi],before_o:befores[fi],degree:2,variables:BOARD.filter(p=>![...bases[fi],...befores[fi]].includes(p)),raw:RAW[fi]};
 eq(target.frame,f,"Exact shared frame");ok(target.name===name&&target.role===ROLES[fi]&&target.raw_X_wins===WINS[fi],"Frame role");
 const pairs=[],boards=[],selected=[];let winning=0;
 for(let j=1;j<f.variables.length;j++)for(let i=0;i<j;i++){const index=i+j*(j-1)/2,a=f.variables[i],b=f.variables[j],x=sort([...f.base_x,a,b]);ok(index===boards.length,"Actual colex order");boards.push(x);pairs.push([a,b]);winning+=Number(won(x));if((F.has(a)||F.has(b))&&!(fi===0&&(a===90||b===90))){ok(!won(x)&&holes(x,f.before_o).length<=1,"Selected actual board");selected.push(index);}}
 ok(boards.length===RAW[fi]&&winning===WINS[fi]&&selected.length===COUNTS[fi],"Complete raw/selected geometry");
 eq(target.selected_colex_pairs,selected.map(i=>[i,...pairs[i]]),"Literal selected pairs");
 const mask=new Uint8Array(Math.ceil(f.raw/8));for(const i of selected)mask[i>>3]|=1<<(i&7);
 eq(target.selection,{mode:"only_pinned_bitset",encoding:"LSB0-COLEX-BITSET-V1",universe:f.raw,...rawMeta(mask),set_bits:selected.length,base64:u.b64encode(mask)},"Exact pinned LSB0 selection and padding");
 const e=S.frames[fi];ok(e.name===name&&e.supports.length===IMPORTS[fi]&&e.origins.length===IMPORTS[fi],"Seed count and origin roster");
 const order=Q.schedules[fi];ok(order.name===name,"Schedule frame");eq(sort(order.index_order),selected,"Every selected target eligible");
 const indexOf=(a,b)=>{const[i,j]=[f.variables.indexOf(a),f.variables.indexOf(b)].sort((a,b)=>a-b);ok(i>=0&&i<j,"Pair index domain");return i+j*(j-1)/2;};
 const selectedSet=new Set(selected),familyAt=i=>sort(pairs[i].filter(p=>F.has(p)));
 for(const v of VALUES){const moves=f.variables.filter(p=>p!==v&&!(fi===0&&p===90));ok(moves.length===(fi===0?112:109),"Literal per-family moves");for(const move of moves){const index=indexOf(v,move);ok(selectedSet.has(index),"Projected selected leaf");projection.push([v,fi,move,index]);}}
 specs.push({name,role:ROLES[fi],f,e,selected,selectedSet,selection:target.selection,boards,pairs,indexOf,familyAt,supportCap:CAPS[fi]});
}
eq(projection.slice().sort((a,b)=>a[0]-b[0]||a[1]-b[1]||a[2]-b[2]),T.interfaces,"Exact14520 family projection");ok(projection.length===14520,"Projection size");
const members=B.members,files=Object.keys(members),plans=[["prepare",1],...([1,2].flatMap(p=>NAMES.map(n=>[n,p]))),["finalize",1]],
 allowed=new Set(["source.json","build.json","driver_report.json","route_candidates.json",...plans.map(([n,p])=>n+"-"+p+".log")]),
 required=["inputs.json","candidates.json","state.json","report.json"];
for(const name of NAMES)for(const file of[...required,"positive.jsonl","attempts.jsonl","public_check_unknown.jsonl"])allowed.add(name+"/"+file);
ok(allowed.size===33&&files.length<=33&&files.every(n=>allowed.has(n)),"Exact33-member output roster");
const caps={"inputs.json":8192,"state.json":8192,"report.json":8192,"candidates.json":524288,"positive.jsonl":1048576,"attempts.jsonl":524288,"public_check_unknown.jsonl":32768,"build.json":8192,"route_candidates.json":2097152,"source.json":65536,"driver_report.json":65536};
for(const name of files){const cap=name.endsWith(".log")?131072:caps[name.split("/").at(-1)];ok(Number.isInteger(cap)&&members[name].bytes<=cap,"Producer member cap");}
ok(B.member_bytes<=9748480,"Prospective raw cap sum");
function raw(name){ok(Object.hasOwn(members,name),"Missing "+name);const p=members[name];return p.base64===""?new Uint8Array(0):u.b64decode(p.base64);}
const json=name=>parse(u.utf8decode(raw(name))),source=json("source.json"),driver=json("driver_report.json");
eq(source,B.source,"Source file");eq(source.inputs,inputPin,"Source input pin");ok(source.candidate_only===true&&source.complete_source===false,"Source scope");
ok(["run_id","run_attempt","head_sha","workflow_path"].every(k=>source[k]===observed[k]),"Observed source fields");
ok(driver.format==="COMPANION-DISCOVERY-DRIVER-V1"&&driver.candidate_only===true&&driver.complete_source===false,"Driver scope");
eq(driver.source,source,"Driver source");eq(driver.plan,plans,"Eight-process plan");
ok(Array.isArray(driver.processes)&&driver.processes.length<=8,"Process count");
for(let i=0;i<driver.processes.length;i++){const p=driver.processes[i];eq([p.task,p.pass],plans[i],"Exact process order");ok(p.wall_cap_seconds===walls[p.task]&&p.rss_cap_kib===(p.task==="prepare"?393216:245760)&&typeof p.all_children_stopped==="boolean","Process limits and reap");ok(Number.isFinite(p.seconds)&&p.seconds>=0&&Number.isFinite(p.peak_process_group_rss_kib)&&p.peak_process_group_rss_kib>=0,"Measured process metrics");}
eq(B.all_children_stopped,driver.processes.every(p=>p.all_children_stopped),"Reap accounting");
const normal=observed.status==="completed"&&observed.conclusion==="success"&&driver.error===null&&driver.processes.length===8&&driver.processes.every(p=>p.returncode===0&&p.stop_reason===null&&p.all_children_stopped);
ok(Array.isArray(B.skipped_files),"Skipped roster");
ok(B.skipped_files.every(n=>typeof n==="string"&&(allowed.has(n)||n.endsWith(".next")&&allowed.has(n.slice(0,-5)))),"Only allowed skipped paths");
if(normal){eq(B.skipped_files,[],"Normal complete export");for(const[n,p]of plans)ok(Object.hasOwn(members,n+"-"+p+".log"),"All managed logs");ok(Object.hasOwn(members,"build.json"),"Build receipt");for(const p of driver.processes)ok(p.seconds<=p.wall_cap_seconds+15&&p.peak_process_group_rss_kib<=p.rss_cap_kib,"Normal measured limits");}
if(Object.hasOwn(members,"build.json")){const b=json("build.json");ok(b.candidate_only===true&&b.complete_source===false,"Build scope");eq(b.inputs,inputPin,"Build inputs");ok(u.object(b.compiled)&&Object.keys(b.compiled).length===2,"Two compiled libraries");for(const[n,p]of Object.entries(b.compiled)){ok(!n.startsWith("/")&&!n.includes("\\")&&n.split("/").every(x=>x&&x!=="."&&x!==".."),"Compiled path");u.pinShape(p,64*M);}}
let allJournalsStructurallyChecked=true;
function journal(name,cap,rowCap){if(!Object.hasOwn(members,name))return[];const b=raw(name);ok(b.length<=cap,"Journal cap");const text=u.utf8decode(b);if(text.length&&!text.endsWith("\n")){ok(!normal,"Truncated normal journal");allJournalsStructurallyChecked=false;return null;}return text.split("\n").filter(Boolean).map(line=>{ok(bytes(line+"\n").length<=rowCap,"Journal row cap");return parse(line);});}
const pop=n=>{let c=0;for(;n;n&=n-1)c++;return c;};
function cmp(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const c=cmp(a[i],b[i]);if(c)return c;}return a.length-b.length;}return a-b;}
function rowShape(row,f){ok(Array.isArray(row)&&row.length===3,"Row shape");const[o,a,h]=row;ok(Array.isArray(o)&&o.length===f.before_o.length+1&&o.every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(!i||o[i-1]<p)),"O set");ok(f.before_o.every(p=>o.includes(p))&&!o.some(p=>f.base_x.includes(p)),"Actual-frame final O");ok(Number.isInteger(a)&&a>=0&&a<3&&Array.isArray(h)&&h.length===5&&h.every(x=>Number.isInteger(x)&&x>=0&&x<33554432),"Flat masks");for(const p of[...f.base_x,...o]){const ij=coords[p].filter((_,j)=>j!==a);ok(!(h[coords[p][a]]&(1<<(5*ij[0]+ij[1]))),"Reserved mask excludes fixed occupied");}return row;}
function imports(e,f){const unique=new Map();for(const row of e.supports){rowShape(row,f);unique.set(encoded(row),row);}return [...unique.values()].sort((a,b)=>a[2].reduce((n,h)=>n+pop(h),0)-b[2].reduce((n,h)=>n+pop(h),0)||cmp(a,b));}
function actualRow(row,s,index){ok(Number.isInteger(index)&&index>=0&&index<s.f.raw,"Actual colex index");const x=s.boards[index],q=row[0].filter(p=>!s.f.before_o.includes(p));ok(q.length===1&&!x.includes(q[0])&&!won(x),"Actual reply/earlier terminal");for(const p of s.pairs[index]){const ij=coords[p].filter((_,a)=>a!==row[1]);ok(!(row[2][coords[p][row[1]]]&(1<<(5*ij[0]+ij[1]))),"Both variable cells exclude reserved masks");}const hs=holes(x,s.f.before_o);ok(!hs.length||hs.length===1&&hs[0]===q[0],"Actual forced reply");return[q[0],row.slice(1)];}
const current={},summary=[],absent=[],sharedUnknown={};let allReplayed=true,finalSnapshotsCurrent=true,retained=0,sharedCovered=0,sharedMissing=0,totalAttempts=0;
for(let fi=0;fi<3;fi++){
 const s=specs[fi],{name,role,f,e,selected,selectedSet,selection,supportCap}=s,prefix=name+"/";
 if(!required.every(n=>Object.hasOwn(members,prefix+n))){ok(!normal,"Normal missing frame metadata");absent.push(name);sharedUnknown[name]=selected.length;sharedMissing+=selected.length;allReplayed=false;finalSnapshotsCurrent=false;continue;}
 const identity=json(prefix+"inputs.json"),table=json(prefix+"candidates.json"),state=json(prefix+"state.json"),report=json(prefix+"report.json"),inputRows=imports(e,f);
 const wanted={candidate_only:true,complete_source:false,frame:f,fixed_reply:null,inputs:inputPin,target_selection:selection,target_count:selected.length,seed_file:EXPECTED.seeds,frame_role:role,family_values:VALUES,target_file:EXPECTED.targets,schedule_file:EXPECTED.schedule,scope_name:name,import_pool_sha256:sha(bytes(encoded(inputRows)))};
 eq(identity,wanted,"Frame lease");eq(state.identity,identity,"State lease");ok(Number.isInteger(state.import_cursor)&&state.import_cursor>=0&&state.import_cursor<=inputRows.length,"Import cursor");
 keys(table,["format","candidate_only","complete_source","frame","fixed_reply","supports","target_count","target_selection","seed_file","frame_role","family_values","scope_name","target_file","schedule_file","domain_coverage","candidate_covered_targets","unknown_bitset","inputs","saved_selectors_used","proposal_selector","finite_books_materialized"],"Exact candidate table schema");
 ok(table.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&table.candidate_only===true&&table.complete_source===false&&table.saved_selectors_used===false&&table.finite_books_materialized===false,"Current candidate scope");
 for(const k of["frame","fixed_reply","inputs","target_selection","target_count","seed_file","frame_role","family_values","target_file","schedule_file","scope_name"])eq(table[k],wanted[k],"Frame identity "+k);
 ok(Array.isArray(table.supports),"Supports array");const rows=table.supports.map(row=>rowShape(row,f));ok(rows.length<=supportCap&&new Set(rows.map(encoded)).size===rows.length,"Distinct bounded rows");
 const values=table.proposal_selector;ok(Array.isArray(values)&&values.length===f.raw&&values.every(n=>Number.isInteger(n)&&n>=0&&n<=rows.length),"Selector token domain");
 const bits=new Uint8Array(Math.ceil(f.raw/8)),missing=[];let coveredDomain=0;
 for(let i=0;i<f.raw;i++){const token=values[i];if(token){coveredDomain++;actualRow(rows[token-1],s,i);}else if(selectedSet.has(i)){bits[i>>3]|=1<<(i&7);missing.push(i);}}
 const bp=rawMeta(bits),coverage=selected.length-missing.length;
 eq(table.unknown_bitset,{encoding:"LSB0-COLEX-UNKNOWN-BITSET-V1",universe:f.raw,...bp,set_bits:missing.length,base64:u.b64encode(bits)},"Exact selected unknown bits and padding");
 eq(table.domain_coverage,{raw:f.raw,required:f.raw-WINS[fi],covered:coveredDomain},"Whole raw-domain count");
 ok(table.candidate_covered_targets===coverage,"Selected coverage");
 ok(report.candidate_only===true&&report.complete_source===false&&report.frame===name&&report.target_count===selected.length&&report.raw===f.raw&&report.excluded_actual_x_wins===WINS[fi],"Report scope");
 ok(report.candidate_covered_targets===coverage&&report.unknown===missing.length&&report.retained_originals===rows.length,"Report counts");
 eq(report.all_targets_have_candidates,missing.length===0,"Report candidate completion");eq(report.finite_books_materialized,false,"No source promotion");eq(report.unknown_bitset,bp,"Unknown pin");eq(report.unknown_sample,missing.slice(0,32),"Unknown sample");eq(report.target_selection_sha256,sha(bytes(encoded(selection))),"Selection digest");
 if(report.pass!==2)finalSnapshotsCurrent=false;
 ok([1,2].includes(report.pass)&&Number.isInteger(report.queries_this_pass)&&report.queries_this_pass>=0&&report.queries_this_pass<=512,"Query pass cap");
 ok(Number.isInteger(report.positive_queries_this_pass)&&report.positive_queries_this_pass>=0&&report.positive_queries_this_pass<=report.queries_this_pass+(report.budget_stopped?1:0),"Positive commit boundary");
 ok(report.import_slice_seconds===45&&report.frame_deadline_seconds===170&&report.public_check_cap_seconds===3&&report.support_cap===supportCap&&report.global_local_mask_count===1223&&report.query_cap_per_frame_pass===512&&report.attempt_history_cap===1024,"Exact shared limits");
 ok(report.import_cursor===state.import_cursor&&report.import_rows===inputRows.length&&typeof report.budget_stopped==="boolean"&&typeof report.journal_replayed==="boolean","Replay/import metadata");
 for(const k of["public_check_unknowns","rejected_actual_proposals"])ok(Number.isInteger(report[k])&&report[k]>=0,"Report nonnegative counts");ok(Number.isFinite(report.seconds)&&report.seconds>=0,"Frame time");
 allReplayed=allReplayed&&report.journal_replayed;
 const fh=sha(bytes(encoded(f))),positive=journal(prefix+"positive.jsonl",1<<20,512),attempts=journal(prefix+"attempts.jsonl",512<<10,2048),timeouts=journal(prefix+"public_check_unknown.jsonl",32<<10,1024);
 if(positive!==null){ok(positive.length<=supportCap,"Positive history bound");const seen=new Set();for(const v of positive){ok(v.candidate_only===true&&v.public_checked===true&&v.frame_sha256===fh,"Positive scope");rowShape(v.row,f);actualRow(v.row,s,v.witness);eq(v.witness_x,s.boards[v.witness],"Actual witness");ok(Number.isInteger(v.candidate_gain)&&v.candidate_gain>0&&v.candidate_gain<=f.raw,"Positive gain");ok(u.object(v.origin)&&["current_frame_proposal","native_search"].includes(v.origin.kind),"Actual proposal origin");if(v.origin.kind==="current_frame_proposal"){ok(Number.isInteger(v.origin.index)&&v.origin.index>=0&&v.origin.index<inputRows.length,"Import origin index");eq(v.row,inputRows[v.origin.index],"Exact imported proposal value");}else{ok(selectedSet.has(v.origin.index),"Native selected origin");eq(v.origin.reply,actualRow(v.row,s,v.origin.index)[0],"Native actual reply");}seen.add(encoded(v.row));}ok(rows.every(row=>seen.has(encoded(row))),"Every retained row is journaled");}
 if(attempts!==null){
  ok(attempts.length<=1024,"Current1024 history cap");const familiesByPass={1:new Set(),2:new Set()},allFamilies=new Set();for(const v of attempts){ok(v.candidate_only===true&&v.frame_sha256===fh&&selectedSet.has(v.index),"Selected attempted board");eq(v.x,s.boards[v.index],"Actual attempted pair");eq(v.family_values,s.familyAt(v.index),"Actual one/two families");ok(["UNKNOWN","POSITIVE","NO_LEGAL_SINGLE_BLOCK"].includes(v.result)&&[1,2].includes(v.pass),"Attempt outcome/pass");ok(v.reply===null||Number.isInteger(v.reply)&&v.reply>=0&&v.reply<125&&!v.x.includes(v.reply)&&!f.before_o.includes(v.reply),"Legal attempt reply");if(v.reply!==null){const h=holes(v.x,f.before_o);ok(!h.length||h.length===1&&h[0]===v.reply,"Attempt forced hole");ok(v.growth===8&&Array.isArray(v.axes)&&v.axes.length===3&&new Set(v.axes).size===3&&v.axes.every(a=>[0,1,2].includes(a)),"Native axes/growth");}for(const value of v.family_values){familiesByPass[v.pass].add(value);allFamilies.add(value);}}
  for(const pass of[1,2])ok(attempts.filter(v=>v.pass===pass).length<=512,"Per-pass512 history");
  const thisPass=attempts.filter(v=>v.pass===report.pass);
  if(normal){ok(report.queries_this_pass===thisPass.length,"Committed query count");eq(report.queried_family_values_this_pass,sort([...familiesByPass[report.pass]]),"Current-pass actual queried families");eq(report.queried_family_values_total,sort([...allFamilies]),"Total actual queried families");}
  else{ok(report.queried_family_values_this_pass.every(v=>F.has(v))&&report.queried_family_values_total.every(v=>F.has(v)),"Diagnostic family scope");}
  totalAttempts+=attempts.length;
 }
 if(timeouts!==null)for(const v of timeouts){ok(v.candidate_only===true&&v.result==="UNKNOWN"&&v.frame_sha256===fh&&v.reason==="public_check_time_cap","Public UNKNOWN journal");ok(typeof v.row_sha256==="string"&&/^[0-9a-f]{64}$/.test(v.row_sha256)&&Number.isInteger(v.witness)&&v.witness>=0&&v.witness<f.raw,"UNKNOWN row metadata");}
 current[name]={rows,values,missing};sharedUnknown[name]=missing.length;sharedCovered+=coverage;sharedMissing+=missing.length;retained+=rows.length;
 summary.push({name,role,raw:f.raw,selected:selected.length,covered:coverage,unknown:missing.length,unknown_bitset:bp,supports:rows.length,pass:report.pass,budget_stopped:report.budget_stopped,journal_replayed:report.journal_replayed,queries_this_pass:report.queries_this_pass,queried_family_values_total:report.queried_family_values_total});
}
ok(sharedCovered+sharedMissing===11682&&retained<=3350,"Shared exact target partition");
const familyResults=[],completeFamilies=[];let familyCovered=0,familyMissing=0;
for(const v of VALUES){
 const nodes={},counts={};for(let fi=0;fi<3;fi++){const s=specs[fi],{name,f}=s,book={},unknown=[];for(const move of f.variables.filter(p=>p!==v&&!(fi===0&&p===90))){const i=s.indexOf(v,move),token=current[name]?current[name].values[i]:0;if(token){book[String(move)]=actualRow(current[name].rows[token-1],s,i);familyCovered++;}else{unknown.push(move);familyMissing++;}}nodes[name]={x:sort([...f.base_x,v]),o:f.before_o,book,unknown};counts[name]=Object.keys(book).length;}
 const x6=sort([...bases[0],v]),complete=NAMES.every(n=>nodes[n].unknown.length===0);if(complete)completeFamilies.push(v);
 familyResults.push({family_value:v,canonical_H6_index:h6Index(x6),X6:x6,before_O5:O5,O6:104,XY_H6_index:h6Index(xy(x6)),XY_X6:xy(x6),XY_O6:24,direct_selected_target_count:112,direct_partial_book:nodes.h7,special_X7:90,mandatory_O7:30,counter_actual_x:sort([...x6,90]),counter_actual_o:sort([...befores[0],30]),counter_endpoints:[32,34],pure_virtual_books:{virtual_x32:nodes.virtual_x32,virtual_x34:nodes.virtual_x34},complete_pure_virtual_book_names:NAMES.slice(1).filter(n=>nodes[n].unknown.length===0),all330_selected_leaves_have_candidates:complete,selected_candidate_coverage:counts,unknown_cells:Object.fromEntries(NAMES.map(n=>[n,nodes[n].unknown])),ordinary_strategy_claimed:false});
}
ok(familyCovered+familyMissing===14520,"Family exact target partition");
const expectedRoute={format:"EARLY104-SHARED44-ROUTE-CANDIDATES-V1",candidate_only:true,complete_source:false,family_values:VALUES,canonical_families:44,projected_H6_roots:88,family_pure_interfaces:14520,shared_target_count:11682,family_candidate_covered:familyCovered,family_unknown:familyMissing,shared_candidate_covered:sharedCovered,shared_unknown:sharedUnknown,absent_frames:absent,complete_family_values:completeFamilies,families:familyResults,composition_contract:"CounterDefenseGeneral.two_endpoint_nonloss_of_books",ordinary_finite_book_materialized:false,maximum_handoff_round_claimed:false,inputs:inputPin,saved_selectors_used:false,current_seeds:EXPECTED.seeds,current_targets:EXPECTED.targets,current_schedule:EXPECTED.schedule,ordinary_opening_complete:false,complete_local_H6_controller:false,concrete_Lean_instance:false};
const routePresent=Object.hasOwn(members,"route_candidates.json");
if(routePresent)eq(json("route_candidates.json"),expectedRoute,"Exact44-family current-only assembly");
else ok(!normal,"Normal final assembly missing");
return{format:"EARLY104-SHARED44-DISCOVERY-RECOVERY-V1",status:normal&&finalSnapshotsCurrent?"RECOVERED_CANDIDATES_ONLY":"RECOVERED_DIAGNOSTICS_ONLY",candidate_only:true,complete_source:false,observed_source:observed,source_binding:decoded.source_binding,original_log:decoded.original_log,inputs:inputPin,files:files.length,member_bytes:B.member_bytes,all_member_hashes_checked:true,all_managed_processes_normal:normal,all_final_frame_snapshots_from_second_pass:finalSnapshotsCurrent,all_present_producer_reports_claim_journal_replay:allReplayed,all_present_journals_structurally_checked:allJournalsStructurallyChecked,journal_admissions_reexecuted_by_consumer:false,canonical_families:44,projected_H6_roots:88,shared_selected_targets:11682,family_pure_interfaces:14520,shared_candidate_covered:sharedCovered,shared_unknown:sharedMissing,family_candidate_covered:familyCovered,family_unknown:familyMissing,retained_support_rows:retained,current_attempt_events:totalAttempts,complete_family_values:completeFamilies,complete_candidate_families:normal&&finalSnapshotsCurrent&&routePresent?completeFamilies.length:0,absent_frames:absent,route_original_present:routePresent,route_metadata_fully_checked:routePresent,frames:summary,input_proposal_rows:278,global_mask_hints:1223,input_seed_selectors_used_as_current_coverage:false,all_local_games_freshly_replayed_by_consumer:false,matching_coverage_adopted_as_source_validity:false,ordinary_finite_book_materialized:false,maximum_handoff_round_claimed:false,ordinary_opening_complete:false,complete_local_H6_controller:false,concrete_Lean_instance:false};
}
