function regressionMain24H9Protocol(input){
 "use strict";
 const u=eval("("+input.commonText+")")(input.codec,input.helpers),decode=eval("("+input.decoderText+")");
 const tag="MAIN24_H9_BUNDLE",results=[],zero="0".repeat(64);
 function gzip(raw){
  const out=[31,139,8,0,0,0,0,0,0,255];let at=0;
  do{const n=Math.min(65535,raw.length-at),last=at+n===raw.length;out.push(last?1:0,n&255,n>>>8,(~n)&255,((~n)>>>8)&255);
   for(let i=0;i<n;i++)out.push(raw[at+i]);at+=n;}while(at<raw.length);
  let crc=0xffffffff;for(const b of raw){crc^=b;for(let k=0;k<8;k++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
  for(const n of [crc,raw.length>>>0])for(let b=0;b<4;b++)out.push((n>>>(8*b))&255);
  return Uint8Array.from(out);
 }
 const payload=u.bytes("synthetic diagnostic ".repeat(240)),file={encoding:"base64",content:u.b64encode(payload),...u.rawMeta(payload)};
 const value={format:"MAIN24-H9-COMPLEMENT-EXPORT-V1",candidate_only:true,complete_source:false,cold_checked_indices:[],files:{"failure.txt":file}};
 function envelope(v,mutator){
  const raw=u.bytes(JSON.stringify(v)+"\n"),packed=gzip(raw);
  if(mutator)mutator(packed);
  const b64=u.b64encode(packed),parts=[];for(let i=0;i<b64.length;i+=4096)parts.push(b64.slice(i,i+4096));
  const header={format:"MAIN24-H9-COMPLEMENT-LOG-ENVELOPE-V1",candidate_only:true,complete_source:false,gzip:u.rawMeta(packed),json:u.rawMeta(raw),members:Object.keys(v.files).length,chunks:parts.length,cold_checked_roots:v.cold_checked_indices.length};
  return[tag+"_BEGIN "+JSON.stringify(header),...parts.map((p,i)=>tag+"_CHUNK "+i+" "+p),tag+"_END "+header.gzip.sha256].join("\n");
 }
 const full=envelope(value),lines=full.split("\n"),torn=lines.slice(0,2).join("\n");
 const positives=[
  ["single complete",full,1,0],
  ["identical complete retries",full+"\n"+full,2,0],
  ["torn diagnostic boundary then retry",torn+"\n##[error]Synthetic termination\n##[group]Recovery fallback\n"+full,1,1],
  ["begin-only diagnostic boundary then retry",lines[0]+"\n##[group]Recovery fallback\n"+full,1,1],
  ["complete then torn retry",full+"\n"+torn,1,1],
 ];
 for(const[name,text,complete,incomplete]of positives){const r=decode(text,u);u.ok(r.authenticated_bundle&&r.complete_envelopes===complete&&r.incomplete_envelopes===incomplete,"Positive protocol "+name);results.push({name,accepted:true});}
 const only=decode(torn,u);u.ok(!only.authenticated_bundle&&only.needs_artifact_or_complete_retry,"Torn-only preservation");results.push({name:"torn only retains need for artifact",accepted:true,authenticated_bundle:false});
 const headerChange=fn=>{const a=[...lines],h=JSON.parse(a[0].slice(tag.length+7));fn(h);a[0]=tag+"_BEGIN "+JSON.stringify(h);return a.join("\n");};
 const negatives=[
  ["cold count above33",()=>headerChange(h=>{h.cold_checked_roots=34;})],
  ["malformed protocol",()=>tag+"_BOGUS x\n"+full],
  ["orphan chunk",()=>lines[1]],
  ["orphan END",()=>lines.at(-1)],
  ["out-of-order chunk",()=>full.replace(tag+"_CHUNK 0 ",tag+"_CHUNK 1 ")],
  ["missing chunk",()=>[...lines.slice(0,1),...lines.slice(2)].join("\n")],
  ["conflicting header retry",()=>torn+"\n"+headerChange(h=>{h.members++;})],
  ["incorrect gzip digest",()=>headerChange(h=>{h.gzip.sha256=zero;})],
  ["incorrect raw digest",()=>headerChange(h=>{h.json.sha256=zero;})],
  ["incorrect member count",()=>headerChange(h=>{h.members++;})],
  ["corrupt gzip CRC",()=>envelope(value,p=>{p[p.length-8]^=1;})],
  ["corrupt gzip size",()=>envelope(value,p=>{p[p.length-4]^=1;})],
  ["member checksum changed",()=>envelope({...value,files:{"failure.txt":{...file,sha256:zero}}})],
  ["unexpected file",()=>envelope({...value,files:{"other.bin":file}})],
  ["path traversal",()=>envelope({...value,files:{"../failure.txt":file}})],
  ["unsupported envelope scope",()=>headerChange(h=>{h.complete_source=true;})]
 ];
 for(const[name,get]of negatives){let error=null;try{decode(get(),u);}catch(e){error=String(e.message||e);}u.ok(error,"Negative protocol accepted "+name);results.push({name,rejected:true,reason:error});}
 const jsons=['{"x":1,"x":2}','{"__proto__":1,"__proto__":2}','[NaN]','[Infinity]','[01]','{"x":1}x','"bad\nstring"','"\\uZZZZ"'];
 for(const text of jsons){let error=null;try{u.parse(text);}catch(e){error=String(e.message||e);}u.ok(error,"Strict JSON mutation accepted");}
 return{format:"MAIN24-H9-RECOVERY-PROTOCOL-REGRESSION-V1",synthetic_only:true,source_or_certificate_replay:false,positive_retry_cases:5,torn_only_case:1,protocol_mutations:negatives.length,strict_JSON_mutations:jsons.length,results};
}