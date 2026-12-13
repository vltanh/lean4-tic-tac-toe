function readMain60OriginalLogRelay(log,u,observed){
"use strict";
const M=1024*1024,PART=3*M,MAX=96*M,T="MAIN60_ORIGINAL_LOG_RELAY";
const {ok,same,parse}=u,keys=(o,k,s)=>ok(u.object(o)&&same(Object.keys(o).sort(),k.slice().sort()),s);
const source={run_id:49058286663,job_id:150903582601,run_attempt:1,head_sha:"226c73e4ff015e01a40e841285d467b1bc7f72e8",workflow_path:".github/workflows/main60_whole_source001.yml",job_status:"completed",job_conclusion:"success"};
const relay={run_id:49064776685,run_attempt:1,head_sha:"ac15b54229965fb6173fe77758d317685a11d1ab",workflow_path:".github/workflows/main60_original_log_relay001.yml",script:{bytes:16541,sha256:"c0293ad707c7ec9217d0523bfe54c9ac53061ad65454cc2c0b05751b8a9dff4e"}};
ok(observed.run_id===relay.run_id&&observed.run_attempt===1&&observed.head_sha===relay.head_sha&&observed.workflow_path===relay.workflow_path,"Exact observed relay run");
ok(observed.job_status==="completed"&&observed.job_conclusion==="success"&&Number.isSafeInteger(observed.job_id),"Completed relay job");
ok(typeof log==="string"&&u.bytes(log).length<=8*M,"Relay job log bound");
let header=null,end=false,chunks=[];
for(const line of u.logLines(log)){
 if(line.startsWith(T+"_BEGIN ")){
  ok(!header&&!end&&line.length<=16384,"One bounded header");header=parse(line.slice((T+"_BEGIN ").length));
  keys(header,["format","kind","source","relay","manifest","original_log","part","payload","chunks","source_rerun","source_completion_adopted","download"],"Envelope keys");
  ok(header.format==="MAIN60-ORIGINAL-LOG-RELAY-ENVELOPE-V1"&&(header.kind==="plan"||header.kind==="part"),"Envelope format/kind");
  ok(same(header.source,source)&&same(header.relay,relay)&&header.source_rerun===false&&header.source_completion_adopted===false,"Exact original/relay identity");
  u.pinShape(header.manifest,32768);u.pinShape(header.original_log,MAX);u.pinShape(header.payload,header.kind==="plan"?32768:PART);
  ok(header.payload.bytes>0&&header.original_log.bytes>0,"Nonempty payload/log");
  ok(header.chunks===Math.ceil(4*Math.ceil(header.payload.bytes/3)/8192),"Exact chunks");
  ok(u.object(header.download)&&header.download.credential_forwarded===false&&Array.isArray(header.download.signed_hosts)&&header.download.signed_hosts.every(h=>typeof h==="string"&&(h.endsWith(".blob.core.windows.net")||h.endsWith(".actions.githubusercontent.com"))),"Download scope");
  if(header.kind==="plan"){
   ok(observed.job_name==="original-log-plan"&&header.part===null&&same(header.manifest,header.payload)&&header.download.mode==="http_full","Plan job/payload");
  }else{
   keys(header.part,["index","offset","bytes","sha256"],"Part keys");
   const p=header.part;ok(Number.isSafeInteger(p.index)&&p.index>=0&&p.index<32&&p.offset===p.index*PART,"Part offset/index");
   ok(p.bytes===Math.min(PART,header.original_log.bytes-p.offset)&&p.bytes>0&&same(u.pin(p),header.payload),"Part interval/pin");
   ok(observed.job_name==="original-log-part-"+p.index,"Part job name");
   ok(["http_range","http_prefix"].includes(header.download.mode)&&Number.isSafeInteger(header.download.body_bytes)&&header.download.body_bytes===(header.download.mode==="http_range"?p.bytes:p.offset+p.bytes),"Exact body byte count");
  }
 }else if(line.startsWith(T+"_CHUNK ")){
  ok(header&&!end,"Chunk in envelope");const q=line.slice((T+"_CHUNK ").length),i=q.indexOf(" "),p=q.slice(i+1),total=4*Math.ceil(header.payload.bytes/3);
  ok(i>0&&q.slice(0,i)===String(chunks.length),"Exact chunk index");
  ok(p.length===Math.min(8192,total-8192*chunks.length)&&p.length>0&&p.length%4===0&&/^[A-Za-z0-9+/]+={0,2}$/.test(p),"Chunk shape");
  if(8192*chunks.length+p.length<total)ok(!p.includes("="),"Intermediate padding");
  chunks.push(p);
 }else if(line.startsWith(T+"_END")){
  ok(header&&!end&&line===T+"_END "+header.payload.sha256&&chunks.length===header.chunks,"Exact complete end");end=true;
 }else ok(!line.startsWith(T+"_"),"Unknown relay protocol line");
}
ok(header&&end,"Complete relay envelope");
const base64=chunks.join(""),payload=u.b64decode(base64);ok(u.b64encode(payload)===base64,"Canonical payload");u.checked(payload,header.payload,PART);
let manifest=null,manifestText=null;
if(header.kind==="plan"){
 manifestText=u.utf8decode(payload);manifest=parse(manifestText);
 keys(manifest,["format","source","relay","original_log","parts","part_bytes","max_log_bytes","source_api","download","source_rerun","source_completion_adopted"],"Plan keys");
 ok(manifest.format==="MAIN60-ORIGINAL-LOG-RELAY-PLAN-V1"&&same(manifest.source,source)&&same(manifest.relay,relay),"Plan identity");
 ok(same(manifest.original_log,header.original_log)&&same(manifest.download,header.download)&&manifest.part_bytes===PART&&manifest.max_log_bytes===MAX&&manifest.source_rerun===false&&manifest.source_completion_adopted===false,"Plan byte/scope fields");
 keys(manifest.source_api,["run","job"],"Source API pins");u.pinShape(manifest.source_api.run,4*M);u.pinShape(manifest.source_api.job,4*M);
 ok(Array.isArray(manifest.parts)&&manifest.parts.length===Math.ceil(manifest.original_log.bytes/PART)&&manifest.parts.length<=32,"Full partition count");
 for(let i=0;i<manifest.parts.length;i++){const p=manifest.parts[i];keys(p,["index","offset","bytes","sha256"],"Plan part keys");ok(p.index===i&&p.offset===i*PART&&p.bytes===Math.min(PART,manifest.original_log.bytes-i*PART),"Complete contiguous partition");u.pinShape(p,PART);}
}
return{format:"MAIN60-ORIGINAL-LOG-RELAY-RECOVERED-ENVELOPE-V1",header,manifest,manifestText,payloadBase64:base64,relay_job:observed,relay_job_log:u.rawMeta(u.bytes(log)),original_log_reassembled:false,source_completion_adopted:false};
}