async function streamMain60H6Files(decoded,plan,u,makeSHA,progress){
"use strict";
const M=1024*1024,{ok}=u;progress=progress||async function(){};
const filePins=Object.create(null),captured=Object.create(null),binarySummaries=Object.create(null),rawPartPins=Object.create(null),failures=[],missingFiles=plan.hasManifest?plan.missingFiles.slice():[];let verifiedBytes=0,capturedBytes=0,partInflations=0,maxRawPartBytes=0;
function inflate(name){
 const object=decoded.objects[name];ok(object,"Requested gzip object exists");
 const packed=u.b64decode(object.compressedBase64);u.checked(packed,object.gzip,M+4096);
 ok(packed.length>=18,"Gzip minimum length");const z=packed.length,isize=(packed[z-4]|packed[z-3]<<8|packed[z-2]<<16|packed[z-1]<<24)>>>0;
 ok(isize===object.raw.bytes&&isize>0&&isize<=M,"Exact1MiB ISIZE before allocation");
 const raw=u.gunzip64(object.compressedBase64);u.checked(raw,object.raw,M);
 rawPartPins[name]=u.pin(object.raw);partInflations++;maxRawPartBytes=Math.max(maxRawPartBytes,raw.length);return raw;
}
if(plan.hasManifest){
 const missing=new Set(missingFiles);
 for(const name of Object.keys(plan.files).sort()){
  const record=plan.files[name];if(missing.has(name)){await progress({kind:"missing-file",path:name,pin:record.pin});continue;}
  const hash=makeSHA();let bytes=0;const isFlags=name.endsWith('/h6_flags.bin');if(record.binary)ok(record.pin.bytes===(isFlags?260130:7160245),'Exact binary length before streaming');const zeroCap=isFlags?1:11,threeCap=isFlags?44:4928;const summary=record.binary?{bytes:record.pin.bytes,counts:Array(isFlags?4:5).fill(0),sum:0,zero_indices:[],three_indices:[]}:null;
  if(record.capture){ok(record.pin.bytes<=16*M,"Captured metadata file bound");ok(capturedBytes+record.pin.bytes<=32*M,"Captured metadata total bound");}
  const buffer=record.capture?new Uint8Array(record.pin.bytes):null;
  for(const part of record.parts){
   ok(part.offset===bytes,"Streaming part offset");
   const raw=inflate(part.file);ok(u.same(rawPartPins[part.file],part.raw),"Streaming raw part identity");
   hash.update(raw);if(summary)for(let j=0;j<raw.length;j++){const v=raw[j];ok(v<summary.counts.length,'Bounded geometry byte');summary.counts[v]++;summary.sum+=v;if(v===0){ok(summary.zero_indices.length<zeroCap,'Binary zero index cap');summary.zero_indices.push(bytes+j);}if(v===3){ok(summary.three_indices.length<threeCap,'Binary three index cap');summary.three_indices.push(bytes+j);}}if(buffer)buffer.set(raw,bytes);bytes+=raw.length;
   ok(bytes<=record.pin.bytes&&bytes<=16*M,"Streaming whole-file bound");
  }
  const pin={bytes,sha256:hash.digest()};ok(u.same(pin,record.pin),"Exact complete-file bytes/hash");
  filePins[name]=pin;if(summary)binarySummaries[name]=summary;verifiedBytes+=bytes;ok(verifiedBytes<=32*M,"Verified total raw file bound");
  if(buffer){captured[name]=u.utf8decode(buffer);capturedBytes+=bytes;}
  await progress({kind:"verified-file",path:name,pin,captured:record.capture,files_checked:Object.keys(filePins).length,raw_bytes_checked:verifiedBytes});
 }
}
for(const name of Object.keys(decoded.objects).sort()){
 if(!Object.hasOwn(rawPartPins,name)){inflate(name);await progress({kind:"verified-unassembled-part",file:name,pin:rawPartPins[name]});}
}
const allFilesHashChecked=!!plan.hasManifest&&missingFiles.length===0&&Object.keys(filePins).length===plan.expected_files;
ok(!allFilesHashChecked||verifiedBytes===plan.expected_raw_bytes,"Exact all-file total");
return{format:"MAIN60-H6-STREAMED-FILES-V1",manifest:decoded.manifest,filePins,captured,binarySummaries,missingFiles,allFilesHashChecked,hasManifest:!!plan.hasManifest,source:plan.source,sourceJobSuccess:plan.sourceJobSuccess,manifestClaimsComplete:!!plan.manifestClaimsComplete,unreferencedObjects:plan.unreferencedObjects||Object.keys(decoded.objects).sort(),original_log:decoded.original_log,objectSummary:{unique_objects:Object.keys(decoded.objects).length,raw_objects_checked:Object.keys(rawPartPins).length,unique_gzip_bytes:decoded.unique_gzip_bytes,raw_part_pins:rawPartPins,part_inflations:partInflations,maximum_raw_part_bytes:maxRawPartBytes,verified_raw_file_bytes:verifiedBytes,captured_metadata_bytes:capturedBytes},sourceCompletionAccepted:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:failures};
}