function decodeMain60AllResidualH8Log(log,u){
 "use strict";
 const {ok,parse,same}=u,tag="MAIN60_ALL_RESIDUAL_H8_BUNDLE",attempts=[];
 ok(typeof log==="string"&&u.bytes(log).length<=64*1024*1024,"Job log size");
 let active=null,firstHeader=null,accepted=null;
 const headerCheck=h=>{
  ok(u.object(h)&&h.format==="MAIN60-ALL-RESIDUAL-H8-LOG-ENVELOPE-V1","Envelope format");
  ok(h.candidate_only===true&&h.complete_source===false,"Envelope scope");
  ok(h.candidate_validation_error===null||typeof h.candidate_validation_error==="string","Validation-error label");
  u.pinShape(h.gzip,6*1024*1024);u.pinShape(h.json,48*1024*1024);
  ok(h.gzip.bytes>0&&h.json.bytes>0&&Number.isSafeInteger(h.members)&&h.members>=0&&h.members<=128,"Envelope bounds");
  ok(Number.isSafeInteger(h.chunks)&&h.chunks>=1&&h.chunks<=4096,"Chunk bound");
  ok(Number.isSafeInteger(h.cold_checked_roots)&&h.cold_checked_roots>=0&&h.cold_checked_roots<=96,"Cold count");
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
   u.checked(packed,active.header.gzip,6*1024*1024);
   const raw=u.gunzip64(compressedBase64);u.checked(raw,active.header.json,48*1024*1024);
   const value=parse(u.utf8decode(raw));ok(u.object(value)&&u.object(value.files),"Export file map");
   ok(value.format==="MAIN60-ALL-RESIDUAL-H8-EXPORT-V1"&&value.candidate_only===true&&value.complete_source===false,"Export format/scope");
   let total=0;
   const fixed=new Set(["seed.json","targets.json","bootstrap.json","artifact_api.json","preflight.json","inputs.json","candidate.json",
    "missing.json","report.json","positive.jsonl","attempts.jsonl","results.jsonl",
    "verified.json","verification_performance.json","driver_report.json","failure.txt","termination_preflight.json"]);
   for(const[name,file]of Object.entries(value.files)){
    ok(name&&!name.startsWith("/")&&!name.includes("\\")&&!/[\x00-\x1f\x7f]/.test(name)
     &&name.split("/").every(p=>p&&p!=="."&&p!==".."),"Safe member path");
    ok((!name.includes("/")&&(fixed.has(name)||name.endsWith(".log")||name.includes(".torn.")||name.endsWith(".next")||name.endsWith(".pending")))||/^source\/batch-(?:[01][0-9]|2[0-3])\/(?:candidate|targets)\.json$/.test(name),"Unexpected export member");
    const data=u.fileBytes(file);ok(data.length<=16*1024*1024,"Individual member bound");
    total+=data.length;ok(total<=32*1024*1024,"Expanded member bound");
   }
   ok(Object.keys(value.files).length===active.header.members,"Member count");
   ok(Array.isArray(value.cold_checked_indices)&&value.cold_checked_indices.length===active.header.cold_checked_roots,"Header cold subset");
   ok(value.source_fanout_run===49033182951&&value.source_zip_artifact_only===true&&same(value.repair_parent_indices,[2459,2817,2903,2908,6478,6480,6484,6527,6915,120220,149698,558692,636223,690182,690263,854893,1089799,1089868,1089874,1128938,1311418,1466933,1503870,1503939,1503945,2556559,2556628,2556634,2764228,2808583,2810347,2845328,2845421,2851218,2853610,2853633,2913935,3009353,3211988,3254568,3255405,3255423,3323329,3323398,3323404,3338449,3338793,3351982,3355573,3364728,3379389,3379733,3380217,3380218,3380220,3380231,3380242,3380849,3380873,3381154,3381178,3381508,3395872,3396727,3454258,3833231,4422644,4422713,4422719,4552099,5773933,5917169,5918573,5918597,6027582,6914709,6914778,6914784,7037057,7057324,7058728,7058752,7153713,7153729,7153735,7153736,7153767,7153782,7153788,7153792,7153793,7153802,7160139,7160144,7160153,7160228]),"Exact96-parent source subset");
   ok(value.candidate_validation_error===active.header.candidate_validation_error,"Validation-error identity");
   ok(value.whole_main60_complete===false&&value.all_partial_policies_and_full_journals_included===true,"Partial scope");
   ok(new Set(value.cold_checked_indices).size===value.cold_checked_indices.length&&
      value.cold_checked_indices.every(i=>Number.isSafeInteger(i)&&value.repair_parent_indices.includes(i)),"Cold domain");
   if(value.candidate_validation_error!==null)ok(value.cold_checked_indices.length===0&&value.candidate_subset_complete===false,"No promotion of incoherent bytes");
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