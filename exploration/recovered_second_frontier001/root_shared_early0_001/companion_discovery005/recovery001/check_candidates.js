function checkCompanion005Candidates(decoded,u,refs,observed){
"use strict";
const M=1024*1024,{ok,same}=u;
ok(u.object(refs)&&same(Object.keys(refs),["source_binding"]),"Exact frozen reference set");
u.checked(u.bytes(refs.source_binding),{bytes:541,sha256:"fdf46efc2d35585847d7d28c28089358dabd34c6c2041e4abe1755b1ffa856e5"},4096);
const binding=u.parse(refs.source_binding),E=binding.source;
const P="exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery005",OUT=P+"/runs/actions-"+E.run_id+"-"+E.run_attempt;
const INPUT={"bytes":13296,"sha256":"11e96ce5835980fcded5b6691344a146acbf24b448f28106a9ff90623f78fc4e"},TARGET={bytes:7614,sha256:"c14b9e4cec5610f311f6b3681ece2dfe71d0ce4d0c31aa9b97930ed8fa10f942"},EXCLUDED=[243,317,494,703,748,753,847,897,902,1369,1438,1444,7631,11151,11316,11321,27358,34903,35343,35747,35752,38621,44563,46686,51085,55253,66105,67883,95967,97071,97091,99571,100682,100701,114077,114447,115666,115686,115996,116011,118406,119648,119668,130735,132067,132088,153377,154803,154848,157207,159631,159651,161309,171399,186564,187044,187049,192209,192603,192607,227919,234024,234134,234135],SWITCHED=[7631,11151,11316,11321,66105,153377,154803,154848];
const keys=(o,k,s)=>ok(u.object(o)&&same(Object.keys(o).sort(),k.slice().sort()),s),integer=(n,a,b,s)=>ok(Number.isSafeInteger(n)&&n>=a&&n<=b,s),scope=(o,s)=>ok(u.object(o)&&o.candidate_only===true&&o.complete_source===false,s);
keys(binding,["format","source","inputs","output"],"Binding keys");
ok(binding.format==="COMPANION-DISCOVERY005-RECOVERY-SOURCE-BINDING-V1"&&same(binding.inputs,INPUT)&&binding.output===OUT,"Exact source binding");
keys(E,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Bound source keys");
for(const[k,v]of Object.entries(E))ok(observed[k]===v,"Exact original source "+k);
ok(observed.status==="completed"&&["success","failure","cancelled","timed_out","action_required","neutral","skipped","stale"].includes(observed.conclusion),"Completed original job");
ok(decoded.all_member_hashes_checked===true&&decoded.source_completion_accepted===false,"Frozen decoder handoff");
const b=decoded.bundle;ok(b.format==="COMPANION-DISCOVERY-BUNDLE-V1"&&b.output===OUT&&b.ordinary_opening_complete===false,"Exact bundle domain");scope(b,"Candidate bundle");
const source={run_id:E.run_id,run_attempt:E.run_attempt,head_sha:E.head_sha,workflow_path:E.workflow_path,inputs:INPUT,candidate_only:true,complete_source:false};ok(same(b.source,source),"Exact producer source");
const names=["counter32","counter34"],required=["build.json","source.json","driver_report.json","prepare-1.log","counter34-1.log","counter32-1.log","counter34-2.log","counter32-2.log"];
for(const n of names)for(const f of["inputs.json","state.json","candidates.json","report.json"])required.push(n+"/"+f);
const allowed=new Set(required);for(const n of names)for(const f of["positive.jsonl","attempts.jsonl","public_check_unknown.jsonl"])allowed.add(n+"/"+f);
ok(u.object(b.members)&&Object.keys(b.members).length<=22,"Bounded members");const raw={},pins={};let total=0;
for(const[name,p]of Object.entries(b.members)){ok(allowed.has(name),"Known005 member");u.pinShape(p,2*M);const bytes=u.b64decode(p.base64);ok(u.b64encode(bytes)===p.base64,"Canonical member");u.checked(bytes,p,2*M);total+=bytes.length;ok(total<=8*M,"Member total");pins[name]=u.rawMeta(bytes);if(name.endsWith(".json"))raw[name]=u.parse(u.utf8decode(bytes));if(name.endsWith(".log"))ok(bytes.length<=256*1024,"Log cap");}
ok(total===b.member_bytes&&same(b.skipped_files,decoded.header.skipped_files)&&decoded.header.members===Object.keys(b.members).length,"Member accounting");
ok(Array.isArray(b.skipped_files)&&b.skipped_files.every(n=>typeof n==="string"&&(allowed.has(n)||(n.endsWith(".next")&&allowed.has(n.slice(0,-5))))),"Known skipped files");
const result={format:"COMPANION-DISCOVERY005-CANDIDATE-CONSUMER-V1",candidate_only:true,source:E,source_binding:u.rawMeta(u.bytes(refs.source_binding)),source_job_success:observed.conclusion==="success",member_pins:pins,source_completion_accepted:false,ordinary_opening_complete:false,concrete_Lean_instance:false,native_or_public_certificate_replay:false,finite_books_materialized:false};
const missing=required.filter(n=>!Object.hasOwn(b.members,n));if(missing.length||b.skipped_files.length)return{...result,classification:"diagnostic_partial",complete_candidate_pools:false,missing_members:missing,skipped_files:b.skipped_files};
ok(same(raw["source.json"],source),"Exact source.json");const driver=raw["driver_report.json"],build=raw["build.json"];
scope(driver,"Driver scope");scope(build,"Build scope");keys(driver,["format","candidate_only","complete_source","source","processes","error","plan"],"Driver keys");ok(driver.format==="COMPANION-DISCOVERY-DRIVER-V1"&&same(driver.source,source),"Driver source");
const PLAN=[["prepare",1],["counter34",1],["counter32",1],["counter34",2],["counter32",2]];
ok(same(driver.plan,PLAN)&&Array.isArray(driver.processes)&&driver.processes.length<=5,"Five-phase plan");
let clean=observed.conclusion==="success"&&driver.error===null&&driver.processes.length===5;
if(driver.error!==null){keys(driver.error,["type","message"],"Driver error");ok(typeof driver.error.type==="string"&&typeof driver.error.message==="string"&&Array.from(driver.error.message).length<=500,"Bounded error");}
for(let i=0;i<driver.processes.length;i++){const r=driver.processes[i];keys(r,["task","pass","returncode","stop_reason","all_children_stopped","seconds","peak_process_group_rss_kib","wall_cap_seconds","rss_cap_kib"],"Phase keys");ok(same([r.task,r.pass],PLAN[i])&&r.wall_cap_seconds===(i?210:120)&&r.rss_cap_kib===(i?245760:393216),"Phase order/limits");integer(r.returncode,-2147483648,2147483647,"Returncode");integer(r.peak_process_group_rss_kib,0,Number.MAX_SAFE_INTEGER,"RSS");ok(typeof r.all_children_stopped==="boolean"&&typeof r.seconds==="number"&&Number.isFinite(r.seconds)&&r.seconds>=0,"Phase metrics");ok(r.stop_reason===null||["process_wall_cap","process_group_rss_cap","process_log_cap"].includes(r.stop_reason),"Stop reason");if(!r.all_children_stopped)ok(i===driver.processes.length-1,"No phase after unreaped group");clean=clean&&r.returncode===0&&r.stop_reason===null&&r.all_children_stopped&&r.seconds<=r.wall_cap_seconds+10&&r.peak_process_group_rss_kib<=r.rss_cap_kib;}
ok(b.all_children_stopped===driver.processes.every(r=>r.all_children_stopped),"Child-stop accounting");
keys(build,["candidate_only","complete_source","inputs","compiled"],"Build keys");ok(same(build.inputs,INPUT),"Build inputs");
const C="exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/candidate/";keys(build.compiled,[C+"build/recovered_early124_coverage.so",C+"engine/build/native_finder.so"],"Compiled paths");for(const p of Object.values(build.compiled)){u.pinShape(p,64*M);ok(p.bytes>0,"Compiled nonempty");}
const B=Array.from({length:125},(_,i)=>i),frames={};let totalCovered=0,totalUnknown=0;
const flat=v=>Array.isArray(v)&&v.length===2&&Number.isInteger(v[0])&&v[0]>=0&&v[0]<3&&Array.isArray(v[1])&&v[1].length===5&&v[1].every(h=>Number.isInteger(h)&&h>=0&&h<33554432);
function occupied(row,p){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],a=[0,1,2].filter(x=>x!==row[1]);return !!(row[2][xyz[row[1]]]&(1<<(5*xyz[a[0]]+xyz[a[1]])));}
for(let j=0;j<2;j++){
 const name=names[j],q=j?34:32,other=j?32:34,X=[0,1,other,60,120],O=[4,30,31,33,62,91,q].sort((a,b)=>a-b),V=B.filter(p=>!X.includes(p)&&!O.includes(p));
 const F={name:"alternate30_counter"+q+"_h8",base_x:X,before_o:O,degree:3,variables:V,raw:234136};
 const selection=j?{mode:"only",indices:SWITCHED}:{mode:"all_except",excluded_indices:EXCLUDED},small=new Set(j?SWITCHED:EXCLUDED),selected=i=>j?small.has(i):!small.has(i),targetCount=j?8:234072;
 const imports=j?206:318,importSHA=j?"11e5cadb747e7b4ee3057422e76720df26dbc9c538eaabaf5666472b2164d517":"08d8970db6017c9df93c81f68cbb3ca245878b804ec923df7612917658e05ecc";
 const lease=raw[name+"/inputs.json"],state=raw[name+"/state.json"],table=raw[name+"/candidates.json"],report=raw[name+"/report.json"];
 scope(lease,"Lease scope");scope(table,"Table scope");scope(report,"Report scope");
 keys(lease,["candidate_only","complete_source","frame","fixed_reply","inputs","target_selection","target_count","target_file","import_pool_sha256"],"Lease keys");
 ok(same(lease,{candidate_only:true,complete_source:false,frame:F,fixed_reply:null,inputs:INPUT,target_selection:selection,target_count:targetCount,target_file:TARGET,import_pool_sha256:importSHA}),"Exact compact lease");
 keys(state,["identity","import_cursor"],"State keys");ok(same(state.identity,lease),"State lease");integer(state.import_cursor,0,imports,"Import cursor");
 keys(table,["format","candidate_only","complete_source","frame","fixed_reply","supports","target_count","target_selection","target_file","domain_coverage","candidate_covered_targets","unknown_bitset","inputs","saved_selectors_used","finite_books_materialized"],"Compact table keys");
 ok(table.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&same(table.frame,F)&&table.fixed_reply===null&&table.target_count===targetCount&&same(table.target_selection,selection)&&same(table.target_file,TARGET)&&same(table.inputs,INPUT)&&table.saved_selectors_used===false&&table.finite_books_materialized===false,"Exact compact candidate scope");
 const bits=table.unknown_bitset;keys(bits,["encoding","universe","bytes","sha256","set_bits","base64"],"Unknown bitset keys");
 ok(bits.encoding==="LSB0-COLEX-UNKNOWN-BITSET-V1"&&bits.universe===234136&&bits.bytes===29267&&typeof bits.base64==="string"&&bits.base64.length===39024,"Exact compact bitset allocation bound");
 const data=u.b64decode(bits.base64);ok(u.b64encode(data)===bits.base64,"Canonical bitset");u.checked(data,bits,29267);
 let unknown=0;const sample=[];for(let i=0;i<234136;i++)if(data[i>>3]&(1<<(i&7))){ok(selected(i),"Only selected targets may be unknown");unknown++;if(sample.length<32)sample.push(i);}
 ok(bits.set_bits===unknown,"Exact bit count");const covered=targetCount-unknown;ok(table.candidate_covered_targets===covered,"Selected coverage count");
 keys(table.domain_coverage,["raw","required","covered"],"Domain coverage keys");ok(table.domain_coverage.raw===234136,"Raw count");integer(table.domain_coverage.required,targetCount,234136,"Nonwinning domain count");integer(table.domain_coverage.covered,covered,table.domain_coverage.required,"Domain covered");
 ok(Array.isArray(table.supports)&&table.supports.length<=1536&&table.supports.length<=table.domain_coverage.covered,"Bounded retained rows");
 const unique=new Set();for(const row of table.supports){ok(Array.isArray(row)&&row.length===3&&Array.isArray(row[0])&&row[0].length===8&&flat(row.slice(1)),"Flat row shape");ok(row[0].every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(!i||row[0][i-1]<p))&&O.every(p=>row[0].includes(p))&&X.every(p=>!row[0].includes(p)),"Exact legal final O8");ok(X.concat(row[0]).every(p=>!occupied(row,p)),"Fixed occupied support exclusion");const key=u.encoded(row);ok(!unique.has(key),"Unique retained rows");unique.add(key);}
 keys(report,["candidate_only","complete_source","pass","frame","target_count","candidate_covered_targets","all_targets_have_candidates","unknown","unknown_sample","unknown_bitset","target_selection_sha256","journal_replayed","raw","excluded_actual_x_wins","retained_originals","queries_this_pass","positive_queries_this_pass","rejected_actual_proposals","public_check_unknowns","import_slice_seconds","public_check_cap_seconds","import_cursor","import_rows","support_cap","budget_stopped","seconds","statistics","finite_books_materialized"],"Report keys");
 integer(report.pass,1,2,"Pass");integer(report.queries_this_pass,0,128,"Queries");integer(report.positive_queries_this_pass,0,report.queries_this_pass+1,"Positive queries");
 ok(report.budget_stopped||report.positive_queries_this_pass<=report.queries_this_pass,"Completed query accounting");
 ok(report.frame===name&&report.target_count===targetCount&&report.candidate_covered_targets===covered&&report.all_targets_have_candidates===(unknown===0)&&report.unknown===unknown&&same(report.unknown_sample,sample)&&same(report.unknown_bitset,u.rawMeta(data)),"Exact compact report counts");
 ok(report.target_selection_sha256===u.sha(u.bytes(u.encoded(selection)))&&report.raw===234136&&report.excluded_actual_x_wins===234136-table.domain_coverage.required&&report.retained_originals===table.supports.length,"Report domain/selection");
 ok(report.import_cursor===state.import_cursor&&report.import_rows===imports&&report.import_slice_seconds===30&&report.public_check_cap_seconds===3&&report.support_cap===1536&&report.finite_books_materialized===false,"Report frozen bounds");
 for(const key of["rejected_actual_proposals","public_check_unknowns"])integer(report[key],0,1000000,"Bounded report "+key);
 ok(typeof report.journal_replayed==="boolean"&&typeof report.budget_stopped==="boolean"&&typeof report.seconds==="number"&&Number.isFinite(report.seconds)&&report.seconds>=0,"Report status");
 keys(report.statistics,["probes","committed_originals","Hall_rows","fallback_matchings","fresh_native_witnesses","fresh_public_witnesses"],"Statistic keys");for(const n of Object.values(report.statistics))integer(n,0,1000000000,"Bounded statistic");
 const stats=report.statistics;ok(stats.committed_originals===table.supports.length&&stats.fresh_public_witnesses>=table.supports.length&&stats.fresh_native_witnesses>=stats.fresh_public_witnesses&&stats.probes>=stats.fresh_native_witnesses,"Admission accounting");
 clean=clean&&report.pass===2&&report.journal_replayed;
 frames[name]={frame:F,target_selection:selection,target_count:targetCount,candidate_covered_targets:covered,unknown_targets:unknown,unknown_sample:sample,unknown_bitset:u.rawMeta(data),retained_supports:table.supports.length,domain_coverage:table.domain_coverage,import_rows:imports,import_cursor:state.import_cursor};
 totalCovered+=covered;totalUnknown+=unknown;
}
ok(totalCovered+totalUnknown===234080,"Total selected target count");
return{...result,classification:clean?(totalUnknown?"partial_candidate_pools":"complete_candidate_pools"):"diagnostic_partial",complete_candidate_pools:clean&&totalUnknown===0,structurally_complete_pools:totalUnknown===0,clean_original_execution:clean,missing_members:[],skipped_files:[],frames,target_count_total:234080,candidate_covered_targets_total:totalCovered,unknown_targets_total:totalUnknown,reason:"Candidate support and residual metadata only; fresh cold source matching and public checks remain required."};
}
