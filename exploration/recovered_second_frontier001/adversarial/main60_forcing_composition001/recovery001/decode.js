function decodeMain60ForcingCompositionLog(log,u){
 "use strict";
 const {ok,parse,same}=u,tag="MAIN60_FORCING_COMPOSITION_BUNDLE",attempts=[];
 ok(typeof log==="string"&&u.bytes(log).length<=64*1024*1024,"Job log size");
 let active=null,firstHeader=null,accepted=null;
 const headerCheck=h=>{
  ok(u.object(h)&&h.format==="MAIN60-FORCING-COMPOSITION-LOG-V1","Envelope format");
  ok(h.whole_main60_complete===false&&h.native_queries===0&&typeof h.complete_forcing_family==="boolean","Envelope scope");
  ok(h.validation_error===null||typeof h.validation_error==="string","Validation-error label");
  u.pinShape(h.gzip,12*1024*1024);u.pinShape(h.json,96*1024*1024);
  ok(h.gzip.bytes>0&&h.json.bytes>0&&Number.isSafeInteger(h.members)&&h.members>=0&&h.members<=256,"Envelope bounds");
  ok(Number.isSafeInteger(h.chunks)&&h.chunks>=1&&h.chunks<=4096,"Chunk bound");
  ok(Number.isSafeInteger(h.cold_checked_roots)&&h.cold_checked_roots>=0&&h.cold_checked_roots<=2963,"Cold count");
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
   u.checked(packed,active.header.gzip,12*1024*1024);
   ok(packed.length>=18,"GZIP minimum length");
   const z=packed.length,isize=(packed[z-4]|packed[z-3]<<8|packed[z-2]<<16|packed[z-1]<<24)>>>0;
   ok(isize===active.header.json.bytes&&isize<=96*1024*1024,"GZIP ISIZE matches bounded raw header before inflate");
   const raw=u.gunzip64(compressedBase64);u.checked(raw,active.header.json,96*1024*1024);
   const value=parse(u.utf8decode(raw));ok(u.object(value)&&u.object(value.files),"Export file map");
   ok(value.format==="MAIN60-FORCING-COMPOSITION-EXPORT-V1"&&value.validation_only===true&&value.whole_main60_complete===false&&value.native_queries===0,"Export format/scope");
   let total=0;
   const fixed=new Set(["bootstrap.json","artifact_api.json","composition.json","grafts.json","source_index.json",
    "verified.json","performance.json","driver_report.json","failure.txt","termination_preflight.json"]);
   for(const[name,file]of Object.entries(value.files)){
    ok(name&&!name.startsWith("/")&&!name.includes("\\")&&!/[\x00-\x1f\x7f]/.test(name)
     &&name.split("/").every(p=>p&&p!=="."&&p!==".."),"Safe member path");
    ok((!name.includes("/")&&(fixed.has(name)||name.endsWith(".log")||name.endsWith(".next")||name.endsWith(".pending")))||/^batches\/batch-(?:[01][0-9]|2[0-3])\/(?:source\.json|verified\.json|verification_performance\.json|[^/]+\.(?:next|pending))$/.test(name),"Unexpected export member");
    const data=u.fileBytes(file);ok(data.length<=16*1024*1024,"Individual member bound");
    total+=data.length;ok(total<=64*1024*1024,"Expanded member bound");
   }
   ok(Object.keys(value.files).length===active.header.members,"Member count");
   ok(Array.isArray(value.cold_checked_indices)&&value.cold_checked_indices.length===active.header.cold_checked_roots,"Header cold subset");
   ok(value.source_fanout_run===49033182951&&value.repair_run===49045232128&&value.original_source_zip_artifact_only===true,"Exact original source runs");
   ok(u.object(value.original_source_files_artifact_only)&&Object.keys(value.original_source_files_artifact_only).length<=48,"Original source pins");
   for(const[name,pin]of Object.entries(value.original_source_files_artifact_only)){
    ok(/^source\/batch-(?:[01][0-9]|2[0-3])\/(?:candidate|targets)\.json$/.test(name),"Original source path");u.pinShape(pin,16*1024*1024);
   }
   ok(value.validation_error===active.header.validation_error,"Validation-error identity");
   ok(value.whole_main60_complete===false&&value.all_available_composed_policies_included===true,"Partial scope");
   ok(new Set(value.cold_checked_indices).size===value.cold_checked_indices.length&&
      value.cold_checked_indices.every(i=>Number.isSafeInteger(i)&&i>=0&&i<7160245),"Cold domain");
   if(value.validation_error!==null)ok(value.cold_checked_indices.length===0&&value.candidate_family_complete===false&&value.complete_forcing_family===false,"No promotion of incoherent bytes");
   ok(typeof value.prepared_inputs_valid==="boolean"&&typeof value.candidate_family_complete==="boolean"&&typeof value.complete_forcing_family==="boolean","Completion flags");
   ok(value.complete_forcing_family===active.header.complete_forcing_family,"Family flag identity");
   if(value.complete_forcing_family)ok(value.prepared_inputs_valid&&value.candidate_family_complete&&value.validation_error===null&&value.cold_checked_indices.length===2963,"Complete-family prerequisites");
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