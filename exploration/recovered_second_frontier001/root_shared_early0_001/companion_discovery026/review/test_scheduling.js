async function testPrimary026(u,audit,baseline,progress) {
 const P="exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery026", WF=".github/workflows/companion_discovery026.yml";
 const clone=v=>JSON.parse(JSON.stringify(v)), J=s=>u.parse(s), enc=u.encoded, meta=s=>u.rawMeta(u.bytes(s)), results=[];
 function assert(x,m){u.ok(x,m);}
 const rows=J(baseline.history).entries,target=J(baseline.targets),byIndex=new Map(rows.map(e=>[e.index,e])),
   regular=target.scan_order.slice(0,70),hard=new Set(target.hard_query_excluded_indices),endpoints=i=>[20,100].filter(q=>!byIndex.get(i).x.includes(q)&&!target.frame.before_o.includes(q));
 function record(name,pass,detail){results.push({name,pass,...detail});assert(pass,name);}
 function editJSON(refs,key,fn){const v=J(refs[key]);fn(v);refs[key]=enc(v);}
 function rehash(refs){
  const a=J(refs.authority),t=J(refs.targets);
  if(refs.history!==baseline.history)t.historical_query_schedule=meta(refs.history);
  if(refs.accepted008!==baseline.accepted008)t.accepted_source008={...t.accepted_source008,...meta(refs.accepted008)};
  if(refs.domain!==baseline.domain)t.accepted_source008_domain={...t.accepted_source008_domain,...meta(refs.domain)};
  refs.targets=enc(t);
  const runtime={...refs.dependencies,[P+"/worker.py"]:refs.worker,[P+"/driver.py"]:refs.driver,[P+"/seeds/targets.json"]:refs.targets,
   [P+"/seeds/query_schedule.json"]:refs.history,[P+"/seeds/mask_hints.json"]:refs.hints,[P+"/seeds/reply_hints.json"]:refs.replyHints};
  for(const [path,raw]of Object.entries(runtime))if(a.files[path])a.files[path]={...a.files[path],...meta(raw)};
  refs.authority=enc(a);const f=J(refs.freeze),files={...runtime,[P+"/pins.json"]:refs.authority,[WF]:refs.workflow};
  f.files=f.files.map(p=>({...p,...(files[p.path]===undefined?{}:meta(files[p.path]))}));refs.freeze=enc(f);
  return refs;
 }
 async function negative(name,mutate,expected){
  const refs=clone(baseline);mutate(refs);rehash(refs);let error=null;
  try{audit(u,refs);}catch(e){error=String(e.message||e);}
  record(name,error!==null&&(!expected||error.includes(expected)),{kind:"semantic_mutation",rejected:error!==null,reason:error});
  if(progress&&results.length%8===0)await progress({completed:results.length,last:name});
 }
 const positive=audit(u,baseline);
 record("frozen_production_passes_independent_audit",positive.pass===true,{kind:"positive",production_modified:false});
 const rerun=audit(u,rehash(clone(baseline)));
 record("canonical_rehash_control_passes",rerun.pass===true,{kind:"positive",synthetic_metadata_control:true});
 const bound=(name,key,value)=>negative(name,r=>editJSON(r,"authority",a=>a.query_bounds[key]=value),"query bound "+key);
 await bound("reject_71_queries_per_pass","queries_per_pass",71);
 await bound("reject_141_current_events","history_events",141);
 await bound("reject_285_maximum_rows","maximum_rows",285);
 await bound("reject_one_hard_query","hard_queries_per_pass",1);
 await bound("reject_inherited_coverage","historical_coverage_imported",true);
 await bound("reject_history_total_as_1111_distinct","historical_completed_attempts",1111);
 await bound("reject_zero_repeat_counter","historical_repeated_attempts",0);
 await bound("reject_rss_cap_expansion","process_group_rss_kib",393216);
 await bound("reject_prepare_rss_cap_expansion","prepare_process_group_rss_kib",524288);
 await bound("reject_worker_deadline_extension","worker_seconds",171);
 await bound("reject_watchdog_deadline_extension","process_watchdog_seconds",211);
 await bound("reject_native_query_time_extension","native_seconds_per_query",2);
 await bound("reject_public_check_extension","public_check_seconds",4);
 await negative("reject_regular_exhaustion_as_game_completion",r=>editJSON(r,"authority",a=>a.scope_boundary.regular_search_exhaustion_is_not_game_completion=false),"scope boundary");
 await negative("reject_ordinary_source_claim",r=>editJSON(r,"authority",a=>a.complete_source=true),"candidate scope");
 await negative("reject_171_output_targets",r=>editJSON(r,"targets",t=>t.target_count=171),"target counts");
 await negative("reject_71_regular_targets",r=>editJSON(r,"targets",t=>t.regular_query_count=71),"target counts");
 await negative("reject_dropping_hard_holdouts",r=>editJSON(r,"targets",t=>t.hard_pair_count=0),"query selection");
 await negative("reject_relabelling_accepted008_size",r=>editJSON(r,"targets",t=>t.accepted_source008_position_count=35),"target counts");
 await negative("reject_current_coverage_import",r=>editJSON(r,"targets",t=>t.current_Coverage_prior_imports=1),"target limited premises");
 await negative("reject_unaccepted_source008_premise",r=>editJSON(r,"accepted008",a=>a.sourceCompletionAccepted=false),"accepted008 external premise");
 await negative("reject_mask_swapping_back_an_accepted008_root",r=>editJSON(r,"targets",t=>{
  const b=u.b64decode(t.target_mask.base64),d=J(r.domain),accepted=u.b64decode(d.H8_mask.base64);
  let add=-1,del=-1;for(let i=0;i<t.target_mask.universe;i++){if(del<0&&(b[i>>3]&(1<<(i&7))))del=i;if(add<0&&(accepted[i>>3]&(1<<(i&7))))add=i;}
  b[del>>3]&=~(1<<(del&7));b[add>>3]|=1<<(add&7);t.target_mask={...t.target_mask,...u.rawMeta(b),base64:u.b64encode(b)};
 }),"exact residual difference");
 await negative("reject_duplicate_scan_root",r=>editJSON(r,"targets",t=>t.scan_order[1]=t.scan_order[0]),"scan exact permutation");
 await negative("reject_hard_mask_count",r=>editJSON(r,"targets",t=>t.hard_query_excluded_mask.set_bits=99),"hard mask");
 await negative("reject_repeat_equals_distinct_assumption",r=>editJSON(r,"history",h=>h.entries[0].repeated_attempts=h.entries[0].tried_replies.length),"repeat arithmetic");
 await negative("reject_duplicate_historical_reply",r=>editJSON(r,"history",h=>h.entries[0].tried_replies.push(h.entries[0].tried_replies[0])),"unique historical replies");
 await negative("reject_invented_endpoint_debt",r=>editJSON(r,"history",h=>h.entries[0].growth8_endpoint_debt=[20]),"no false endpoint debt");
 await negative("reject_history_out_of_frame_x",r=>editJSON(r,"history",h=>h.entries[0].x[0]=4),"history actual board");
 await negative("reject_history_attempt_underflow",r=>editJSON(r,"history",h=>h.entries[0].completed_attempts=18),"history attempts");
 await negative("reject_duplicate_prior_scan_slot",r=>editJSON(r,"history",h=>h.entries[1].prior_scan_position=h.entries[0].prior_scan_position),"prior unique scan slot");
 await negative("reject_false_history_validity",r=>editJSON(r,"history",h=>h.prior_validity_inherited=true),"history semantics");
 await negative("reject_hint_validity_claim",r=>editJSON(r,"hints",h=>h.native_or_public_validity_inherited=true),"hint premise");
 await negative("reject_duplicate_hint",r=>editJSON(r,"hints",h=>h.masks[1]=h.masks[0]),"hint uniqueness");
 await negative("reject_previous_finder_seed",r=>editJSON(r,"targets",t=>t.finder_seed.base=7549),"changed seeds");
 await negative("reject_second_endpoint_per_target",r=>editJSON(r,"targets",t=>t.endpoint_retry.cap_per_pass=140),"once per endpoint pass");
 await negative("reject_false_positive_endpoint_debt_rationale",r=>editJSON(r,"targets",t=>t.proposal_refresh.prior_legal_endpoint_debt=70),"explicit fresh search rationale");
 await negative("reject_public_admission_removed",r=>r.worker=r.worker.replace('                t["cover"].check(ticket)','                pass'),"exact port replay");
 await negative("reject_driver_budget_port",r=>r.driver=r.driver.replace('393216 if task == "prepare" else 245760','393216 if task == "prepare" else 393216'),"exact port replay");
 await negative("reject_workflow_run_output_trigger",r=>r.workflow=r.workflow.replace("    paths:\n","    paths:\n      - "+P+"/runs/**\n"),"exact port replay");
 function schedule(number,initial=[],gain=()=>[],stop=Infinity){
  assert(number===1||number===2,"pass number");
  const covered=new Set(initial),seen=new Set(),events=[];let cursor=0;
  while(events.length<70&&events.length<stop){
   let next=null;
   for(let k=0;k<170;k++){const i=target.scan_order[cursor++%170];if(hard.has(i)||seen.has(i))continue;if(!covered.has(i)){next=i;break;}}
   if(next===null)break;
   const qs=endpoints(next);assert(qs.length===1&&!seen.has(next),"model endpoint");
   const event={index:next,pass:number,reply:qs[0],growth:8,endpoint_retry:true,result:"UNKNOWN",x:byIndex.get(next).x,
    frame_sha256:u.sha(u.bytes(enc(target.frame)))};
   for(const i of gain(next,events.length)){assert(target.scan_order.includes(i),"synthetic coverage member");covered.add(i);event.result="POSITIVE";}
   seen.add(next);events.push(event);
  }
  return{events,unknown:target.scan_order.filter(i=>!covered.has(i)).length,regular_unknown:regular.filter(i=>!covered.has(i)).length,
   hard_unknown:[...hard].filter(i=>!covered.has(i)).length,query_seed:1513+811*(number-1),covered};
 }
 const p1=schedule(1),p2=schedule(2);
 record("all_uncovered_first_pass_exact70",p1.events.length===70&&p1.query_seed===1513&&new Set(p1.events.map(e=>e.index)).size===70&&p1.events.every(e=>!hard.has(e.index)),{kind:"schedule_model",queries:70,unknown:170});
 record("all_uncovered_second_pass_exact70",p2.events.length===70&&p2.query_seed===2324&&p2.events.every((e,i)=>e.index===p1.events[i].index),{kind:"schedule_model",queries:70,current_events:140});
 const tried=new Map(rows.map(e=>[e.index,new Set(e.tried_replies)]));
 let repeated=402,attempts=1513;
 for(const e of [...p1.events,...p2.events]){attempts++;if(tried.get(e.index).has(e.reply))repeated++;tried.get(e.index).add(e.reply);}
 record("history_counts_endpoint_repeats_separately",attempts===1653&&repeated===542&&[...tried.values()].reduce((s,x)=>s+x.size,0)===1111,{kind:"schedule_model",attempts,repeated,distinct:1111});
 const done=schedule(1,regular);
 record("regular_done_stops_with100_hard_unknown",done.events.length===0&&done.unknown===100&&done.regular_unknown===0&&done.hard_unknown===100,{kind:"schedule_model",all_targets_have_candidates:false});
 const partly=schedule(1,regular.slice(0,35));
 record("partial_current_coverage_skips35_regulars",partly.events.length===35&&partly.events.every(e=>!regular.slice(0,35).includes(e.index))&&partly.hard_unknown===100,{kind:"schedule_model",queries:35});
 const xyGain=schedule(1,[],(i,n)=>n===0?[i,regular[1]]:[i]);
 record("fresh_incidental_regular_gain_is_skipped",xyGain.events.length===69&&xyGain.regular_unknown===0&&xyGain.hard_unknown===100,{kind:"schedule_model",queries:69});
 const stopped=schedule(1,[],()=>[],17);
 record("budget_stop_is_partial_not_complete",stopped.events.length===17&&stopped.regular_unknown===70&&stopped.unknown===170,{kind:"schedule_model",budget_stopped:true});
 record("both_endpoint_replies_conflict_with_each_hard_board",target.hard_query_excluded_indices.every(i=>{
  let rest=i,c=112,rank=[];const choose=(n,k)=>k===1?n:k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
  for(let k=3;k>0;k--){while(choose(c,k)>rest)c--;rank.push(c);rest-=choose(c,k);c--;}
  const x=[...target.frame.base_x,...rank.map(j=>target.frame.variables[j])];return x.includes(20)&&x.includes(100);
 }),{kind:"geometry_model",hard_rows_unavailable_from_endpoint_proposals:true});
 record("conservative_interrupted_row_allowance",2*(2*70+2)===284&&284<4096,{kind:"bound_model",maximum_rows:284});
 function currentJournal(events,pass){
  const seen=new Set();assert(events.length<=140,"current journal cap");
  for(const e of events){
   assert(e.frame_sha256===u.sha(u.bytes(enc(target.frame))),"journal frame");assert(byIndex.has(e.index)&&!hard.has(e.index),"journal regular index");
   assert(u.same(e.x,byIndex.get(e.index).x),"journal x");
   assert(Number.isSafeInteger(e.pass)&&e.pass>=1&&e.pass<pass&&pass<=2,"journal prior pass only");
   const key=e.pass+":"+e.index;assert(!seen.has(key),"journal duplicate slot");seen.add(key);
   assert(["UNKNOWN","POSITIVE"].includes(e.result),"journal result");
   assert(e.endpoint_retry===true&&[20,100].includes(e.reply)&&e.growth===8,"journal endpoint record");
   assert(!e.x.includes(e.reply)&&!target.frame.before_o.includes(e.reply),"journal reply occupancy");
  }
 }
 currentJournal(p1.events,2);record("pass2_accepts_only_fresh_pass1_journal",true,{kind:"current_journal_model",events:70});
 function journalNegative(name,mutate,pass=2){
  const ev=clone(p1.events);mutate(ev);let reason=null;try{currentJournal(ev,pass);}catch(e){reason=String(e.message||e);}
  record(name,reason!==null,{kind:"current_journal_mutation",rejected:true,reason});
 }
 journalNegative("reject_current_duplicate_target_pass",e=>e.push(clone(e[0])));
 journalNegative("reject_current_same_pass_replay",e=>e[0].pass=2);
 journalNegative("reject_current_pass_string",e=>e[0].pass="1");
 journalNegative("reject_current_hard_target",e=>e[0].index=[...hard][0]);
 journalNegative("reject_current_growth4",e=>e[0].growth=4);
 journalNegative("reject_current_nonendpoint_reply",e=>e[0].reply=103);
 journalNegative("reject_current_nonretry_flag",e=>e[0].endpoint_retry=false);
 journalNegative("reject_current_no_legal_result",e=>e[0].result="NO_LEGAL_SINGLE_BLOCK");
 journalNegative("reject_current_frame_swap",e=>e[0].frame_sha256="0".repeat(64));
 journalNegative("reject_current_wrong_board",e=>e[0].x[0]=4);
 journalNegative("reject_current_occupied_endpoint",e=>e[0].reply=e[0].reply===20?100:20);
 journalNegative("reject_pass1_importing_any_current_history",()=>{},1);
 journalNegative("reject_current141events",e=>{while(e.length<141)e.push(clone(e[0]));});
 return {format:"PRIMARY026-MATCHED-MODELS-AND-MUTATIONS-V1",pass:results.every(r=>r.pass),candidate_only:true,complete_source:false,
  source_acceptance:false,Python_or_native_execution:false,workflow_launched:false,production_modified:false,tests:results.length,
  passed:results.filter(r=>r.pass).length,semantic_mutations:results.filter(r=>r.kind==="semantic_mutation").length,
  current_journal_mutations:results.filter(r=>r.kind==="current_journal_mutation").length,
  model_cases:results.filter(r=>r.kind.endsWith("_model")).length,results,
  limitation:"V8 semantic and scheduling models; no Python/native/workflow execution. Frozen byte ports and independent input checks bind the modeled scheduling constraints."};
}
