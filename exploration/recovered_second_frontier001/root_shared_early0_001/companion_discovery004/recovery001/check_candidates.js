function checkCompanion004Candidates(decoded,u,observed){
"use strict";
const M=1024*1024,{ok,same}=u;
const E={run_id:49073125370,job_id:150951024937,head_sha:"d60ec60501b36771e8068eb01fd866631faa61f0",run_attempt:1,workflow_path:".github/workflows/companion_discovery004.yml"};
const P="exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery004",OUT=P+"/runs/actions-49073125370-1";
const INPUT={bytes:11789,sha256:"ec22396d58c42a45485daa818d67ac1eec0e547722f7ee3cdfd45058ab743f0e"};
const keys=(o,k,label)=>ok(u.object(o)&&same(Object.keys(o).sort(),k.slice().sort()),label);
const integer=(n,lo,hi,label)=>ok(Number.isSafeInteger(n)&&n>=lo&&n<=hi,label);
const scope=(o,label)=>ok(u.object(o)&&o.candidate_only===true&&o.complete_source===false,label);
for(const[k,v]of Object.entries(E))ok(observed[k]===v,"Exact original source "+k);
ok(observed.status==="completed"&&["success","failure","cancelled","timed_out","action_required","neutral","skipped","stale"].includes(observed.conclusion),"Completed original job");
ok(decoded.all_member_hashes_checked===true&&decoded.source_completion_accepted===false,"Frozen transport result");
const b=decoded.bundle;
ok(b.format==="COMPANION-DISCOVERY-BUNDLE-V1"&&b.output===OUT&&b.ordinary_opening_complete===false,"Exact bundle domain");scope(b,"Bundle scope");
const source={run_id:E.run_id,run_attempt:1,head_sha:E.head_sha,workflow_path:E.workflow_path,inputs:INPUT,candidate_only:true,complete_source:false};
ok(same(b.source,source),"Exact producer source");
const required=["build.json","source.json","driver_report.json","prepare-1.log","h9-1.log","h9-2.log","h9-3.log","h9/inputs.json","h9/candidates.json","h9/state.json","h9/report.json","partial_child.json","finite_candidates.json"];
const allowed=new Set([...required,"h9/positive.jsonl","h9/attempts.jsonl","h9/public_check_unknown.jsonl"]);
ok(u.object(b.members)&&Object.keys(b.members).length<=16,"Bounded original member set");
const raw={},pins={};let total=0;
for(const[name,p]of Object.entries(b.members)){
 ok(allowed.has(name),"Known004 member");u.pinShape(p,2*M);
 const bytes=u.b64decode(p.base64);ok(u.b64encode(bytes)===p.base64,"Canonical member bytes");u.checked(bytes,p,2*M);total+=bytes.length;ok(total<=8*M,"Member total");
 pins[name]=u.rawMeta(bytes);if(name.endsWith(".json"))raw[name]=u.parse(u.utf8decode(bytes));
 if(name.endsWith(".log"))ok(bytes.length<=256*1024,"Managed log cap");
}
ok(total===b.member_bytes&&same(b.skipped_files,decoded.header.skipped_files)&&decoded.header.members===Object.keys(b.members).length,"Exact member accounting");
ok(Array.isArray(b.skipped_files)&&b.skipped_files.every(n=>typeof n==="string"&&(allowed.has(n)||(n.endsWith(".next")&&allowed.has(n.slice(0,-5))))),"Known skipped files");
for(const name of ["build.json","source.json","driver_report.json","h9/inputs.json","h9/candidates.json","h9/report.json","partial_child.json","finite_candidates.json"])if(raw[name])scope(raw[name],"Candidate scope "+name);
if(raw["source.json"])ok(same(raw["source.json"],source),"Exact source.json");
const result={format:"COMPANION-DISCOVERY004-CANDIDATE-CONSUMER-V1",candidate_only:true,source:E,source_job_success:observed.conclusion==="success",member_pins:pins,source_completion_accepted:false,ordinary_opening_complete:false,concrete_Lean_instance:false,native_or_public_certificate_replay:false};
const missing=required.filter(n=>!Object.hasOwn(b.members,n));
if(missing.length||b.skipped_files.length)return {...result,classification:"diagnostic_partial",complete_candidate_book:false,structurally_complete_book:false,missing_members:missing,skipped_files:b.skipped_files,reason:"Original output is incomplete; no complete candidate result adopted."};

const driver=raw["driver_report.json"],build=raw["build.json"];
keys(driver,["format","candidate_only","complete_source","source","processes","error","plan"],"Driver keys");
ok(driver.format==="COMPANION-DISCOVERY-DRIVER-V1"&&same(driver.source,source),"Driver source");
const PLAN=[["prepare",1],["h9",1],["h9",2],["h9",3]];
ok(same(driver.plan,PLAN)&&Array.isArray(driver.processes)&&driver.processes.length<=4,"Exact phase plan");
let clean=observed.conclusion==="success"&&driver.error===null&&driver.processes.length===4;
if(driver.error!==null){keys(driver.error,["type","message"],"Driver error");ok(typeof driver.error.type==="string"&&typeof driver.error.message==="string"&&Array.from(driver.error.message).length<=500,"Bounded error");}
for(let i=0;i<driver.processes.length;i++){
 const r=driver.processes[i];keys(r,["task","pass","returncode","stop_reason","all_children_stopped","seconds","peak_process_group_rss_kib","wall_cap_seconds","rss_cap_kib"],"Phase keys");
 ok(same([r.task,r.pass],PLAN[i])&&r.wall_cap_seconds===(i===0?120:210)&&r.rss_cap_kib===(i===0?393216:245760),"Exact phase limits/order");
 integer(r.returncode,-2147483648,2147483647,"Return code");integer(r.peak_process_group_rss_kib,0,Number.MAX_SAFE_INTEGER,"RSS");
 ok(typeof r.all_children_stopped==="boolean"&&typeof r.seconds==="number"&&Number.isFinite(r.seconds)&&r.seconds>=0,"Phase metrics");
 ok(r.stop_reason===null||["process_wall_cap","process_group_rss_cap","process_log_cap"].includes(r.stop_reason),"Stop reason");
 if(!r.all_children_stopped)ok(i===driver.processes.length-1,"No phase after unreaped group");
 clean=clean&&r.returncode===0&&r.stop_reason===null&&r.all_children_stopped&&r.seconds<=r.wall_cap_seconds+10&&r.peak_process_group_rss_kib<=r.rss_cap_kib;
}
ok(b.all_children_stopped===driver.processes.every(r=>r.all_children_stopped),"Exact child-stop accounting");
keys(build,["candidate_only","complete_source","inputs","compiled"],"Build keys");ok(same(build.inputs,INPUT),"Build input pin");
const C="exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/candidate/";
keys(build.compiled,[C+"build/recovered_early124_coverage.so",C+"engine/build/native_finder.so"],"Compiled paths");
for(const pin of Object.values(build.compiled)){u.pinShape(pin,64*M);ok(pin.bytes>0,"Nonempty compiled library");}
const BOARD=Array.from({length:125},(_,i)=>i),X=[0,1,20,34,60,90,100,120],O=[4,30,31,32,33,40,62,91],V=BOARD.filter(p=>!X.includes(p)&&!O.includes(p)),I=Array.from({length:109},(_,i)=>i);
const F={name:"force30_4022_counter32_block40_h9",base_x:X,before_o:O,degree:1,variables:V,raw:109};
const PB=[0,1,60,90,120],PO=[4,30,31,33,62,91],PX=[0,1,20,60,90,100,120],P7=PO.concat(32).sort((a,b)=>a-b);
const PF={name:"force30_free_o7",base_x:PB,before_o:PO,degree:2,variables:BOARD.filter(p=>!PB.includes(p)&&!PO.includes(p)),raw:6441};
const identity=raw["h9/inputs.json"],state=raw["h9/state.json"];
keys(identity,["candidate_only","complete_source","frame","fixed_reply","inputs","target_indices","import_pool_sha256"],"Input lease keys");
ok(same(identity.frame,F)&&identity.fixed_reply===null&&same(identity.inputs,INPUT)&&same(identity.target_indices,I)&&identity.import_pool_sha256==="3127e700f5fb426c3348b6039efe446ea00bc6d139ef42eb1b34fa602846438a","Exact H9 lease");
keys(state,["identity","import_cursor"],"State keys");ok(same(state.identity,identity),"Exact state lease");integer(state.import_cursor,0,90,"Import cursor");
const table=raw["h9/candidates.json"],report=raw["h9/report.json"];
keys(table,["format","candidate_only","complete_source","frame","fixed_reply","supports","target_count","target_indices","domain_coverage","candidate_covered_targets","unknown_indices","inputs","saved_selectors_used"],"Candidate keys");
ok(table.format==="COMPANION-PURE-CANDIDATES-V1"&&same(table.frame,F)&&table.fixed_reply===null&&table.target_count===109&&same(table.target_indices,I)&&same(table.inputs,INPUT)&&table.saved_selectors_used===false,"Exact H9 candidate domain");
const unknown=table.unknown_indices;ok(Array.isArray(unknown)&&unknown.every((i,n)=>Number.isSafeInteger(i)&&i>=0&&i<109&&(!n||unknown[n-1]<i)),"Sorted unknown indices");
const covered=109-unknown.length;ok(table.candidate_covered_targets===covered&&same(table.domain_coverage,{raw:109,required:109,covered}),"Exact candidate accounting");
ok(Array.isArray(table.supports)&&table.supports.length<=covered,"Bounded retained rows");
const rowKeys=new Set(),flat=c=>Array.isArray(c)&&c.length===2&&Number.isInteger(c[0])&&c[0]>=0&&c[0]<3&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(h=>Number.isInteger(h)&&h>=0&&h<33554432);
function occupied(row,p){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],a=[0,1,2].filter(x=>x!==row[1]).concat(row[1]),z=xyz[a[0]]*25+xyz[a[1]]*5+xyz[a[2]];return !!(row[2][z%5]&(1<<Math.floor(z/5)));}
for(const row of table.supports){
 ok(Array.isArray(row)&&row.length===3&&Array.isArray(row[0])&&row[0].length===9&&flat(row.slice(1)),"Flat support shape");
 ok(row[0].every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(!i||row[0][i-1]<p))&&O.every(p=>row[0].includes(p))&&X.every(p=>!row[0].includes(p)),"Exact final O9");
 ok(X.concat(row[0]).every(p=>!occupied(row,p)),"Fixed occupied support cells excluded");
 const key=u.encoded(row);ok(!rowKeys.has(key),"Unique retained rows");rowKeys.add(key);
}

