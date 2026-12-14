function derivePrimary026Seeds(u, refs) {
 const ok=u.ok, same=(a,b,m)=>ok(u.same(a,b),m), parse=raw=>u.parse(raw), meta=raw=>u.rawMeta(u.bytes(raw));
 const old=parse(refs.oldTargets), oldHints=parse(refs.oldHints), hints=parse(refs.hints),
       history=parse(refs.history), priority=parse(refs.priority), domain=parse(refs.domain),
       audit=parse(refs.audit), accepted=parse(refs.accepted008);
 const n=234136, byteCount=Math.ceil(n/8);
 function bitset(v,count,label){
  ok(v.encoding==="LSB0-COLEX-BITSET-V1"&&v.universe===n&&v.bytes===byteCount,label+" shape");
  const b=u.b64decode(v.base64);
  ok(b.length===byteCount&&u.sha(b)===v.sha256&&u.b64encode(b)===v.base64,label+" bytes");
  ok((b[byteCount-1]>>(n%8||8))===0,label+" padding");
  const xs=[];for(let i=0;i<n;i++)if(b[i>>3]&(1<<(i&7)))xs.push(i);
  ok(xs.length===count,label+" cardinality");return {b,xs};
 }
 const oldSet=bitset(old.target_mask,204,"old"), admitted=bitset(domain.H8_mask,34,"accepted008");
 ok(old.target_count===204&&old.accepted_primary_positions===60191,"old scope");
 ok(accepted.status==="ACCEPTED_COMPLETED_ORDINARY_H7_SOURCE"&&accepted.sourceCompletionAccepted===true&&
    accepted.source_job_success===true&&accepted.complete_ordinary_H7===true&&accepted.selected_H7_roots===34,
    "accepted source008 premise");
 ok(accepted.whole_H7_frame_complete===false&&accepted.ordinary_opening_complete===false,"accepted scope limited");
 const acceptedPath="exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source008/selected_domain.json";
 same(u.pin(accepted.default_inputs[acceptedPath]),meta(refs.domain),"accepted exact selected domain");
 same(old.frame,domain.child_frame,"counter frame");
 same(old.frame,history.frame,"history frame");same(old.frame,hints.frame,"hint frame");
 ok(domain.selected_positions===34&&domain.counter_O7===32&&domain.forced_X8===34,"counter interface");
 const removed=new Set(admitted.xs), oldIndices=new Set(oldSet.xs);
 ok(admitted.xs.every(i=>oldIndices.has(i)),"accepted008 subset");
 const remaining=oldSet.xs.filter(i=>!removed.has(i)), bits=new Uint8Array(byteCount);
 remaining.forEach(i=>bits[i>>3]|=1<<(i&7));
 const mask={encoding:"LSB0-COLEX-BITSET-V1",universe:n,...u.rawMeta(bits),base64:u.b64encode(bits)};
 same({...mask,set_bits:170},history.selected_residual,"derived schedule mask");
 same({...mask,set_bits:170},audit.unknown_bitset,"derived audit mask");
 ok(audit.regular_unknown===70&&audit.hard_unknown===100&&audit.unknown===170&&audit.accepted_total===60191&&
    audit.new_unaccepted_candidates===34,"fresh audit boundary");
 const choose=(a,k)=>{if(a<k)return 0;let z=1;for(let j=1;j<=k;j++)z=z*(a-j+1)/j;return z;};
 function decode(index,frame=old.frame){
  let c=frame.variables.length-1, rest=index, xs=[];
  for(let k=frame.degree;k>=1;k--){while(choose(c,k)>rest)c--;xs.push(frame.variables[c]);rest-=choose(c,k);c--;}
  ok(rest===0,"colex decode");return [...frame.base_x,...xs].sort((a,b)=>a-b);
 }
 function index(xs,frame=old.frame){
  const variable=xs.filter(x=>!frame.base_x.includes(x)).sort((a,b)=>a-b);
  ok(variable.length===frame.degree,"colex degree");
  return variable.reduce((z,p,k)=>{const j=frame.variables.indexOf(p);ok(j>=0,"colex member");return z+choose(j,k+1);},0);
 }
 const xy=p=>Math.floor(p/5)%5*25+Math.floor(p/25)*5+p%5, remainingSet=new Set(remaining);
 const hard=remaining.filter(i=>{const x=decode(i);return x.includes(20)&&x.includes(100);});
 const hardSet=new Set(hard), regular=remaining.filter(i=>!hardSet.has(i));
 ok(hard.length===100&&regular.length===70,"regular/hard partition");
 for(const i of remaining){
  const x=decode(i);ok(index(x)===i&&remainingSet.has(index(x.map(xy))),"XY closure");
  if(!hardSet.has(i))ok([20,100].filter(q=>!x.includes(q)&&!old.frame.before_o.includes(q)).length===1,"one legal endpoint");
 }
 ok(priority.target_count===170&&priority.regular_count===70&&priority.hard_count===100,"priority scope");
 ok(priority.scan_order.length===170&&new Set(priority.scan_order).size===170,"priority unique");
 same([...priority.scan_order].sort((a,b)=>a-b),remaining,"priority exact mask");
 same(priority.scan_order.slice(70).sort((a,b)=>a-b),hard,"hard suffix");
 ok(u.sha(u.bytes(u.encoded(priority.scan_order)))===priority.scan_order_sha256,"scan hash");
 ok(history.format==="PRIMARY026-HISTORICAL-QUERY-SCHEDULE-PROPOSAL-V1"&&history.candidate_only===true&&
    history.complete_source===false&&history.prior_coverage_imported===false&&history.prior_validity_inherited===false&&
    history.completed_attempts_may_repeat_replies===true,"history flags");
 ok(history.entries.length===70&&history.regular_targets===70&&history.hard_targets_excluded_from_queries===100,"history scope");
 same(history.entries.map(e=>e.index),regular,"history exact regulars");
 let attempts=0,repeats=0,distinct=0;const positions=new Set(),histogram={};
 for(const e of history.entries){
  same(e.x,decode(e.index),"history x");ok(Number.isSafeInteger(e.completed_attempts)&&e.completed_attempts>=19&&e.completed_attempts<=27,"attempt range");
  ok(Number.isSafeInteger(e.prior_scan_position)&&e.prior_scan_position>=0&&e.prior_scan_position<104&&!positions.has(e.prior_scan_position),"old scan slot");
  positions.add(e.prior_scan_position);
  same([...new Set(e.tried_replies)].sort((a,b)=>a-b),e.tried_replies,"distinct sorted replies");
  ok(e.tried_replies.every(q=>Number.isSafeInteger(q)&&q>=0&&q<125&&!e.x.includes(q)&&!old.frame.before_o.includes(q)),"historical legal replies");
  ok(e.completed_attempts-e.tried_replies.length===e.repeated_attempts,"repeat arithmetic");
  ok([8,9].includes(e.current025_queries)&&e.completed_attempts-e.current025_queries>=11&&e.completed_attempts-e.current025_queries<=18,"current025 attempts");
  const endpoints=[20,100].filter(q=>!e.x.includes(q)&&!old.frame.before_o.includes(q));
  same(e.growth8_endpoint_replies_in025,endpoints,"current endpoint history");
  same(e.growth8_endpoint_replies_cumulative,endpoints,"cumulative endpoint history");
  same(e.growth8_endpoint_debt,[],"zero debt");ok(e.last_growth===8,"growth history");
  ok(e.current025_endpoint_retries_by_pass.length===2&&e.current025_endpoint_retries_by_pass.every(q=>q===null||endpoints.includes(q)),"pass retry history");
  attempts+=e.completed_attempts;repeats+=e.repeated_attempts;distinct+=e.tried_replies.length;
  histogram[e.completed_attempts]=(histogram[e.completed_attempts]||0)+1;
 }
 ok(attempts===1513&&repeats===402&&distinct===1111,"history totals");
 same(histogram,{"19":17,"20":5,"21":10,"22":14,"23":15,"24":2,"25":4,"26":2,"27":1},"histogram");
 ok(hints.format==="PRIMARY025-FINDER-MASK-HINTS-V1"&&hints.candidate_only===true&&hints.complete_source===false&&
    hints.hints_only===true&&hints.native_or_public_validity_inherited===false&&hints.current_Coverage_prior_imports===0,"hint flags");
 ok(hints.mask_count===1943&&hints.masks.length===1943&&oldHints.mask_count===1934,"hint counts");
 same([...new Set(hints.masks)].sort((a,b)=>a-b),hints.masks,"sorted unique hints");
 ok(hints.masks.every(h=>Number.isSafeInteger(h)&&h>=0&&h<2**25),"25-bit hints");
 const hintSet=new Set(hints.masks);ok(oldHints.masks.every(h=>hintSet.has(h)),"hint superset");
 same(hints.source_previous_hints,meta(refs.oldHints),"hint previous pin");
 function submask(xs){const b=new Uint8Array(byteCount);xs.forEach(i=>b[i>>3]|=1<<(i&7));return {encoding:mask.encoding,universe:n,...u.rawMeta(b),set_bits:xs.length};}
 const target=JSON.parse(refs.oldTargets);
 for(const k of ["original024","original024_binding","original024_recovery","additional_hint_sources","prior_candidate_pool","prior_union_audit","priority_source"])
  delete target[k];
 Object.assign(target,{
  format:"PRIMARY026-UNION-RESIDUAL-TARGETS-V1",target_count:170,regular_query_count:70,
  target_mask:mask,selection:{mode:"only_pinned_bitset",encoding:mask.encoding,universe:n,bytes:mask.bytes,sha256:mask.sha256},
  prior_candidate_covered:60225,accepted_primary_positions:60225,current025_additional_covered:34,
  accepted_source008:{...meta(refs.accepted008),git_blob:refs.pins.accepted008},
  accepted_source008_domain:{...meta(refs.domain),git_blob:refs.pins.domain},
  accepted_source008_position_count:34,previous_accepted_primary_positions:60191,
  accepted_positions_are_external_premises:true,accepted_sources_revalidated_here:false,
  fresh025_audit:{...meta(refs.audit),git_blob:refs.pins.audit},
  priority_source:{...meta(refs.priority),git_blob:refs.pins.priority},
  original025:hints.source_original025,
  prior_finder_hints:meta(refs.oldHints),
  previous_query_journal:history.prior_journal,previous_query_worker:history.prior_worker,
  historical_query_schedule:meta(refs.history),
  scan_order:priority.scan_order,scan_order_sha256:priority.scan_order_sha256,
  hard_query_excluded_indices:hard,hard_query_excluded_mask:submask(hard),regular_query_mask:submask(regular),
  endpoint_retry:{rule:"first_uncovered_visit_per_target_per_pass",replies_by_pass:[[20,100],[100,20]],growth:8,cap_per_pass:70},
  finder_seed:{base:1513,pass_stride:811},
  query_scope:"regular_endpoint_only",endpoint_only:true,
  proposal_refresh:{prior_legal_endpoint_debt:0,prior_initial_hint_count:1934,current_hint_count:1943,
    new_masks_since_prior_initial:9,previous_finder_seeds:[8360,9171],finder_seeds_by_pass:[1513,2324],
    repeated_queries_explicit:true,per_target_per_pass:1,remaining_endpoint_debt:0}
 });
 const h7Base=new Set(domain.frame.base_x);
 const h7Rows=remaining.map(i=>{const x=decode(i).filter(p=>p!==34);ok(x.length===7&&[...h7Base].every(p=>x.includes(p)),"H7 interface");return index(x,domain.frame);});
 ok(new Set(h7Rows).size===170,"H7 bijection");
 const report={format:"PRIMARY026-SEED-DERIVATION-V1",candidate_only:true,complete_source:false,
   ordinary_opening_complete:false,concrete_Lean_instance:false,accepted_sources_revalidated_here:false,
   accepted008_external_premise:true,prior_accepted_positions:60191,accepted008_positions:34,accepted_primary_positions:60225,
   primary_total:60395,residual_H7_roots:170,residual_counter32_H8_boards:170,regular_query_targets:70,hard_holdouts:100,
   target_mask:submask(remaining),target_H7_indices:h7Rows.sort((a,b)=>a-b),
   scan_order_sha256:priority.scan_order_sha256,priority_first:priority.scan_order.slice(0,12),
   historical_attempts:attempts,historical_distinct_replies:distinct,historical_repeated_attempts:repeats,
   endpoint_debt:0,old_hint_masks:1934,new_hint_masks:1943,added_hint_masks:9,
   finder_seeds:[1513,2324],query_passes:2,queries_per_pass:70,current_history_events:140,maximum_rows:284,
   imported_Coverage_rows:0,history_is_scheduling_only:true,native_or_public_execution:false,
   fresh_full_source_gate_required_for_any_acceptance:true};
 return {target_raw:u.encoded(target),history_raw:refs.history,hints_raw:refs.hints,report_raw:u.encoded(report)};
}
