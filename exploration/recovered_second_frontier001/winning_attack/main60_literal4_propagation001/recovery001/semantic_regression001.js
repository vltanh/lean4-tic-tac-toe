function literal4SemanticRegression(check,bundle,references,u){
 "use strict";
 const cases=[],clone=x=>JSON.parse(JSON.stringify(x));
 const add=(name,mutate)=>cases.push({name,mutate});
 const fileEdit=(name,fn)=>(b,r)=>{const value=u.parse(u.plain(b.value.files[name]));fn(value);const raw=u.bytes(u.encoded(value));b.value.files[name]={...u.rawMeta(raw),encoding:"base64",content:u.b64encode(raw)};};
 const jsonRef=(key,fn)=>(b,r)=>{const value=u.parse(r[key]);fn(value);r[key]=JSON.stringify(value);};
 const journalEdit=fn=>(b,r)=>{const name="work/originals.jsonl",lines=u.plain(b.value.files[name]).trimEnd().split("\n").map(x=>u.parse(x));fn(lines);let tip="0".repeat(64);const text=lines.map((v,i)=>{v.sequence=i;v.previous_sha256=tip;const s=u.encoded(v);tip=u.sha(u.bytes(s));return s;}).join("");const raw=u.bytes(text);b.value.files[name]={...u.rawMeta(raw),encoding:"base64",content:u.b64encode(raw)};};
 add("observed_head",jsonRef("run_text",x=>x.head_sha="0".repeat(40)));
 add("observed_repository",jsonRef("run_text",x=>x.repository.full_name="other/repo"));
 add("observed_job_failure_stays_partial",jsonRef("jobs_text",x=>x.jobs[0].conclusion="failure"));
 add("mandatory_step_failure",jsonRef("jobs_text",x=>x.jobs[0].steps.find(s=>s.name==="Prepare measure and independently reconstruct the four originals").conclusion="failure"));
 add("source_head",(b,r)=>b.value.source_head="0".repeat(40));
 add("static_pin_removed",(b,r)=>delete b.value.inputs[Object.keys(b.value.inputs)[0]]);
 add("whole_source_scope",(b,r)=>b.value.complete_source=true);
 add("native_query_claim",(b,r)=>b.value.native_game_queries=1);
 add("prior_runtime_copy_pin",fileEdit("prior/preparation.json",x=>x.copies[Object.keys(x.copies)[0]].sha256="0".repeat(64)));
 add("history_pin_removed",fileEdit("prior/preparation.json",x=>delete x.history_inputs[Object.keys(x.history_inputs)[0]]));
 add("prepared_closure_removed",fileEdit("preparation.json",x=>delete x.cross_prepared_inputs[Object.keys(x.cross_prepared_inputs)[0]]));
 add("seed_order_flag",fileEdit("seed.json",x=>x.ordered_original_concatenation=false));
 add("seed_piece_count",fileEdit("seed.json",x=>x.pieces[1].records=5));
 add("seed_byte_count",fileEdit("seed.json",x=>x.positive_seed.bytes--));
 add("lease_actual_case",fileEdit("work/inputs.json",x=>x.cases[0].reply=25));
 add("actual_literal_payload",journalEdit(x=>x[0].row[2][0]^=1));
 add("actual_public_check",journalEdit(x=>x[0].public_checked=false));
 add("native_witness_board",journalEdit(x=>x[0].native_witness_x[2]=2));
 add("native_public_check",journalEdit(x=>x[0].native_public_checked=false));
 add("zero_gain_current_zero",journalEdit(x=>x[0].candidate_gain=0));
 add("old_target_token",journalEdit(x=>x[0].prior_target_token=1));
 add("literal_origin",journalEdit(x=>x[0].origin.source_index=0));
 add("remaining_restores_literal",fileEdit("measure/remaining.json",x=>{x.indices[0]=2369;x.indices.sort((a,b)=>a-b);}));
 add("remaining_flag_census",fileEdit("measure/remaining.json",x=>x.remaining_by_flag["3"]++));
 add("fresh_binary_hash",fileEdit("check/report.json",x=>x.result.files["selector.bin"].sha256="0".repeat(64)));
 add("actual_check_count",fileEdit("check/report.json",x=>x.checks.actual_literal_checks=3));
 add("runtime_restoration",fileEdit("check/report.json",x=>x.runtime_restored=false));
 add("fresh_process",fileEdit("check/report.json",x=>x.separate_fresh_process=false));
 add("fresh_status",fileEdit("check/status.json",x=>x.measurement_complete=false));
 add("receipt_pin_removed",fileEdit("verified.json",x=>delete x.proof_inputs[Object.keys(x.proof_inputs)[0]]));
 add("receipt_gain",fileEdit("verified.json",x=>x.new_candidate_positions++));
 add("orchestrator_phase",fileEdit("run_result.json",x=>x.phases_passed.pop()));
 add("export_gain",(b,r)=>b.value.fresh_propagation.new_candidate_positions++);
 add("missing_final_manifest",(b,r)=>delete b.value.files["check/manifest.json"]);
 add("source_candidate_hash",(b,r)=>r.literal_candidate_text=r.literal_candidate_text.replace('"reply":24','"reply":25'));
 const original=check(bundle,references,u);u.ok(original.status==="PASS","Unchanged actual fixture must pass");
 const results=[];
 for(const test of cases){const b={...bundle,value:clone(bundle.value)},r={...references,expected_source:{...references.expected_source}};test.mutate(b,r);
  let outcome="UNEXPECTED_PASS",detail=null;
  try{const value=check(b,r,u);if(value.status!=="PASS"){outcome="NON_ACCEPTING";detail=value.status;}}
  catch(e){outcome="REJECTED";detail=String(e);}
  u.ok(outcome!=="UNEXPECTED_PASS","Mutation accepted: "+test.name);results.push({name:test.name,outcome,detail});
 }
 return{format:"MAIN60-LITERAL4-SEMANTIC-REGRESSION-V1",status:"PASS",source_run:original.source.run,
  positive_cases:1,negative_cases:results.length,cases:results,
  stage:"After authenticated framing: rehashed member mutations exercise the semantic consumer separately from parser checks.",
  native_or_certificate_replay:false,new_coverage_claim:false};
}
