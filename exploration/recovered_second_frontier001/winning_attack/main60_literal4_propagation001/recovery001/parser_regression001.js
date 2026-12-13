function testLiteral4Parser(decode,u){
 const results=[],test=(name,fn,success)=>{let out,error=null;try{out=fn();}catch(e){error=String(e.message||e);}
  if(success?error!==null:error===null)throw Error(name+" unexpected "+(error||"success"));
  results.push({name,expected:success?"accept":"reject",passed:true,...(error?{diagnostic:error}:{})});return out;};
 const tag="MAIN60_LITERAL4";
 function gzipStored(raw){
  const length=raw.length,blocks=Math.ceil(length/65535)||1,out=new Uint8Array(10+length+5*blocks+8);
  out.set([31,139,8,0,0,0,0,0,0,255]);let at=10,off=0;
  do{const n=Math.min(65535,length-off),last=off+n===length;out[at++]=last?1:0;out[at++]=n&255;out[at++]=n>>>8;out[at++]=(~n)&255;out[at++]=((~n)>>>8)&255;out.set(raw.subarray(off,off+n),at);at+=n;off+=n;}while(off<length);
  let crc=0xffffffff;for(const b of raw){crc^=b;for(let k=0;k<8;k++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
  for(const n of [crc,length])for(let j=0;j<4;j++)out[at++]=(n>>>(8*j))&255;
  return out;
 }
 const data=u.bytes("{\"candidate_only\":true}\n"),f={...u.rawMeta(data),encoding:"base64",content:u.b64encode(data)};
 const base={format:"MAIN60-LITERAL4-EXPORT-V1",candidate_only:true,complete_source:false,files:{"work/originals.jsonl":f},fresh_propagation:null};
 function frame(value,mut,rawText){const raw=u.bytes(rawText===undefined?JSON.stringify(value)+"\n":rawText),packed=gzipStored(raw),b64=u.b64encode(packed);
  const h={format:"MAIN60-LITERAL4-LOG-V1",candidate_only:true,complete_source:false,json:u.rawMeta(raw),gzip:u.rawMeta(packed),members:Object.keys(value.files).length,chunks:Math.ceil(b64.length/4096)};if(mut)mut(h);
  return[tag+"_BEGIN "+JSON.stringify(h),...Array.from({length:Math.ceil(b64.length/4096)},(_,i)=>tag+"_CHUNK "+i+" "+b64.slice(i*4096,(i+1)*4096)),tag+"_END "+h.gzip.sha256].join("\n");}
 const log=frame(base),parts=log.split("\n");
 let r=test("partial_bundle_complete_envelope",()=>decode(log,u),true);u.ok(r.authenticated_bundle&&r.value.fresh_propagation===null,"Partial means no result acceptance");
 r=test("identical_retry",()=>decode(log+"\n"+log,u),true);u.ok(r.complete_envelopes===2,"retry count");
 r=test("diagnostic_torn_retry",()=>decode(parts.slice(0,2).join("\n")+"\n::error::interrupted\n"+log,u),true);u.ok(r.incomplete_envelopes===1&&r.complete_envelopes===1,"diagnostic retry");
 r=test("direct_torn_restart",()=>decode(parts.slice(0,2).join("\n")+"\n"+log,u),true);u.ok(r.incomplete_envelopes===1,"restart");
 r=test("torn_only",()=>decode(parts.slice(0,2).join("\n"),u),true);u.ok(!r.authenticated_bundle&&r.needs_artifact_or_complete_retry,"torn result");
 r=test("timestamp_BOM",()=>decode(parts.map(l=>"\uFEFF2026-12-12T12:00:00Z "+l).join("\n"),u),true);u.ok(r.authenticated_bundle,"BOM");
 const allowed={...base,files:{...base.files,"logs/prepare.log.tail":f,"check/status.json":f,"prior/historical100/bootstrap.json":f}};
 test("allowed_nested_members",()=>decode(frame(allowed),u),true);
 test("orphan_chunk",()=>decode(parts.slice(1).join("\n"),u),false);
 test("duplicate_chunk",()=>decode([parts[0],parts[1],parts[1],...parts.slice(2)].join("\n"),u),false);
 test("out_of_order_chunk",()=>decode(log.replace(tag+"_CHUNK 0",tag+"_CHUNK 1"),u),false);
 test("bad_END",()=>decode(log.replace(/_END [0-9a-f]+/,"_END "+"0".repeat(64)),u),false);
 test("unknown_protocol",()=>decode([parts[0],tag+"_INVALID",...parts.slice(1)].join("\n"),u),false);
 test("gzip_size_limit",()=>decode(frame(base,h=>h.gzip.bytes=4*1024*1024+1),u),false);
 test("JSON_size_limit",()=>decode(frame(base,h=>h.json.bytes=16*1024*1024+1),u),false);
 test("scope_header",()=>decode(frame(base,h=>h.complete_source=true),u),false);
 test("scope_body",()=>decode(frame({...base,complete_source:true}),u),false);
 test("wrong_member_count",()=>decode(frame(base,h=>h.members++),u),false);
 test("member_hash",()=>decode(frame({...base,files:{"work/originals.jsonl":{...f,sha256:"0".repeat(64)}}}),u),false);
 test("member_size_limit",()=>decode(frame({...base,files:{"work/originals.jsonl":{...f,bytes:4*1024*1024+1}}}),u),false);
 test("unsafe_path",()=>decode(frame({...base,files:{"../escape":f}}),u),false);
 test("unexpected_member",()=>decode(frame({...base,files:{"selector.bin":f}}),u),false);
 test("unexpected_nested_log",()=>decode(frame({...base,files:{"logs/sub/file.log.tail":f}}),u),false);
 test("duplicate_JSON_key",()=>decode(frame(base,null,JSON.stringify(base).replace('"candidate_only":true','"candidate_only":true,"candidate_only":false')),u),false);
 test("contradictory_complete_retry",()=>decode(log+"\n"+frame({...base,fresh_propagation:{covered:1}}),u),false);
 for(const [name,raw]of[["duplicate_object",'{"a":1,"a":1}'],["nonfinite","NaN"],["trailing",'{"a":1}x'],["leading_zero","01"],["bad_escape",'"\\q"'],["control",'"a\nb"']])test("JSON_"+name,()=>u.parse(raw),false);
 return{format:"MAIN60-LITERAL4-PARSER-COMPONENTS-REGRESSION-V1",cases:results.length,all_passed:true,results,synthetic_only:true,source_or_native_replay:false};
}