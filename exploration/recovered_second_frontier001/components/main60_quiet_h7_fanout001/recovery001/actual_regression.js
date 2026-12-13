function regressMain60QuietFanoutActual(decoded,authorityText,refs,observed,u,git,select,check){
 "use strict";
 const clone=x=>JSON.parse(JSON.stringify(x)),assert=(v,m)=>{if(!v)throw Error(m);};
 const ids=decoded.value.selected_indices,n=ids.length,first=String(ids[0]);
 const cases=[],fresh=()=>({d:clone(decoded),a:authorityText,r:{...refs},o:{...observed}});
 const get=(x,n)=>u.parse(u.plain(x.d.value.files[n]));
 const put=(x,n,v)=>putText(x,n,u.encoded(v));
 function putText(x,n,t){const b=u.bytes(t);x.d.value.files[n]={...u.rawMeta(b),encoding:"base64",content:u.b64encode(b)};}
 const mp=(x,n)=>u.pin(x.d.value.files[n]);
 function report(x,fn){
  const r=get(x,"report.json");fn(r);
  put(x,"report.json",r);put(x,"phase0.json",r);
  if(x.d.value.files["verified.json"]){
   const q=get(x,"verified.json"),path=x.d.value.output+"/report.json";
   q.proof_inputs[path]=mp(x,"report.json");put(x,"verified.json",q);
  }
 }
 function cold(x,fn){const q=get(x,"verified.json");fn(q);put(x,"verified.json",q);}
 function chain(x,n,fn){
  const rows=u.plain(x.d.value.files[n]).trimEnd().split("\n").map(u.parse);fn(rows);
  let tip="0".repeat(64);const lines=rows.map((r,i)=>{r.sequence=i;r.previous_sha256=tip;const t=u.encoded(r);tip=u.sha(u.bytes(t));return t;});
  putText(x,n,lines.join(""));
 }
 function syncJournals(x){
  const aa=u.plain(x.d.value.files["attempts.jsonl"]).trimEnd().split("\n").filter(Boolean).map(u.parse);
  const pp=u.plain(x.d.value.files["positive.jsonl"]).trimEnd().split("\n").filter(Boolean).map(u.parse);
  report(x,r=>{r.attempts=mp(x,"attempts.jsonl");r.positive=mp(x,"positive.jsonl");
   r.attempt_records=aa.length;r.positive_records=pp.length;});
  if(x.d.value.files["verified.json"])cold(x,q=>{
   for(const n of ["attempts.jsonl","positive.jsonl"])q.proof_inputs[x.d.value.output+"/"+n]=mp(x,n);
  });
 }
 function noCold(x){
  delete x.d.value.files["verified.json"];delete x.d.value.files["verification_performance.json"];
  Object.assign(x.d.value,{complete_exact_subset:false,all_target_roots_complete:false,cold_checked_indices:[]});
  Object.assign(x.d.header,{complete_exact_subset:false,all_target_roots_complete:false});
  const r=get(x,"run_result.json");Object.assign(r,{complete_exact_subset:false,all_target_roots_complete:false,
   completed_bounded_run:false,error:"Synthetic interrupted cold phase"});put(x,"run_result.json",r);x.o.conclusion="failure";
 }
 function run(name,edit,expect="REJECT",verify){
  const x=fresh();edit(x);let result=null,error=null;
  try{result=check(x.d,x.a,x.r,x.o,u,git,select);}catch(e){error=String(e.message||e);}
  if(expect==="REJECT")assert(error!==null,name+" unexpectedly accepted");
  else {assert(error===null,name+" rejected: "+error);assert(result.status===expect,name+" wrong status "+result.status);if(verify)verify(result);}
  cases.push({name,expect,passed:true,...(error?{diagnostic:error}:{status:result.status,complete_exact_subset:result.complete_exact_subset})});
 }
 run("unchanged actual batch0 complete64",()=>{},"PASS",r=>{
  assert(r.complete_exact_subset&&r.completed_indices.length===64&&r.journal.starts===66&&r.journal.unknown_results===2,"Actual counts");
  assert(r.terminal_signature_sha256==="8adbc88cb936c466607954a3abb1e92feaa36aa1a31b5310469e39cd93a0acd2","Actual terminal digest");
 });
 run("wrong source run",x=>x.o.run++);
 run("wrong source job",x=>x.o.job++);
 run("wrong source head",x=>x.o.head="0".repeat(40));
 run("wrong workflow",x=>x.o.workflow=".github/workflows/unrelated.yml");
 run("authority whitespace changes frozen identity",x=>x.a+=" ");
 run("prior receipt changed",x=>x.r.receipt+=" ");
 run("missing static input",x=>delete x.d.value.inputs[Object.keys(x.d.value.inputs)[0]]);
 run("changed static input SHA",x=>x.d.value.inputs[Object.keys(x.d.value.inputs)[0]].sha256="0".repeat(64));
 run("wrong actual target X7",x=>{const q=get(x,"targets.json");q.targets[0].x7[0]=124;put(x,"targets.json",q);});
 run("wrong selected index",x=>x.d.value.selected_indices[0]=100);
 run("historical hint validity adopted",x=>{const q=get(x,"hint_source.json");q.historical_validity_adopted=true;put(x,"hint_source.json",q);});
 run("wrong mask original count",x=>{const q=get(x,"mask_hints.json");q.source.records--;put(x,"mask_hints.json",q);});
 run("wrong hint source piece order",x=>{const q=get(x,"mask_hints.json");q.source.pieces.reverse();put(x,"mask_hints.json",q);});
 run("saved selector lease",x=>{const q=get(x,"inputs.json");q.saved_selector_used=true;put(x,"inputs.json",q);});
 run("broken attempt raw-line chain",x=>{const rr=u.plain(x.d.value.files["attempts.jsonl"]).trimEnd().split("\n");const a=u.parse(rr[1]);a.previous_sha256="0".repeat(64);rr[1]=u.encoded(a).trimEnd();putText(x,"attempts.jsonl",rr.join("\n")+"\n");});
 run("duplicate root-profile-reply START",x=>{chain(x,"attempts.jsonl",rows=>rows.push(clone(rows.find(r=>r.kind==="START"))));});
 run("wrong query parameters",x=>{chain(x,"attempts.jsonl",rows=>rows[0].parameters.growth++);});
 run("wrong actual journal O6",x=>{chain(x,"positive.jsonl",rows=>rows[0].before_o6[0]=3);});
 run("positive lacks public check",x=>{chain(x,"positive.jsonl",rows=>rows[0].public_checked=false);});
 run("invalid certificate axis",x=>{chain(x,"positive.jsonl",rows=>rows[0].certificate[0]=3);});
 run("wrong actual positive START digest",x=>{chain(x,"positive.jsonl",rows=>rows[0].query_start_sha256="0".repeat(64));});
 run("UNKNOWN contradicts durable positive",x=>{
  chain(x,"attempts.jsonl",rows=>{rows.find(r=>r.kind==="DONE"&&r.result==="POSITIVE").result="UNKNOWN";});
 });
 run("completed native positive missing original",x=>{chain(x,"positive.jsonl",rows=>rows.shift());});
 run("candidate is not derived from journal",x=>{const q=get(x,"candidate.json");q.entries[first].reply=100;put(x,"candidate.json",q);});
 run("candidate contains noncanonical duplicate root",x=>{const q=get(x,"candidate.json");q.entries["0"+first]=clone(q.entries[first]);put(x,"candidate.json",q);});
 run("report live RSS above unchanged cap",x=>report(x,q=>q.memory.current_rss_kib=245761));
 run("report failed runtime restoration cannot support cold",x=>report(x,q=>q.runtime_restored=false));
 run("uninterrupted diagnostic count mismatch",x=>report(x,q=>q.statistics.new_native_positives--));
 run("budget diagnostic gap larger than one",x=>report(x,q=>{q.budget_stopped=true;q.statistics.new_native_positives-=2;q.new_profile_positives-=2;}));
 run("cold missing proof input",x=>cold(x,q=>delete q.proof_inputs[Object.keys(q.proof_inputs)[0]]));
 run("cold actual digest changed",x=>cold(x,q=>q.terminal_signature_sha256="0".repeat(64)));
 run("cold full play is OWIN shortcut",x=>cold(x,q=>q.pure_continuation_fixtures[0].result="OWIN"));
 run("cold full play stops early",x=>cold(x,q=>q.pure_continuation_fixtures[0].steps=55));
 run("cold fewer continued checks",x=>cold(x,q=>q.pure_continuation_fixtures[0].continued_checks=54));
 run("cold missing root fixture",x=>cold(x,q=>q.pure_continuation_fixtures.pop()));
 run("cold finite node claimed",x=>cold(x,q=>q.finite_nodes=1));
 run("cold terminal count changed",x=>cold(x,q=>q.actual_terminal_occurrences--));
 run("cold whole-family promotion",x=>cold(x,q=>q.whole_main60_complete=true));
 run("cold foreign loaded path",x=>cold(x,q=>q.loaded_repository_python.push("ordinary-5x5x5/unpinned.py")));
 run("cold performance RSS above unchanged cap",x=>{const q=get(x,"verification_performance.json");q.performance.current_rss_kib=245761;put(x,"verification_performance.json",q);});
 run("run child failed despite successful API",x=>{const q=get(x,"run_result.json");q.stages[1].returncode=1;put(x,"run_result.json",q);});
 run("run search child cap raised",x=>{const q=get(x,"run_result.json");q.stages[1].timeout_seconds=361;put(x,"run_result.json",q);});
 run("run native query cap raised",x=>{const q=get(x,"run_result.json");q.native_query_budget++;put(x,"run_result.json",q);});
 run("no cold receipt remains candidate-only",noCold,"PASS",r=>assert(!r.complete_exact_subset&&r.closures.cold===null&&r.proof_claim.startsWith("Candidate-only"),"No cold promotion"));
 run("incoherent stopped candidate remains raw only",x=>{noCold(x);x.d.value.candidate_validation_error="synthetic torn snapshot";putText(x,"candidate.json","{");},"RAW_EVIDENCE_ONLY");
 run("missing preparation remains raw only",x=>{noCold(x);delete x.d.value.files["preflight.json"];},"RAW_EVIDENCE_ONLY");
 run("torn positive suffix remains raw only",x=>{noCold(x);putText(x,"positive.jsonl",u.plain(x.d.value.files["positive.jsonl"])+'{"sequence":');},"RAW_EVIDENCE_ONLY");
 for(const tuple of [[n,n,n],[n+1,n,n],[n,n-1,n-1],[n,n,n-1]]){
  run("one alarm diagnostic tuple "+tuple.join("/"),x=>{
   report(x,q=>{q.budget_stopped=true;[q.statistics.new_actual_checks,q.statistics.new_native_positives,q.new_profile_positives]=tuple;});
  },"PASS",r=>assert(r.journal.positives===64&&r.complete_exact_subset,"Protected positives remain exact"));
 }
 run("durable positive without final DONE remains explicit",x=>{
  chain(x,"attempts.jsonl",rows=>{assert(rows[rows.length-1].kind==="DONE"&&rows[rows.length-1].result==="POSITIVE","Final actual DONE");rows.pop();});
  syncJournals(x);
  report(x,q=>{q.budget_stopped=true;q.statistics.saved_pending_queries=1;});
  x.d.value.candidate_status.native_query_starts=66;
 },"PASS",r=>assert(r.journal.pending===1&&r.journal.positives===64&&r.journal.results===65,"Pending positive retained"));
 run("wrong observed batch",x=>x.o.batch=1);
 run("wrong observed job name",x=>x.o.job_name="quiet-batch-1");
 run("wrong export batch",x=>x.d.value.batch=1);
 run("wrong header batch",x=>x.d.header.batch=1);
 run("wrong batch_count",x=>x.d.value.batch_count=61);
 run("wrong output batch suffix",x=>x.d.value.output=x.d.value.output.replace("-batch-0","-batch-1"));
 run("pilot receipt bytes changed",x=>x.r.pilot_receipt+=" ");
 run("pilot candidate bytes changed",x=>x.r.pilot_candidate+=" ");
 run("shared hint bytes changed",x=>x.r.pilot_masks+=" ");
 run("historical preflight bytes changed",x=>x.r.pilot_preflight+=" ");
 run("target batch changed",x=>{const q=get(x,"targets.json");q.batch=1;put(x,"targets.json",q);});
 run("hint batch changed",x=>{const q=get(x,"mask_hints.json");q.batch=1;put(x,"mask_hints.json",q);});
 run("shared hint source executed",x=>{const q=get(x,"hint_source.json");q.source_code_executed=true;put(x,"hint_source.json",q);});
 run("shared hint source pin changed",x=>{const q=get(x,"hint_source.json");q.source_mask_hints.sha256="0".repeat(64);put(x,"hint_source.json",q);});
 run("per-batch masks differ from immutable shared hints",x=>{const q=get(x,"mask_hints.json");q.masks.pop();put(x,"mask_hints.json",q);});
 run("cold batch changed",x=>cold(x,q=>q.batch=1));
 run("cold batch_count changed",x=>cold(x,q=>q.batch_count=61));
 run("cold drops old pilot receipt premise",x=>cold(x,q=>{delete q.proof_inputs[Object.keys(q.proof_inputs).find(k=>k.includes("/main60_quiet_h7_pilot001/runs/")&&k.endsWith("/verified.json"))];}));
 run("run batch changed",x=>{const q=get(x,"run_result.json");q.batch=1;put(x,"run_result.json",q);});
 run("run batch_count changed",x=>{const q=get(x,"run_result.json");q.batch_count=61;put(x,"run_result.json",q);});
 return {format:"MAIN60-QUIET-H7-FANOUT-ACTUAL-REGRESSION-V1",source:observed,
  original_log:decoded.original_log,gzip:decoded.header.gzip,json:decoded.header.json,
  cases:cases.length,passed:cases.length,certificate_or_native_replay:false,mutation_scope:"Consumer protocol/metadata only; no synthetic proof is accepted as a source result.",
  results:cases};
}