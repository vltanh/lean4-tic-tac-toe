function consumeExceptionalAdaptive4(decoded,observed,refs,u){
"use strict";
const EXPECTED={"contract":{"bytes":3376,"sha256":"a1b060446e090ca6e3d06d081d11126e5911f00bb0656d14fa3ab5f82bdc00d3"},"pins":{"bytes":8611,"sha256":"7c519c8ea522ce9a1345929c25fe74e7757748d35335d3b6cb693c65ab9ac12c"},"schedule":{"bytes":3129,"sha256":"74a4277794e33d958673f138d7871659b909435fd5f196ec516e5b800a8eaa06"},"seeds":{"bytes":7828,"sha256":"5669e025999154d59dd9bb024a122a875f5dfc7a3b64d1cdea427706cf792100"},"targets":{"bytes":50979,"sha256":"4f3878ece8962446d0ee291393a0e2deb6bbb64a3c80334e6881baf70d54dd68"}};

const {ok,parse,bytes,rawMeta,encoded,sha}=u,eq=(a,b,m)=>ok(u.same(a,b),m),M=1048576;
const keys=(o,ks,m)=>ok(u.object(o)&&u.same(Object.keys(o).sort(),ks.slice().sort()),m);
ok(decoded.all_member_hashes_checked===true&&decoded.source_completion_accepted===false,"Decoded candidate envelope");
for(const[k,p]of Object.entries(EXPECTED))u.checked(bytes(refs[k]),p,1<<20);
const P=parse(refs.pins),S=parse(refs.seeds),T=parse(refs.targets),Q=parse(refs.schedule),C=parse(refs.contract),inputPin=EXPECTED.pins,B=decoded.bundle;
const NAMES=["exceptional30","exceptional91"],ROLES=["H7_ADAPTIVE_PURE","H7_ADAPTIVE_PURE"],
 COUNTS=[113,336],RAW=[113,6441],WINS=[0,0],IMPORTS=[3,11],CAPS=[1027,1035],
 VALUES=[30,32,34,90],X4=[0,1,60,120],O4=[4,31,33,62],
 bases=[[0,1,30,60,91,120],[0,1,60,91,120]],
 befores=[[4,20,31,33,62,90],[4,20,30,31,33,62]],
 walls={prepare:120,finalize:60,exceptional30:210,exceptional91:210};
eq(T.family_values,VALUES,"Literal four book labels");eq(T.actual_X4,X4,"Actual X4");eq(T.actual_O4,O4,"Actual O4");
ok(T.format==="EXCEPTIONAL-H5-ADAPTIVE4-TARGETS-V1"&&S.format==="EXCEPTIONAL-H5-ADAPTIVE4-PROPOSALS-V1"&&Q.format==="EXCEPTIONAL-H5-ADAPTIVE4-PILOT-SCHEDULE-V1","Pinned formats");
for(const v of[T,S,Q])ok(v.candidate_only===true&&v.complete_source===false,"No inherited source completion");
ok(T.O6===20&&T.rank_semantics==="actual_free_cells"&&T.start_free_cells===113&&T.old_validity_inherited===false,"Actual histories and rank");
ok(T.prior_forced_child_count===113&&T.prior_forced_children_not_in_current_query_domain===true&&T.deeper6327_alternative_not_in_current_query_domain===true,"Separate prior and deeper alternatives");
ok(S.source_rows===14&&S.deduplicated_rows===14&&S.old_validity_inherited===false&&S.saved_selectors_used===false,"Imports are proposals only");
ok(Q.one_active_frame===true&&Q.scheduling_only===true&&Q.no_imported_Coverage===true&&Q.all_selected_targets_remain_eligible===true&&Q.query_scope_from_prior_candidates===false,"Scheduling only");
ok(C.format==="EXCEPTIONAL-H5-ADAPTIVE4-DISCOVERY-CONTRACT-V1"&&C.candidate_only===true&&C.complete_source===false,"Producer contract");
eq(C.frames.map(f=>f.selected),COUNTS,"Contract targets");eq(C.frames.map(f=>f.raw),RAW,"Contract raw");eq(C.bounds.support_caps,CAPS,"Contract caps");
eq(P.scope.selected_by_frame,COUNTS,"Input targets");ok(P.scope.distinct_targets===449&&P.scope.callback_histories===452&&P.scope.literal_books===4&&P.scope.global_mask_hints===1934,"Input scope");
const BOARD=Array.from({length:125},(_,i)=>i),coords=BOARD.map(p=>[p/25|0,(p/5|0)%5,p%5]),LINES=[],sort=a=>a.slice().sort((a,b)=>a-b);
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const d=coords[z].map((p,j)=>(p-coords[a][j])/4);if(d.some(p=>!Number.isInteger(p)||Math.abs(p)>1))continue;LINES.push(Array.from({length:5},(_,k)=>25*(coords[a][0]+k*d[0])+5*(coords[a][1]+k*d[1])+coords[a][2]+k*d[2]));}
ok(LINES.length===109,"Independent109 lines");
const won=x=>LINES.some(l=>l.every(p=>x.includes(p))),holes=(x,o)=>sort([...new Set(LINES.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))]);
const F=new Set(VALUES),specs=[],projection=[],definitions=[];
for(let fi=0;fi<2;fi++){
 const name=NAMES[fi],target=T.frames[fi],f={name:"exceptional_h5_adaptive4_"+name,base_x:bases[fi],before_o:befores[fi],degree:fi+1,variables:BOARD.filter(p=>![...bases[fi],...befores[fi]].includes(p)),raw:RAW[fi]};
 eq(target.frame,f,"Exact actual exceptional frame");ok(target.name===name&&target.role===ROLES[fi]&&target.raw_X_wins===WINS[fi]&&target.selected_count===COUNTS[fi],"Frame role and count");
 ok(!f.base_x.some(p=>f.before_o.includes(p))&&!won(f.base_x)&&!won(f.before_o),"Legal nonterminal frame");
 const pairs=[],boards=[],selected=[];let winning=0;
 function append(index,cells){const x=sort([...f.base_x,...cells]);ok(index===boards.length,"Actual colex order");boards.push(x);pairs.push(cells);winning+=Number(won(x));if(fi===0||cells.some(p=>[32,34,90].includes(p))){ok(!won(x)&&holes(x,f.before_o).length<=1,"Selected actual board");selected.push(index);}}
 if(f.degree===1){for(let i=0;i<f.variables.length;i++)append(i,[f.variables[i]]);}
 else for(let j=1;j<f.variables.length;j++)for(let i=0;i<j;i++)append(i+j*(j-1)/2,[f.variables[i],f.variables[j]]);
 ok(boards.length===RAW[fi]&&winning===WINS[fi]&&selected.length===COUNTS[fi],"Complete raw/selected geometry");
 eq(target.selected_colex_cells,selected.map(i=>[i,...pairs[i]]),"Literal selected cells");
 const mask=new Uint8Array(Math.ceil(f.raw/8));for(const i of selected)mask[i>>3]|=1<<(i&7);
 eq(target.selection,{mode:"only_pinned_bitset",encoding:"LSB0-COLEX-BITSET-V1",universe:f.raw,...rawMeta(mask),set_bits:selected.length,base64:u.b64encode(mask)},"Exact pinned LSB0 selection and padding");
 const e=S.frames[fi];ok(e.name===name&&e.supports.length===IMPORTS[fi]&&e.origins.length===IMPORTS[fi],"Seed count and origin roster");
 const order=Q.schedules[fi];ok(order.name===name,"Schedule frame");eq(sort(order.index_order),selected,"Every selected target eligible");
 const indexOf=x=>{const p=sort(x.filter(v=>!f.base_x.includes(v)).map(v=>f.variables.indexOf(v)));ok(p.length===f.degree&&p.every((v,i)=>v>=0&&(!i||p[i-1]<v)),"Actual cell index domain");const index=f.degree===1?p[0]:p[0]+p[1]*(p[1]-1)/2;eq(boards[index],sort(x),"Actual index round trip");return index;};
 const selectedSet=new Set(selected),familyAt=i=>fi===0?[30]:sort(pairs[i].filter(p=>[32,34,90].includes(p)));
 specs.push({name,role:ROLES[fi],f,e,selected,selectedSet,selection:target.selection,boards,pairs,indexOf,familyAt,supportCap:CAPS[fi]});
}
const histories=[[30,90,91,0,30,"H5_30_X6_91"],[91,30,32,1,32,"H5_91_X6_32"],[91,30,34,1,34,"H5_91_X6_34"],[90,30,91,1,90,"H5_90_X6_91"]];
for(const[H5,O5,X6,fi,family_value,id]of histories){
 const s=specs[fi],name=s.name,x5=sort([...X4,H5]),o5=sort([...O4,O5]),x6=sort([...x5,X6]);
 ok(!X4.includes(H5)&&!O4.includes(H5)&&!won(x5)&&!x5.includes(O5)&&!O4.includes(O5)&&!won(o5),"Actual H5/O5 history");
 ok(!x5.includes(X6)&&!o5.includes(X6)&&!won(x6)&&!x6.includes(20)&&!o5.includes(20),"Actual X6/O6 history");
 eq(sort([...o5,20]),s.f.before_o,"Actual O6 frame");
 const moves=BOARD.filter(p=>!x6.includes(p)&&!s.f.before_o.includes(p)),children=[];ok(moves.length===113,"Literal113 children");
 for(const move of moves){const x=sort([...x6,move]),index=s.indexOf(x);ok(!won(x)&&s.selectedSet.has(index),"Actual selected callback");children.push({X7:move,frame:name,index});projection.push([family_value,fi,move,index]);}
 definitions.push({H5,O5,O6:20,X6,after_O6:s.f.before_o,before_O6:o5,children,family_value,frame:name,id,x6});
}
eq(T.books,definitions,"Exact four actual book histories");eq(T.interfaces,projection,"Exact452 callback projection");
ok(projection.length===452&&new Set(projection.map(([,fi,,i])=>fi+":"+i)).size===449&&T.book_bindings===452&&T.shared_target_count===449,"Distinct449 and literal452 census");
const priorX=[0,1,34,60,91,120],priorO=[4,30,31,32,33,62],prior=BOARD.filter(p=>!priorX.includes(p)&&!priorO.includes(p)).map(X6=>({X6,before_o:priorO,h5_90_X6_91_same_actual_board:X6===90,status:"UNKNOWN",x:sort([...priorX,X6])}));
ok(prior.length===113,"Earlier113 domain");eq(T.prior_forced_children,prior,"Earlier forced branch remains separate");
const members=B.members,files=Object.keys(members),plans=[["prepare",1],...([1,2].flatMap(p=>NAMES.map(n=>[n,p]))),["finalize",1]],
 allowed=new Set(["source.json","build.json","driver_report.json","route_candidates.json",...plans.map(([n,p])=>n+"-"+p+".log")]),
 required=["inputs.json","candidates.json","state.json","report.json"];
