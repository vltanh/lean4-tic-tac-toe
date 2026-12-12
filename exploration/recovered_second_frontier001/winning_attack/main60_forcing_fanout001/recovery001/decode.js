function decodeMain60FanoutLog(log,u){
 "use strict";
 const {ok,parse,same}=u,tag="MAIN60_FORCING_FANOUT_BUNDLE",attempts=[];
 ok(typeof log==="string"&&u.bytes(log).length<=64*1024*1024,"Job log size");
 let active=null,firstHeader=null,accepted=null;
 const headerCheck=h=>{
  ok(u.object(h)&&h.format==="MAIN60-FORCING-FANOUT-LOG-V1","Envelope format");
  ok(h.candidate_only===true&&h.complete_source===false,"Envelope scope");
  ok(Number.isSafeInteger(h.batch)&&h.batch>=0&&h.batch<24,"Envelope batch");
  u.pinShape(h.gzip,8*1024*1024);u.pinShape(h.json,136*1024*1024);
  ok(h.gzip.bytes>0&&h.json.bytes>0&&Number.isSafeInteger(h.members)&&h.members>=0&&h.members<=4096,"Envelope bounds");
  ok(Number.isSafeInteger(h.chunks)&&h.chunks>=1&&h.chunks<=4096,"Chunk bound");
  ok(Number.isSafeInteger(h.cold_checked_roots)&&h.cold_checked_roots>=0&&h.cold_checked_roots<=128,"Cold count");
 };
 function partial(reason,line){
  attempts.push({complete:false,reason,begin_line:active.begin_line,last_line:line,chunks_received:active.parts.length,expected_chunks:active.header.chunks});
  active=null;
 }
 const lines=u.logLines(log);
 for(let index=0;index<lines.length;index++){
  const line=lines[index];
  if(line.startsWith(tag+"_BEGIN ")){
   if(active)partial("restarted_before_END",index);
   const header=parse(line.slice(tag.length+7));headerCheck(header);
   if(firstHeader)ok(same(firstHeader,header),"Conflicting export headers");else firstHeader=header;
   active={header,parts:[],begin_line:index};continue;
  }
  if(line.startsWith(tag+"_CHUNK ")){
   ok(active,"Chunk outside envelope");const body=line.slice(tag.length+7),split=body.indexOf(" ");
   ok(split>0&&body.slice(0,split)===String(active.parts.length),"Chunk order");
   const part=body.slice(split+1),n=active.parts.length;
   ok(n<active.header.chunks&&part.length>0&&part.length<=4096&&part.length%4===0,"Chunk size");
   ok(/^[A-Za-z0-9+/]+={0,2}$/.test(part),"Chunk base64");
   if(n<active.header.chunks-1)ok(part.length===4096&&!part.includes("="),"Intermediate chunk");
   active.parts.push(part);continue;
  }
  if(line.startsWith(tag+"_END")){
   ok(active&&line===tag+"_END "+active.header.gzip.sha256,"Envelope END");
   ok(active.parts.length===active.header.chunks,"Missing chunks");
   const compressedBase64=active.parts.join(""),packed=u.b64decode(compressedBase64);
   u.checked(packed,active.header.gzip,8*1024*1024);
   const raw=u.gunzip64(compressedBase64);u.checked(raw,active.header.json,136*1024*1024);
   const value=parse(u.utf8decode(raw));ok(u.object(value)&&u.object(value.files),"Export file map");
   ok(value.format==="MAIN60-FORCING-FANOUT-EXPORT-V1"&&value.candidate_only===true&&value.complete_source===false,"Export format/scope");
   let total=0;
   const fixed=new Set(["bootstrap.json","preflight.json","targets.json","all_zero_fours.json",
    "reconstruction.json","preparation_manifest.json"]);
   for(const[name,file]of Object.entries(value.files)){
    ok(name&&!name.startsWith("/")&&!name.includes("\\")&&!/[\x00-\x1f\x7f]/.test(name)
     &&name.split("/").every(p=>p&&p!=="."&&p!==".."),"Safe member path");
    ok(fixed.has(name)||name.startsWith("materialized/")||name.startsWith("preserved45/")
     ||(name.startsWith("diagnostics/")&&name.endsWith(".log.tail")),"Unexpected export member");
    total+=u.fileBytes(file).length;ok(total<=96*1024*1024,"Expanded member bound");
   }
   ok(Object.keys(value.files).length===active.header.members,"Member count");
   ok(Array.isArray(value.cold_checked_indices)&&value.cold_checked_indices.length===active.header.cold_checked_roots,"Header cold subset");
   ok(value.batch===active.header.batch,"Export/header batch");
   if(accepted)ok(accepted.compressedBase64===compressedBase64&&same(accepted.header,active.header),"Conflicting complete envelopes");
   else accepted={header:active.header,compressedBase64,value,expandedBytes:total};
   attempts.push({complete:true,begin_line:active.begin_line,end_line:index,chunks_received:active.parts.length});
   active=null;continue;
  }
  if(line.startsWith(tag+"_"))ok(false,"Malformed envelope protocol line");
  if(active&&line!=="")partial("diagnostic_boundary",index);
 }
 if(active)partial("log_ended_before_END",lines.length);
 const summary={original_log:u.rawMeta(u.bytes(log)),envelope_attempts:attempts,
  complete_envelopes:attempts.filter(x=>x.complete).length,incomplete_envelopes:attempts.filter(x=>!x.complete).length};
 if(!accepted)return{...summary,authenticated_bundle:false,needs_artifact_or_complete_retry:true};
 return{...accepted,...summary,authenticated_bundle:true,all_complete_envelopes_identical:true};
}