keys(report,["candidate_only","complete_source","pass","target_count","candidate_covered_targets","all_targets_have_candidates","unknown","parent_root_index","unknown_leaf_indices","journal_replayed","raw","excluded_actual_x_wins","fixed_reply_illegal_indices_excluded","retained_originals","queries_this_pass","positive_queries_this_pass","rejected_actual_proposals","public_check_unknowns","import_slice_seconds","public_check_cap_seconds","import_cursor","import_rows","budget_stopped","seconds","statistics"],"Report keys");
integer(report.pass,1,3,"Pass");integer(report.queries_this_pass,0,128,"Queries");integer(report.positive_queries_this_pass,0,report.queries_this_pass+1,"Positive queries");
ok(report.budget_stopped||report.positive_queries_this_pass<=report.queries_this_pass,"Completed query accounting");
for(const k of ["rejected_actual_proposals","public_check_unknowns"])integer(report[k],0,100000,"Bounded report count "+k);
ok(report.target_count===109&&report.candidate_covered_targets===covered&&report.all_targets_have_candidates===(covered===109)&&report.unknown===unknown.length&&report.parent_root_index===4022&&same(report.unknown_leaf_indices,unknown),"Report candidate accounting");
ok(report.raw===109&&report.excluded_actual_x_wins===0&&report.fixed_reply_illegal_indices_excluded===0&&report.retained_originals===table.supports.length&&report.import_rows===90&&report.import_cursor===state.import_cursor&&report.import_slice_seconds===30&&report.public_check_cap_seconds===3,"Report fixed contract");
ok(typeof report.journal_replayed==="boolean"&&typeof report.budget_stopped==="boolean"&&typeof report.seconds==="number"&&Number.isFinite(report.seconds)&&report.seconds>=0,"Report status");
keys(report.statistics,["probes","committed_originals","Hall_rows","fallback_matchings","fresh_native_witnesses","fresh_public_witnesses"],"Statistics keys");
for(const n of Object.values(report.statistics))integer(n,0,1000000000,"Bounded statistic");
const stats=report.statistics;ok(stats.committed_originals===table.supports.length&&stats.fresh_public_witnesses>=table.supports.length&&stats.fresh_native_witnesses>=stats.fresh_public_witnesses&&stats.probes>=stats.fresh_native_witnesses,"Admission accounting");
clean=clean&&report.pass===3&&report.journal_replayed;
const partial=raw["partial_child.json"],finite=raw["finite_candidates.json"];
keys(partial,["format","candidate_only","complete_source","root_index","reply_chain","h9_frame","node"],"Partial child keys");
ok(partial.format==="FORCE30-4022-H8-CHILD-CANDIDATES-V1"&&partial.root_index===4022&&same(partial.reply_chain,[32,40])&&same(partial.h9_frame,F),"Child exact domain");
const child=partial.node;keys(child,["x","o","book","unknown"],"Child node keys");
const unknownCells=unknown.map(i=>V[i]),coveredCells=V.filter((_,i)=>!unknown.includes(i));
ok(same(child.x,X)&&same(child.o,O)&&same(child.unknown,unknownCells),"Exact child board and missing cells");
keys(child.book,coveredCells.map(String),"Exact covered child keys");
for(const cell of coveredCells){
 const leaf=child.book[cell];ok(Array.isArray(leaf)&&leaf.length===2&&Number.isInteger(leaf[0])&&V.includes(leaf[0])&&leaf[0]!==cell&&flat(leaf[1]),"Legal flat child leaf");
 const row=[O.concat(leaf[0]).sort((a,b)=>a-b),...leaf[1]];
 ok(rowKeys.has(u.encoded(row))&&!occupied(row,cell),"Leaf is an exact retained support on its actual X9 board");
}
keys(finite,["format","candidate_only","complete_source","frame","target_indices","entries","unknown_indices","unknown_X9_cells","adoption"],"Finite keys");
ok(finite.format==="FORCE30-FREE-O7-FINITE-CANDIDATES-V1"&&same(finite.frame,PF)&&same(finite.target_indices,[4022])&&same(finite.unknown_X9_cells,unknownCells),"Finite exact frame/missing cells");
ok(finite.adoption==="Proposals only. Every flat leaf and actual OWIN edge needs the cold source walker.","Candidate adoption boundary");
const bookComplete=unknown.length===0;ok(Array.isArray(finite.entries)&&finite.entries.length===(bookComplete?1:0)&&same(finite.unknown_indices,bookComplete?[]:[4022]),"Complete versus partial finite entry");
if(bookComplete){
 const entry=finite.entries[0];keys(entry,["index","reply","node"],"Finite entry keys");ok(entry.index===4022&&entry.reply===32,"Exact parent entry");
 const top=entry.node;keys(top,["x","o","book","unknown"],"Top node keys");
 const legal=BOARD.filter(v=>!PX.includes(v)&&!P7.includes(v));
 ok(legal.length===111&&same(top.x,PX)&&same(top.o,P7)&&same(top.unknown,[]),"Exact top board");keys(top.book,legal.map(String),"Every top move");
 for(const cell of legal)ok(same(top.book[cell],cell===34?[40,child]:[34,"OWIN"]),"Exact top continuation "+cell);
 const lines=[];for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){const d=[a,b,c];if(d.find(v=>v)!==1)continue;for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)if([x,y,z].every((v,i)=>v+4*d[i]>=0&&v+4*d[i]<5))lines.push(Array.from({length:5},(_,k)=>(x+k*a)*25+(y+k*b)*5+z+k*c));}
 ok(lines.length===109,"Exact winning geometry");const won=x=>lines.some(l=>l.every(p=>x.includes(p)));
 ok(legal.every(p=>!won(PX.concat(p)))&&V.every(p=>!won(X.concat(p)))&&won(P7.concat(34)),"Actual X-before-O and OWIN geometry");
}
return {...result,classification:clean&&bookComplete?"complete_candidate_book":"diagnostic_partial",complete_candidate_book:clean&&bookComplete,structurally_complete_book:bookComplete,clean_original_execution:clean,missing_members:[],skipped_files:[],covered_H9_leaves:covered,unknown_H9_indices:unknown,unknown_X9_cells:unknownCells,retained_supports:table.supports.length,parent_unknown_indices:bookComplete?[]:[4022],finite_geometry:bookComplete?{roots:1,nodes:2,callbacks:220,terminals:219,pure_terminals:109,actual_OWIN_terminals:110,max_remaining:2}:null,reason:clean?(bookComplete?"Complete proposed book; cold source replay still required.":"Unresolved child leaves remain."):"Original execution was not completely successful; data remain diagnostic."};
}
