function consumeCompanion011(decoded,observed,seedRaw,pinsRaw,u) {
"use strict";
const ok=u.ok,M=1024*1024,B=decoded.bundle;
ok(decoded.all_member_hashes_checked===true&&decoded.source_completion_accepted===false,"Decoded candidate envelope");
u.checked(u.bytes(seedRaw),{bytes:267074,sha256:"297b1f80df2c58478a4a7bcd6e47548762d4bde832a3d84ffcb8c68c0a6a4a5a"},2*M);
u.checked(u.bytes(pinsRaw),{bytes:117125,sha256:"ff9db63e665bdaec06a4f6518251e6217c432136a8046cb1acd711a57332dca5"},M);
const seed=u.parse(seedRaw),pins=u.parse(pinsRaw),inputPin=u.rawMeta(u.bytes(pinsRaw)),seedPin=u.rawMeta(u.bytes(seedRaw));
const same=(a,b,m)=>ok(u.same(a,b),m),members=B.members,files=Object.keys(members),plans=[["prepare",1],...Array.from({length:2},(_,p)=>Array.from({length:4},(_,i)=>["shard"+i,p+1])).flat(),["finalize",1]];
const names=seed.entries.map(e=>"forced_"+e.H7_index),allowed=new Set(["source.json","build.json","driver_report.json","finite_candidates.json","preserved_finite_candidates.json",...plans.map(([n,p])=>n+"-"+p+".log")]);
for(const n of names)for(const f of ["inputs.json","positive.jsonl","attempts.jsonl","public_check_unknown.jsonl","partial_child.json","candidates.json","state.json","report.json"])allowed.add(n+"/"+f);
ok(files.every(n=>allowed.has(n)),"Output roster");
const caps={"inputs.json":2048,"state.json":2048,"report.json":4096,"candidates.json":16384,"partial_child.json":16384,"positive.jsonl":131072,"attempts.jsonl":262144,"public_check_unknown.jsonl":32768,"build.json":8192,"finite_candidates.json":1048576,"preserved_finite_candidates.json":65536,"source.json":65536,"driver_report.json":65536};
for(const name of files){const base=name.split("/").at(-1),cap=name.endsWith(".log")?131072:caps[base];ok(Number.isInteger(cap)&&members[name].bytes<=cap,"Producer file bound");}

function raw(name){ok(Object.hasOwn(members,name),"Missing "+name);return members[name].base64===""?new Uint8Array(0):u.b64decode(members[name].base64);}
function json(name){return u.parse(u.utf8decode(raw(name)));}
const source=json("source.json"),driver=json("driver_report.json");
same(source,B.source,"Source file");same(source.inputs,inputPin,"Inputs");
ok(driver.format==="COMPANION-DISCOVERY-DRIVER-V1"&&driver.candidate_only===true&&driver.complete_source===false,"Driver scope");
same(driver.source,source,"Driver source");same(driver.plan,plans,"Exact process plan");
ok(Array.isArray(driver.processes)&&driver.processes.length<=10,"Process bound");
for(let i=0;i<driver.processes.length;i++){
 const p=driver.processes[i];same([p.task,p.pass],plans[i],"Process order");
 ok(p.wall_cap_seconds===(p.task==="prepare"?120:p.task==="finalize"?30:210),"Wall cap");
 ok(p.rss_cap_kib===(p.task==="prepare"?393216:245760)&&typeof p.all_children_stopped==="boolean","RSS/reap contract");
}
same(B.all_children_stopped,driver.processes.every(p=>p.all_children_stopped),"Reap accounting");
const normal=observed.conclusion==="success"&&driver.error===null&&driver.processes.length===10&&driver.processes.every(p=>p.returncode===0&&p.stop_reason===null&&p.all_children_stopped);
ok(Array.isArray(B.skipped_files),"Skipped list");if(normal)same(B.skipped_files,[],"Normal complete export");

if(normal){for(const [n,p]of plans)ok(Object.hasOwn(members,n+"-"+p+".log"),"Managed log present");ok(Object.hasOwn(members,"build.json"),"Build receipt");}
ok(B.skipped_files.every(n=>typeof n==="string"&&(allowed.has(n)||n.endsWith(".next")&&allowed.has(n.slice(0,-5)))),"Skipped roster");
const pop=n=>{let k=0;for(;n;n&=n-1)k++;return k;};
function cmp(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const z=cmp(a[i],b[i]);if(z)return z;}return a.length-b.length;}return a-b;}
function rowShape(row,f){
 ok(Array.isArray(row)&&row.length===3,"Row shape");const [o,a,h]=row;
 ok(Array.isArray(o)&&o.length===8&&o.every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(!i||o[i-1]<p)),"O8 set");
 ok(f.before_o.every(p=>o.includes(p))&&!o.some(p=>f.base_x.includes(p)),"Actual frame O8");
 ok(Number.isInteger(a)&&a>=0&&a<3&&Array.isArray(h)&&h.length===5&&h.every(m=>Number.isInteger(m)&&m>=0&&m<33554432),"Flat certificate");
 return row;
}
function journal(name,cap){
 if(!Object.hasOwn(members,name))return [];
 const data=raw(name);ok(data.length<=cap,"Journal cap");const s=u.utf8decode(data);
 if(!s.endsWith("\n")&&s.length){ok(!normal,"Truncated normal journal");return null;}
 return s.split("\n").filter(Boolean).map(u.parse);
}
const preservedPin={bytes:41100,sha256:"acde0ae68a7beba1a5a7b1dc422c58bad5b02d8501343816fd0693e27d18769f"};
const knownComplete=[494,897,55798,108053,127881,203837];
const seedComplete=[317,494,897,902,51129,55798,108053,127881,127903,203837];
ok(seed.format==="ALTERNATE30-FORCED52-H8-CANDIDATES-V1"&&seed.candidate_only===true&&seed.complete_source===false,"Seed scope");
ok(seed.entries.length===52&&seed.total_frames===52&&seed.total_targets===5772,"Seed domain");
same(seed.complete_roots,seedComplete,"Seed proposal complete-root census");same(seed.finite_entries,[],"No seed policy adoption");
ok(seed.entries.reduce((n,e)=>n+e.supports.length,0)===1450&&seed.entries.every(e=>e.supports.length<=39),"Seed proposal bounds");
let preserved=null;
if(Object.hasOwn(members,"preserved_finite_candidates.json")){
 const data=raw("preserved_finite_candidates.json");
 u.checked(data,preservedPin,65536);preserved=u.parse(u.utf8decode(data));
 ok(preserved.format==="ALTERNATE30-FORCED-FINITE-CANDIDATES-V1"&&preserved.candidate_only===true&&preserved.complete_source===false,"Preserved candidate scope");
 ok(preserved.saved_selectors_used===false&&preserved.ordinary_opening_complete===false&&preserved.concrete_Lean_instance===false,"Preserved candidate limits");
 const base=[0,1,60,120],before=[4,30,31,33,62,91],variables=Array.from({length:125},(_,i)=>i).filter(i=>!base.includes(i)&&!before.includes(i));
 same(preserved.frame,{name:"alternate30_h7",base_x:base,before_o:before,degree:3,variables,raw:246905},"Preserved broad frame");
 same(preserved.entries.map(e=>e.index),knownComplete,"Exactly six input books");
 same(preserved.target_indices,seed.entries.map(e=>e.H7_index),"Preserved target binding");
 same(preserved.unknown,seed.entries.map(e=>e.H7_index).filter(i=>!knownComplete.includes(i)),"Preserved unknown partition");
 for(const item of preserved.entries){
  const e=seed.entries.find(e=>e.H7_index===item.index),f=e.frame,node=item.node;
  ok(item.reply===e.forced_O7,"Preserved forced reply");
  same(node.x,f.base_x,"Preserved X7");same(node.o,f.before_o,"Preserved O7");same(node.unknown,[],"Complete retained book");
  ok(u.object(node.book),"Preserved book map");same(Object.keys(node.book).sort(),f.variables.map(String).sort(),"111 literal preserved children");
  for(const [xp,pair]of Object.entries(node.book)){
   ok(Array.isArray(pair)&&pair.length===2&&Number.isInteger(pair[0])&&pair[0]>=0&&pair[0]<125,"Preserved leaf shape");
   const [q,cert]=pair;ok(!f.base_x.includes(q)&&!f.before_o.includes(q)&&q!==Number(xp),"Preserved legal O8");
   ok(Array.isArray(cert)&&cert.length===2,"Preserved flat leaf");
   rowShape([[...f.before_o,q].sort((a,b)=>a-b),...cert],f);
  }
 }
}else ok(!normal,"Normal preserved input missing");

