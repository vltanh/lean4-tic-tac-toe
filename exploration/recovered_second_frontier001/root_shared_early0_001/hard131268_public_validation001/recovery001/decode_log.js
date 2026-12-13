function decodeHard24PublicValidationLog(log,u,makeSHA){
"use strict";
const TAG="HARD24_PUBLIC_LEAN_EVIDENCE",M=1024*1024;
const L={max_files:8,max_file_bytes:4*M,max_raw_bytes:8*M,max_envelope_bytes:20*M,max_gzip_bytes:8*M,max_stdout_bytes:12*M};
const {ok,parse,same,bytes}=u;
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m);
const safe=p=>ok(typeof p==="string"&&p&&!p.startsWith("/")&&!p.includes("\\")&&!p.split("/").some(x=>!x||x==="."||x===".."),"Safe member path");
ok(typeof log==="string"&&log.length<=16*M,"Original log bound");
const digest=makeSHA();let logBytes=0;
for(let at=0;at<log.length;){
 let end=Math.min(at+65536,log.length);
 if(end<log.length&&log.charCodeAt(end-1)>=0xd800&&log.charCodeAt(end-1)<=0xdbff)end--;
 const block=bytes(log.slice(at,end));logBytes+=block.length;ok(logBytes<=16*M,"Original UTF8 log bound");digest.update(block);at=end;
}
const original_log={bytes:logBytes,sha256:digest.digest()};
let active=null,complete=null,attempted=false,framed=0;
const lines=u.logLines(log);
for(const line of lines){
 if(line.startsWith(TAG+"_BEGIN ")){
  ok(!attempted&&!active&&!complete,"Single original evidence envelope");attempted=true;
  ok(bytes(line).length<=256*1024,"Manifest header bound");
  const raw=line.slice(TAG.length+7),h=parse(raw);
  keys(h,["format","authority","source_run","source_attempt","source_head","output","candidate","public_base","theorem","concrete_public_Lean_instance",
   "complete_singleton_H6_nonloss","ordinary_opening_complete","files","raw_file_count","total_raw_bytes",
   "envelope","gzip","chunks","limits","all_children_reaped","literal_sources_preserved_in_candidate_commit",
   "compiled_olean_bytes_reproducible_not_exported"],"Manifest keys");
  ok(h.format==="HARD24-PUBLIC-VALIDATION-LOG-V1"&&h.theorem==="FiveCube.Hard131268Early24.nonloss_before_O6","Manifest namespace");
  keys(h.candidate,["head_sha","tree_sha"],"Candidate Git keys");
  ok(/^[0-9a-f]{40}$/.test(h.candidate.head_sha)&&/^[0-9a-f]{40}$/.test(h.candidate.tree_sha)&&h.public_base==="e0434aa29996b9a4b6d7f8a09c3a5b4ef21f584b","Public candidate identity");
  ok(same(h.limits,L),"Exact transport bounds");u.pinShape(h.authority,M);
  for(const p of [h.envelope,h.gzip])keys(p,["bytes","sha256"],"Envelope pin keys");
  u.pinShape(h.envelope,L.max_envelope_bytes);u.pinShape(h.gzip,L.max_gzip_bytes);
  ok(h.envelope.bytes>0&&h.gzip.bytes>=18,"Nonempty evidence");
  ok(Number.isSafeInteger(h.chunks)&&h.chunks===Math.ceil(4*Math.ceil(h.gzip.bytes/3)/4096),"Exact chunks");
  ok(u.object(h.files)&&Number.isSafeInteger(h.raw_file_count)&&h.raw_file_count===Object.keys(h.files).length&&h.raw_file_count>=1&&h.raw_file_count<=L.max_files,"File count bound");
  let total=0;for(const[p,pin]of Object.entries(h.files)){safe(p);keys(pin,["bytes","sha256"],"Member pin keys");u.pinShape(pin,L.max_file_bytes);total+=pin.bytes;}
  ok(total===h.total_raw_bytes&&total<=L.max_raw_bytes,"Raw aggregate bound");
  ok(typeof h.concrete_public_Lean_instance==="boolean"&&h.complete_singleton_H6_nonloss===h.concrete_public_Lean_instance,"Completion flag agreement");
  ok(h.ordinary_opening_complete===false&&h.all_children_reaped===true&&h.literal_sources_preserved_in_candidate_commit===true&&h.compiled_olean_bytes_reproducible_not_exported===true,"Transport scope/lifecycle");
  ok(typeof h.source_run==="string"&&/^[1-9][0-9]*$/.test(h.source_run)&&typeof h.source_attempt==="string"&&/^[1-9][0-9]*$/.test(h.source_attempt)&&/^[0-9a-f]{40}$/.test(h.source_head),"Source identity shape");
  safe(h.output);active={header:h,header_raw:raw+"\n",parts:[]};framed=bytes(line).length+1;continue;
 }
 if(line.startsWith(TAG+"_CHUNK ")){
  ok(active&&!complete,"Chunk inside envelope");const body=line.slice(TAG.length+7),space=body.indexOf(" ");
  ok(space>0&&body.slice(0,space)===String(active.parts.length),"Exact chunk order");
  const part=body.slice(space+1),i=active.parts.length,h=active.header;
  ok(i<h.chunks&&part.length===Math.min(4096,4*Math.ceil(h.gzip.bytes/3)-4096*i),"Exact chunk length");
  ok(part.length>0&&part.length%4===0&&/^[A-Za-z0-9+/]+={0,2}$/.test(part),"Base64 chunk shape");
  if(i<h.chunks-1)ok(!part.includes("="),"Intermediate padding");
  active.parts.push(part);framed+=bytes(line).length+1;ok(framed<=L.max_stdout_bytes,"Framing budget");continue;
 }
 if(line.startsWith(TAG+"_END")){
  ok(active&&!complete&&line===TAG+"_END "+active.header.gzip.sha256,"Exact evidence END");
  const h=active.header;ok(active.parts.length===h.chunks,"Complete chunk set");
  framed+=bytes(line).length+1;ok(framed<=L.max_stdout_bytes,"Complete framing budget");
  const base64=active.parts.join(""),packed=u.b64decode(base64);
  ok(u.b64encode(packed)===base64,"Canonical complete base64");u.checked(packed,h.gzip,L.max_gzip_bytes);
  ok(packed[0]===31&&packed[1]===139&&packed[2]===8,"Gzip header");
  const n=packed.length,isize=(packed[n-4]|packed[n-3]<<8|packed[n-2]<<16|packed[n-1]<<24)>>>0;
  ok(isize===h.envelope.bytes&&isize<=L.max_envelope_bytes,"Exact bounded ISIZE before inflate");
  const raw=u.gunzip64(base64);u.checked(raw,h.envelope,L.max_envelope_bytes);
  const text=u.utf8decode(raw);ok(same(u.rawMeta(bytes(text)),h.envelope),"Exact UTF8 envelope");
  const data=parse(text);keys(data,["format","files"],"Envelope body keys");
  ok(data.format==="HARD24-PUBLIC-VALIDATION-FILES-V1"&&u.object(data.files),"Envelope body format");
  ok(same(Object.keys(data.files).sort(),Object.keys(h.files).sort()),"Exact complete member roster");
  const files={};let total=0;
  for(const[p,record]of Object.entries(data.files)){
   keys(record,["bytes","sha256","content"],"Member body keys");ok(typeof record.content==="string","Text member");
   const raw=bytes(record.content);ok(same(u.rawMeta(raw),h.files[p])&&record.bytes===raw.length&&record.sha256===h.files[p].sha256,"Exact member bytes");
   total+=raw.length;files[p]={pin:h.files[p],text:record.content};
  }
  ok(total===h.total_raw_bytes,"Actual member aggregate");
  complete={header:h,manifest_raw:active.header_raw,files,compressed_base64:base64,envelope_raw:text,application_stdout_bytes:framed};
  active=null;continue;
 }
 if(line.startsWith(TAG+"_"))ok(false,"Malformed evidence protocol line");
 if(active&&line!=="")return{format:"HARD24-PUBLIC-VALIDATION-TRANSPORT-V1",original_log,complete:false,reason:"Interrupted evidence envelope",received_chunks:active.parts.length,source_completion_accepted:false};
}
if(!complete)return{format:"HARD24-PUBLIC-VALIDATION-TRANSPORT-V1",original_log,complete:false,reason:active?"Evidence ended before END":"No evidence envelope",received_chunks:active?.parts.length||0,source_completion_accepted:false};
return{format:"HARD24-PUBLIC-VALIDATION-TRANSPORT-V1",original_log,complete:true,...complete,source_completion_accepted:false};
}