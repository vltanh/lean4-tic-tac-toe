function checkFinalFanout(index,deliveries,checks,jobs,missing,residual,h9,rootGeometry) {
 const ok=(v,m)=>{if(!v)throw Error(m)},sorted=a=>a.slice().sort((a,b)=>a-b),key=a=>sorted(a).join(","),canon=v=>Array.isArray(v)?v.map(canon):v&&typeof v==="object"?Object.fromEntries(Object.keys(v).sort().map(k=>[k,canon(v[k])])):v,same=(a,b)=>JSON.stringify(canon(a))===JSON.stringify(canon(b));
 const expected=Array.from({length:23},(_,i)=>i).filter(i=>i!==19),pins={},byBatch=new Map(checks.map(q=>[q.batch,q]));
 for(const d of deliveries)for(const[p,v]of Object.entries(d.files)){ok(!pins[p]||same(pins[p],v),"Conflicting archive pin");pins[p]=v;}
 ok(index.source_run===49006650322&&index.source_attempt===1&&index.source_head==="5b03ac0a40b94fb4e6076db4bced7c2a2094015d","Source identity");
 ok(same(index.batches,expected)&&index.job_count===22&&index.all_success===true&&checks.length===22&&byBatch.size===22,"All22");
 const sum={parents:0,complete:0,new_complete:0,partial:0,initial_unknown_bindings:0,resolved_bindings:0,remaining_bindings:0,native_starts:0,cold_terminals:0,cold_callbacks:0,retained_finite_children:0},complete=new Set(),partial=new Set();
 for(const n of expected){
  const q=byBatch.get(n),b=index.per_batch.find?index.per_batch.find(b=>b.batch===n):index.per_batch[String(n)];
  ok(q&&b&&b.batch===n,"Batch entry");
  const job=jobs.find(j=>j.id===q.job_id);ok(job&&job.run_id===index.source_run&&job.run_attempt===1&&job.head_sha===index.source_head&&job.name==="Batch "+n&&job.status==="completed"&&job.conclusion==="success","Observed successful job");
  const field={job_id:"job_id",output:"output",roots:"roots",complete:"complete_roots",new_complete:"new_complete_roots",partial:"partial_roots",remaining_bindings:"unknown_H8_bindings",retained_finite_children:"retained_finite_children",cold_terminal_occurrences:"cold_terminal_occurrences",cold_callbacks:"cold_callbacks",cold_terminal_signature_sha256:"cold_terminal_signature_sha256",static_proof_inputs:"static_proof_inputs",cold_proof_inputs:"cold_proof_inputs",complete_indices:"complete_indices",partial_indices:"partial_indices"};
  for(const[k,v]of Object.entries(field))ok(same(b[k],q[v]),"Check equality "+n+" "+k);
  ok(b.conclusion==="success"&&q.static_proof_inputs===39&&q.cold_proof_inputs===49,"Closures");
  for(const[k,suffix]of Object.entries({recovery:"exports/recovery.json",candidate:"candidate.json",verified:"verified.json",gzip:"exports/bundle.json.gz",original_log:"exports/original_job.log"}))ok(same(b[k],pins[q.output+"/"+suffix]),"Archived pin "+n+" "+k);
  const vals={parents:q.roots,complete:q.complete_roots,new_complete:q.new_complete_roots,partial:q.partial_roots,initial_unknown_bindings:q.initial_missing_bindings,resolved_bindings:q.resolved_H8_bindings,remaining_bindings:q.unknown_H8_bindings,native_starts:q.native_starts,cold_terminals:q.cold_terminal_occurrences,cold_callbacks:q.cold_callbacks,retained_finite_children:q.retained_finite_children};
  for(const k of Object.keys(sum))sum[k]+=vals[k];
  for(const i of q.complete_indices){ok(!complete.has(i)&&!partial.has(i),"Unique complete root");complete.add(i);}
  for(const i of q.partial_indices){ok(!complete.has(i)&&!partial.has(i),"Unique partial root");partial.add(i);}
 }
 ok(same(sum,index.fanout_counts),"Fanout sum");
 ok(complete.size===2648&&partial.size===33&&sum.cold_terminals===295440&&sum.cold_callbacks===295454&&sum.retained_finite_children===14,"Exact totals");
 ok(same(index.family_counts,{four_gap_roots:2867,previous_cold64:64,previous_pilot19:122,complete:2834,partial:33,remaining_H8_bindings:51,newly_completed_parents:1029,resolved_H8_bindings:2862}),"Family counts");
 ok(index.all_original_logs_gzip_members_saved===true&&index.all_seed_payloads_unchanged===true&&index.independent_structural_consumer_reexecuted===true&&index.native_or_local_game_replay_here===false&&index.source_complete===false,"Scope");
 const B=[1,91,93],O=[0,24,31,33,62,124],vars=Array.from({length:125},(_,i)=>i).filter(i=>!B.includes(i)&&!O.includes(i)),C=(n,k)=>{let v=1;if(n<k)return 0;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return v;};
 const decode=index=>{ok(Number.isInteger(index)&&index>=0&&index<C(116,4),"Colex bounds");const out=[...B];let i=index,m=115;for(let k=4;k>0;k--){while(C(m,k)>i)m--;out.push(vars[m]);i-=C(m,k);m--;}ok(i===0,"Colex remainder");return sorted(out);};
 const bindings=new Set(),parents=new Set(),pres=new Map(),posts=new Map();let local=0;
 for(const v of missing){const q=byBatch.get(v.batch);ok(q&&v.value.bindings===q.unknown_H8_bindings&&v.value.tasks.length===q.unknown_actual_H8_boards,"Missing counts");local+=v.value.tasks.length;
  for(const t of v.value.tasks){ok(t.x8.length===8&&new Set(t.x8).size===8&&t.before_o7.length===7&&new Set(t.before_o7).size===7&&t.x8.every(p=>!t.before_o7.includes(p))&&O.every(p=>t.before_o7.includes(p)),"Actual board");ok(t.tactics.xwin===false&&t.tactics.forced_replies.length===1,"Single forced child");
   const hole=t.tactics.forced_replies[0];ok(!t.x8.includes(hole)&&!t.before_o7.includes(hole),"Legal forced O8");const pk=key(t.x8)+"|"+key(t.before_o7),sk=key(t.x8)+"|"+key([...t.before_o7,hole]);ok(t.key===pk,"Pre key");pres.set(pk,t);posts.set(sk,{x:t.x8,o:sorted([...t.before_o7,hole])});
   for(const [parent,xp]of t.bindings){const x7=decode(parent);ok(!x7.includes(xp)&&same(sorted([...x7,xp]),t.x8)&&x7.every(p=>!t.before_o7.includes(p)),"Actual parent/X8 binding");ok(partial.has(parent),"Partial parent membership");const k=parent+","+xp;ok(!bindings.has(k),"Unique missing binding");bindings.add(k);parents.add(parent);}
  }
 }
 ok(bindings.size===51&&parents.size===33&&local===49&&pres.size===27&&posts.size===15,"Residual counts");
 ok(rootGeometry.input_residual_bindings===51&&rootGeometry.input_actual_H8_boards===27&&rootGeometry.post_O8_states===15&&rootGeometry.H9_bindings===1635&&same(rootGeometry.H9_types,{QUIET:1635})&&rootGeometry.actual_O8_wins===0&&rootGeometry.orbits.length===15,"Independent109line/192motion census");
 ok(same([...posts.keys()].sort(),rootGeometry.states.map(s=>key(s.x)+"|"+key(s.o)).sort()),"Independent poststates");
 ok(residual.remaining_bindings===51&&residual.batch_local_remaining_boards===49&&residual.distinct_pre_O8_boards===27&&residual.distinct_forced_post_O8_boards===15,"Delegate residual counts");
 ok(same(residual.pre_O8_groups.map(s=>s.key).sort(),[...pres.keys()].sort())&&same(residual.post_O8_groups.map(s=>s.key).sort(),[...posts.keys()].sort()),"Delegate exact boards");
 ok(residual.donors_are_proposals_only===true&&residual.fresh_actual_or_cold_reuse_executed===false&&residual.policies_modified===false,"Donor scope");
 ok(h9.lines===109&&h9.poststates===15&&h9.X9_bindings===1635&&h9.all_X9_quiet===true&&h9.actual_O8_wins.length===0&&h9.geometry_only===true&&h9.certificate_or_source_claim===false,"H9 scope");
 const seen=new Set();let donors=0;
 for(const s of h9.states){ok(posts.has(s.key)&&!seen.has(s.key),"H9 state");seen.add(s.key);const p=posts.get(s.key);ok(same(s.x,p.x)&&same(s.o,p.o),"H9 parent");
  const legal=Array.from({length:125},(_,i)=>i).filter(i=>!p.x.includes(i)&&!p.o.includes(i));ok(same(s.children.map(c=>c.arrival),legal)&&legal.length===109,"All109 arrivals");
  for(const child of s.children){ok(same(child.x9,sorted([...p.x,child.arrival]))&&same(child.before_o8,p.o),"Actual H9 board");ok(child.tactics.xwin===false&&child.tactics.owin===false&&child.tactics.holes.length===0&&child.tactics.fork_constraints.length===0,"Quiet child");}
  if(s.exact_flat_donor)donors++;
 }
 ok(seen.size===15&&donors===3,"Three candidate donor states");
 return {format:"MAIN24-FANOUT002-FINAL-ROOT-INDEX-AND-GEOMETRY-CHECK-V1",status:"PASS",source_run:index.source_run,source_head:index.source_head,batches:expected,fanout:sum,family:index.family_counts,all22_index_bindings_equal_previously_checked_receipts:true,all22_successful_jobs_independently_observed:true,all22_missing_files_separately_fetched_and_hashed:true,all51_actual_colex_parent_bindings_checked:true,residuals:{bindings:51,partial_parents:33,batch_local_boards:49,distinct_pre_O8:27,distinct_post_O8:15,pairwise_distinct_192_motion_orbits:15,all_legal_H9_boards:1635,quiet_H9_boards:1635,candidate_flat_donor_states:3,proposed_remaining_H9_states:12,proposed_remaining_H9_children:1308},donor_certificates_not_replayed_here:true,native_or_local_game_replay_by_root:false,complete_source:false,whole_game_solved:false};
}