const summary=[],accepted=[],unknown=[],absent=[];
let selectedChildren=0,supportsTotal=0,unknownChildren=0;
for(const e of seed.entries){
 const name="forced_"+e.H7_index,f=e.frame,prefix=name+"/",required=["inputs.json","candidates.json","partial_child.json","state.json","report.json"];
 if(!required.every(x=>Object.hasOwn(members,prefix+x))){
  ok(!normal,"Normal missing frame");absent.push(e.H7_index);unknown.push(e.H7_index);unknownChildren+=111;continue;
 }
 const identity=json(prefix+"inputs.json"),table=json(prefix+"candidates.json"),partial=json(prefix+"partial_child.json"),state=json(prefix+"state.json"),report=json(prefix+"report.json");
 const imports=e.supports.map(row=>rowShape(row,f)).sort((a,b)=>a[2].reduce((s,n)=>s+pop(n),0)-b[2].reduce((s,n)=>s+pop(n),0)||cmp(a,b));
 const wanted={candidate_only:true,complete_source:false,frame:f,fixed_reply:null,inputs:inputPin,target_selection:{mode:"all"},target_count:111,seed_file:seedPin,H7_index:e.H7_index,forced_O7:e.forced_O7,import_pool_sha256:u.sha(u.bytes(u.encoded(imports)))};
 same(identity,wanted,"Frame identity");same(state.identity,identity,"State identity");
 ok(Number.isInteger(state.import_cursor)&&state.import_cursor>=0&&state.import_cursor<=imports.length,"Import cursor");
 ok(table.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&partial.format==="ALTERNATE30-FORCED52-PARTIAL-CHILD-V1","Candidate formats");
 for(const z of [table,partial]){ok(z.candidate_only===true&&z.complete_source===false&&z.saved_selectors_used===false,"Candidate scope");same(z.frame,f,"Exact frame");same(z.inputs,inputPin,"Frame inputs");ok(z.H7_index===e.H7_index&&z.forced_O7===e.forced_O7,"Parent binding");}
 same(table.seed_file,seedPin,"Seed pin");same(table.target_selection,{mode:"all"},"All111 children");
 ok(table.target_count===111&&table.fixed_reply===null,"Targets");
 const rows=table.supports.map(row=>rowShape(row,f));ok(rows.length<=111,"Row cap");
 ok(new Set(rows.map(r=>u.encoded(r))).size===rows.length,"Unique rows");
 const values=table.proposal_selector;ok(Array.isArray(values)&&values.length===111&&values.every(v=>Number.isInteger(v)&&v>=0&&v<=rows.length),"Fresh candidate selector");

 const missing=[],book={},bits=new Uint8Array(14);
 for(let i=0;i<111;i++){
  const xp=f.variables[i],token=values[i],x=[...f.base_x,xp];
  if(!token){missing.push(xp);bits[i>>3]|=1<<(i&7);continue;}
  const row=rows[token-1],q=row[0].filter(p=>!f.before_o.includes(p));
  ok(q.length===1&&!x.includes(q[0])&&!f.before_o.includes(q[0]),"Actual O8 reply");
  book[String(xp)]=[q[0],row.slice(1)];
 }
 const coverage=111-missing.length,node={x:f.base_x,o:f.before_o,book,unknown:missing};
 same(partial.node,node,"Literal partial book");
 same(partial.all_children_have_candidates,missing.length===0,"Complete child flag");
 same(table.finite_books_materialized,missing.length===0,"Materialized flag");
 ok(table.candidate_covered_targets===coverage,"Candidate count");
 same(table.domain_coverage,{raw:111,required:111,covered:coverage},"Domain count");
 const bp=u.rawMeta(bits),bit=table.unknown_bitset;
 same(bit,{encoding:"LSB0-COLEX-UNKNOWN-BITSET-V1",universe:111,...bp,set_bits:missing.length,base64:u.b64encode(bits)},"Exact unknown bitset");
 ok(report.candidate_only===true&&report.complete_source===false&&report.frame===name,"Report scope");
 ok(report.target_count===111&&report.raw===111&&report.excluded_actual_x_wins===0,"Report domain");
 ok(report.candidate_covered_targets===coverage&&report.unknown===missing.length&&report.retained_originals===rows.length,"Report counts");
 same(report.all_targets_have_candidates,missing.length===0,"Report completion");
 same(report.finite_books_materialized,missing.length===0,"Report book");
 same(report.unknown_bitset,bp,"Report bitset pin");
 same(report.unknown_sample,values.map((v,i)=>v?null:i).filter(i=>i!==null).slice(0,32),"Report sample");
 same(report.target_selection_sha256,u.sha(u.bytes(u.encoded({mode:"all"}))),"Selection digest");
 ok([1,2].includes(report.pass)&&Number.isInteger(report.queries_this_pass)&&report.queries_this_pass>=0&&report.queries_this_pass<=64,"Query budget");
 ok(report.import_slice_seconds===3&&report.frame_deadline_seconds===10&&report.public_check_cap_seconds===3&&report.support_cap===111&&report.global_local_mask_count===544&&report.query_cap_per_frame_pass===64&&report.attempt_history_cap===128,"Frame budgets");
 ok(report.import_cursor===state.import_cursor&&report.import_rows===imports.length,"Import accounting");
 const fh=u.sha(u.bytes(u.encoded(f))),positive=journal(prefix+"positive.jsonl",128*1024),attempts=journal(prefix+"attempts.jsonl",256*1024),timeouts=journal(prefix+"public_check_unknown.jsonl",32*1024);
 if(positive!==null){
  ok(positive.length<=111,"Positive history bound");
  const rr=new Set();
  for(const e of positive){ok(e.candidate_only===true&&e.public_checked===true&&e.frame_sha256===fh,"Positive scope");rowShape(e.row,f);ok(Number.isInteger(e.witness)&&e.witness>=0&&e.witness<111,"Witness index");same(e.witness_x,[...f.base_x,f.variables[e.witness]].sort((a,b)=>a-b),"Actual witness");ok(Number.isInteger(e.candidate_gain)&&e.candidate_gain>0&&e.candidate_gain<=111,"Positive gain");rr.add(u.encoded(e.row));}
  ok(rows.every(row=>rr.has(u.encoded(row))),"Every retained row was journaled");
 }
 if(attempts!==null){ok(attempts.length<=128,"Attempt history");for(const e of attempts){ok(e.candidate_only===true&&e.frame_sha256===fh&&Number.isInteger(e.index)&&e.index>=0&&e.index<111,"Attempt binding");same(e.x,[...f.base_x,f.variables[e.index]].sort((a,b)=>a-b),"Attempt board");ok(["UNKNOWN","POSITIVE","NO_LEGAL_SINGLE_BLOCK"].includes(e.result)&&[1,2].includes(e.pass),"Attempt outcome");}}
 if(timeouts!==null)for(const e of timeouts)ok(e.candidate_only===true&&e.result==="UNKNOWN"&&e.frame_sha256===fh&&e.reason==="public_check_time_cap","Unknown check");
 if(!missing.length)accepted.push({index:e.H7_index,reply:e.forced_O7,node});else unknown.push(e.H7_index);
 summary.push({H7_index:e.H7_index,covered:coverage,unknown:missing.length,supports:rows.length,pass:report.pass,budget_stopped:report.budget_stopped});
 selectedChildren+=coverage;unknownChildren+=missing.length;supportsTotal+=rows.length;
}

