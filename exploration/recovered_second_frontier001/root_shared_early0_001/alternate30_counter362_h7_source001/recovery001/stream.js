async function streamCounter362Files(decoded,plan,u,makeSHA,progress){
"use strict";
const M=1048576,{ok}=u;progress=progress||async function(){};
const filePins=Object.create(null),captured=Object.create(null),rawPartPins=Object.create(null),missingFiles=plan.hasManifest?plan.missingFiles.slice():[];
let verifiedBytes=0,capturedBytes=0,partInflations=0,maxRawPartBytes=0;
function inflate(name){
 const object=decoded.objects[name];ok(object,"Requested gzip object");
 const packed=u.b64decode(object.compressedBase64);u.checked(packed,object.gzip,M+4096);ok(packed.length>=18,"Gzip minimum");
 const z=packed.length,isize=(packed[z-4]|packed[z-3]<<8|packed[z-2]<<16|packed[z-1]<<24)>>>0;
 ok(isize===object.raw.bytes&&isize>0&&isize<=M,"Exact1MiB ISIZE before allocation");
 const raw=u.gunzip64(object.compressedBase64);u.checked(raw,object.raw,M);
 rawPartPins[name]=u.pin(object.raw);partInflations++;maxRawPartBytes=Math.max(maxRawPartBytes,raw.length);return raw;
}
if(plan.hasManifest){
 const missing=new Set(missingFiles);
 for(const name of Object.keys(plan.files).sort()){
  const record=plan.files[name];if(missing.has(name)){await progress({kind:"missing-file",path:name,pin:record.pin});continue;}
  ok(record.binary===false&&record.capture===true,"All exact outputs are UTF8");
  ok(record.pin.bytes<=2*M&&capturedBytes+record.pin.bytes<=8*M,"Bounded text capture");
  const buffer=new Uint8Array(record.pin.bytes),hash=makeSHA();let bytes=0;
  for(const part of record.parts){
   ok(part.offset===bytes,"Streaming offset");const raw=inflate(part.file);
   ok(u.same(rawPartPins[part.file],part.raw),"Part identity");hash.update(raw);buffer.set(raw,bytes);bytes+=raw.length;
   ok(bytes<=record.pin.bytes&&bytes<=2*M,"Whole-file bound");
  }
  const pin={bytes,sha256:hash.digest()};ok(u.same(pin,record.pin),"Complete file identity");
  filePins[name]=pin;captured[name]=u.utf8decode(buffer);capturedBytes+=bytes;verifiedBytes+=bytes;
  ok(verifiedBytes<=8*M,"Total raw files");
  await progress({kind:"verified-file",path:name,pin,captured:true,binary:false,files_checked:Object.keys(filePins).length,raw_bytes_checked:verifiedBytes});
 }
}
for(const name of Object.keys(decoded.objects).sort())if(!Object.hasOwn(rawPartPins,name)){inflate(name);await progress({kind:"verified-unassembled-part",file:name,pin:rawPartPins[name]});}
const allFilesHashChecked=!!plan.hasManifest&&missingFiles.length===0&&Object.keys(filePins).length===plan.expected_files;
ok(!allFilesHashChecked||verifiedBytes===plan.expected_raw_bytes,"Exact total");
return{format:"ALTERNATE30-COUNTER362-STREAMED-FILES-V1",manifest:decoded.manifest,filePins,captured,binaryBase64:{},binarySummaries:{},
missingFiles,allFilesHashChecked,hasManifest:!!plan.hasManifest,source:plan.source,sourceBinding:plan.sourceBinding,sourceJobSuccess:plan.sourceJobSuccess,manifestClaimsComplete:!!plan.manifestClaimsComplete,
unreferencedObjects:plan.unreferencedObjects||Object.keys(decoded.objects).sort(),original_log:decoded.original_log,
objectSummary:{unique_objects:Object.keys(decoded.objects).length,raw_objects_checked:Object.keys(rawPartPins).length,unique_gzip_bytes:decoded.unique_gzip_bytes,raw_part_pins:rawPartPins,part_inflations:partInflations,maximum_raw_part_bytes:maxRawPartBytes,verified_raw_file_bytes:verifiedBytes,captured_metadata_bytes:capturedBytes,captured_binary_bytes:0},
sourceCompletionAccepted:false,whole_H7_frame_complete:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:[]};
}