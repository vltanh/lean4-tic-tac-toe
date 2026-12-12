function checkDelegatedMain24Small(delivery, spec, eligible, readRaw) {
 const normal=v=>v&&typeof v==="object"?(Array.isArray(v)?v.map(normal):Object.fromEntries(Object.entries(v).sort(([a],[b])=>a.localeCompare(b)).map(([k,x])=>[k,normal(x)]))):v;
 const eq=(a,b)=>JSON.stringify(normal(a))===JSON.stringify(normal(b)),pin=v=>({bytes:v.bytes,sha256:v.sha256});
 const need=(ok,msg)=>{if(!ok)throw Error(msg);},prefix="exploration/recovered_second_frontier001/winning_attack/main24_outside_fours001/";
 const base=Object.fromEntries(Object.entries({...spec.files,...spec.generated}).map(([n,p])=>[n,pin(p)]));
 base[prefix+"authority.json"]={bytes:21612,sha256:"0174988b004f4478c9d31f605e60d4277fa4e10ecc41117014e161c0066e1dbf"};
 need(delivery.source_run===48991559481&&delivery.source_head==="0dafe7a2944d64965cf4f9e714ec5324f9a4fd6c"&&delivery.run_attempt===1,"delivery source");
 need(Object.keys(delivery.files).length===delivery.file_count&&Object.values(delivery.files).reduce((s,p)=>s+p.bytes,0)===delivery.total_bytes,"delivery totals");
 const rows=[],records=[];
 for(const batch of delivery.batches){
  const out=prefix+"runs/actions-48991559481-1-batch"+batch;
  const read=name=>JSON.parse(readRaw(delivery.files[out+"/"+name].git_blob));
  const recovery=read("recovery_record.json"),receipt=read("materialized/verified.json"),targets=read("targets.json"),prep=read("preparation_manifest.json"),lease=read("materialized/inputs.json"),report=read("materialized/report.json"),pre=read("preflight.json"),rc=read("reconstruction.json");
  const s=recovery.source;
  need(s.batch===batch&&s.run_id===48991559481&&s.head_sha===delivery.source_head&&s.attempt===1&&s.output_prefix===out&&s.job_conclusion==="success","source");
  need(targets.batch===batch&&targets.batch_count===23&&targets.complete_source===false&&eq(targets.targets,eligible.filter((_,i)=>i%23===batch)),"partition");
  need(eq(targets.known64_zero_intersection,spec.completed64_indices),"old64");
  const selected=targets.targets.map(t=>t.index),complete=receipt.complete_indices;
  need(eq(selected,lease.target_indices)&&eq(selected,recovery.supplemental_checks.selected_indices),"selected");
  for(const value of [pre,prep,rc])need(eq(value.inputs,base),"base closure");
  const material={...base,...Object.fromEntries(Object.entries(prep.files).map(([n,p])=>[out+"/"+n,p])),[out+"/preparation_manifest.json"]:pin(delivery.files[out+"/preparation_manifest.json"])};
  for(const value of [lease,report])need(eq(value.inputs,material),"materialized closure");
  const cold=Object.fromEntries(Object.entries(spec.files).filter(([n])=>n.endsWith(".py")||n.startsWith("ordinary-5x5x5/")).map(([n,p])=>[n,pin(p)]));
  cold[prefix+"authority.json"]=base[prefix+"authority.json"];
  for(const[n,p]of Object.entries(prep.files))cold[out+"/"+n]=p;
  for(const n of ["preparation_manifest.json","materialized/candidate.json"])cold[out+"/"+n]=pin(delivery.files[out+"/"+n]);
  need(Object.keys(cold).length===46&&eq(cold,receipt.proof_inputs),"cold closure");
  for(const[n,p]of Object.entries(recovery.files))need(eq(p,delivery.files[out+"/"+n]),"recovery member");
  for(const[n,p]of Object.entries(prep.files))need(eq(p,pin(delivery.files[out+"/"+n]||recovery.artifact_only_reproducible_files_not_recovered[n])),"preparation member");
  need(new Set(complete).size===complete.length&&complete.every(i=>selected.includes(i))&&eq(selected.filter(i=>!complete.includes(i)),receipt.unknown_indices),"complete partition");
  need(eq(complete,report.complete_indices)&&eq(complete,recovery.supplemental_checks.complete_indices)&&complete.length===receipt.root_count&&complete.length===recovery.checks.cold_roots&&receipt.selected_parent_count===selected.length,"complete counts");
  need(receipt.complete_exact_subset===true&&receipt.whole_main24_complete===false&&receipt.new_opening_claimed===false&&receipt.full_main24_gate_still_required===true,"cold scope");
  need(receipt.actual_callbacks===recovery.checks.cold_callbacks&&receipt.actual_terminal_occurrences===recovery.checks.cold_terminals&&receipt.terminal_signature_sha256===recovery.checks.cold_terminal_digest,"cold statistics");
  need(report.unknown_H8_bindings===recovery.checks.unknown_H8_bindings&&recovery.checks.actual_partitions_and_full_journal_chains_checked===true&&recovery.supplemental_checks.full_journal_candidate_bijection===true,"delegated structure");
  need(rc.covered===7075726&&rc.retained_originals===36207&&eq(rc.remaining_by_flag,spec.expected_reconstruction.remaining_by_flag)&&rc.fresh_original_only_native_reconstruction===true&&rc.saved_selectors_used===false,"reconstruction");
  need(pre.all_native_python_flags_match===true&&pre.runtime_restored===true&&rc.runtime_restored===true&&receipt.runtime_restored_after_normal_and_nested_exception===true&&receipt.fresh_every_actual_terminal===true&&receipt.all_legal_X_children_checked===true&&receipt.loaded_repository_python_inputs_bound===true&&receipt.no_virtual_OWIN_shortcut===true,"runtime");
  need(report.lease_sha256===delivery.files[out+"/materialized/inputs.json"].sha256&&eq(report.journal,pin(delivery.files[out+"/materialized/positive.jsonl"]))&&report.statistics.native_game_queries===0,"journal bytes");
  for(const name of receipt.loaded_repository_python)need(!!receipt.proof_inputs[name],"loaded input");
  rows.push({batch,selected:selected.length,cold:complete.length,terminals:receipt.actual_terminal_occurrences,callbacks:receipt.actual_callbacks,unknown:report.unknown_H8_bindings,max_reply_remaining:receipt.max_reply_remaining,exact_partition:true,exact_46_input_closure:true,small_file_hashes_checked_by_root:true,full_journal_and_terminal_structure_recovered_by:"winning_attack",whole_main24_complete:false});
  records.push({batch,receipt,recovery});
 }
 return {rows,records};
}
