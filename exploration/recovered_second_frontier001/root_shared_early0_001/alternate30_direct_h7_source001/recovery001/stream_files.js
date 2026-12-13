async function streamAlternate30DirectH7Files(decoded,plan,u,makeSHA,progress){
"use strict";
const M=1024*1024,{ok}=u;progress=progress||async function(){};
const filePins=Object.create(null),captured=Object.create(null),binaryBase64=Object.create(null),binarySummaries=Object.create(null),rawPartPins=Object.create(null),failures=[],missingFiles=plan.hasManifest?plan.missingFiles.slice():[];
let verifiedBytes=0,capturedBytes=0,binaryBytes=0,partInflations=0,maxRawPartBytes=0;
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
  const hash=makeSHA();let bytes=0;
  const binaryName=name.slice(name.lastIndexOf("/")+1),isCoverage=binaryName==="source.coverage",isFlags=binaryName==="flags.bin",isMask=binaryName==="source.mask";
  const binary=isCoverage||isFlags||isMask;
  ok(record.binary===binary&&record.capture===!binary,"Exact binary/text handoff");
  if(binary)ok(record.pin.bytes===(isCoverage?987620:isMask?30864:246905),"Exact binary length before allocation");
  else{ok(record.pin.bytes<=8*M,"Captured metadata file bound");ok(capturedBytes+record.pin.bytes<=32*M,"Captured metadata total bound");}
  const buffer=new Uint8Array(record.pin.bytes);
  for(const part of record.parts){
   ok(part.offset===bytes,"Streaming part offset");
   const raw=inflate(part.file);ok(u.same(rawPartPins[part.file],part.raw),"Streaming raw part identity");
   hash.update(raw);buffer.set(raw,bytes);bytes+=raw.length;
   ok(bytes<=record.pin.bytes&&bytes<=8*M,"Streaming whole-file bound");
  }
  const pin={bytes,sha256:hash.digest()};ok(u.same(pin,record.pin),"Exact complete-file bytes/hash");
  filePins[name]=pin;verifiedBytes+=bytes;ok(verifiedBytes<=32*M,"Verified total raw file bound");
  if(binary){
   binaryBase64[name]=u.b64encode(buffer);binaryBytes+=bytes;ok(binaryBytes<=1265389,"Three binary files total bound");
   if(isCoverage)binarySummaries[name]={bytes,encoding:"uint32-le",entries:246905};
   else if(isMask){
    ok(buffer[buffer.length-1]>>>1===0,"Seven unused mask padding bits are zero");
    let count=0;for(let value of buffer)while(value){value&=value-1;count++;}
    binarySummaries[name]={bytes,encoding:"LSB0-COLEX-BITSET-V1",entries:246905,set_bits:count,padding_bits:7};
   }else{
    const counts=Array(4).fill(0);let sum=0;
    for(const value of buffer){ok(value<counts.length,"Bounded geometry byte");counts[value]++;sum+=value;}
    binarySummaries[name]={bytes,encoding:"u8",entries:246905,counts,sum};
   }
  }else{captured[name]=u.utf8decode(buffer);capturedBytes+=bytes;}
  await progress({kind:"verified-file",path:name,pin,captured:record.capture,binary,files_checked:Object.keys(filePins).length,raw_bytes_checked:verifiedBytes});
 }
}
for(const name of Object.keys(decoded.objects).sort()){
 if(!Object.hasOwn(rawPartPins,name)){inflate(name);await progress({kind:"verified-unassembled-part",file:name,pin:rawPartPins[name]});}
}
const allFilesHashChecked=!!plan.hasManifest&&missingFiles.length===0&&Object.keys(filePins).length===plan.expected_files;
ok(!allFilesHashChecked||verifiedBytes===plan.expected_raw_bytes,"Exact all-file total");
return{format:"ALTERNATE30-DIRECT-H7-STREAMED-FILES-V1",manifest:decoded.manifest,filePins,captured,binaryBase64,binarySummaries,missingFiles,allFilesHashChecked,hasManifest:!!plan.hasManifest,source:plan.source,sourceBinding:plan.sourceBinding,sourceJobSuccess:plan.sourceJobSuccess,manifestClaimsComplete:!!plan.manifestClaimsComplete,unreferencedObjects:plan.unreferencedObjects||Object.keys(decoded.objects).sort(),original_log:decoded.original_log,objectSummary:{unique_objects:Object.keys(decoded.objects).length,raw_objects_checked:Object.keys(rawPartPins).length,unique_gzip_bytes:decoded.unique_gzip_bytes,raw_part_pins:rawPartPins,part_inflations:partInflations,maximum_raw_part_bytes:maxRawPartBytes,verified_raw_file_bytes:verifiedBytes,captured_metadata_bytes:capturedBytes,captured_binary_bytes:binaryBytes},sourceCompletionAccepted:false,whole_H7_frame_complete:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:failures};
}