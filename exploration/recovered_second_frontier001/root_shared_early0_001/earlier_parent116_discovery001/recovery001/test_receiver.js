function runEarlierParent116Tests(indices,u,g,make,pack,gzip,decode,consume,refs,bindingRaw){
"use strict";
const names=["complete_candidate_metadata","seeded294_metadata","empty330_metadata","failed_source_diagnostic","wrong_external_job","special_X7_not_direct_book","virtual_book_no_OWIN_shortcut","virtual_book_missing_key","wrong_counter_endpoints","ordinary_tree_promotion","handoff_bound_promotion","wrong_frame_lease","unknown_padding","query_budget","import_slice","retained_rows_need_journal","positive_witness_flag","phase_order","wall_limit","RSS_limit","normal_missing_report","interrupted_missing_report_diagnostic","normal_missing_route","unexpected_member","wrong_frozen_output","changed_input_pin","budget_stop_one_extra_positive","torn_log","wrong_source_input_identity","partial_cannot_claim_all330","normal_final_pass","partial_ordinary_strategy_promotion","wrong_parent_variable","old_early24_route","stale_virtual64_query_cap","stale1003_hint_count"];
u.ok(Array.isArray(indices)&&indices.length<=36&&indices.every(i=>Number.isInteger(i)&&i>=0&&i<names.length),"Bounded test cases");
const results=[];
for(const i of indices){
 const mode=i===1||i===29?"seeded":i===2?"empty":"complete",f=make(u,g,refs,mode,bindingRaw),r={...refs};let expected="reject",message=null;
 switch(i){
 case 0:case 1:case 2:expected="candidate";break;
 case 3:expected="diagnostic";f.observed.conclusion="failure";break;
 case 4:f.observed.job_id++;message="Observed exact source";break;
 case 5:f.data["h7/partial_child.json"].node.book["90"]=[30,[0,[0,0,0,0,0]]];message="Exact selected pure partial book";break;
 case 6:{const b=f.data["virtual_x32/partial_child.json"].node.book;b[Object.keys(b)[0]][1]="OWIN";message="Exact selected pure partial book";break;}
 case 7:{const b=f.data["virtual_x34/partial_child.json"].node.book;delete b[Object.keys(b)[0]];message="Exact selected pure partial book";break;}
 case 8:f.data["route_candidates.json"].counter_endpoints=[32,33];message="Exact candidate-only general-counter";break;
 case 9:f.data["route_candidates.json"].ordinary_finite_book_materialized=true;message="Exact candidate-only general-counter";break;
 case 10:f.data["route_candidates.json"].maximum_handoff_round_claimed=true;message="Exact candidate-only general-counter";break;
 case 11:f.data["h7/inputs.json"].scope_name="wrong";message="Current frame lease";break;
 case 12:{const t=f.data["virtual_x32/candidates.json"],b=u.b64decode(t.unknown_bitset.base64);b[b.length-1]|=1<<(t.frame.raw%8);t.unknown_bitset={...t.unknown_bitset,...u.rawMeta(b),base64:u.b64encode(b)};message="Exact selected LSB0";break;}
 case 13:f.data["h7/report.json"].queries_this_pass=129;message="Query/pass budget";break;
 case 14:f.data["h7/report.json"].import_slice_seconds=20;message="Exact per-role limits";break;
 case 15:delete f.logs["virtual_x32/positive.jsonl"];message="All retained rows journaled";break;
 case 16:{const es=f.logs["virtual_x34/positive.jsonl"].trimEnd().split("\n").map(u.parse);es[0].public_checked=false;f.logs["virtual_x34/positive.jsonl"]=es.map(u.encoded).join("");message="Positive scope";break;}
 case 17:{const ps=f.data["driver_report.json"].processes;[ps[1],ps[2]]=[ps[2],ps[1]];message="Process order";break;}
 case 18:f.data["driver_report.json"].processes[1].wall_cap_seconds=211;message="Process resource/reap";break;
 case 19:f.data["driver_report.json"].processes[1].peak_process_group_rss_kib=245761;message="Normal measured process";break;
 case 20:delete f.data["h7/report.json"];message="Normal missing frame";break;
 case 21:delete f.data["h7/report.json"];f.observed.conclusion="failure";f.data["driver_report.json"].processes[1].returncode=137;f.data["driver_report.json"].processes[1].stop_reason="process_wall_cap";expected="diagnostic";break;
 case 22:delete f.data["route_candidates.json"];message="Normal final assembly missing";break;
 case 23:f.data["unexpected.json"]={};message="Exact33-member output roster";break;
 case 24:{const b=u.parse(f.bindingRaw);b.output+="-wrong";f.bindingRaw=u.encoded(b);message="Binding output";break;}
 case 25:r.pins+=" ";message="";break;
 case 26:f.data["h7/report.json"].positive_queries_this_pass=1;f.data["h7/report.json"].budget_stopped=true;expected="candidate";break;
 case 27:message="Complete envelope";break;
 case 28:f.data["source.json"].inputs={bytes:8946,sha256:"43025ae5b10169406d6effcc359c9d73f8d0eb7ace5fb0e5840e92a27bc85f5c"};message="Frozen inputs";break;
 case 29:f.data["route_candidates.json"].all330_selected_leaves_have_candidates=true;message="Exact candidate-only general-counter";break;
 case 30:f.data["h7/report.json"].pass=2;message="Query/pass budget";break;
 case 31:f.data["virtual_x32/partial_child.json"].ordinary_strategy_claimed=true;message="Exact selected pure partial book";break;
 case 32:f.data["route_candidates.json"].parent_variable=100;message="Exact candidate-only general-counter";break;
 case 33:f.data["route_candidates.json"].O6=24;message="Exact candidate-only general-counter";break;
 case 34:f.data["virtual_x32/report.json"].query_cap_per_frame_pass=64;message="Exact per-role limits";break;
 case 35:f.data["h7/report.json"].global_local_mask_count=1003;message="Exact per-role limits";break;
 }
 let result=null,error=null;try{const p=pack(f,u,gzip),log=i===27?p.log.slice(0,p.log.lastIndexOf("COMPANION_DISCOVERY_END")):p.log,d=decode(log,u,f.observed,f.bindingRaw);result=consume(d,f.observed,r,u);}catch(e){error=String(e.message);}
 if(expected==="reject"){u.ok(error!==null,"Required rejection "+names[i]);if(message)u.ok(error.includes(message),"Wrong rejection boundary "+names[i]+": "+error);}
 else{
  u.ok(error===null,"Fixture acceptance "+names[i]+": "+error);u.ok(result.complete_source===false&&result.ordinary_opening_complete===false&&result.concrete_Lean_instance===false,"No source completion from synthetic candidate metadata");
  u.ok(result.status===(expected==="candidate"?"RECOVERED_CANDIDATES_ONLY":"RECOVERED_DIAGNOSTICS_ONLY"),"Candidate/diagnostic boundary");
  if(expected==="diagnostic")u.ok(result.complete_candidate_route===false,"Diagnostic route not accepted");
  if(i===0||i===26)u.ok(result.candidate_covered===330&&result.unknown===0&&result.complete_pure_virtual_candidate_books===2&&result.complete_candidate_route,"Complete330 metadata");
  if(i===1)u.ok(result.candidate_covered===294&&result.unknown===36&&result.retained_support_rows===75&&result.input_proposal_rows===77&&!result.complete_candidate_route,"Seed294 metadata");
  if(i===2)u.ok(result.candidate_covered===0&&result.unknown===330&&!result.complete_candidate_route,"Empty330 metadata");
  if(i===21)u.ok(result.route_metadata_fully_checked===false&&typeof result.unvalidated_route_reason==="string","Explicit interrupted-route diagnostic scope");
 }
 results.push({index:i,name:names[i],outcome:expected==="reject"?"REJECTED_AS_REQUIRED":expected==="diagnostic"?"DIAGNOSTIC_ONLY":"CANDIDATE_METADATA_ONLY",...(error?{error}:{} )});
}
return{format:"EARLIER-PARENT116-EARLY104-BLIND-RECOVERY-SYNTHETIC-TESTS-V1",synthetic_only:true,original_outputs_read:false,native_or_public_execution:false,full_decode_consume_pipeline_each_case:true,passed:results.length,cases:results};
}
