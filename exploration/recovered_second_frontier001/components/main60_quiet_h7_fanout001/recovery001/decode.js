function decodeMain60QuietH7FanoutLog(log,u,expectedBatch){
 "use strict";
 const {ok,parse,same}=u,tag="MAIN60_QUIET_H7_FANOUT",attempts=[];
 ok(Number.isSafeInteger(expectedBatch)&&expectedBatch>=0&&expectedBatch<62,"Expected source batch");
 ok(typeof log==="string"&&u.bytes(log).length<=64*1024*1024,"Job log size");
 let active=null,firstHeader=null,accepted=null;
 const headerCheck=h=>{
  ok(u.object(h)&&h.format==="MAIN60-QUIET-H7-FANOUT-LOG-V1","Envelope format");
  ok(h.candidate_only===true&&h.complete_source===false,"Envelope scope");
  ok(h.batch===expectedBatch&&h.batch_count===62,"Exact envelope batch");
  ok(typeof h.complete_exact_subset==="boolean"&&typeof h.all_target_roots_complete==="boolean","Subset flags");
  ok(!h.all_target_roots_complete||h.complete_exact_subset,"No complete target set without cold");
  u.pinShape(h.gzip,8*1024*1024);u.pinShape(h.json,48*1024*1024);
  ok(h.gzip.bytes>0&&h.json.bytes>0&&Number.isSafeInteger(h.members)&&h.members>=0&&h.members<=64,"Envelope bounds");
  ok(Number.isSafeInteger(h.chunks)&&h.chunks>=1&&h.chunks<=4096,"Chunk bound");
 };
 function partial(reason,line){
  attempts.push({complete:false,reason,begin_line:active.begin_line,last_line:line,
   chunks_received:active.parts.length,expected_chunks:active.header.chunks});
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
   ok(packed.length>=18,"Gzip length");
   const z=packed.length,isize=(packed[z-4]|packed[z-3]<<8|packed[z-2]<<16|packed[z-1]<<24)>>>0;
   ok(isize===active.header.json.bytes,"Gzip allocation agrees with bounded raw pin");
   const raw=u.gunzip64(compressedBase64);u.checked(raw,active.header.json,48*1024*1024);
   const value=parse(u.utf8decode(raw));ok(u.object(value)&&u.object(value.files),"Export file map");
   ok(value.format==="MAIN60-QUIET-H7-FANOUT-EXPORT-V1"&&value.candidate_only===true&&value.complete_source===false,"Export format/scope");
   let total=0;
   const fixed=new Set(["hint_source.json","targets.json","mask_hints.json","preflight.json","inputs.json",
    "candidate.json","report.json","phase0.json","phase1.json","phase2.json","positive.jsonl","attempts.jsonl",
    "verified.json","verification_performance.json","run_result.json"]);
   for(const[name,file]of Object.entries(value.files)){
    ok(name&&!name.startsWith("/")&&!name.includes("\\")&&!/[\x00-\x1f\x7f]/.test(name)
     &&name.split("/").every(p=>p&&p!=="."&&p!==".."),"Safe member path");
    const diagnostic=/^diagnostics\/(?:prepare|profile[012]|cold)\.log\.tail$/.test(name);
    const torn=/^(?:positive|attempts)\.jsonl\.torn-[a-f0-9]{64}\.bin$/.test(name);
    const next=name.endsWith(".next")&&fixed.has(name.slice(0,-5));
    ok(fixed.has(name)||diagnostic||torn||next,"Unexpected export member");
    const data=u.fileBytes(file);ok(data.length<=16*1024*1024,"Individual member bound");
    total+=data.length;ok(total<=32*1024*1024,"Expanded member bound");
   }
   ok(Object.keys(value.files).length===active.header.members,"Member count");
   const ids=value.selected_indices,cold=value.cold_checked_indices;
   ok(Array.isArray(ids)&&ids.length>=1&&ids.length<=(expectedBatch===61?14:64)&&ids.every((n,j)=>Number.isSafeInteger(n)&&n>=0&&n<7160245&&(j===0||ids[j-1]<n)),"Bounded selected indices");
   ok(Array.isArray(cold)&&cold.every((n,j)=>ids.includes(n)&&(j===0||cold[j-1]<n)),"Cold selected domain");
   ok(value.batch===expectedBatch&&value.batch_count===62,"Exact payload batch");
   ok(value.complete_exact_subset===active.header.complete_exact_subset&&value.all_target_roots_complete===active.header.all_target_roots_complete,"Header subset identity");
   ok(!value.complete_exact_subset||cold.length>0,"Nonempty completed subset");
   ok(!value.all_target_roots_complete||same(cold,ids),"All selected roots need cold");
   ok(value.complete_exact_subset||cold.length===0,"No unchecked cold labels");
   ok(value.candidate_validation_error===null||typeof value.candidate_validation_error==="string","Validation-error label");
   if(value.candidate_validation_error!==null)ok(value.complete_exact_subset===false&&cold.length===0,"No partial-byte promotion");
   ok(value.whole_main60_complete===false&&value.all_new_candidate_and_journal_bytes_preserved===true
     &&value.partial_or_torn_files_do_not_establish_validity===true,"Partial scope");
   ok(u.object(value.reproducible_hint_files)&&Object.keys(value.reproducible_hint_files).length===0,"No per-batch archive journal regeneration");
   if(accepted)ok(accepted.compressedBase64===compressedBase64&&same(accepted.header,active.header),"Conflicting complete envelopes");
   else accepted={header:active.header,compressedBase64,value,expandedBytes:total};
   attempts.push({complete:true,begin_line:active.begin_line,end_line:index,chunks_received:active.parts.length});
   active=null;continue;
  }
  if(line.startsWith(tag+"_DIAGNOSTIC_BEGIN ")||line.startsWith(tag+"_DIAGNOSTIC_END ")||line.startsWith(tag+"_AUTHENTICATED ")){
   if(active)partial("diagnostic_boundary",index);
   continue;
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