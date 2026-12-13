function checkMain60QuietH7Fanout(decoded,authorityText,refs,observed,u,git,select){
 "use strict";
 const {ok,parse,same}=u,eq=(a,b,m)=>ok(same(a,b),m),integer=Number.isSafeInteger;
 const sort=a=>a.slice().sort((x,y)=>x-y),part=p=>({bytes:p.bytes,sha256:p.sha256});
 const textPin=t=>{const b=u.bytes(t);return{bytes:b.length,sha256:u.sha(b),git_blob:git.gitBlob(b)};};
 const exact=(t,p,m)=>{const actual=textPin(t);eq(part(actual),part(p),m);if(p.git_blob)ok(actual.git_blob===p.git_blob,m+" Git");return actual;};
 const canon=v=>Array.isArray(v)?"["+v.map(canon).join(",")+"]":v&&typeof v==="object"?"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+canon(v[k])).join(",")+"}":JSON.stringify(v);
 const enc=v=>canon(v)+"\n";
 const PREFIX="exploration/recovered_second_frontier001/components/main60_quiet_h7_fanout001";
 const AUTH={git_blob:"4acdd86e853dc3bf40d9fe11f729f6d00f97904b",bytes:103580,
  sha256:"9e2a573890fc70989592c926118560931ebab05a6fbea950ea73d8f6b2095784"};
 exact(authorityText,AUTH,"Frozen fanout authority");
 const a=parse(authorityText),v=decoded.value;
 ok(decoded.authenticated_bundle===true&&decoded.all_complete_envelopes_identical===true,"Authenticated original envelope required");
 ok(a.format==="MAIN60-QUIET-H7-FANOUT-AUTHORITY-V1"&&a.bound===true&&a.prefix===PREFIX,"Authority schema");
 ok(a.basis==="98030fe93a6437ea7f0ab69c3dd9221345ecd844"&&a.candidate_only===true&&a.complete_source===false,"Accepted121 basis/scope");
 ok(integer(observed.run)&&observed.run>0&&integer(observed.job)&&observed.job>0
   &&integer(observed.attempt)&&observed.attempt>0&&/^[0-9a-f]{40}$/.test(observed.head),"Observed source metadata");
 ok(observed.workflow===".github/workflows/main60_quiet_h7_fanout001.yml","Observed workflow");
 const JOBS=[150873493486,150873493678,150873493638,150873493770,150873493688,150873493771,150873493672,150873493615,150873493652,150873493682,150873493630,150873493649,150873493782,150873493726,150873493803,150873493684,150873493686,150873493840,150873493626,150873493667,150873493824,150873493872,150873495072,150873495079,150873495131,150873495167,150873495174,150873495166,150873495126,150873495270,150873495133,150873495232,150873496131,150873496210,150873496281,150873496295,150873496314,150873496354,150873496408,150873496467,150873496442,150873496477,150873497458,150873497520,150873497717,150873497711,150873497719,150873497761,150873497706,150873497736,150873497839,150873497901,150873498667,150873498759,150873498923,150873498919,150873498924,150873499003,150873499100,150873499007,150873499214,150873499234],batch=observed.batch;
 ok(integer(batch)&&batch>=0&&batch<62&&observed.job_name==="quiet-batch-"+batch,"Exact observed batch name");
 eq([observed.run,observed.job,observed.attempt,observed.head],
  [49049073826,JOBS[batch],1,"73c71f4e065d6fc675f422e6170cbe13c8411762"],"Exact launched122 batch source");
 eq([v.batch,v.batch_count,decoded.header.batch,decoded.header.batch_count],[batch,62,batch,62],"Envelope batch identity");
 const OUT=PREFIX+"/runs/actions-"+observed.run+"-"+observed.attempt+"-batch-"+batch;
 eq([v.source_run,v.source_attempt,v.source_head,v.output],[String(observed.run),String(observed.attempt),observed.head,OUT],"Actual source identity");
 const fixed=Object.fromEntries(Object.entries(a.files).map(([n,p])=>[n,part(p)]));
 fixed[PREFIX+"/authority.json"]=part(AUTH);
 ok(Object.keys(fixed).length===89,"Static89");eq(v.inputs,fixed,"Export current static closure");eq(v.authority,part(AUTH),"Export authority pin");
 const memberNames=Object.keys(v.files).sort(),texts={},memberPins={};
 for(const name of memberNames){const raw=u.fileBytes(v.files[name]);memberPins[name]={...u.rawMeta(raw),git_blob:git.gitBlob(raw)};
  try{texts[name]=u.utf8decode(raw);}catch(error){texts[name]=null;}
 }
 const get=name=>{ok(Object.hasOwn(texts,name),"Missing member "+name);return parse(texts[name]);};
 const mp=name=>{ok(Object.hasOwn(memberPins,name),"Missing member "+name);return part(memberPins[name]);};
 const evidence={source:observed,source_log:decoded.original_log,gzip:decoded.header.gzip,json:decoded.header.json,
  complete_envelopes:decoded.complete_envelopes,incomplete_envelopes:decoded.incomplete_envelopes,
  original_members:memberPins,certificate_or_native_replay_performed:false,whole_main60_complete:false};
 const rawOnly=reason=>({format:"MAIN60-QUIET-H7-FANOUT-RECOVERY-V1",status:"RAW_EVIDENCE_ONLY",reason,
  complete_exact_subset:false,completed_indices:[],...evidence});
 if(v.candidate_validation_error!==null){
  ok(v.complete_exact_subset===false&&v.cold_checked_indices.length===0,"No receipt promotion after validation error");
  return rawOnly("Producer preserved an incoherent or interrupted snapshot: "+v.candidate_validation_error);
 }
 const needed=["hint_source.json","targets.json","mask_hints.json","preflight.json","inputs.json",
  "candidate.json","report.json","positive.jsonl","attempts.jsonl","run_result.json"];
 if(needed.some(n=>typeof texts[n]!=="string")){
  ok(v.complete_exact_subset===false,"Missing candidate evidence cannot support cold");return rawOnly("Preparation or candidate snapshot incomplete");
 }
 const src=a.target_source;
 for(const k of ["receipt","remaining","report","seed"]){
  ok(typeof refs[k]==="string"&&Object.hasOwn(a.files,src[k]),"Pinned source reference "+k);
  exact(refs[k],a.files[src[k]],"Accepted literal4 "+k);
 }
 const prior=parse(refs.receipt),remaining=parse(refs.remaining),priorReport=parse(refs.report),priorSeed=parse(refs.seed);
 eq(prior.verification,part(textPin(refs.report)),"Prior verification pin");
 eq(priorReport.result.files["remaining.json"],part(textPin(refs.remaining)),"Prior exact remaining");
 eq(priorReport.seed,part(textPin(refs.seed)),"Prior cross seed pin");
 eq(priorReport.inputs,prior.proof_inputs,"Prior full input identity");
 ok(priorReport.measurement_complete===true&&priorReport.full_selector_and_retained_equality===true
  &&priorReport.runtime_restored===true&&priorReport.error===null,"Accepted prior report state");
 eq(priorSeed.positive_seed,{bytes:a.positive_bytes,sha256:a.positive_sha256},"Cross-only ordered seed");
 const ps=a.pilot_source;
 for(const [key,path]of [["pilot_receipt",ps.receipt],["pilot_candidate",ps.candidate],
  ["pilot_masks",ps.mask_hints],["pilot_preflight",ps.preflight]]){
  ok(typeof refs[key]==="string"&&Object.hasOwn(a.files,path),"Pinned accepted pilot reference "+key);
  exact(refs[key],a.files[path],"Accepted pilot "+key);
 }
 const pilot=parse(refs.pilot_receipt),pilotCandidate=parse(refs.pilot_candidate),
  shared=parse(refs.pilot_masks),oldPre=parse(refs.pilot_preflight);
 eq(pilot.proof_inputs,ps.proof_inputs,"Exact accepted pilot30 closure");
 ok(Object.keys(ps.proof_inputs).length===30,"Accepted pilot30");
 for(const[n,p]of Object.entries(ps.proof_inputs))eq(fixed[n],p,"Prior cold current pin "+n);
 ok(pilot.terminal_signature_sha256==="ff1b9c1132c69f1b3539006b766fa5564cc3d5542ca5edf375fa2f3ec67c4ecf","Exact accepted pilot digest");
 ok(pilotCandidate.format==="MAIN60-QUIET-H7-PILOT-CANDIDATE-V1"
  &&pilotCandidate.candidate_only===true&&pilotCandidate.complete_source===false
  &&pilotCandidate.complete_candidate===true,"Accepted pilot candidate scope");
 eq(pilotCandidate.target_indices,pilot.complete_indices,"Accepted pilot candidate domain");
 eq(pilotCandidate.unknown_indices,[],"Accepted pilot complete");
 eq(Object.keys(pilotCandidate.entries).map(Number).sort((x,y)=>x-y),pilot.complete_indices,"Accepted pilot entries");
 const target=get("targets.json"),hints=get("mask_hints.json"),pre=get("preflight.json"),restored=get("hint_source.json");
 const selection=select(remaining,prior,pilot,hints.source.reply_frequencies),ids=a.batches[batch];
 eq(selection.batches,a.batches,"Independent exact3918 partition");
 eq(selection.target_batches[batch].map(t=>t.index),ids,"Independent actual batch targets");
 eq(target.targets,selection.target_batches[batch],"Independent reply-order targets");
 eq([target.batch,hints.batch,pre.batch],[batch,batch,batch],"Fresh generated batch identity");
 eq(v.targets,target.targets,"Export exact generated targets");eq(v.selected_indices,ids,"Export selected domain");
 const tasks=new Map(target.targets.map(t=>[t.index,t])),B=[0,1,120],D=[4,31,33,60,62,91];
 ok(ids.length===(batch===61?14:64)&&tasks.size===ids.length,"Actual batch target count");
 const expectedSelection={required_zero_count:selection.current_required_zero_count,quiet_zero_count:selection.current_quiet_zero_count,
  remaining_by_flag:remaining.remaining_by_flag,prior_pilot_indices:pilot.complete_indices,
  remaining_actual_quiet_count:3918,batch,batch_count:62,maximum_targets:64,selected_indices:ids,
  all_actual_roots_partitioned:true,xy_scheduling_only:false,certificate_or_coverage_claim:false};
 eq(target.selection,expectedSelection,"Exact independent selection metadata");
 ok(target.format==="MAIN60-QUIET-H7-FANOUT-TARGETS-V1"&&target.candidate_only===true&&target.complete_source===false
   &&target.frequency_hints_only===true&&target.symmetry_used_for_scheduling_only===false&&target.all_actual_roots_partitioned===true,"Target scope");
 eq(target.accepted_remaining,part(textPin(refs.remaining)),"Target remaining pin");
 eq(target.accepted_receipt,part(textPin(refs.receipt)),"Target receipt pin");
 const archivePath=ps.mask_hints.replace(/\/mask_hints\.json$/,"")+"/hints/xy001_positive.jsonl",archivePin=part(a.archived_positive.pin);
 eq(v.reproducible_hint_files,{},"All current hint bytes included in original envelope");
 ok(restored.format==="MAIN60-QUIET-H7-FANOUT-HINT-SOURCE-V1"&&restored.candidate_only===true
  &&restored.complete_source===false&&restored.batch===batch&&restored.shared_immutable_hints===true
  &&restored.original_records===45689&&restored.proposal_masks===13042
  &&restored.historical_validity_adopted===false&&restored.source_code_executed===false
  &&restored.coverage_reconstructed===false,"Shared hint source scope");
 eq(restored.source_mask_hints,part(textPin(refs.pilot_masks)),"Exact shared immutable masks");
 eq(restored.source_preflight,part(textPin(refs.pilot_preflight)),"Exact historical hint preflight");
 ok(shared.format==="MAIN60-QUIET-H7-PILOT-MASK-HINTS-V1"&&shared.candidate_only===true
  &&shared.complete_source===false&&shared.validity_adopted===false&&shared.coverage_reconstructed===false&&shared.native_queries===0,"Historical hints are proposals only");
 ok(oldPre.format==="MAIN60-QUIET-H7-PILOT-PREFLIGHT-V1"&&oldPre.complete_preflight===true
  &&oldPre.runtime_restored===true,"Historical hint preflight label");
 eq(oldPre.mask_hints,part(textPin(refs.pilot_masks)),"Historical exact mask pin");
 eq(oldPre.inputs,shared.inputs,"Historical hint input equality");
 eq(hints.masks,shared.masks,"Byte-bound shared mask content");eq(hints.source,shared.source,"Exact shared hint provenance");
 const prepared={...fixed,[OUT+"/hint_source.json"]:mp("hint_source.json")};
 ok(Object.keys(prepared).length===90,"Prepared90");
 eq(target.inputs,prepared,"Target preparation closure");eq(hints.inputs,prepared,"Hint preparation closure");eq(pre.inputs,prepared,"Preflight closure");
 eq(pre.targets,target.targets,"Preflight targets");eq(pre.target_file,mp("targets.json"),"Generated target pin");
 eq(pre.mask_hints,mp("mask_hints.json"),"Generated hint pin");eq(pre.hint_source,mp("hint_source.json"),"Shared hint source pin");
 ok(pre.format==="MAIN60-QUIET-H7-FANOUT-PREFLIGHT-V1"&&pre.complete_preflight===true&&pre.runtime_restored===true
  &&pre.native_library_compiled===true&&pre.native_queries===0&&pre.fresh_public_positive_smoke===true
  &&pre.occupied_support_negative_rejected===true&&pre.strict_cell_negatives_rejected===3,"Mandatory preflight");
 ok(pre.saved_selector_used===false&&pre.coverage_reconstructed===false,"No old selector");
 eq(pre.geometry,{...expectedSelection,lines:109,all_selected_actual_quiet:true,finite_fallback_added:false,coverage_reconstructed:false},"Geometry preflight");
 ok(hints.format==="MAIN60-QUIET-H7-FANOUT-MASK-HINTS-V1"&&hints.candidate_only===true&&hints.complete_source===false
  &&hints.validity_adopted===false&&hints.coverage_reconstructed===false&&hints.native_queries===0,"Masks only");
 eq(hints.masks,sort([...new Set(hints.masks)]),"Sorted mask set");
 ok(hints.masks.length===13042&&hints.masks.every(n=>integer(n)&&n>=0&&n<33554432),"Mask cells");
 const transpose=x=>{let y=0;for(let r=0;r<5;r++)for(let c=0;c<5;c++)if(x&(1<<(5*r+c)))y|=1<<(5*c+r);return y;};
 const ms=new Set(hints.masks);ok(hints.masks.every(x=>ms.has(transpose(x))),"Transpose closure");
 const origin=hints.source;
 ok(origin.records===45689&&origin.distinct_rows===45689&&origin.bytes===18245859
  &&origin.ordered_journal_sha256===a.positive_sha256&&origin.transpose_hints_only===true&&origin.frequency_hints_only===true,"Exact hint provenance");
 ok(origin.source_masks===6777&&origin.transpose_hints_added===6265
  &&origin.masks===hints.masks.length&&origin.transpose_hints_added===origin.masks-origin.source_masks,"Hint counts");
 eq(target.reply_frequencies,origin.reply_frequencies,"Reply-frequency equality");
 ok(Object.values(origin.reply_frequencies).reduce((x,y)=>x+y,0)===45689,"One reply per source original");
 eq(origin.pieces.map(x=>x.source_path),a.positive_pieces,"Exact16-piece order");
 let rows=0,size=0;
 for(const piece of origin.pieces){
  const path=piece.source_path===a.archived_positive.source_path?archivePath:piece.source_path;
  ok(piece.path===path&&integer(piece.records)&&piece.records>=0,"Piece actual path/count");
  eq(piece.pin,path===archivePath?archivePin:fixed[path],"Piece immutable original pin");eq(piece.pin,shared.inputs[path],"Historical shared-hint input pin");rows+=piece.records;size+=piece.pin.bytes;
 }
 ok(rows===45689&&size===18245859,"Original-only hint totals");
 ok(pre.source_records===45689&&pre.source_mask_count===origin.source_masks
   &&pre.proposal_mask_count===origin.masks&&pre.transpose_hints_added===origin.transpose_hints_added,"Preflight hint counts");
 const pins={...prepared,[OUT+"/preflight.json"]:mp("preflight.json"),[OUT+"/mask_hints.json"]:mp("mask_hints.json"),
  [OUT+"/targets.json"]:mp("targets.json")};
 ok(Object.keys(pins).length===93,"Search93");
 const lease=get("inputs.json");
 eq(lease,{format:"MAIN60-QUIET-H7-FANOUT-LEASE-V1",candidate_only:true,complete_source:false,
  inputs:pins,batch,targets:target.targets,profiles:a.profiles,limits:a.limits,saved_selector_used:false,historical_validity_adopted:false},"Exact fresh lease");
 const leaseHash=mp("inputs.json").sha256;
 const flat=x=>Array.isArray(x)&&x.length===2&&integer(x[0])&&x[0]>=0&&x[0]<3&&Array.isArray(x[1])
  &&x[1].length===5&&x[1].every(n=>integer(n)&&n>=0&&n<33554432);
 function journal(name,format){
  const text=texts[name],end=text.lastIndexOf("\n")+1,tail=text.slice(end),prefix=text.slice(0,end);
  if(tail)ok(v.complete_exact_subset===false,"Torn journal cannot establish a cold receipt");
  let tip="0".repeat(64);
  const records=prefix?prefix.slice(0,-1).split("\n").map((line,i)=>{
   const row=parse(line);ok(row.format===format&&row.candidate_only===true&&row.sequence===i
     &&row.previous_sha256===tip&&row.lease_sha256===leaseHash,"Exact raw-line chain "+name);
   const task=tasks.get(row.index);
   ok(integer(row.index)&&task&&integer(row.reply)&&task.reply_order.includes(row.reply),"Actual selected query");
   eq(row.x7,task.x7,"Exact journal X7");eq(row.before_o6,D,"Exact journal O6");
   tip=u.sha(u.bytes(line+"\n"));return{row,digest:tip};
  }):[];
  return{records,tail_bytes:u.bytes(tail).length,tip};
 }
 const attempts=journal("attempts.jsonl","MAIN60-QUIET-H7-FANOUT-QUERY-V1");
 const positives=journal("positive.jsonl","MAIN60-QUIET-H7-FANOUT-ACTUAL-V1");
 if(attempts.tail_bytes||positives.tail_bytes)return rawOnly("Uncommitted journal suffix retained; no completed subset inferred");
 const starts=new Map(),done=new Map(),tags=new Set(),counts={},rootCounts={},positiveStarts=new Set(),installed={};
 for(const{row:r,digest}of attempts.records){
  ok(integer(r.profile)&&r.profile>=0&&r.profile<3,"Profile");eq(r.parameters,a.profiles[r.profile],"Fixed profile");
  if(r.kind==="START"){
   eq(Object.keys(r).sort(),["format","candidate_only","kind","lease_sha256","sequence","previous_sha256",
    "index","x7","before_o6","reply","profile","parameters"].sort(),"Exact START schema");
   const tag=[r.index,r.profile,r.reply].join(":");ok(!tags.has(tag),"Distinct root/profile/reply START");tags.add(tag);
   counts[r.profile]=(counts[r.profile]||0)+1;const rk=r.index+":"+r.profile;rootCounts[rk]=(rootCounts[rk]||0)+1;
   ok(counts[r.profile]<=512&&rootCounts[rk]<=8&&starts.size<1536,"Durable query ceilings");starts.set(r.sequence,{row:r,digest});
  }else{
   ok(r.kind==="DONE"&&integer(r.start_sequence)&&starts.has(r.start_sequence)&&!done.has(r.start_sequence),"DONE source");
   const start=starts.get(r.start_sequence);
   eq([r.index,r.profile,r.reply],[start.row.index,start.row.profile,start.row.reply],"DONE exact target");
   ok(r.start_sha256===start.digest&&["POSITIVE","UNKNOWN"].includes(r.result)&&u.object(r.native_statistics),"DONE result");
   done.set(r.start_sequence,r.result);
  }
 }
 for(const{row:r}of positives.records){
  ok(r.public_checked===true&&flat(r.certificate)&&!Object.hasOwn(installed,r.index),"Actual flat positive");
  const s=starts.get(r.query_start_sequence);
  ok(s&&!positiveStarts.has(r.query_start_sequence)&&s.digest===r.query_start_sha256,"Positive durable START");
  eq([r.index,r.reply],[s.row.index,s.row.reply],"Positive actual board");
  ok(!done.has(r.query_start_sequence)||done.get(r.query_start_sequence)==="POSITIVE","UNKNOWN cannot contradict positive");
  installed[r.index]={reply:r.reply,policy:r.certificate};positiveStarts.add(r.query_start_sequence);
 }
 for(const[id,result]of done)if(result==="POSITIVE")ok(positiveStarts.has(id),"Every completed native positive retained");
 const complete=sort(Object.keys(installed).map(Number)),unknown=ids.filter(i=>!Object.hasOwn(installed,i));
 const candidate=get("candidate.json"),report=get("report.json");
 eq(candidate,{format:"MAIN60-QUIET-H7-FANOUT-CANDIDATE-V1",candidate_only:true,complete_source:false,
  base_x:B,before_o6:D,batch,target_indices:ids,entries:installed,unknown_indices:unknown,complete_candidate:unknown.length===0},"Exact journal-derived candidate");
 ok(report.format==="MAIN60-QUIET-H7-FANOUT-SEARCH-REPORT-V1"&&report.candidate_only===true&&report.complete_source===false
   &&report.batch===batch&&report.targets===ids.length&&report.complete_roots===complete.length,"Search scope/count");
 eq(report.inputs,pins,"Report closure93");eq(report.complete_indices,complete,"Report complete set");eq(report.unknown_indices,unknown,"Report unknown set");
 eq(report.attempts,mp("attempts.jsonl"),"Current START journal");eq(report.positive,mp("positive.jsonl"),"Current actual journal");
 ok(report.lease_sha256===leaseHash&&report.native_query_budget_charged_at_durable_START===true,"Lease/charged START");
 eq(report.profile_started_counts,counts,"All profile START counts");
 ok(report.attempt_records===attempts.records.length&&report.positive_records===positives.records.length,"Exact journal counts");
 ok(report.statistics.total_saved_starts===starts.size&&report.statistics.saved_pending_queries===starts.size-done.size,"Pending charged queries");
 ok(integer(report.profile)&&report.profile>=0&&report.profile<3&&report.whole_main60_complete===false
  &&report.independent_cold_subset_required===true,"Report bounded phase");
 if(!report.resume_complete||!report.runtime_restored||report.error!==null){
  ok(v.complete_exact_subset===false,"Failed resume cannot support cold");
  return rawOnly("Candidate journals retained after an interrupted or failed phase");
 }
 const memory=x=>ok(u.object(x)&&integer(x.current_rss_kib)&&x.current_rss_kib>0&&x.current_rss_kib<=245760
  &&integer(x.cyclic_objects_collected)&&x.cyclic_objects_collected>=0,"Live 240 MiB check");
 const loaded=(names,p)=>{eq(names,[...new Set(names)].sort(),"Loaded path set");for(const n of names)ok(n.endsWith(".py")&&Object.hasOwn(p,n),"Current loaded input");};
 memory(pre.memory);memory(restored.memory);memory(report.memory);
 loaded(pre.loaded_repository_python,prepared);loaded(report.loaded_repository_python,pins);
 eq(texts["phase"+report.profile+".json"],texts["report.json"],"Final exact phase snapshot");
 const attemptLines=texts["attempts.jsonl"].split("\n"),positiveLines=texts["positive.jsonl"].split("\n");
 const prefixPin=(lines,count)=>part(textPin(count?lines.slice(0,count).join("\n")+"\n":""));
 let priorAttemptCount=0,priorPositiveCount=0;
 for(let phase=0;phase<=report.profile;phase++){
  const pr=get("phase"+phase+".json");
  ok(pr.profile===phase&&pr.resume_complete===true&&pr.runtime_restored===true&&pr.error===null
    &&pr.requested_stop===false&&pr.batch===batch&&pr.targets===ids.length,"Each saved phase cleanly resumed");
  eq(pr.inputs,pins,"Each phase current closure");ok(pr.lease_sha256===leaseHash,"Each phase exact lease");
  ok(integer(pr.attempt_records)&&pr.attempt_records>=priorAttemptCount&&pr.attempt_records<=attempts.records.length
    &&integer(pr.positive_records)&&pr.positive_records>=priorPositiveCount&&pr.positive_records<=positives.records.length,"Monotone phase journal prefixes");
  eq(pr.attempts,prefixPin(attemptLines,pr.attempt_records),"Exact phase attempt prefix");
  eq(pr.positive,prefixPin(positiveLines,pr.positive_records),"Exact phase positive prefix");
  const aa=attempts.records.slice(0,pr.attempt_records),pp=positives.records.slice(0,pr.positive_records);
  const ss=aa.filter(x=>x.row.kind==="START"),dd=aa.filter(x=>x.row.kind==="DONE");
  const newStarts=aa.slice(priorAttemptCount).filter(x=>x.row.kind==="START");
  ok(newStarts.every(x=>x.row.profile===phase),"Only current profile issues new STARTs");
  const newPositives=pp.slice(priorPositiveCount);
  ok(newPositives.every(x=>starts.get(x.row.query_start_sequence).row.profile===phase),"Only current profile admits new positives");
  const pc={};for(const x of ss)pc[x.row.profile]=(pc[x.row.profile]||0)+1;
  eq(pr.profile_started_counts,pc,"Per-phase prefix START counts");
  const st=pr.statistics;
  eq(Object.keys(st).sort(),["new_native_queries","new_native_positives","resumed_actual_checks","new_actual_checks",
    "total_saved_starts","saved_pending_queries"].sort(),"Exact phase statistics keys");
  ok(Object.values(st).every(n=>integer(n)&&n>=0),"Integer bounded statistics");
  ok(st.new_native_queries===newStarts.length&&st.resumed_actual_checks===priorPositiveCount
    &&st.total_saved_starts===ss.length&&st.saved_pending_queries===ss.length-dd.length
    &&pr.new_profile_queries===newStarts.length,"Protected query/resume counters");
  if(pr.budget_stopped===false){
   ok(st.new_native_positives===newPositives.length&&st.new_actual_checks===newPositives.length
     &&pr.new_profile_positives===newPositives.length,"Uninterrupted positive counters");
  }else{
   ok(pr.budget_stopped===true,"Budget-stop flag");
   // A pending alarm can arrive immediately after the protected positive fsync/install,
   // before the two caller-side diagnostic increments. The cold proof never uses these counters.
   const n=newPositives.length,allowed=[[n,n,n],[n+1,n,n]];
   if(n>0)allowed.push([n,n-1,n-1],[n,n,n-1]);
   ok(st.new_actual_checks<=newStarts.length&&integer(pr.new_profile_positives)&&pr.new_profile_positives>=0
     &&allowed.some(tuple=>same(tuple,[st.new_actual_checks,st.new_native_positives,pr.new_profile_positives])),
     "Exact one-alarm diagnostic states around protected install");
  }
  const ci=sort(pp.map(x=>x.row.index));
  eq(pr.complete_indices,ci,"Phase admitted roots");eq(pr.unknown_indices,ids.filter(i=>!ci.includes(i)),"Phase explicit unknowns");
  ok(pr.complete_roots===ci.length&&pr.independent_cold_subset_required===true&&pr.whole_main60_complete===false,"Phase scope");
  priorAttemptCount=pr.attempt_records;priorPositiveCount=pr.positive_records;
 }
 const expectedStatus={present:true,complete_indices:complete,unknown_indices:unknown,complete_candidate:unknown.length===0,
  journal_matches:true,ready_for_cold:complete.length>0,requested_stop:report.requested_stop,resume_complete:true,
  runtime_restored:true,error:null,native_query_starts:starts.size};
 eq(v.candidate_status,expectedStatus,"Producer current candidate status");
 const coldPins={[PREFIX+"/authority.json"]:part(AUTH)};
 for(const[n,p]of Object.entries(a.files))if(Object.hasOwn(ps.proof_inputs,n)||n===ps.receipt||n.startsWith("ordinary-5x5x5/")||
  [PREFIX+"/cold.py",PREFIX+"/geometry.py",src.receipt,src.remaining,src.report,src.seed].includes(n))coldPins[n]=part(p);
 for(const n of ["candidate.json","report.json","inputs.json","positive.jsonl","attempts.jsonl","targets.json"])coldPins[OUT+"/"+n]=mp(n);
 ok(Object.keys(coldPins).length===40,"Cold40");
 let cold=null,digest=null;
 if(Object.hasOwn(texts,"verified.json")){
  cold=get("verified.json");
  ok(complete.length>0&&cold.format==="MAIN60-QUIET-H7-FANOUT-COLD-SUBSET-V1"&&cold.complete_exact_subset===true
   &&cold.batch===batch&&cold.batch_count===62&&cold.target_count===ids.length&&cold.root_count===complete.length,"Cold scope");
  eq(cold.complete_indices,complete,"Cold completed roots");eq(cold.unknown_indices,unknown,"Cold explicit unknowns");
  ok(cold.all_target_roots_complete===(unknown.length===0),"Exact bounded target completion");
  eq(cold.proof_inputs,coldPins,"Exact cold closure40");
  eq(cold.base_x,B,"Cold X base");eq(cold.before_o6,D,"Cold O base");
  eq(cold.remaining_by_root,Object.fromEntries(complete.map(i=>[i,0])),"Flat depths");
  ok(cold.max_reply_remaining===0&&cold.actual_callbacks===0&&cold.finite_nodes===0
   &&cold.actual_terminal_occurrences===complete.length,"Cold flat-only counts");
  for(const k of ["fresh_every_actual_terminal","flat_certificate_reduction_checked","no_OWIN_shortcut",
   "full_board_DRAW_only","runtime_restored"])ok(cold[k]===true,"Cold "+k);
  ok(cold.whole_main60_complete===false&&cold.new_opening_claimed===false,"No full-family promotion");
  digest=u.sha(u.bytes(complete.map(i=>enc([tasks.get(i).x7,sort([...D,installed[i].reply]),installed[i].policy])).join("")));
  ok(cold.terminal_signature_sha256===digest,"Actual terminal transcript");
  eq(cold.pure_continuation_fixtures.map(x=>x.index),complete,"Every cold root has a pure full play");
  cold.pure_continuation_fixtures.forEach((p,j)=>ok(p.reverse===Boolean(j%2)&&p.steps===56&&p.result==="DRAW"
   &&p.continued_checks===55&&integer(p.continued_after_O_wins)&&p.continued_after_O_wins>=0&&p.continued_after_O_wins<=55,"Pure full-board continuation"));
  loaded(cold.loaded_repository_python,coldPins);memory(get("verification_performance.json").performance);
 }
 eq(v.cold_checked_indices,cold?complete:[],"Export cold scope");
 ok(v.complete_exact_subset===(cold!==null)&&v.all_target_roots_complete===(cold!==null&&unknown.length===0),"Exact export completion");
 const run=get("run_result.json");
 ok(run.format==="MAIN60-QUIET-H7-FANOUT-RUN-V1"&&run.candidate_only===true&&run.complete_source===false
  &&run.whole_main60_complete===false&&run.batch===batch&&run.batch_count===62,"Run scope");
 eq([run.source_run,run.source_attempt,run.source_head],[String(observed.run),String(observed.attempt),observed.head],"Run source identity");
 eq(run.child_caps,{prepare:660,profile:360,cold:660},"Child caps");
 ok(run.run_budget_seconds===2700&&run.native_query_budget===1536&&run.profile_query_seconds===170&&run.rss_kib===245760,"Fixed run ceilings");
 ok(run.complete_exact_subset===(cold!==null)&&run.all_target_roots_complete===(cold!==null&&unknown.length===0),"Run completion scope");
 if(observed.conclusion==="success"){
  ok(run.completed_bounded_run===true&&run.error===null&&report.requested_stop===false,"Successful source must finish cleanly");
  eq(run.stages.map(s=>s.stage),["prepare",...Array.from({length:report.profile+1},(_,i)=>"profile"+i),...(complete.length?["cold"]:[])],"Exact bounded phases");
  for(const phase of run.stages){
   const cap=phase.stage==="prepare"?660:phase.stage==="cold"?660:360;
   ok(phase.returncode===0&&phase.timeout_seconds>0&&phase.timeout_seconds<=cap&&phase.seconds>=0&&phase.seconds<=phase.timeout_seconds+20,"Child bounded completion");
   const d=v.diagnostics[phase.stage+".log"];eq(phase.log,d.full,"Full child log pin");eq(d.tail,mp("diagnostics/"+phase.stage+".log.tail"),"Diagnostic tail pin");
   ok(d.full_in_artifact===true&&d.truncated===(d.full.bytes>d.tail.bytes),"Full raw log preserved");
  }
 }
 return{format:"MAIN60-QUIET-H7-FANOUT-RECOVERY-V1",status:"PASS",...evidence,
  complete_exact_subset:cold!==null,all_target_roots_complete:cold!==null&&unknown.length===0,
  batch,batch_count:62,selected_indices:ids,completed_indices:complete,unknown_indices:unknown,
  replies:Object.fromEntries(complete.map(i=>[i,installed[i].reply])),terminal_signature_sha256:digest,
  closures:{static:89,prepared:90,search:93,cold:cold?40:null},
  journal:{starts:starts.size,results:done.size,pending:starts.size-done.size,positives:positiveStarts.size,
   unknown_results:[...done.values()].filter(x=>x==="UNKNOWN").length,per_profile:counts},
  mask_hints:{original_records:45689,source_masks:origin.source_masks,with_transposes:origin.masks},
  proof_claim:cold?"Only the explicitly named actual H7 roots have a fresh independent cold subset receipt.":"Candidate-only evidence; no completed subset receipt.",
  coverage_gain_claimed:false};
}