let finite=null;
if(Object.hasOwn(members,"finite_candidates.json")){
 finite=json("finite_candidates.json");
 ok(finite.format==="ALTERNATE30-FORCED-FINITE-CANDIDATES-V1"&&finite.candidate_only===true&&finite.complete_source===false,"Finite candidate scope");
 same(finite.inputs,inputPin,"Finite inputs");
 ok(preserved!==null,"Final assembly requires retained sidecar");
 same(finite.preserved_candidate_file,preservedPin,"Final retained-byte binding");
 same(finite.preserved_candidate_roots,knownComplete,"Final retained roots binding");ok(finite.saved_selectors_used===false&&finite.ordinary_opening_complete===false&&finite.concrete_Lean_instance===false,"Finite limits");
 const base=[0,1,60,120],before=[4,30,31,33,62,91],variables=Array.from({length:125},(_,i)=>i).filter(i=>!base.includes(i)&&!before.includes(i));
 same(finite.frame,{name:"alternate30_h7",base_x:base,before_o:before,degree:3,variables,raw:246905},"Broad finite frame");
 same(finite.target_indices,seed.entries.map(e=>e.H7_index),"Exact52 parents");
 same(finite.entries,accepted,"Only complete literal111-key parents");
 same(finite.unknown,unknown,"Unknown parent partition");same(finite.absent_frames,absent,"Absent frame partition");
}else ok(!normal,"Normal final candidate missing");
ok(selectedChildren+unknownChildren===5772&&accepted.length+unknown.length===52,"Scope partition");
return {format:"COMPANION-DISCOVERY011-RECOVERY-V1",status:normal?"RECOVERED_CANDIDATES_ONLY":"RECOVERED_DIAGNOSTICS_ONLY",candidate_only:true,complete_source:false,
 observed_source:observed,source_binding:decoded.source_binding,original_log:decoded.original_log,inputs:inputPin,
 files:files.length,member_bytes:B.member_bytes,all_member_hashes_checked:true,all_managed_processes_normal:normal,
 H7_targets:52,H8_targets:5772,retained_support_rows:supportsTotal,candidate_covered_H8:selectedChildren,unknown_H8:unknownChildren,
 complete_candidate_parents:accepted.length,unknown_parents:unknown,absent_frames:absent,finite_original_present:finite!==null,
 exact_complete_parent_callbacks:accepted.length*111,frames:summary,
 input_seed_candidate_complete_roots:seedComplete,input_seed_proposal_rows:1450,input_seed_complete_flags_used_as_current_coverage:false,
 preserved_input_file_present:preserved!==null,preserved_input_file:preserved?preservedPin:null,
 preserved_input_candidate_roots:preserved?knownComplete:[],preserved_input_callbacks:preserved?666:0,
 preserved_input_books_used_as_current_coverage:false,all_local_games_freshly_replayed_by_consumer:false,
 matching_coverage_adopted_as_source_validity:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}
