function testParent106Transfer(u,prepare,scan,finish,refs){
"use strict";
const result=[],copy=x=>JSON.parse(JSON.stringify(x)),record=(name,fn,reject=false)=>{let error,value;try{value=fn();}catch(e){error=String(e.message||e);}const passed=reject?!!error:!error;result.push({name,passed,...(error?{error}:{})});u.ok(passed,"Transfer regression "+name);return value;};
function mutate(fn){const r=copy(refs),lease=u.parse(r.archive);fn(r);lease.source_binding=u.rawMeta(u.bytes(r.source_binding));lease.recovery_receipt=u.rawMeta(u.bytes(r.recovery_receipt));for(const n of Object.keys(r.candidates))lease.candidates[n]=u.rawMeta(u.bytes(r.candidates[n]));r.archive=u.encoded(lease);return r;}
let prepared;
record("fresh_all156_transformed_rows",()=>{prepared=u.encoded(prepare(u,refs));const p=u.parse(prepared);u.ok(p.archive_mode==="synthetic_fixture"&&u.same(p.source_row_counts,[22,21,35])&&p.pool.length===156,"Fixture corpus");u.ok(p.statistics.distinct_local_games===177&&p.statistics.local_nodes===231256&&p.statistics.passing_transformed_rows===156&&p.statistics.unknown_transformed_rows===0,"Fresh local recurrence census");});
const batches=[];
record("all198_choices_and65340_actual_boards",()=>{for(let start=0;start<198;start+=12)batches.push(u.encoded(scan(u,refs,prepared,start,Math.min(12,198-start))));});
let summary;
record("complete_compact_screen_reconciliation",()=>{summary=finish(u,refs,prepared,batches);u.ok(summary.cases===198&&summary.required_bindings===65340&&summary.candidate_covered_bindings===18063&&summary.matching_queries===1402692&&summary.complete_three_book_cases.length===0,"Expected seeded full scope");u.ok(summary.ordinary_controller_validated===false&&summary.native_or_public_admission===false,"No validity promotion");const own=batches.map(u.parse).flatMap(b=>b.cases).find(c=>c.index===165);u.ok(own.covered===300&&own.unknown===30,"Original parent candidate baseline");});
record("wrong_observed_archived_job",()=>prepare(u,mutate(r=>{const b=u.parse(r.source_binding);b.job_id++;r.source_binding=u.encoded(b);const z=u.parse(r.recovery_receipt);z.source_binding=u.rawMeta(u.bytes(r.source_binding));r.recovery_receipt=u.encoded(z);})),true);
record("source_claim_in_candidate_receipt",()=>prepare(u,mutate(r=>{const z=u.parse(r.recovery_receipt);z.complete_source=true;r.recovery_receipt=u.encoded(z);})),true);
record("different_h7_frame",()=>prepare(u,mutate(r=>{const t=u.parse(r.candidates.h7);t.frame.base_x[4]=100;r.candidates.h7=u.encoded(t);})),true);
record("wrong_producer_input_lease",()=>prepare(u,mutate(r=>{const t=u.parse(r.candidates.h7);t.inputs.sha256="0".repeat(64);r.candidates.h7=u.encoded(t);})),true);
record("too_many_retained_source_rows",()=>prepare(u,mutate(r=>{const t=u.parse(r.candidates.h7);while(t.supports.length<=113)t.supports.push(t.supports[0]);r.candidates.h7=u.encoded(t);})),true);
record("local_failures_never_enter_matching",()=>{const r=mutate(r=>{for(const n of Object.keys(r.candidates)){const t=u.parse(r.candidates[n]);t.supports=[[t.supports[0][0],t.supports[0][1],[0,0,0,0,0]]];r.candidates[n]=u.encoded(t);}const z=u.parse(r.recovery_receipt);z.retained_support_rows=3;r.recovery_receipt=u.encoded(z);}),p=prepare(u,r);u.ok(p.statistics.failed_transformed_rows===6&&p.statistics.passing_transformed_rows===0,"Failed local rows");const b=scan(u,r,u.encoded(p),165,1);u.ok(b.covered===0&&b.matching_queries===0&&b.cases[0].unknown===330,"No failed row positive");});
record("scan_batch_cap",()=>scan(u,refs,prepared,0,13),true);
record("scan_outside198",()=>scan(u,refs,prepared,197,2),true);
record("missing_batch_is_rejected",()=>finish(u,refs,prepared,batches.slice(1)),true);
record("duplicate_batch_is_rejected",()=>finish(u,refs,prepared,[batches[0],...batches]),true);
record("local_status_tampering_rejected",()=>{const p=u.parse(prepared);p.local_games[p.pool[0].local_games[0]].result=false;return scan(u,refs,u.encoded(p),165,1);},true);
return {format:"EARLIER-PARENT106-TRANSFER-SYNTHETIC-TESTS-V1",synthetic_only:true,source_outputs_read:false,native_or_Python_executed:false,passed:result.length,total:result.length,tests:result,
 prepared:u.rawMeta(u.bytes(prepared)),summary:u.rawMeta(u.bytes(u.encoded(summary))),fixture_scope:{source_rows:78,transformed_rows:156,local_games:177,local_nodes:231256,cases:198,bindings:65340,matching_queries:1402692,covered_bindings:18063,own_parent_candidate_coverage:300}};
}
