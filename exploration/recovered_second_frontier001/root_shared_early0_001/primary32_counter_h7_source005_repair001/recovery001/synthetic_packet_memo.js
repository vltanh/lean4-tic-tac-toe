function makePrimary32SyntheticPacket(files,u,refs,gzip,options){
"use strict";
options=options||{};
const M=1048576,TAG="PRIMARY32_COUNTER_DURABLE",P="exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source005_repair001";
const binding=u.parse(refs.source_binding),a=u.parse(refs.authority),S=binding.source,objects={},records={},cache=options.cache||{};
const limits={max_files:160,max_file_bytes:16*M,max_raw_bytes:32*M,max_objects:192,max_gzip_bytes:8*M,max_stdout_bytes:12*M};
let total=0,gzipBytes=0,objectStdout=0;const partsRaw={};
function envelope(kind,pin,extra,base64){
 const header={format:"PRIMARY32-COUNTER-DURABLE-LOG-V1",kind,...pin,chunks:Math.ceil(4*Math.ceil(pin.bytes/3)/4096),...extra};
 const lines=[TAG+"_BEGIN "+u.encoded(header).slice(0,-1)];
 for(let i=0;i<header.chunks;i++)lines.push(TAG+"_CHUNK "+i+" "+base64.slice(i*4096,(i+1)*4096));
 lines.push(TAG+"_END "+pin.sha256);return lines.join("\n")+"\n";
}
const fileMemo=cache.__fileRecords||(Object.defineProperty(cache,"__fileRecords",{value:Object.create(null),enumerable:false}),cache.__fileRecords);
for(const name of Object.keys(files).sort()){
 u.ok(typeof files[name]==="string","Synthetic exact text input");const previous=fileMemo[name];let entry;
 if(previous&&previous.text===files[name])entry=previous.record;
 else{
  const raw=u.bytes(files[name]);u.ok(raw.length<=16*M,"Fixture file cap");entry={raw:u.rawMeta(raw),parts:[]};
  for(let off=0,i=0;off<raw.length;off+=M,i++){
   const part=raw.slice(off,Math.min(off+M,raw.length)),rp=u.rawMeta(part),key=rp.bytes+":"+rp.sha256;let o=cache[key];
   if(!o){const packed=gzip(part),gp=u.rawMeta(packed);u.ok(packed.length<=M+4096,"Fixture gzip part cap");o={raw:rp,gzip:gp,file:"objects/"+gp.sha256+".gz",compressedBase64:u.b64encode(packed)};cache[key]=o;}
   u.ok(u.same(o.raw,rp),"Fixture cached raw identity");entry.parts.push({number:i,offset:off,raw:rp,gzip:o.gzip,file:o.file});
  }
  fileMemo[name]={text:files[name],record:entry};
 }
 u.ok(entry.raw.bytes<=16*M,"Fixture cached file cap");total+=entry.raw.bytes;u.ok(total<=32*M,"Fixture total cap");
 for(const part of entry.parts){
  const key=part.raw.bytes+":"+part.raw.sha256,o=cache[key];u.ok(o&&u.same(o.raw,part.raw)&&u.same(o.gzip,part.gzip)&&o.file===part.file,"Exact cached part record");partsRaw[o.file]=part.raw;
  if(!objects[o.file]){const frame=envelope("gzip-part",o.gzip,{raw:part.raw,file:o.file},o.compressedBase64);objects[o.file]={...o,framedBytes:u.bytes(frame).length,frame};gzipBytes+=o.gzip.bytes;objectStdout+=objects[o.file].framedBytes;}
 }
 records[name]=entry;
}
u.ok(Object.keys(records).length<=160&&Object.keys(objects).length<=192&&gzipBytes<=8*M,"Fixture archive bounds");
const complete=options.complete!==false;
const manifest={format:"PRIMARY32-COUNTER-DURABLE-RESTORE-V1",authority:binding.authority,source_run:String(S.run_id),source_attempt:String(S.run_attempt),source_head:S.head_sha,output:binding.output,scope:a.scope,
 complete_source:complete,complete_ordinary_H7:complete,whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 validation_error:complete?null:"Synthetic interrupted fixture",raw_file_count:Object.keys(records).length,total_raw_bytes:total,objects:Object.keys(objects).length,files:records,limits,artifact_required_for_restoration:false,
 restore_recipe:{module:P+"/delivery.py",module_pin:u.pin(a.code[P+"/delivery.py"]),mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},
 emission:{gzip_bytes:gzipBytes,object_stdout_bytes:objectStdout,manifest_stdout_bytes:0,total_application_stdout_bytes:objectStdout}};
let manifestText,manifestPin,manifestFrame;
for(let i=0;i<16;i++){manifestText=u.encoded(manifest);manifestPin=u.rawMeta(u.bytes(manifestText));manifestFrame=envelope("manifest",manifestPin,{complete_source:complete,raw_files:manifest.raw_file_count},u.b64encode(u.bytes(manifestText)));const size=u.bytes(manifestFrame).length;if(manifest.emission.manifest_stdout_bytes===size)break;manifest.emission.manifest_stdout_bytes=size;manifest.emission.total_application_stdout_bytes=objectStdout+size;u.ok(i<15,"Fixture manifest framing fixed point");}
u.ok(manifest.emission.total_application_stdout_bytes<=12*M,"Fixture framing cap");
const log=Object.keys(objects).sort().map(n=>objects[n].frame).join("")+manifestFrame;
u.ok(u.bytes(log).length===manifest.emission.total_application_stdout_bytes,"Fixture exact log length");
const sourceBinding=u.rawMeta(u.bytes(refs.source_binding)),filePins=Object.fromEntries(Object.entries(records).map(([n,v])=>[n,v.raw]));
const t={format:"PRIMARY32-COUNTER-STREAMED-FILES-V1",manifest:{pin:manifestPin,rawText:manifestText,value:manifest,framedBytes:u.bytes(manifestFrame).length},
 filePins,captured:files,binaryBase64:{},binarySummaries:{},missingFiles:[],allFilesHashChecked:true,hasManifest:true,source:S,sourceBinding,sourceJobSuccess:true,manifestClaimsComplete:complete,unreferencedObjects:[],
 original_log:u.rawMeta(u.bytes(log)),objectSummary:{unique_objects:Object.keys(objects).length,raw_objects_checked:Object.keys(objects).length,unique_gzip_bytes:gzipBytes,
 raw_part_pins:partsRaw,part_inflations:Object.values(records).reduce((n,r)=>n+r.parts.length,0),maximum_raw_part_bytes:Math.max(0,...Object.values(partsRaw).map(p=>p.bytes)),verified_raw_file_bytes:total,captured_metadata_bytes:total,captured_binary_bytes:0},
 sourceCompletionAccepted:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:[]};
return{synthetic_only:true,production_execution:false,files,transport:t,log,manifest,cache};
}