for(const name of NAMES)for(const file of[...required,"positive.jsonl","attempts.jsonl","public_check_unknown.jsonl"])allowed.add(name+"/"+file);
ok(allowed.size===24&&files.length<=24&&files.every(n=>allowed.has(n)),"Exact24-member output roster");
const caps={"inputs.json":8192,"state.json":8192,"report.json":8192,"candidates.json":524288,"positive.jsonl":1048576,"attempts.jsonl":524288,"public_check_unknown.jsonl":32768,"build.json":8192,"route_candidates.json":2097152,"source.json":65536,"driver_report.json":65536};
for(const name of files){const cap=name.endsWith(".log")?131072:caps[name.split("/").at(-1)];ok(Number.isInteger(cap)&&members[name].bytes<=cap,"Producer member cap");}
ok(B.member_bytes<=7331840,"Prospective raw cap sum");
function raw(name){ok(Object.hasOwn(members,name),"Missing "+name);const p=members[name];return p.base64===""?new Uint8Array(0):u.b64decode(p.base64);}
const json=name=>parse(u.utf8decode(raw(name))),source=json("source.json"),driver=json("driver_report.json");
eq(source,B.source,"Source file");eq(source.inputs,inputPin,"Source input pin");ok(source.candidate_only===true&&source.complete_source===false,"Source scope");
ok(["run_id","run_attempt","head_sha","workflow_path"].every(k=>source[k]===observed[k]),"Observed source fields");
ok(driver.format==="COMPANION-DISCOVERY-DRIVER-V1"&&driver.candidate_only===true&&driver.complete_source===false,"Driver scope");
eq(driver.source,source,"Driver source");eq(driver.plan,plans,"Six-process plan");
ok(Array.isArray(driver.processes)&&driver.processes.length<=6,"Process count");
for(let i=0;i<driver.processes.length;i++){const p=driver.processes[i];eq([p.task,p.pass],plans[i],"Exact process order");ok(p.wall_cap_seconds===walls[p.task]&&p.rss_cap_kib===(p.task==="prepare"?393216:245760)&&typeof p.all_children_stopped==="boolean","Process limits and reap");ok(Number.isFinite(p.seconds)&&p.seconds>=0&&Number.isFinite(p.peak_process_group_rss_kib)&&p.peak_process_group_rss_kib>=0,"Measured process metrics");}
eq(B.all_children_stopped,driver.processes.every(p=>p.all_children_stopped),"Reap accounting");
const normal=observed.status==="completed"&&observed.conclusion==="success"&&driver.error===null&&driver.processes.length===6&&driver.processes.every(p=>p.returncode===0&&p.stop_reason===null&&p.all_children_stopped);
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
function actualRow(row,s,index){ok(Number.isInteger(index)&&index>=0&&index<s.f.raw,"Actual colex index");const x=s.boards[index],q=row[0].filter(p=>!s.f.before_o.includes(p));ok(q.length===1&&!x.includes(q[0])&&!won(x),"Actual reply/earlier terminal");for(const p of s.pairs[index]){const ij=coords[p].filter((_,a)=>a!==row[1]);ok(!(row[2][coords[p][row[1]]]&(1<<(5*ij[0]+ij[1]))),"Every variable cell excludes reserved masks");}const hs=holes(x,s.f.before_o);ok(!hs.length||hs.length===1&&hs[0]===q[0],"Actual forced reply");return[q[0],row.slice(1)];}
const current={},summary=[],absent=[],sharedUnknown={};let allReplayed=true,finalSnapshotsCurrent=true,retained=0,sharedCovered=0,sharedMissing=0,totalAttempts=0;
for(let fi=0;fi<2;fi++){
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
 ok(report.import_slice_seconds===45&&report.frame_deadline_seconds===170&&report.public_check_cap_seconds===3&&report.support_cap===supportCap&&report.global_local_mask_count===1934&&report.query_cap_per_frame_pass===512&&report.attempt_history_cap===1024,"Exact shared limits");
 ok(report.import_cursor===state.import_cursor&&report.import_rows===inputRows.length&&report.import_complete===(state.import_cursor===inputRows.length)&&typeof report.budget_stopped==="boolean"&&typeof report.journal_replayed==="boolean","Replay/import metadata");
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
 summary.push({name,role,raw:f.raw,selected:selected.length,covered:coverage,unknown:missing.length,unknown_bitset:bp,supports:rows.length,pass:report.pass,budget_stopped:report.budget_stopped,journal_replayed:report.journal_replayed,queries_this_pass:report.queries_this_pass,import_cursor:state.import_cursor,import_rows:inputRows.length,import_complete:report.import_complete,queried_family_values_total:report.queried_family_values_total});
}
ok(sharedCovered+sharedMissing===449&&retained<=2062,"Shared exact target partition");
const bookResults=[],completeBooks=[];let callbackCovered=0,callbackMissing=0;
for(const definition of definitions){
 const s=specs[NAMES.indexOf(definition.frame)],name=s.name,book={},unknown=[];
 for(const child of definition.children){const token=current[name]?current[name].values[child.index]:0;if(token){book[String(child.X7)]=actualRow(current[name].rows[token-1],s,child.index);callbackCovered++;}else{unknown.push(child.X7);callbackMissing++;}}
 const complete=unknown.length===0;if(complete)completeBooks.push(definition.id);
 bookResults.push({id:definition.id,family_value:definition.family_value,H5:definition.H5,O5:definition.O5,X6:definition.X6,before_O6:definition.before_O6,O6:20,x:definition.x6,o:s.f.before_o,frame:name,book,unknown,selected_target_count:113,candidate_covered:Object.keys(book).length,all113_selected_leaves_have_candidates:complete,ordinary_strategy_claimed:false});
}
ok(callbackCovered+callbackMissing===452,"Literal callback partition");
const expectedRoute={format:"EXCEPTIONAL-H5-ADAPTIVE4-ROUTE-CANDIDATES-V1",candidate_only:true,complete_source:false,family_values:VALUES,literal_books:4,book_bindings:452,shared_target_count:449,callback_candidate_covered:callbackCovered,callback_unknown:callbackMissing,shared_candidate_covered:sharedCovered,shared_unknown:sharedUnknown,absent_frames:absent,complete_book_ids:completeBooks,books:bookResults,ordinary_finite_book_materialized:false,ordinary_strategy_claimed:false,rank_semantics:"actual_free_cells",start_free_cells:113,inputs:inputPin,saved_selectors_used:false,current_seeds:EXPECTED.seeds,current_targets:EXPECTED.targets,current_schedule:EXPECTED.schedule,ordinary_opening_complete:false,prior_forced_child_count:113,prior_forced_children_separate:true,deeper6327_alternative_separate:true,complete_local_H6_controller:false,concrete_Lean_instance:false};
const routePresent=Object.hasOwn(members,"route_candidates.json");
if(routePresent)eq(json("route_candidates.json"),expectedRoute,"Exact four-book current-only assembly");
else ok(!normal,"Normal final assembly missing");
return{format:"EXCEPTIONAL-H5-ADAPTIVE4-DISCOVERY-RECOVERY-V1",status:normal&&finalSnapshotsCurrent?"RECOVERED_CANDIDATES_ONLY":"RECOVERED_DIAGNOSTICS_ONLY",candidate_only:true,complete_source:false,observed_source:observed,source_binding:decoded.source_binding,original_log:decoded.original_log,inputs:inputPin,files:files.length,member_bytes:B.member_bytes,all_member_hashes_checked:true,all_managed_processes_normal:normal,all_final_frame_snapshots_from_second_pass:finalSnapshotsCurrent,all_present_producer_reports_claim_journal_replay:allReplayed,all_present_journals_structurally_checked:allJournalsStructurallyChecked,journal_admissions_reexecuted_by_consumer:false,literal_books:4,shared_selected_targets:449,book_bindings:452,shared_candidate_covered:sharedCovered,shared_unknown:sharedMissing,callback_candidate_covered:callbackCovered,callback_unknown:callbackMissing,retained_support_rows:retained,current_attempt_events:totalAttempts,complete_book_ids:completeBooks,complete_candidate_books:normal&&finalSnapshotsCurrent&&routePresent?completeBooks.length:0,absent_frames:absent,route_original_present:routePresent,route_metadata_fully_checked:routePresent,frames:summary,input_proposal_rows:14,global_mask_hints:1934,rank_semantics:"actual_free_cells",start_free_cells:113,prior_forced_child_count:113,prior_forced_children_separate:true,deeper6327_alternative_separate:true,input_seed_selectors_used_as_current_coverage:false,all_local_games_freshly_replayed_by_consumer:false,matching_coverage_adopted_as_source_validity:false,ordinary_finite_book_materialized:false,ordinary_strategy_claimed:false,maximum_handoff_round_claimed:false,ordinary_opening_complete:false,complete_local_H6_controller:false,concrete_Lean_instance:false};
}
