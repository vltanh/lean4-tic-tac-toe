function frameCounter362Fixture(u,f,options){
"use strict";options=options||{};
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_counter362_h7_source001",TAG="ALTERNATE30_COUNTER362_DURABLE",M=1048576,enc=u.encoded;
function gzip(raw){
 const out=[31,139,8,0,0,0,0,0,0,255];let crc=0xffffffff;
 for(const v of raw){crc^=v;for(let j=0;j<8;j++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}
 for(let at=0;at<raw.length;){const n=Math.min(65535,raw.length-at),final=at+n===raw.length;out.push(final?1:0,n&255,n>>>8,(~n)&255,((~n)>>>8)&255);for(let i=0;i<n;i++)out.push(raw[at+i]);at+=n;}
 crc=(crc^0xffffffff)>>>0;for(let j=0;j<4;j++)out.push((crc>>>(8*j))&255);for(let j=0;j<4;j++)out.push((raw.length>>>(8*j))&255);return Uint8Array.from(out);
}
function envelope(kind,raw,extra){
 const pin=u.rawMeta(raw),b64=u.b64encode(raw),chunks=Math.ceil(b64.length/4096);
 let text=TAG+"_BEGIN "+enc({format:"ALTERNATE30-COUNTER362-DURABLE-LOG-V1",kind,...pin,chunks,...extra}).trim()+"\n";
 for(let i=0;i<chunks;i++)text+=TAG+"_CHUNK "+i+" "+b64.slice(i*4096,(i+1)*4096)+"\n";
 text+=TAG+"_END "+pin.sha256+"\n";return text;
}
const files={},objects={},rawPins={},allText={},filePins={};let rawTotal=0,gzipBytes=0,objectLog="";
const excluded=new Set(options.omit||[]),complete=options.complete!==false;
for(const name of Object.keys(f.captured).sort()){
 if(excluded.has(name))continue;
 const rawText=f.captured[name],raw=u.bytes(rawText),pin=u.rawMeta(raw),parts=[];allText[name]=rawText;filePins[name]=pin;rawTotal+=raw.length;
 for(let at=0,number=0;at<raw.length;at+=M,number++){
  const block=raw.slice(at,Math.min(at+M,raw.length)),rawPin=u.rawMeta(block),packed=gzip(block),packedPin=u.rawMeta(packed),file="objects/"+packedPin.sha256+".gz";
  parts.push({number,offset:at,raw:rawPin,gzip:packedPin,file});
  if(!objects[file]){objects[file]={raw:rawPin,gzip:packedPin,file,compressedBase64:u.b64encode(packed)};rawPins[file]=rawPin;gzipBytes+=packed.length;objectLog+=envelope("gzip-part",packed,{raw:rawPin,file});}
 }
 files[name]={raw:pin,parts};
}
const manifest={format:"ALTERNATE30-COUNTER362-DURABLE-RESTORE-V1",authority:f.authority,source_run:String(f.source.run_id),source_attempt:String(f.source.run_attempt),source_head:f.source.head_sha,output:f.output,scope:f.scope,
complete_source:complete,complete_ordinary_H7:complete,whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
validation_error:complete?null:"Synthetic partial",raw_file_count:Object.keys(files).length,total_raw_bytes:rawTotal,objects:Object.keys(objects).length,files,
limits:{max_files:20,max_file_bytes:2*M,max_raw_bytes:8*M,max_objects:32,max_gzip_bytes:4*M,max_stdout_bytes:6*M},artifact_required_for_restoration:false,
restore_recipe:{module:P+"/delivery.py",module_pin:f.delivery_pin,mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},
emission:{gzip_bytes:gzipBytes,object_stdout_bytes:u.bytes(objectLog).length,manifest_stdout_bytes:0,total_application_stdout_bytes:0}};
for(let i=0;i<8;i++){
 const packed=u.bytes(enc(manifest)),line=envelope("manifest",packed,{complete_source:complete,raw_files:manifest.raw_file_count}),n=u.bytes(line).length;
 if(manifest.emission.manifest_stdout_bytes===n)break;
 manifest.emission.manifest_stdout_bytes=n;manifest.emission.total_application_stdout_bytes=u.bytes(objectLog).length+n;
 if(i===7)throw Error("Emission did not stabilize");
}
const rawText=enc(manifest),manifestPin=u.rawMeta(u.bytes(rawText)),manifestLog=envelope("manifest",u.bytes(rawText),{complete_source:complete,raw_files:manifest.raw_file_count}),log="Synthetic pre-output fixture only\n"+objectLog+manifestLog;
const referenceCount=Object.values(files).reduce((n,r)=>n+r.parts.length,0);
const t={format:"ALTERNATE30-COUNTER362-STREAMED-FILES-V1",manifest:{pin:manifestPin,rawText,value:manifest,framedBytes:u.bytes(manifestLog).length},filePins,captured:allText,binaryBase64:{},binarySummaries:{},
missingFiles:[],allFilesHashChecked:true,hasManifest:true,source:f.source,sourceBinding:f.source_binding,sourceJobSuccess:true,manifestClaimsComplete:complete,
unreferencedObjects:[],original_log:u.rawMeta(u.bytes(log)),objectSummary:{unique_objects:Object.keys(objects).length,raw_objects_checked:Object.keys(objects).length,unique_gzip_bytes:gzipBytes,raw_part_pins:rawPins,
part_inflations:referenceCount,maximum_raw_part_bytes:Math.max(...Object.values(rawPins).map(p=>p.bytes)),verified_raw_file_bytes:rawTotal,captured_metadata_bytes:rawTotal,captured_binary_bytes:0},
sourceCompletionAccepted:false,whole_H7_frame_complete:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:[]};
return{transport:t,log,manifest,objects,objectLog,manifestLog};
}