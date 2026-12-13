function aggregateQuietFanout(records,authority,selection,sourceJobs,u,git){
 "use strict";
 const {ok,same}=u,eq=(a,b,m)=>ok(same(a,b),m),part=x=>({bytes:x.bytes,sha256:x.sha256});
 const canonical=v=>Array.isArray(v)?"["+v.map(canonical).join(",")+"]":v&&typeof v==="object"?"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+canonical(v[k])).join(",")+"}":JSON.stringify(v);
 const enc=v=>canonical(v)+"\n";
 const PREFIX="exploration/recovered_second_frontier001/components/main60_quiet_h7_fanout001";
 ok(authority.prefix===PREFIX&&authority.batch_count===62&&authority.remaining_actual_quiet===3918,"Frozen domain");
 ok(records.length===62&&sourceJobs.jobs.length===62,"All62 records required");
 eq(selection.batches,authority.batches,"Exact independent partition");
 const expected=authority.batches.flat(),seen=new Set(),entries={},receipts=[],batchRows=[],transcript=[];
 const proofInputs={},shared={};
 const authPin={bytes:103580,sha256:"9e2a573890fc70989592c926118560931ebab05a6fbea950ea73d8f6b2095784"};
 shared[PREFIX+"/authority.json"]=authPin;
 const ps=authority.pilot_source,src=authority.target_source;
 for(const[n,p]of Object.entries(authority.files))if(Object.hasOwn(ps.proof_inputs,n)||n===ps.receipt||n.startsWith("ordinary-5x5x5/")||
  [PREFIX+"/cold.py",PREFIX+"/geometry.py",src.receipt,src.remaining,src.report,src.seed].includes(n))shared[n]=part(p);
 ok(Object.keys(shared).length===34,"Shared34 cold inputs");
 function merge(map){for(const[n,p]of Object.entries(map)){if(Object.hasOwn(proofInputs,n))eq(proofInputs[n],p,"Conflicting shared pin");proofInputs[n]=p;}}
 merge(shared);
 const totals={starts:0,results:0,pending:0,positives:0,unknown_results:0,per_profile:{}},allComplete=[],allUnknown=[];
 for(let batch=0;batch<62;batch++){
  const r=records[batch],v=r.result,job=sourceJobs.jobs[batch],ids=authority.batches[batch];
  const out=PREFIX+"/runs/actions-49049073826-1-batch-"+batch;
  ok(r.batch===batch&&v.format==="MAIN60-QUIET-H7-FANOUT-RECOVERY-V1"&&v.status==="PASS","Accepted batch");
  eq(v.source,{run:49049073826,job:job.job,attempt:1,head:"73c71f4e065d6fc675f422e6170cbe13c8411762",
   workflow:".github/workflows/main60_quiet_h7_fanout001.yml",batch,job_name:"quiet-batch-"+batch,conclusion:"success"},"Exact source job");
  eq(v.selected_indices,ids,"Disjoint batch domain");
  eq(v.closures,{static:89,prepared:90,search:93,cold:40},"Fresh current closures");
  ok(v.complete_exact_subset===true&&v.coverage_gain_claimed===false&&v.whole_main60_complete===false,"Cold subset scope");
  const complete=v.completed_indices,unknown=v.unknown_indices;
  eq([...complete,...unknown].sort((a,b)=>a-b),ids,"Completed/unknown partition");
  ok(new Set([...complete,...unknown]).size===ids.length,"No overlapping status");
  eq(Object.keys(r.entries).map(Number).sort((a,b)=>a-b),complete,"Exact admitted entries");
  const candidate={format:"MAIN60-QUIET-H7-FANOUT-CANDIDATE-V1",candidate_only:true,complete_source:false,
   base_x:[0,1,120],before_o6:[4,31,33,60,62,91],batch,target_indices:ids,entries:r.entries,
   unknown_indices:unknown,complete_candidate:unknown.length===0};
  const raw=u.bytes(enc(candidate));
  eq(u.rawMeta(raw),part(r.files[out+"/candidate.json"]),"Exact source candidate bytes");
  ok(git.gitBlob(raw)===r.files[out+"/candidate.json"].git_blob,"Exact candidate Git identity");
  const local=[];
  for(const t of selection.target_batches[batch]){
   if(!Object.hasOwn(r.entries,t.index))continue;
   ok(!seen.has(t.index),"Distinct actual root");seen.add(t.index);
   const entry=r.entries[t.index];ok(t.reply_order.includes(entry.reply),"Actual legal reply");
   const cert=entry.policy;ok(Array.isArray(cert)&&cert.length===2&&Number.isInteger(cert[0])&&cert[0]>=0&&cert[0]<3
    &&Array.isArray(cert[1])&&cert[1].length===5&&cert[1].every(x=>Number.isInteger(x)&&x>=0&&x<33554432),"Flat payload");
   entries[t.index]=entry;
   const line=enc([t.x7,[4,31,33,60,62,91,entry.reply].sort((a,b)=>a-b),cert]);local.push(line);transcript.push(line);
  }
  ok(u.sha(u.bytes(local.join("")))===v.terminal_signature_sha256,"Actual batch transcript");
  const cold={...shared};
  for(const name of ["candidate.json","report.json","inputs.json","positive.jsonl","attempts.jsonl","targets.json"]){
   const pin=r.files[out+"/"+name];eq(part(pin),part(v.original_members[name]),"Exact cold member");cold[out+"/"+name]=part(pin);
  }
  ok(Object.keys(cold).length===40,"Actual cold40");merge(cold);
  const receipt=r.files[out+"/verified.json"];eq(part(receipt),part(v.original_members["verified.json"]),"Exact source receipt");
  merge({[out+"/verified.json"]:part(receipt)});
  receipts.push({batch,job:job.job,path:out+"/verified.json",...receipt,candidate:{path:out+"/candidate.json",...r.files[out+"/candidate.json"]}});
  for(const k of ["starts","results","pending","positives","unknown_results"])totals[k]+=v.journal[k];
  for(const[k,n]of Object.entries(v.journal.per_profile))totals.per_profile[k]=(totals.per_profile[k]||0)+n;
  allComplete.push(...complete);allUnknown.push(...unknown);
  batchRows.push({batch,job:job.job,selected:ids.length,complete:complete.length,unknown:unknown.length,
   terminal_signature_sha256:v.terminal_signature_sha256,manifest:r.files[PREFIX+"/recovery001/batch-"+String(batch).padStart(2,"0")+"/manifest.json"],
   consumer:r.files[PREFIX+"/recovery001/batch-"+String(batch).padStart(2,"0")+"/consumer.json"]});
 }
 eq([...allComplete,...allUnknown].sort((a,b)=>a-b),expected,"All3918 actual targets retained");
 ok(expected.length===3918&&new Set(expected).size===3918,"Exact whole partition");
 ok(Object.keys(proofInputs).length===468,"Union468 including62 receipts");
 const digest=u.sha(u.bytes(transcript.join("")));
 return{
  catalog:{format:"MAIN60-QUIET-H7-FANOUT-ASSEMBLED-POLICIES-V1",base_x:[0,1,120],before_o6:[4,31,33,60,62,91],
   target_indices:expected,completed_indices:allComplete,unknown_indices:allUnknown,entries,
   source_receipts:receipts,entry_values_preserved:true,source_batch_count:62,terminal_signature_sha256:digest,
   assembled_from_accepted_cold_subsets:true,standalone_certificate_replay_performed:false,whole_main60_complete:false,coverage_gain_claimed:false},
  inputs:{format:"MAIN60-QUIET-H7-FANOUT-COLD-INPUT-UNION-V1",files:proofInputs,shared_cold_inputs:34,
   child_output_inputs:372,child_receipts:62,current_inputs:468,derived_catalog_and_new_adapters_are_not_in_this_union:true},
  summary:{format:"MAIN60-QUIET-H7-FANOUT-AGGREGATE-RECOVERY-V1",source_run:49049073826,source_attempt:1,
   source_head:"73c71f4e065d6fc675f422e6170cbe13c8411762",batch_count:62,selected_roots:3918,completed_roots:allComplete.length,
   unknown_indices:allUnknown,all_target_roots_cold_complete:allUnknown.length===0,distinct_actual_roots:seen.size,
   pure_full_board_DRAW_fixtures:allComplete.length,flat_terminal_occurrences:allComplete.length,
   finite_nodes:0,actual_callbacks:0,terminal_signature_sha256:digest,journal:totals,
   per_batch_current_input_counts:{static:89,prepared:90,search:93,cold:40},current_cold_union_inputs:468,
   source_receipts:receipts,batches:batchRows,prior_pilot16_excluded:true,prior_pilot_receipt:part(authority.files[ps.receipt]),
   whole_main60_complete:false,new_opening_claimed:false,coverage_gain_claimed:false,
   certificate_or_native_replay_performed_here:false}
 };
}