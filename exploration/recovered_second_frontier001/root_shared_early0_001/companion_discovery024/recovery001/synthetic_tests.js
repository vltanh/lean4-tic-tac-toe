function testCompanion024Candidates(make,check,decode,frame,u,refs){
"use strict";const targets=u.parse(refs.targets),results=[],get=(f,n)=>u.parse(u.utf8decode(u.b64decode(f.decoded.bundle.members[n].base64)));
function put(f,n,v){const bytes=u.bytes(u.encoded(v)),b=f.decoded.bundle;b.members[n]={...u.rawMeta(bytes),base64:u.b64encode(bytes)};b.member_bytes=Object.values(b.members).reduce((s,p)=>s+p.bytes,0);f.decoded.header.member_bytes=b.member_bytes;f.decoded.header.members=Object.keys(b.members).length;}
function test(name,complete,mutate,expect){const f=make(u,refs,complete);if(mutate)mutate(f);let r,error=null;try{r=check(f.decoded,u,f.refs,f.observed);}catch(e){error=String(e.message||e);}u.ok(expect==="reject"?!!error:!error&&r.classification===expect&&r.source_completion_accepted===false&&r.native_or_public_certificate_replay===false,name+": "+(error||JSON.stringify(r)));results.push({name,expected:expect,pass:true,...(error?{rejection:error}:{classification:r.classification})});}
test("synthetic_complete_shape_only",true,null,"complete_candidate_pools");
test("synthetic_partial_all_targets_unknown",false,null,"partial_candidate_pools");
test("nonselected_bit_cannot_be_unknown",true,f=>{const n="counter32/candidates.json",v=get(f,n),bits=u.b64decode(v.unknown_bitset.base64),selected=u.b64decode(targets.target_mask.base64);let i=0;while(selected[i>>3]&(1<<(i&7)))i++;bits[i>>3]|=1<<(i&7);v.unknown_bitset={...v.unknown_bitset,...u.rawMeta(bits),base64:u.b64encode(bits),set_bits:1};put(f,n,v);},"reject");
test("changed_compact_filter",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.target_selection.sha256="0".repeat(64);put(f,n,v);},"reject");
test("old_narrow_frame_rejected",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.frame.base_x.push(90);put(f,n,v);},"reject");
test("oversized_bitset_rejected_before_decode",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.unknown_bitset.bytes++;put(f,n,v);},"reject");
test("bit_count_mismatch_rejected",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.unknown_bitset.set_bits=1;put(f,n,v);},"reject");
test("changed_import_lease",true,f=>{const n="counter32/inputs.json",v=get(f,n);v.import_pool_sha256="0".repeat(64);put(f,n,v);},"reject");
test("mismatched_report_coverage",true,f=>{const n="counter32/report.json",v=get(f,n);v.candidate_covered_targets++;put(f,n,v);},"reject");
test("failed_process_stays_diagnostic",true,f=>{const n="driver_report.json",v=get(f,n);v.processes[2].returncode=1;put(f,n,v);},"diagnostic_partial");
test("failed_job_stays_diagnostic",true,f=>{f.observed.conclusion="failure";},"diagnostic_partial");
test("missing_required_file_stays_diagnostic",true,f=>{delete f.decoded.bundle.members["counter32-2.log"];const b=f.decoded.bundle;b.member_bytes=Object.values(b.members).reduce((s,p)=>s+p.bytes,0);f.decoded.header.member_bytes=b.member_bytes;f.decoded.header.members=Object.keys(b.members).length;},"diagnostic_partial");
test("explicit_finite_books_not_in_pool_export",true,f=>put(f,"finite_candidates.json",{candidate_only:true,complete_source:false,entries:[]}),"reject");
function putRaw(f,n,raw){const bytes=u.bytes(raw),b=f.decoded.bundle;b.members[n]={...u.rawMeta(bytes),base64:u.b64encode(bytes)};b.member_bytes=Object.values(b.members).reduce((s,p)=>s+p.bytes,0);f.decoded.header.member_bytes=b.member_bytes;f.decoded.header.members=Object.keys(b.members).length;}
test("512_query_cap_shape_allowed",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=512;put(f,n,v);},"complete_candidate_pools");
test("513_query_count_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=513;put(f,n,v);},"reject");
test("positive_row_byte_cap",true,f=>putRaw(f,"counter32/positive.jsonl","x".repeat(512)+"\n"),"reject");
test("attempt_row_byte_cap",true,f=>putRaw(f,"counter32/attempts.jsonl","x".repeat(2048)+"\n"),"reject");
test("2053_positive_lines_rejected",true,f=>putRaw(f,"counter32/positive.jsonl","{}\n".repeat(2053)),"reject");
test("1025_attempt_lines_rejected",true,f=>putRaw(f,"counter32/attempts.jsonl","{}\n".repeat(1025)),"reject");
test("torn_journal_stays_diagnostic",true,f=>putRaw(f,"counter32/positive.jsonl","{"),"diagnostic_partial");
test("zero_byte_log_is_preserved",true,f=>putRaw(f,"counter32-1.log",""),"complete_candidate_pools");
test("whole_frame_zero_X_wins_required",true,f=>{const tn="counter32/candidates.json",rn="counter32/report.json",t=get(f,tn),r=get(f,rn);t.domain_coverage.required=234135;r.excluded_actual_x_wins=1;put(f,tn,t);put(f,rn,r);},"reject");
test("old864_import_count_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.import_rows=864;put(f,n,v);},"reject");
test("old7133_target_count_rejected",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.target_count=7133;put(f,n,v);},"reject");
test("wrong_observed_source_rejected",true,f=>{f.observed.job_id++;},"reject");
test("replaced_target_reference_rejected",true,f=>{const t=u.parse(f.refs.targets);t.target_count--;f.refs.targets=u.encoded(t);},"reject");
test("old_binding_inputs_rejected",true,f=>{const v=u.parse(f.refs.source_binding);v.inputs.bytes++;f.refs.source_binding=u.encoded(v);},"reject");
test("unreaped_final_group_stays_diagnostic",true,f=>{const n="driver_report.json",v=get(f,n);v.processes[2].all_children_stopped=false;f.decoded.bundle.all_children_stopped=false;put(f,n,v);},"diagnostic_partial");

test("2052_positive_lines_allowed",true,f=>putRaw(f,"counter32/positive.jsonl","{}\n".repeat(2052)),"complete_candidate_pools");
test("1024_attempt_lines_allowed",true,f=>putRaw(f,"counter32/attempts.jsonl","{}\n".repeat(1024)),"complete_candidate_pools");
test("interrupted_513th_positive_allowed_only_as_stopped",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=512;v.positive_queries_this_pass=513;v.budget_stopped=true;put(f,n,v);},"complete_candidate_pools");
test("uninterrupted_extra_positive_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=512;v.positive_queries_this_pass=513;put(f,n,v);},"reject");
test("old2456_import_count_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.import_rows=2456;put(f,n,v);},"reject");
test("numeric_source_ids_required",true,f=>{const v=u.parse(f.refs.source_binding);v.source.run_id=String(v.source.run_id);f.refs.source_binding=u.encoded(v);},"reject");
test("2053_retained_rows_rejected",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.supports=Array.from({length:2053},()=>v.supports[0]);put(f,n,v);},"reject");
test("2052_distinct_shape_rows_allowed_without_certificate_claim",true,f=>{
 const n="counter32/candidates.json",rn="counter32/report.json",v=get(f,n),r=get(f,rn),o=v.supports[0][0],x=v.frame.base_x,free=Array.from({length:125},(_,i)=>i).filter(p=>!x.includes(p)&&!o.includes(p)).slice(0,12);
 v.supports=Array.from({length:2052},(_,n)=>{const masks=[0,0,0,0,0];for(let k=0;k<12;k++)if(n&(1<<k)){const p=free[k];masks[Math.floor(p/25)]|=1<<(p%25);}return[o,0,masks];});
 v.domain_coverage.covered=2052; r.retained_originals=2052;for(const k of["probes","committed_originals","fresh_native_witnesses","fresh_public_witnesses"])r.statistics[k]=2052;
 put(f,n,v);put(f,rn,r);
},"complete_candidate_pools");

{
 const f=make(u,refs,true);putRaw(f,"counter32-1.log","");
 const wire=frame(f.decoded.bundle,u),d=decode(wire.log,u,f.refs,f.observed),r=check(d,u,f.refs,f.observed);
 u.ok(r.classification==="complete_candidate_pools"&&!r.source_completion_accepted&&u.same(d.original_log,u.rawMeta(u.bytes(wire.log))),"Stored-gzip end-to-end with empty member and BOM");
 results.push({name:"stored_gzip_full_decoder_consumer_empty_log_BOM",expected:"complete_candidate_pools",pass:true,classification:r.classification,original_log:d.original_log});
 for(const [name,mutate]of[["oversized_raw_rejected_preinflate",h=>h.raw.bytes=12*1048576+1],["wrong_ISIZE_rejected_preinflate",h=>h.raw.bytes++]]){
  let calls=0,rejected=false;const v={...u,gunzip64(...args){calls++;return u.gunzip64(...args);}},bad=frame(f.decoded.bundle,u,mutate);
  try{decode(bad.log,v,f.refs,f.observed);}catch(e){rejected=true;}
  u.ok(rejected&&calls===0,name);results.push({name,expected:"reject_before_inflate",pass:true});
 }
 const bad=make(u,refs,true);bad.decoded.bundle.members["counter32-1.log"].bytes=2*1048576+1;
 const wireBad=frame(bad.decoded.bundle,u);let rejected=false;try{decode(wireBad.log,u,bad.refs,bad.observed);}catch(e){rejected=true;}u.ok(rejected,"Oversized member before allocation");
 results.push({name:"oversized_member_rejected_before_decode",expected:"reject",pass:true});
}
test("stale_45_second_import_slice_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.import_slice_seconds=45;put(f,n,v);},"reject");
test("nonzero_prior_import_cursor_rejected",true,f=>{const n="counter32/state.json",v=get(f,n);v.import_cursor=1;put(f,n,v);},"reject");
test("old3388_prior_import_rows_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.import_rows=3388;put(f,n,v);},"reject");
test("prior_coverage_admission_flag_rejected",true,f=>{const n="counter32/inputs.json",v=get(f,n);v.prior_coverage_imported=true;put(f,n,v);const s=get(f,"counter32/state.json");s.identity=v;put(f,"counter32/state.json",s);},"reject");
test("wrong_finder_hint_file_rejected",true,f=>{const n="counter32/inputs.json",v=get(f,n);v.finder_hint_file.sha256="0".repeat(64);put(f,n,v);const s=get(f,"counter32/state.json");s.identity=v;put(f,"counter32/state.json",s);},"reject");
test("wrong_finder_hint_count_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.finder_hint_mask_count=683;put(f,n,v);},"reject");
test("false_zero_import_completion_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.import_complete=false;put(f,n,v);},"reject");
test("broader_search_scope_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.search_scope="full_revised_primary_domain";put(f,n,v);},"reject");
test("budget_stopped_unknowns_stay_partial",false,f=>{const n="counter32/report.json",v=get(f,n);v.budget_stopped=true;put(f,n,v);},"partial_candidate_pools");
test("unfinished_current_journal_replay_stays_diagnostic",true,f=>{const n="counter32/report.json",v=get(f,n);v.journal_replayed=false;put(f,n,v);},"diagnostic_partial");

test("hard_query_count_above0_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=17;v.hard_queries_this_pass=17;put(f,n,v);},"reject");
test("hard_query_count_above_all_queries_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.hard_queries_this_pass=1;put(f,n,v);},"reject");
test("fractional_hard_query_count_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=2;v.hard_queries_this_pass=1.5;put(f,n,v);},"reject");
test("changed_hard_query_cap_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.hard_query_cap_per_pass=15;put(f,n,v);},"reject");
test("missing_hard_query_counter_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);delete v.hard_queries_this_pass;put(f,n,v);},"reject");
test("old_sixteen_hard_queries_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=16;v.hard_queries_this_pass=16;put(f,n,v);},"reject");
test("budget_stop_regular_unknowns_remain_partial",false,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=3;v.hard_queries_this_pass=0;v.budget_stopped=true;put(f,n,v);},"partial_candidate_pools");
test("interrupted_positive_can_precede_attempt_commit",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=15;v.hard_queries_this_pass=0;v.positive_queries_this_pass=16;v.budget_stopped=true;put(f,n,v);},"complete_candidate_pools");
test("changed_hard_prefix_input_rejected",true,f=>{const v=u.parse(f.refs.targets);v.hard_prefix=[v.hard_query_excluded_indices[0]];f.refs.targets=u.encoded(v);},"reject");
test("changed_hard_growth_input_rejected",true,f=>{const v=u.parse(f.refs.targets);v.hard_growth_min_by_pass=[2,4];f.refs.targets=u.encoded(v);},"reject");

function setUnknownSubset(f,indices){
 const tn="counter32/candidates.json",rn="counter32/report.json",t=get(f,tn),r=get(f,rn),bits=new Uint8Array(29267),hard=new Set(targets.hard_query_excluded_indices),sorted=[...indices].sort((a,b)=>a-b);
 for(const i of sorted)bits[i>>3]|=1<<(i&7);
 const pin=u.rawMeta(bits),unknown=sorted.length,covered=240-unknown,hardUnknown=sorted.filter(i=>hard.has(i)).length;
 t.unknown_bitset={encoding:"LSB0-COLEX-UNKNOWN-BITSET-V1",universe:234136,...pin,set_bits:unknown,base64:u.b64encode(bits)};t.candidate_covered_targets=covered;t.domain_coverage.covered=covered;
 Object.assign(r,{candidate_covered_targets:covered,all_targets_have_candidates:unknown===0,unknown,unknown_sample:sorted.slice(0,32),unknown_bitset:pin,query_unknown:unknown-hardUnknown,held_out_hard_unknown:hardUnknown});
 put(f,tn,t);put(f,rn,r);
}
test("zero_query_regular_complete_hard100_still_partial",true,f=>setUnknownSubset(f,targets.hard_query_excluded_indices),"partial_candidate_pools");
test("unexpected_hard_hit_from_regular_admission_preserved",true,f=>setUnknownSubset(f,targets.hard_query_excluded_indices.slice(1)),"partial_candidate_pools");
test("wrong_regular_unknown_count_rejected",false,f=>{const n="counter32/report.json",v=get(f,n);v.query_unknown--;put(f,n,v);},"reject");
test("wrong_hard_unknown_count_rejected",false,f=>{const n="counter32/report.json",v=get(f,n);v.held_out_hard_unknown--;put(f,n,v);},"reject");
test("sum_preserving_unknown_partition_forgery_rejected",false,f=>{const n="counter32/report.json",v=get(f,n);v.query_unknown++;v.held_out_hard_unknown--;put(f,n,v);},"reject");
test("wrong140_query_scope_count_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.query_target_count=139;put(f,n,v);},"reject");
test("changed_regular_query_lease_rejected",true,f=>{const n="counter32/inputs.json",v=get(f,n);v.query_scope="all_residuals";put(f,n,v);const s=get(f,"counter32/state.json");s.identity=v;put(f,"counter32/state.json",s);},"reject");
test("missing_hard_exclusion_mask_input_rejected",true,f=>{const v=u.parse(f.refs.targets);delete v.hard_query_excluded_mask;f.refs.targets=u.encoded(v);},"reject");

test("stale020_target_count945_rejected",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.target_count=945;put(f,n,v);},"reject");
test("stale020_query_count845_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.query_target_count=845;put(f,n,v);},"reject");
test("stale020_hint_count670_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.finder_hint_mask_count=670;put(f,n,v);},"reject");


test("missing_historical_schedule_reference_rejected",true,f=>{delete f.refs.schedule;},"reject");
test("changed_historical_schedule_bytes_rejected",true,f=>{const s=u.parse(f.refs.schedule);s.entries[0].completed_attempts++;f.refs.schedule=u.encoded(s);},"reject");
test("historical_count_omitted_from_lease_rejected",true,f=>{const n="counter32/inputs.json",v=get(f,n);delete v.historical_completed_attempts;put(f,n,v);},"reject");
test("historical_count_as_current_queries_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=1164;put(f,n,v);},"reject");
test("historical_counts_wrong_report_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.historical_completed_attempts=1007;put(f,n,v);},"reject");
test("historical_validity_promotion_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.historical_schedule_only=false;put(f,n,v);},"reject");
test("wrong_historical_pin_lease_rejected",true,f=>{const n="counter32/inputs.json",v=get(f,n);v.historical_query_schedule.sha256="0".repeat(64);put(f,n,v);},"reject");
test("current_journal_cannot_include_prior_1007_plus1024",true,f=>putRaw(f,"counter32/attempts.jsonl","{}\n".repeat(2031)),"reject");
test("stale021_scope476_rejected",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.target_count=476;put(f,n,v);},"reject");
test("stale021_query376_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.query_target_count=376;put(f,n,v);},"reject");
test("stale021_hints684_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.finder_hint_mask_count=684;put(f,n,v);},"reject");

test("endpoint_retry_full140_committed_shape_allowed",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=512;v.endpoint_retry_queries_this_pass=140;put(f,n,v);},"complete_candidate_pools");
test("endpoint_retry_negative_count_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.endpoint_retry_queries_this_pass=-1;put(f,n,v);},"reject");
test("endpoint_retry_fractional_count_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=2;v.endpoint_retry_queries_this_pass=1.5;put(f,n,v);},"reject");
test("endpoint_retry_count_above_committed_queries_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=3;v.endpoint_retry_queries_this_pass=4;put(f,n,v);},"reject");
test("endpoint_retry_count_above140_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=512;v.endpoint_retry_queries_this_pass=141;put(f,n,v);},"reject");
test("endpoint_retry_changed_report_cap_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.endpoint_retry_cap_per_pass=139;put(f,n,v);},"reject");
test("endpoint_retry_changed_growth_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.endpoint_retry_growth=6;put(f,n,v);},"reject");
test("endpoint_retry_missing_counter_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);delete v.endpoint_retry_queries_this_pass;put(f,n,v);},"reject");
test("endpoint_retry_wrong_lease_reply_order_rejected",true,f=>{const n="counter32/inputs.json",v=get(f,n);v.endpoint_retry.replies_by_pass.reverse();put(f,n,v);const s=get(f,"counter32/state.json");s.identity=v;put(f,"counter32/state.json",s);},"reject");
test("endpoint_retry_wrong_lease_cap_rejected",true,f=>{const n="counter32/inputs.json",v=get(f,n);v.endpoint_retry.cap_per_pass=320;put(f,n,v);const s=get(f,"counter32/state.json");s.identity=v;put(f,"counter32/state.json",s);},"reject");
test("endpoint_retry_early_budget_stop_preserves_partial",false,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=3;v.endpoint_retry_queries_this_pass=2;v.budget_stopped=true;put(f,n,v);},"partial_candidate_pools");
test("endpoint_retry_positive_before_attempt_commit_not_counted",false,f=>{const n="counter32/report.json",v=get(f,n);v.positive_queries_this_pass=1;v.budget_stopped=true;put(f,n,v);},"partial_candidate_pools");
test("endpoint_retry_completion_of_all_planned_queries_not_required",false,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=1;v.endpoint_retry_queries_this_pass=1;put(f,n,v);},"partial_candidate_pools");
test("stale022_target_count420_rejected",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.target_count=420;put(f,n,v);},"reject");
test("stale022_finder_count692_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.finder_hint_mask_count=692;put(f,n,v);},"reject");
test("stale022_historical_count919_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.historical_completed_attempts=919;put(f,n,v);},"reject");

test("stale023_output390_rejected",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.target_count=390;put(f,n,v);},"reject");
test("stale023_query290_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.query_target_count=290;put(f,n,v);},"reject");
test("stale023_hints696_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.finder_hint_mask_count=696;put(f,n,v);},"reject");
test("stale023_historical1849_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.historical_completed_attempts=1849;put(f,n,v);},"reject");
test("finder_seed_missing_from_lease_rejected",true,f=>{const n="counter32/inputs.json",v=get(f,n);delete v.finder_seed;put(f,n,v);const s=get(f,"counter32/state.json");s.identity=v;put(f,"counter32/state.json",s);},"reject");
test("finder_seed_stale_base_rejected",true,f=>{const n="counter32/inputs.json",v=get(f,n);v.finder_seed.base=3011;put(f,n,v);const s=get(f,"counter32/state.json");s.identity=v;put(f,"counter32/state.json",s);},"reject");
test("finder_seed_missing_from_report_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);delete v.finder_seed_this_pass;put(f,n,v);},"reject");
test("finder_seed_stale_pass2_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.finder_seed_this_pass=4225;put(f,n,v);},"reject");
test("finder_seed_wrong_current_pass_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.finder_seed_this_pass=5330;put(f,n,v);},"reject");
test("finder_seed_correct_pass1_snapshot_diagnostic",true,f=>{const n="counter32/report.json",v=get(f,n);v.pass=1;v.finder_seed_this_pass=5330;put(f,n,v);},"diagnostic_partial");

return{format:"COMPANION-DISCOVERY024-CONSUMER-SYNTHETIC-TESTS-V1",passed:results.length,total:results.length,synthetic_only:true,transport_authentication_assumed_for_metadata_mutations:true,end_to_end_stored_gzip_case:true,native_or_public_certificate_replay:false,source_completion_accepted:false,fixture_note:"Zero masks are intentional shape-only data. These tests verify metadata and partial boundaries, not game certificates or actual execution.",results};
}