function regressMain60H8Recovery(args){
 "use strict";
 const {u,decode,check,log,references,observed,group="parser"}=args;
 const results=[],must=(name,fn,accept=false)=>{let value,err=null;try{value=fn();}catch(e){err=String(e.message||e);}
  if(accept?err!==null:err===null)throw Error("Regression "+name+" unexpected "+(err||"acceptance"));
  results.push({name,expected:accept?"accept":"reject",passed:true,...(err?{diagnostic:err}:{})});return value;};
 const tag="MAIN60_FANOUT_H8_REPAIR_BUNDLE",lines=u.logLines(log),begin=lines.findIndex(l=>l.startsWith(tag+"_BEGIN ")),end=lines.findIndex((l,i)=>i>begin&&l.startsWith(tag+"_END "));
 u.ok(begin>=0&&end>begin,"Actual envelope");
 const envelope=lines.slice(begin,end+1),header=u.parse(envelope[0].slice(tag.length+7));
 function headerMutation(fn){const h=JSON.parse(JSON.stringify(header));fn(h);const ll=[...envelope];ll[0]=tag+"_BEGIN "+JSON.stringify(h);return ll.join("\n");}
 if(group==="parser"){
  const d=must("actual_original_log",()=>decode(log,u),true);u.ok(d.authenticated_bundle&&d.complete_envelopes===1,"Actual complete envelope");
  let r=must("identical_complete_retry",()=>decode(envelope.concat(envelope).join("\n"),u),true);u.ok(r.complete_envelopes===2,"Identical retry count");
  r=must("diagnostic_delimited_torn_retry",()=>decode([...envelope.slice(0,3),"::error::export interrupted",...envelope].join("\n"),u),true);
  u.ok(r.complete_envelopes===1&&r.incomplete_envelopes===1,"Diagnostic retry count");
  r=must("direct_torn_restart",()=>decode(envelope.slice(0,3).concat(envelope).join("\n"),u),true);u.ok(r.incomplete_envelopes===1&&r.authenticated_bundle,"Restart");
  r=must("torn_only_preserved",()=>decode(envelope.slice(0,3).join("\n"),u),true);u.ok(!r.authenticated_bundle&&r.needs_artifact_or_complete_retry,"Torn-only result");
  r=must("timestamp_bom_normalization",()=>decode(envelope.map(l=>"\uFEFF2026-12-12T12:00:00.000Z "+l).join("\n"),u),true);u.ok(r.authenticated_bundle,"Timestamp/BOM");
  must("orphan_chunk",()=>decode(envelope.slice(1).join("\n"),u));
  must("misnumbered_chunk",()=>decode(envelope.join("\n").replace(tag+"_CHUNK 0 ",tag+"_CHUNK 1 "),u));
  must("duplicate_chunk",()=>decode([envelope[0],envelope[1],envelope[1],...envelope.slice(2)].join("\n"),u));
  must("missing_chunk",()=>decode([envelope[0],...envelope.slice(2)].join("\n"),u));
  must("bad_end_hash",()=>decode(envelope.slice(0,-1).concat(tag+"_END "+"0".repeat(64)).join("\n"),u));
  must("malformed_protocol",()=>decode([envelope[0],tag+"_INVALID x",...envelope.slice(1)].join("\n"),u));
  must("bad_chunk_base64",()=>decode(envelope.join("\n").replace(/(_CHUNK 0 )./,"$1!"),u));
  must("wrong_format",()=>decode(headerMutation(h=>h.format="OTHER"),u));
  must("source_completion_claim",()=>decode(headerMutation(h=>h.complete_source=true),u));
  must("too_many_cold_roots",()=>decode(headerMutation(h=>h.cold_checked_roots=7),u));
  must("compressed_limit",()=>decode(headerMutation(h=>h.gzip.bytes=6*1024*1024+1),u));
  must("raw_limit",()=>decode(headerMutation(h=>h.json.bytes=48*1024*1024+1),u));
  must("bad_member_count",()=>decode(headerMutation(h=>h.members++),u));
  must("duplicate_header_key",()=>decode(envelope.join("\n").replace('"chunks":'+header.chunks,'"chunks":'+header.chunks+',"chunks":'+header.chunks),u));
  must("conflicting_retry_header",()=>decode(envelope.concat(headerMutation(h=>h.members++).split("\n")).join("\n"),u));
 }else{
  const d=decode(log,u),base=d.value;
  const clone=()=>({...d,value:JSON.parse(JSON.stringify(base))});
  function mutateFile(v,name,fn){const old=u.parse(u.utf8decode(u.fileBytes(v.files[name])));fn(old);const bytes=u.bytes(u.encoded(old));v.files[name]={...u.rawMeta(bytes),encoding:"base64",content:u.b64encode(bytes)};}
  const mutations=[
   ["observed_head",(_x,o)=>{o.head="0".repeat(40);}],
   ["producer_run",x=>{x.source_run="1";}],
   ["missing_current_pin",x=>{delete x.inputs[Object.keys(x.inputs)[0]];}],
   ["extra_current_pin",x=>{x.inputs["ordinary-5x5x5/unbound.py"]={bytes:1,sha256:"0".repeat(64)};}],
   ["seed_member_changed",x=>mutateFile(x,"seed.json",s=>{s.before_o6[0]=5;})],
   ["old_child_payload_changed",x=>mutateFile(x,"candidate.json",s=>{const n=s.entries["24"].node;n.book[Object.keys(n.book)[0]][1][1][0]^=1;})],
   ["partial_alias_installation",x=>mutateFile(x,"candidate.json",s=>{delete s.entries["2817"].node.book["18"];s.entries["2817"].node.unknown=[18];s.complete_candidate=false;})],
   ["unequal_alias_payload",x=>mutateFile(x,"candidate.json",s=>{s.entries["2817"].node.book["18"][1][1][0]^=1;})],
   ["new_finite_H9_rejected",x=>mutateFile(x,"candidate.json",s=>{s.entries["2459"].node.book["50"][1]={x:[],o:[],book:{},unknown:[]};})],
   ["occupied_new_reply",x=>mutateFile(x,"candidate.json",s=>{s.entries["2459"].node.book["50"][0]=50;})],
   ["lease_profiles_changed",x=>mutateFile(x,"inputs.json",s=>{s.profiles[0].nodes++;})],
   ["attempt_chain_changed",x=>{const n="attempts.jsonl",t=u.utf8decode(u.fileBytes(x.files[n])).replace('"sequence":0','"sequence":1'),bb=u.bytes(t);x.files[n]={...u.rawMeta(bb),encoding:"base64",content:u.b64encode(bb)};}],
   ["missing_positive_original",x=>{const n="positive.jsonl",t=u.utf8decode(u.fileBytes(x.files[n])).split("\n").slice(1).join("\n"),bb=u.bytes(t);x.files[n]={...u.rawMeta(bb),encoding:"base64",content:u.b64encode(bb)};}],
   ["false_completed_index",x=>mutateFile(x,"report.json",s=>{s.new_complete_indices=s.new_complete_indices.slice(1);})],
   ["cold_terminal_digest_changed",x=>mutateFile(x,"verified.json",s=>{s.terminal_signature_sha256="0".repeat(64);})],
   ["cold_proof_pin_removed",x=>mutateFile(x,"verified.json",s=>{delete s.proof_inputs[Object.keys(s.proof_inputs)[0]];})],
   ["old122_scope_expanded",x=>mutateFile(x,"verified.json",s=>{s.old_122_receipt_expanded=true;})],
   ["pure_draw_counter_changed",x=>mutateFile(x,"verified.json",s=>{s.pure_continuation_fixtures[0].steps=55;})],
   ["cold_rss_over_cap",x=>mutateFile(x,"verification_performance.json",s=>{s.performance.current_rss_kib=245761;})],
   ["wrong_phase_cli",x=>mutateFile(x,"driver_report.json",s=>{s.phases[1].argv.push("--unknown");})],
   ["noncanonical_new_child_key",x=>mutateFile(x,"candidate.json",s=>{const n=s.entries["2459"].node;n.book["050"]=n.book["50"];delete n.book["50"];})],
   ["contradictory_UNKNOWN_result",x=>{const n="results.jsonl",rows=u.utf8decode(u.fileBytes(x.files[n])).trim().split("\n").map(u.parse);rows[0].status="UNKNOWN";let prev="0".repeat(64),text="";for(const r of rows){r.previous_sha256=prev;const line=u.encoded(r);prev=u.sha(u.bytes(line));text+=line;}const bb=u.bytes(text);x.files[n]={...u.rawMeta(bb),encoding:"base64",content:u.b64encode(bb)};}]

  ];
  if(group==="partial"){
   let x=clone();x.value.candidate_validation_error="Interrupted candidate";
   let r=must("labelled_incoherent_raw_only",()=>check(x,references,observed,u),true);u.ok(r.status==="RAW_EVIDENCE_ONLY","Incoherent scope");
   x=clone();delete x.value.files["candidate.json"];r=must("early_partial_raw_only",()=>check(x,references,observed,u),true);u.ok(r.status==="RAW_EVIDENCE_ONLY","Early partial scope");
   r=must("no_envelope_raw_only",()=>check({authenticated_bundle:false},references,observed,u),true);u.ok(r.status==="RAW_EVIDENCE_ONLY","Torn scope");
   x=clone();delete x.value.files["verified.json"];delete x.value.files["verification_performance.json"];x.value.cold_checked_indices=[];
   r=must("candidate_without_cold_stays_candidate",()=>check(x,references,observed,u),true);u.ok(r.status==="PASS"&&!r.newly_completed_subset_cold_verified&&r.proof_claim.includes("no fresh cold receipt"),"No-cold scope");
  }else{
   const n=Number(group);u.ok(Number.isInteger(n)&&n>=0&&n<6,"Test group");
   for(const[name,fn]of mutations.slice(n*4,(n+1)*4)){
    const x=clone(),o={...observed};fn(x.value,o);must(name,()=>check(x,references,o,u));
   }
  }
 }
 return{format:"MAIN60-FANOUT-H8-REPAIR-RECOVERY-REGRESSION-V1",group,cases:results.length,all_passed:true,results,
  native_or_source_execution:false,original_log:u.rawMeta(u.bytes(log))};
}
