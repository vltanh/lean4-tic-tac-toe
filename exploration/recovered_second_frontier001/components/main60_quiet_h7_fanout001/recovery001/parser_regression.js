function testQuietH7FanoutParser(actualDecode,u){
 const decode=(text,tools)=>actualDecode(text,tools,0);
 const results=[],test=(name,fn,success)=>{let out,error=null;try{out=fn();}catch(e){error=String(e.message||e);}
  if(success?error!==null:error===null)throw Error(name+" unexpected "+(error||"success"));
  results.push({name,expected:success?"accept":"reject",passed:true,...(error?{diagnostic:error}:{})});return out;};
 const tag="MAIN60_QUIET_H7_FANOUT";
 function gzipStored(raw){
  const length=raw.length,blocks=Math.ceil(length/65535)||1,out=new Uint8Array(10+length+5*blocks+8);
  out.set([31,139,8,0,0,0,0,0,0,255]);let at=10,off=0;
  do{const n=Math.min(65535,length-off),last=off+n===length;out[at++]=last?1:0;out[at++]=n&255;out[at++]=n>>>8;out[at++]=(~n)&255;out[at++]=((~n)>>>8)&255;out.set(raw.subarray(off,off+n),at);at+=n;off+=n;}while(off<length);
  let crc=0xffffffff;for(const b of raw){crc^=b;for(let k=0;k<8;k++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
  for(const n of [crc,length])for(let j=0;j<4;j++)out[at++]=(n>>>(8*j))&255;
  return out;
 }
 const data=u.bytes("{\"candidate_only\":true}\n"),f={...u.rawMeta(data),encoding:"base64",content:u.b64encode(data)};
 const base={format:"MAIN60-QUIET-H7-FANOUT-EXPORT-V1",candidate_only:true,complete_source:false,
  batch:0,batch_count:62,files:{"positive.jsonl":f},selected_indices:[99],cold_checked_indices:[],
  complete_exact_subset:false,all_target_roots_complete:false,candidate_validation_error:null,
  whole_main60_complete:false,all_new_candidate_and_journal_bytes_preserved:true,
  partial_or_torn_files_do_not_establish_validity:true,reproducible_hint_files:{}};
 function frame(value,mut,rawText){const raw=u.bytes(rawText===undefined?JSON.stringify(value)+"\n":rawText),packed=gzipStored(raw),b64=u.b64encode(packed);
  const h={batch:value.batch,batch_count:value.batch_count,format:"MAIN60-QUIET-H7-FANOUT-LOG-V1",candidate_only:true,complete_source:false,complete_exact_subset:value.complete_exact_subset,all_target_roots_complete:value.all_target_roots_complete,json:u.rawMeta(raw),gzip:u.rawMeta(packed),members:Object.keys(value.files).length,chunks:Math.ceil(b64.length/4096)};if(mut)mut(h);
  return[tag+"_BEGIN "+JSON.stringify(h),...Array.from({length:Math.ceil(b64.length/4096)},(_,i)=>tag+"_CHUNK "+i+" "+b64.slice(i*4096,(i+1)*4096)),tag+"_END "+h.gzip.sha256].join("\n");}
 const log=frame(base),parts=log.split("\n");
 let r=test("partial_bundle_complete_envelope",()=>decode(log,u),true);u.ok(r.authenticated_bundle&&r.value.complete_exact_subset===false,"Partial means no result acceptance");
 r=test("identical_retry",()=>decode(log+"\n"+log,u),true);u.ok(r.complete_envelopes===2,"retry count");
 r=test("diagnostic_torn_retry",()=>decode(parts.slice(0,2).join("\n")+"\n::error::interrupted\n"+log,u),true);u.ok(r.incomplete_envelopes===1&&r.complete_envelopes===1,"diagnostic retry");
 r=test("direct_torn_restart",()=>decode(parts.slice(0,2).join("\n")+"\n"+log,u),true);u.ok(r.incomplete_envelopes===1,"restart");
 r=test("torn_only",()=>decode(parts.slice(0,2).join("\n"),u),true);u.ok(!r.authenticated_bundle&&r.needs_artifact_or_complete_retry,"torn result");
 r=test("timestamp_BOM",()=>decode(parts.map(l=>"\uFEFF2026-12-12T12:00:00Z "+l).join("\n"),u),true);u.ok(r.authenticated_bundle,"BOM");
 const allowed={...base,files:{...base.files,"diagnostics/prepare.log.tail":f,"targets.json":f,"candidate.json.next":f,["positive.jsonl.torn-"+"a".repeat(64)+".bin"]:f}};
 test("allowed_nested_members",()=>decode(frame(allowed),u),true);
 test("orphan_chunk",()=>decode(parts.slice(1).join("\n"),u),false);
 test("duplicate_chunk",()=>decode([parts[0],parts[1],parts[1],...parts.slice(2)].join("\n"),u),false);
 test("out_of_order_chunk",()=>decode(log.replace(tag+"_CHUNK 0",tag+"_CHUNK 1"),u),false);
 test("bad_END",()=>decode(log.replace(/_END [0-9a-f]+/,"_END "+"0".repeat(64)),u),false);
 test("unknown_protocol",()=>decode([parts[0],tag+"_INVALID",...parts.slice(1)].join("\n"),u),false);
 test("gzip_size_limit",()=>decode(frame(base,h=>h.gzip.bytes=8*1024*1024+1),u),false);
 test("JSON_size_limit",()=>decode(frame(base,h=>h.json.bytes=48*1024*1024+1),u),false);
 test("scope_header",()=>decode(frame(base,h=>h.complete_source=true),u),false);
 test("scope_body",()=>decode(frame({...base,complete_source:true}),u),false);
 test("wrong_member_count",()=>decode(frame(base,h=>h.members++),u),false);
 test("member_hash",()=>decode(frame({...base,files:{"positive.jsonl":{...f,sha256:"0".repeat(64)}}}),u),false);
 test("member_size_limit",()=>decode(frame({...base,files:{"positive.jsonl":{...f,bytes:16*1024*1024+1}}}),u),false);
 test("unsafe_path",()=>decode(frame({...base,files:{"../escape":f}}),u),false);
 test("unexpected_member",()=>decode(frame({...base,files:{"selector.bin":f}}),u),false);
 test("unexpected_nested_log",()=>decode(frame({...base,files:{"diagnostics/sub/file.log.tail":f}}),u),false);
 test("duplicate_JSON_key",()=>decode(frame(base,null,JSON.stringify(base).replace('"candidate_only":true','"candidate_only":true,"candidate_only":false')),u),false);
 test("contradictory_complete_retry",()=>decode(log+"\n"+frame({...base,all_new_candidate_and_journal_bytes_preserved:false}),u),false);
 test("producer_diagnostic_prefix_retry",()=>decode(parts.slice(0,2).join("\n")+"\n"+tag+"_DIAGNOSTIC_END prepare\n"+log,u),true);
 const binary=new Uint8Array([255,254,195]),bf={...u.rawMeta(binary),encoding:"base64",content:u.b64encode(binary)};
 test("opaque_binary_torn_suffix",()=>decode(frame({...base,files:{...base.files,["positive.jsonl.torn-"+"c".repeat(64)+".bin"]:bf}}),u),true);
 test("opaque_non_UTF8_diagnostic_tail",()=>decode(frame({...base,files:{...base.files,"diagnostics/prepare.log.tail":bf}}),u),true);
 test("noncanonical_torn_path",()=>decode(frame({...base,files:{...base.files,"positive.jsonl.torn-BAD.bin":f}}),u),false);
 test("all_targets_without_cold",()=>decode(frame({...base,all_target_roots_complete:true}),u),false);
 test("cold_outside_selected",()=>decode(frame({...base,complete_exact_subset:true,cold_checked_indices:[100]}),u),false);
 test("duplicate_selected_rank",()=>decode(frame({...base,selected_indices:[99,99]}),u),false);
 test("invalid_scope_on_hint_metadata",()=>decode(frame({...base,reproducible_hint_files:{"hints/xy001_positive.jsonl":{bytes:0,sha256:"0".repeat(64),full_in_artifact:true,regenerable_from_pinned_archive:true,validity_adopted:true}}}),u),false);
 for(const [name,raw]of[["duplicate_object",'{"a":1,"a":1}'],["nonfinite","NaN"],["trailing",'{"a":1}x'],["leading_zero","01"],["bad_escape",'"\\q"'],["control",'"a\nb"']])test("JSON_"+name,()=>u.parse(raw),false);
 test("header_other_batch",()=>decode(frame(base,h=>h.batch=1),u),false);
 test("body_other_batch",()=>decode(frame({...base,batch:1}),u),false);
 test("wrong_batch_count",()=>decode(frame({...base,batch_count:61}),u),false);
 test("requested_wrong_job_batch",()=>actualDecode(log,u,1),false);
 test("requested_invalid_batch",()=>actualDecode(log,u,62),false);
 test("noninteger_batch",()=>actualDecode(log,u,true),false);
 test("maximum64_targets",()=>decode(frame({...base,selected_indices:Array.from({length:64},(_,i)=>i)}),u),true);
 test("too_many65_targets",()=>decode(frame({...base,selected_indices:Array.from({length:65},(_,i)=>i)}),u),false);
 test("last_batch14_targets",()=>actualDecode(frame({...base,batch:61,selected_indices:Array.from({length:14},(_,i)=>i)}),u,61),true);
 test("last_batch15_targets",()=>actualDecode(frame({...base,batch:61,selected_indices:Array.from({length:15},(_,i)=>i)}),u,61),false);
 test("new_hint_source_member",()=>decode(frame({...base,files:{...base.files,"hint_source.json":f}}),u),true);
 test("old_hint_restore_member",()=>decode(frame({...base,files:{...base.files,"hint_restore.json":f}}),u),false);
 return{format:"MAIN60-QUIET-H7-FANOUT-PARSER-REGRESSION-V1",cases:results.length,all_passed:true,results,synthetic_only:true,source_or_native_replay:false};
}