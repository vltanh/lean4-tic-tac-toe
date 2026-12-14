function testDiscovery026Receiver(make,check,decode,frame,gzip,u,refs){
"use strict";
const results=[],targets=u.parse(refs.targets),schedule=u.parse(refs.schedule),name="counter32",F=targets.frame,hard=new Set(targets.hard_query_excluded_indices),byIndex=new Map(schedule.entries.map(e=>[e.index,e.x])),regular=targets.scan_order.filter(i=>!hard.has(i));
function get(f,n){return u.parse(u.utf8decode(u.b64decode(f.decoded.bundle.members[n].base64)));}
function refresh(f){const b=f.decoded.bundle;b.member_bytes=Object.values(b.members).reduce((n,p)=>n+p.bytes,0);f.decoded.header.member_bytes=b.member_bytes;f.decoded.header.members=Object.keys(b.members).length;}
function raw(f,n,text){const b=u.bytes(text);f.decoded.bundle.members[n]={...u.rawMeta(b),base64:u.b64encode(b)};refresh(f);}
function put(f,n,v){raw(f,n,u.encoded(v));}
function edit(f,n,k,v){const d=get(f,n);d[k]=v;put(f,n,d);}
function report(f,k,v){edit(f,name+"/report.json",k,v);}
function run(label,mutate,expected="reject",regularCovered=true,needle=null){const f=make(u,refs,regularCovered);if(mutate)mutate(f);let value,error=null;try{value=check(f.decoded,u,f.refs,f.observed);}catch(e){error=String(e.message||e);}const pass=expected==="reject"?!!error&&(!needle||error.includes(needle)):!error&&value.classification===expected&&value.source_completion_accepted===false&&value.native_or_public_certificate_replay===false;results.push({name:label,pass,expected,...(error?{rejection:error}:{classification:value.classification,covered:value.candidate_covered_targets_total,unknown:value.unknown_targets_total})});}
function event(index,pass,result="UNKNOWN"){
const x=byIndex.get(index),reply=[20,100].find(q=>!x.includes(q)&&!F.before_o.includes(q));
return{candidate_only:true,frame_sha256:u.sha(u.bytes(u.encoded(F))),index,x:[...x],reply,result,pass,endpoint_retry:true,growth:8,axes:[0],statistics:{local_calls_total:1,memo_states:1,completed_local_roots:1,candidate_profiles:1,solved_local_games:0,packing_nodes:0,budget_cutoffs:result==="UNKNOWN"?1:0,status:result==="POSITIVE"?1:0,native_seconds:0.001},...(result==="POSITIVE"?{XY_admitted:false}:{})};
}
function events(f,n1,n2,result="UNKNOWN"){
const es=[...regular.slice(0,n1).map(i=>event(i,1,result)),...regular.slice(0,n2).map(i=>event(i,2,result))];raw(f,name+"/attempts.jsonl",es.map(u.encoded).join(""));report(f,"queries_this_pass",n2);report(f,"endpoint_retry_queries_this_pass",n2);report(f,"positive_queries_this_pass",result==="POSITIVE"?n2:0);return es;
}
function replaceEvents(f,es){raw(f,name+"/attempts.jsonl",es.map(u.encoded).join(""));}
function unknownSet(f,indices){
const bits=new Uint8Array(29267);for(const i of indices)bits[i>>>3]|=1<<(i&7);const sorted=indices.slice().sort((a,b)=>a-b),pin=u.rawMeta(bits),table=get(f,name+"/candidates.json"),r=get(f,name+"/report.json");table.unknown_bitset={...table.unknown_bitset,...pin,base64:u.b64encode(bits),set_bits:indices.length};table.candidate_covered_targets=170-indices.length;table.domain_coverage.covered=Math.max(table.supports.length,170-indices.length);r.candidate_covered_targets=170-indices.length;r.all_targets_have_candidates=indices.length===0;r.unknown=indices.length;r.unknown_sample=sorted.slice(0,32);r.unknown_bitset=pin;r.held_out_hard_unknown=indices.filter(i=>hard.has(i)).length;r.query_unknown=indices.length-r.held_out_hard_unknown;put(f,name+"/candidates.json",table);put(f,name+"/report.json",r);
}
run("all_unknown_170_retained",null,"partial_candidate_pools",false);
run("all70_regular_covered_hard100_retained",null,"partial_candidate_pools",true);
run("zero_byte_log_preserved",f=>raw(f,"counter32-1.log",""),"partial_candidate_pools");
run("budget_stop_without_attempts_is_partial",f=>report(f,"budget_stopped",true),"partial_candidate_pools",false);
run("one_regular_endpoint_attempt",f=>events(f,0,1),"partial_candidate_pools",false);
run("same_target_allowed_once_in_each_pass",f=>events(f,1,1),"partial_candidate_pools",false);
run("full70_attempts_in_each_pass_140_total",f=>events(f,70,70),"partial_candidate_pools",false);
run("public_timeout_unknown_attempt",f=>{const es=events(f,0,1);es[0].public_check_time_cap=true;es[0].statistics.status=1;replaceEvents(f,es);report(f,"public_check_unknowns",1);},"partial_candidate_pools",false);
run("positive_attempt_with_XY_flag",f=>events(f,1,1,"POSITIVE"),"partial_candidate_pools");
for(const spelling of["1e-05","1.0"])run("Python_float_spelling_"+spelling,f=>{const es=events(f,0,1),s=u.encoded(es[0]);u.ok(s.includes('"native_seconds":0.001'),"Float fixture literal");raw(f,name+"/attempts.jsonl",s.replace('"native_seconds":0.001','"native_seconds":'+spelling));},"partial_candidate_pools",false);
run("interrupted_positive_before_attempt_commit",f=>{report(f,"positive_queries_this_pass",1);report(f,"budget_stopped",true);},"partial_candidate_pools");
run("clean_pass1_snapshot_remains_diagnostic",f=>{events(f,5,0);report(f,"pass",1);report(f,"queries_this_pass",5);report(f,"endpoint_retry_queries_this_pass",5);report(f,"finder_seed_this_pass",1513);},"diagnostic_partial",false);
run("failed_source_job_is_diagnostic",f=>{f.observed.conclusion="failure";},"diagnostic_partial");
run("failed_driver_process_is_diagnostic",f=>{const d=get(f,"driver_report.json");d.processes[2].returncode=1;put(f,"driver_report.json",d);},"diagnostic_partial");
run("stopped_RSS_phase_is_diagnostic",f=>{const d=get(f,"driver_report.json");d.processes[2].returncode=-15;d.processes[2].stop_reason="process_group_rss_cap";d.processes[2].peak_process_group_rss_kib=245761;put(f,"driver_report.json",d);},"diagnostic_partial");
run("unreaped_final_group_is_diagnostic",f=>{const d=get(f,"driver_report.json");d.processes[2].all_children_stopped=false;f.decoded.bundle.all_children_stopped=false;put(f,"driver_report.json",d);},"diagnostic_partial");
run("missing_phase_log_is_diagnostic",f=>{delete f.decoded.bundle.members["counter32-2.log"];refresh(f);},"diagnostic_partial");
run("missing_pool_is_diagnostic",f=>{delete f.decoded.bundle.members[name+"/candidates.json"];refresh(f);},"diagnostic_partial");
run("known_skipped_file_is_diagnostic",f=>{f.decoded.bundle.skipped_files=[name+"/report.json.next"];f.decoded.header.skipped_files=[name+"/report.json.next"];},"diagnostic_partial");
run("torn_positive_journal_is_diagnostic",f=>raw(f,name+"/positive.jsonl","{"),"diagnostic_partial");
run("torn_attempt_journal_keeps_complete_rows_diagnostic",f=>{const es=events(f,1,1);raw(f,name+"/attempts.jsonl",es.map(u.encoded).join("")+'{"pass":2');},"diagnostic_partial",false);
run("unfinished_current_positive_replay_is_diagnostic",f=>report(f,"journal_replayed",false),"diagnostic_partial");
run("failed_driver_can_retain_stale_report_counts",f=>{events(f,0,4);report(f,"queries_this_pass",0);report(f,"endpoint_retry_queries_this_pass",0);const d=get(f,"driver_report.json");d.processes[2].returncode=1;put(f,"driver_report.json",d);},"diagnostic_partial",false);
for(const[label,n,k,v]of[
["old204_scope",name+"/candidates.json","target_count",204],["full60395_scope",name+"/candidates.json","target_count",60395],["stale104_query_scope",name+"/report.json","query_target_count",104],["stale1934_hints",name+"/report.json","finder_hint_mask_count",1934],["stale1478_history",name+"/report.json","historical_completed_attempts",1478],["historical_as_current_queries",name+"/report.json","queries_this_pass",1513],["query71_rejected",name+"/report.json","queries_this_pass",71],["negative_query_count",name+"/report.json","queries_this_pass",-1],["fractional_query_count",name+"/report.json","queries_this_pass",0.5],["boolean_query_count",name+"/report.json","queries_this_pass",true],["nonzero_hard_query",name+"/report.json","hard_queries_this_pass",1],["nonzero_hard_cap",name+"/report.json","hard_query_cap_per_pass",1],["stale_endpoint_cap104",name+"/report.json","endpoint_retry_cap_per_pass",104],["endpoint_growth6",name+"/report.json","endpoint_retry_growth",6],["stale_seed9171",name+"/report.json","finder_seed_this_pass",9171],["wrong_pass_seed1513",name+"/report.json","finder_seed_this_pass",1513],["prior_coverage_report",name+"/report.json","prior_coverage_imported",true],["history_validity_promotion",name+"/report.json","historical_schedule_only",false],["nonzero_import_rows",name+"/report.json","import_rows",1],["nonzero_import_cursor",name+"/state.json","import_cursor",1],["old_import_slice45",name+"/report.json","import_slice_seconds",45],["changed_public_cap",name+"/report.json","public_check_cap_seconds",4],["finite_books_claim",name+"/candidates.json","finite_books_materialized",true],["source_completion_claim",name+"/candidates.json","complete_source",true],["saved_selector_claim",name+"/candidates.json","saved_selectors_used",true],["hint_count_stale683",name+"/report.json","finder_hint_mask_count",683],["unknown_hard99",name+"/report.json","held_out_hard_unknown",99],["query_scope_regular_only",name+"/report.json","query_scope","regular_only"],["support_cap_changed",name+"/report.json","support_cap",284],["false_import_completion",name+"/report.json","import_complete",false]
])run(label,f=>edit(f,n,k,v));
run("committed_queries_must_equal_endpoint_count",f=>{events(f,0,2);report(f,"endpoint_retry_queries_this_pass",1);});
run("clean_report_cannot_omit_attempts",f=>{report(f,"queries_this_pass",1);report(f,"endpoint_retry_queries_this_pass",1);});
run("clean_report_cannot_drop_committed_event",f=>{events(f,0,2);report(f,"queries_this_pass",1);report(f,"endpoint_retry_queries_this_pass",1);});
run("uninterrupted_extra_positive",f=>report(f,"positive_queries_this_pass",1));
run("two_interrupted_positives_in_one_pass",f=>{report(f,"positive_queries_this_pass",2);report(f,"budget_stopped",true);});
run("all170_covered_is_impossible",f=>unknownSet(f,[]));
run("incidental_hard_coverage_is_impossible",f=>unknownSet(f,targets.hard_query_excluded_indices.slice(1)));
run("nonendpoint_support_is_rejected",f=>{const t=get(f,name+"/candidates.json");t.supports[0][0]=F.before_o.concat(24).sort((a,b)=>a-b);put(f,name+"/candidates.json",t);});
run("duplicate_support_rejected",f=>{const t=get(f,name+"/candidates.json");t.supports[1]=t.supports[0];put(f,name+"/candidates.json",t);});
run("wrong_O8_shape_rejected",f=>{const t=get(f,name+"/candidates.json");t.supports[0][0].pop();put(f,name+"/candidates.json",t);});
run("support_occupied_mask_rejected",f=>{const t=get(f,name+"/candidates.json");t.supports[0][2][0]=1;put(f,name+"/candidates.json",t);});
run("support_bad_axis_rejected",f=>{const t=get(f,name+"/candidates.json");t.supports[0][1]=3;put(f,name+"/candidates.json",t);});
run("support_big_mask_rejected",f=>{const t=get(f,name+"/candidates.json");t.supports[0][2][0]=2**25;put(f,name+"/candidates.json",t);});
run("support_mask_fraction_rejected",f=>{const t=get(f,name+"/candidates.json");t.supports[0][2][0]=0.5;put(f,name+"/candidates.json",t);});
run("nonselected_unknown_bit_rejected",f=>{const t=get(f,name+"/candidates.json"),b=u.b64decode(t.unknown_bitset.base64),sel=u.b64decode(targets.target_mask.base64);let i=0;while(sel[i>>>3]&(1<<(i&7)))i++;b[i>>>3]|=1<<(i&7);t.unknown_bitset={...t.unknown_bitset,...u.rawMeta(b),base64:u.b64encode(b),set_bits:t.unknown_bitset.set_bits+1};put(f,name+"/candidates.json",t);});
run("unknown_count_rehashed_mismatch",f=>{const t=get(f,name+"/candidates.json");t.unknown_bitset.set_bits--;put(f,name+"/candidates.json",t);});
run("wrong_unknown_partition",f=>{report(f,"query_unknown",1);report(f,"held_out_hard_unknown",99);});
run("unreaped_phase_cannot_have_successor",f=>{const d=get(f,"driver_report.json");d.processes[0].all_children_stopped=false;f.decoded.bundle.all_children_stopped=false;put(f,"driver_report.json",d);});
run("driver_phase_order_rejected",f=>{const d=get(f,"driver_report.json");d.processes.reverse();put(f,"driver_report.json",d);});
run("prepare_RSS_cap_changed",f=>{const d=get(f,"driver_report.json");d.processes[0].rss_cap_kib=245760;put(f,"driver_report.json",d);});
run("worker_RSS_cap_changed",f=>{const d=get(f,"driver_report.json");d.processes[2].rss_cap_kib=393216;put(f,"driver_report.json",d);});
run("unknown_export_member",f=>put(f,"verified.json",{complete_source:true}));
run("changed_target_reference",f=>{const t=u.parse(f.refs.targets);t.target_count--;f.refs.targets=u.encoded(t);});
run("changed_history_reference",f=>{const s=u.parse(f.refs.schedule);s.entries[0].completed_attempts++;f.refs.schedule=u.encoded(s);});
run("missing_history_reference",f=>{delete f.refs.schedule;});
run("changed_hint_lease_rehashed",f=>{const l=get(f,name+"/inputs.json");l.finder_hint_file.bytes++;put(f,name+"/inputs.json",l);const s=get(f,name+"/state.json");s.identity=l;put(f,name+"/state.json",s);});
run("changed_endpoint_lease_rehashed",f=>{const l=get(f,name+"/inputs.json");l.endpoint_retry.cap_per_pass=71;put(f,name+"/inputs.json",l);const s=get(f,name+"/state.json");s.identity=l;put(f,name+"/state.json",s);});
run("positive285_lines_rejected",f=>raw(f,name+"/positive.jsonl","{}\n".repeat(285)));
run("positive284_lines_transport_only",f=>raw(f,name+"/positive.jsonl","{}\n".repeat(284)),"partial_candidate_pools");
run("attempt141_lines_rejected_before_semantic_parse",f=>raw(f,name+"/attempts.jsonl","{}\n".repeat(141)));
run("positive512_plus_newline_rejected",f=>raw(f,name+"/positive.jsonl","x".repeat(512)+"\n"));
run("attempt2048_plus_newline_rejected",f=>raw(f,name+"/attempts.jsonl","x".repeat(2048)+"\n"));
run("retained285_rows_rejected",f=>{const t=get(f,name+"/candidates.json");t.supports=Array.from({length:285},()=>t.supports[0]);t.domain_coverage.covered=285;put(f,name+"/candidates.json",t);});
run("retained284_distinct_shapes_transport_only",f=>{
const t=get(f,name+"/candidates.json"),o=F.before_o.concat(20).sort((a,b)=>a-b),free=Array.from({length:125},(_,p)=>p).filter(p=>!o.includes(p)&&!F.base_x.includes(p)),rows=[];
for(let j=1;j<free.length&&rows.length<284;j++)for(let i=0;i<j&&rows.length<284;i++){const m=[0,0,0,0,0];for(const p of[free[i],free[j]])m[Math.floor(p/25)]|=1<<(p%25);rows.push([o,0,m]);}
t.supports=rows;t.domain_coverage.covered=284;put(f,name+"/candidates.json",t);const r=get(f,name+"/report.json");r.retained_originals=284;r.statistics={probes:284,committed_originals:284,Hall_rows:0,fallback_matchings:0,fresh_native_witnesses:284,fresh_public_witnesses:284};put(f,name+"/report.json",r);events(f,70,70,"POSITIVE");report(f,"budget_stopped",true);
},"partial_candidate_pools");
const journalMutations=[
["attempt_duplicate_slot",es=>es.push({...es[0]})],["attempt_hard_target",es=>{es[0].index=targets.hard_query_excluded_indices[0];}],["attempt_nonselected_target",es=>{es[0].index=0;}],["attempt_wrong_board",es=>{es[0].x[0]=2;}],["attempt_nonendpoint_reply",es=>{es[0].reply=24;}],["attempt_occupied_endpoint",es=>{es[0].reply=es[0].reply===20?100:20;}],["attempt_growth7",es=>{es[0].growth=7;}],["attempt_endpoint_flag_false",es=>{es[0].endpoint_retry=false;}],["attempt_pass0",es=>{es[0].pass=0;}],["attempt_pass3",es=>{es[0].pass=3;}],["attempt_pass_boolean",es=>{es[0].pass=true;}],["attempt_result_no_legal_block",es=>{es[0].result="NO_LEGAL_SINGLE_BLOCK";}],["attempt_wrong_frame_digest",es=>{es[0].frame_sha256="0".repeat(64);}],["attempt_candidate_flag_false",es=>{es[0].candidate_only=false;}],["attempt_missing_growth",es=>{delete es[0].growth;}],["attempt_extra_field",es=>{es[0].complete_source=true;}],["attempt_axes_duplicate",es=>{es[0].axes=[0,0];}],["attempt_axis_outside",es=>{es[0].axes=[3];}],["attempt_native_status2",es=>{es[0].statistics.status=2;}],["attempt_native_seconds_negative",es=>{es[0].statistics.native_seconds=-1;}],["attempt_native_counter_fraction",es=>{es[0].statistics.memo_states=0.5;}],["attempt_unknown_XY_claim",es=>{es[0].XY_admitted=true;}],["attempt_timeout_flag_false",es=>{es[0].public_check_time_cap=false;}],["attempt_positive_missing_XY",es=>{es[0].result="POSITIVE";es[0].statistics.status=1;}],["attempt_positive_native_status0",es=>{es[0].result="POSITIVE";es[0].XY_admitted=false;}],["attempt_reverse_pass_order",es=>{es.splice(0,es.length,event(regular[0],2),event(regular[1],1));}]
];
for(const[label,mutate]of journalMutations)run(label,f=>{const es=events(f,0,1);mutate(es);replaceEvents(f,es);}, "reject",false);
run("attempt_duplicate_JSON_key",f=>{const es=events(f,0,1),s=u.encoded(es[0]);raw(f,name+"/attempts.jsonl",s.replace('"pass":2','"pass":2,"pass":2'));},"reject",false);
run("attempt_noncanonical_JSON",f=>{const es=events(f,0,1);raw(f,name+"/attempts.jsonl",JSON.stringify(es[0],null,0)+"\n");},"reject",false);
run("attempt_blank_line",f=>raw(f,name+"/attempts.jsonl","\n"),"reject",false);
function compressed(f,changeHeader=null,changeBytes=null){
const bytes=u.bytes(u.encoded(f.decoded.bundle)),packed0=gzip(bytes),packed=changeBytes?changeBytes(packed0.slice()):packed0;
const h={format:"COMPANION-DISCOVERY-LOG-V1",candidate_only:true,complete_source:false,gzip:u.rawMeta(packed),raw:u.rawMeta(bytes),members:Object.keys(f.decoded.bundle.members).length,member_bytes:f.decoded.bundle.member_bytes,skipped_files:f.decoded.bundle.skipped_files,chunk_characters:8192};if(changeHeader)changeHeader(h);
const b64=u.b64encode(packed),lines=["COMPANION_DISCOVERY_BEGIN "+u.encoded(h).trimEnd()];for(let p=0;p<b64.length;p+=8192)lines.push("COMPANION_DISCOVERY_CHUNK "+p/8192+" "+b64.slice(p,p+8192));lines.push("COMPANION_DISCOVERY_END "+h.gzip.sha256);return{log:lines.join("\n")+"\n",header:h};
}
const pipelines=[];for(const covered of[false,true]){const f=make(u,refs,covered);events(f,2,2);const w=compressed(f),d=decode(w.log,u,refs,f.observed),r=check(d,u,refs,f.observed);const pass=r.classification==="partial_candidate_pools"&&r.candidate_covered_targets_total===(covered?70:0)&&r.unknown_targets_total===(covered?100:170)&&r.current_attempt_schedule.records===4&&r.source_completion_accepted===false&&w.header.gzip.bytes<w.header.raw.bytes;results.push({name:covered?"compressed_full_pipeline_regular70":"compressed_full_pipeline_unknown170",pass,classification:r.classification});pipelines.push({covered:r.candidate_covered_targets_total,unknown:r.unknown_targets_total,gzip:w.header.gzip,raw:w.header.raw,members:w.header.members,current_attempts:r.current_attempt_schedule.records});}
const storedF=make(u,refs,false),stored=frame(storedF.decoded.bundle,u),storedD=decode(stored.log,u,refs,storedF.observed),storedR=check(storedD,u,refs,storedF.observed);results.push({name:"stored_deflate_BOM_timestamp_pipeline",pass:storedR.classification==="partial_candidate_pools"});
function wireCase(label,mutate,preinflate=false){
const f=make(u,refs,false),w=compressed(f),state={f,w,refs:{...refs},observed:{...f.observed}};mutate(state);let calls=0,error=null;try{const uu={...u,gunzip64(...a){calls++;return u.gunzip64(...a);}};decode(state.w.log,uu,state.refs,state.observed);}catch(e){error=String(e.message||e);}results.push({name:label,pass:!!error&&(!preinflate||calls===0),rejection:error,inflate_calls:calls});
}
for(const field of["run_id","job_id","run_attempt","head_sha","workflow_path"])wireCase("wrong_observed_"+field,s=>{s.observed[field]=typeof s.observed[field]==="number"?s.observed[field]+1:"wrong";},true);
wireCase("observed_still_running",s=>{s.observed.status="in_progress";},true);
wireCase("observed_success_unknown_conclusion",s=>{s.observed.conclusion="mystery";},true);
for(const field of["run_id","job_id","run_attempt"])wireCase("binding_string_"+field,s=>{const b=u.parse(s.refs.source_binding);b.source[field]=String(b.source[field]);s.refs.source_binding=u.encoded(b);},true);
wireCase("binding_changed_inputs",s=>{const b=u.parse(s.refs.source_binding);b.inputs.bytes++;s.refs.source_binding=u.encoded(b);},true);
wireCase("binding_changed_output",s=>{const b=u.parse(s.refs.source_binding);b.output+="/other";s.refs.source_binding=u.encoded(b);},true);
wireCase("binding_extra_field",s=>{const b=u.parse(s.refs.source_binding);b.source_outputs_read=false;s.refs.source_binding=u.encoded(b);},true);
wireCase("binding_extra_ref",s=>{s.refs.authority="{}";},true);
wireCase("unknown_protocol_record",s=>{s.w.log+="COMPANION_DISCOVERY_OTHER {}\n";},true);
wireCase("duplicate_begin",s=>{s.w.log=s.w.log.split("\n")[0]+"\n"+s.w.log;},true);
wireCase("missing_end",s=>{s.w.log=s.w.log.split("\n").filter(l=>!l.startsWith("COMPANION_DISCOVERY_END")).join("\n");},true);
wireCase("wrong_chunk_ordinal",s=>{s.w.log=s.w.log.replace("COMPANION_DISCOVERY_CHUNK 0 ","COMPANION_DISCOVERY_CHUNK 1 ");},true);
wireCase("changed_raw_ISIZE_header",s=>{s.w=compressed(s.f,h=>h.raw.bytes++);},true);
wireCase("oversized_raw_header",s=>{s.w=compressed(s.f,h=>h.raw.bytes=13*1024*1024);},true);
wireCase("oversized_gzip_header",s=>{s.w=compressed(s.f,h=>h.gzip.bytes=5*1024*1024);},true);
wireCase("wrong_gzip_digest",s=>{s.w=compressed(s.f,h=>h.gzip.sha256="0".repeat(64));},true);
wireCase("wrong_raw_digest",s=>{s.w=compressed(s.f,h=>h.raw.sha256="0".repeat(64));});
wireCase("candidate_flag_false_header",s=>{s.w=compressed(s.f,h=>h.candidate_only=false);},true);
wireCase("source_complete_header",s=>{s.w=compressed(s.f,h=>h.complete_source=true);},true);
wireCase("gzip_CRC_corrupt_rehashed",s=>{s.w=compressed(s.f,null,b=>{b[b.length-8]^=1;return b;});});
wireCase("gzip_ISIZE_corrupt_rehashed",s=>{s.w=compressed(s.f,null,b=>{b[b.length-4]^=1;return b;});},true);
wireCase("unsafe_member_path",s=>{const v=s.f.decoded.bundle.members["counter32-1.log"];delete s.f.decoded.bundle.members["counter32-1.log"];s.f.decoded.bundle.members["../bad.log"]=v;refresh(s.f);s.w=compressed(s.f);});
wireCase("inner_member_digest_corrupt",s=>{s.f.decoded.bundle.members["counter32-1.log"].sha256="0".repeat(64);s.w=compressed(s.f);});
wireCase("inner_member_bytes_corrupt",s=>{s.f.decoded.bundle.members["counter32-1.log"].bytes++;s.w=compressed(s.f);});
return{format:"COMPANION-DISCOVERY026-RECEIVER-SYNTHETIC-TESTS-V1",synthetic_only:true,production_bytes_changed:false,total:results.length,passed:results.filter(r=>r.pass).length,failed:results.filter(r=>!r.pass),pipelines,cases:results,scope:{output_targets:170,regular_query_targets:70,held_out_hard_unknown:100,max_current_attempts:140,max_retained_rows:284,historical_attempts:1513,historical_distinct:1111,historical_repeats:402},metadata_shapes_are_not_game_witnesses:true,original026_source_outputs_read:false,native_or_public_certificate_replay:false,source_completion_accepted:false};
}