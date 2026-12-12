function checkFanoutReceipts(delivery,authority,observations,jobs,previousComplete,u){
 const ok=u.ok,same=u.same,part=p=>({bytes:p.bytes,sha256:p.sha256}),prefix=authority.prefix;
 ok(delivery.run.id===49006650322&&delivery.run.head==="5b03ac0a40b94fb4e6076db4bced7c2a2094015d"&&delivery.run.attempt===1,"Run binding");
 const wanted={"common.js":"7df5e7cdc984a7576d6bff545f7f09fc6f3391a7","decode.js":"40881597cde318c3f2367dd0993c3517b06e11d2","check.js":"17a8451dc2eb4558aec9b3a2c2100438b67ccb8c"};
 for(const[n,sha]of Object.entries(wanted))ok(delivery.consumers[n].git_blob===sha,"Reviewed consumer");
 ok(delivery.parser_review.git_blob==="8ff401fbc83b71405f3f7b60f03bfe35c6234f38"&&delivery.core_review.git_blob==="27b02d5ad8a321ba0aa6e1f753cd86cb4f1e97df","Independent audits");
 const all=new Set(previousComplete),sum=Object.fromEntries(Object.keys(delivery.counts).map(k=>[k,0])),reports=[];
 ok(delivery.checks.length===delivery.batches.length,"Batch count");
 for(const q of delivery.checks){
  const n=q.batch;ok(delivery.batches.includes(n)&&authority.seeds[String(n)],"Selected batch");
  const s=authority.seeds[String(n)],base=prefix+"/runs/actions-49006650322-1-batch"+n+"/",obs=observations[String(n)],rec=u.parse(obs.recovery),v=u.parse(obs.receipt),lease=u.parse(obs.lease);
  const job=jobs.find(j=>j.id===q.job_id);
  ok(job&&job.name==="Batch "+n&&job.run_id===49006650322&&job.run_attempt===1&&job.head_sha===delivery.run.head&&job.status==="completed"&&job.conclusion==="success","Observed job");
  ok(same(rec.checks,q)&&rec.source_job.id===job.id&&rec.original_bytes_unchanged===true,"Producer recovery binding");
  ok(rec.original_export_members+2===Object.keys(rec.files).length&&rec.files["exports/bundle.json.gz"]&&rec.files["exports/original_job.log"],"Original members plus exact gzip and log");
  for(const[name,pin]of Object.entries(rec.files))ok(same(pin,delivery.files[base+name]),"Original file pin "+name);
  for(const[name,pin]of [["exports/original_job.log",rec.original_log],["exports/bundle.json.gz",rec.gzip]])ok(same(part(pin),part(delivery.files[base+name])),"Outer file pin "+name);
  const expected=Object.fromEntries(Object.entries({...authority.files,...s.files}).map(([p,v])=>[p,part(v)]));expected[prefix+"/authority.json"]={bytes:90596,sha256:"d019e3ee11206c155ac1386e8b0e260ba517b53b3666218976b58a7756002264"};
  ok(Object.keys(expected).length===39&&same(lease.inputs,expected)&&lease.source_batch===n,"Exact39 input lease");
  ok(same(lease.profiles,authority.profiles)&&same(lease.limits,authority.limits)&&lease.no_H9_expansion===true,"Fixed scheduling limits");
  ok(v.source_batch===n&&v.format==="MAIN24-H8-FANOUT-COLD-SUBSET-V1","Cold receipt");
  for(const k of ["complete_exact_subset","all_legal_X_children_checked","fresh_every_actual_terminal","journal_candidate_bijection_checked","loaded_repository_python_inputs_bound","runtime_restored_after_normal_and_nested_exception","no_virtual_OWIN_shortcut","no_new_H9_expansion"])ok(v[k]===true,k);
  ok(v.whole_main24_complete===false&&v.new_opening_claimed===false&&q.whole_main24_complete===false,"Scope");
  const fields={root_count:"complete_roots",new_completed_roots:"new_complete_roots",resolved_H8_bindings:"resolved_H8_bindings",unknown_H8_bindings:"unknown_H8_bindings",actual_callbacks:"cold_callbacks",actual_terminal_occurrences:"cold_terminal_occurrences",terminal_signature_sha256:"cold_terminal_signature_sha256",original_finite_H8_children_retained:"retained_finite_children",original_known_bindings_retained:"retained_payloads",queries_started:"native_starts"};
  for(const[k,f]of Object.entries(fields))ok(v[k]===q[f],"Count/digest "+k);
  ok(same(v.complete_indices,q.complete_indices)&&same(v.unknown_indices,q.partial_indices)&&q.complete_indices.length===q.complete_roots&&q.partial_indices.length===q.partial_roots,"Exact subsets");
  ok(q.complete_roots+q.partial_roots===s.expected.parents&&q.complete_roots===s.expected.complete_parents+q.new_complete_roots,"Parent delta");
  ok(q.retained_payloads===s.expected.known_bindings&&q.retained_finite_children===s.expected.finite_H8_children&&q.initial_missing_bindings===s.expected.unknown_bindings,"Old payload counts");
  ok(q.resolved_H8_bindings+q.unknown_H8_bindings===q.initial_missing_bindings&&q.native_starts<=384&&q.starts_by_profile.every(x=>Number.isInteger(x)&&x>=0&&x<=128),"Scheduling and residual");
  ok(q.cold===true&&q.job_conclusion==="success"&&q.old_payloads_unchanged===true&&q.full_journal_candidate_bijection===true,"Audited consumer pass");
  ok(v.root_child_bindings===111*v.root_count&&v.max_reply_remaining>=1&&v.max_reply_remaining<=2,"Finite depth");
  ok(v.finite_nodes-v.root_count===v.actual_callbacks-v.actual_terminal_occurrences,"Internal finite nodes");
  ok(Object.keys(v.proof_inputs).length===49,"Cold49 closure");
  for(const[path,pin]of Object.entries(v.proof_inputs)){const expectedPin=expected[path]||delivery.files[path];ok(expectedPin&&same(pin,part(expectedPin)),"Current cold pin "+path);}
  for(const i of q.complete_indices){ok(!all.has(i),"Disjoint completed roots");all.add(i);}
  const values={parents:q.roots,completed:q.complete_roots,newly_completed:q.new_complete_roots,partial:q.partial_roots,resolved_bindings:q.resolved_H8_bindings,remaining_bindings:q.unknown_H8_bindings,cold_callbacks:q.cold_callbacks,cold_terminals:q.cold_terminal_occurrences,retained_finite_children:q.retained_finite_children};
  for(const k of Object.keys(sum))sum[k]+=values[k];
  reports.push({batch:n,job_id:q.job_id,complete:q.complete_roots,new_complete:q.new_complete_roots,unknown_H8:q.unknown_H8_bindings,cold_terminals:q.cold_terminal_occurrences,digest:q.cold_terminal_signature_sha256});
 }
 ok(same(sum,delivery.counts),"Group counts");
 ok(Object.keys(delivery.files).length===delivery.file_count&&Object.values(delivery.files).reduce((s,p)=>s+p.bytes,0)===delivery.total_bytes,"Archive inventory");
 for(const path of Object.keys(delivery.files))ok(delivery.batches.some(n=>path.startsWith(prefix+"/runs/actions-49006650322-1-batch"+n+"/"))&&!path.includes("/../"),"Archival path");
 return {format:"MAIN24-FANOUT002-ROOT-RECEIPT-AND-CLOSURE-CHECK-V1",status:"PASS",batches:delivery.batches,counts:sum,reports,all_receipt_and_recovery_text_pins_authenticated_by_caller:true,all39_static_and49_cold_closures_checked:true,all_observed_jobs_success:true,previous_complete_indices_disjoint:true,original_full_member_verification:"Performed by winning_attack with the unchanged independently audited consumer. This root checker authenticates fetched receipts, leases, recovery maps and archive inventory; it does not decode every original archive.",native_or_local_game_replay_by_root:false,whole_source_claimed:false,complete_indices:delivery.checks.flatMap(r=>r.complete_indices)};
}
