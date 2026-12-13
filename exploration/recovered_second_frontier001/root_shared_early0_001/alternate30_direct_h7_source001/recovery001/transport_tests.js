async function testAlternate30DirectH7Transport(decode,manifestCheck,stream,u,makeSHA,authorityRaw){
"use strict";
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_direct_h7_source001",TAG="ALTERNATE30_DIRECT_H7_DURABLE",M=1024*1024;
const source={run_id:1,job_id:2,head_sha:"1".repeat(40),run_attempt:1,workflow_path:".github/workflows/alternate30_direct_h7_source001.yml"},OUT=P+"/runs/actions-1-1",a=u.parse(authorityRaw);
const binding={format:"ALTERNATE30-DIRECT-H7-SOURCE-BINDING-V1",source,authority:u.rawMeta(u.bytes(authorityRaw)),output:OUT,source_outputs_read:false},refs={authority:authorityRaw,source_binding:u.encoded(binding)},observed={...source,job_status:"completed",job_conclusion:"success"};
function gzip(raw){
 u.ok(raw.length<=M,"Synthetic one-MiB stored blocks");
 const n=Math.max(1,Math.ceil(raw.length/65535)),out=new Uint8Array(raw.length+18+5*n);
 out.set([31,139,8,0,0,0,0,0,0,255]);let at=10,offset=0;
 for(let block=0;block<n;block++){
  const size=Math.min(65535,raw.length-offset);
  out.set([block===n-1?1:0,size&255,size>>>8,(~size)&255,((~size)>>>8)&255],at);at+=5;
  out.set(raw.subarray(offset,offset+size),at);at+=size;offset+=size;
 }
 let crc=0xffffffff;for(const b of raw){crc^=b;for(let i=0;i<8;i++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 for(let i=0;i<4;i++){out[at+i]=(crc>>>(8*i))&255;out[at+4+i]=(raw.length>>>(8*i))&255;}
 return out;
}
function envelope(kind,bytes,extra){
 const pin=u.rawMeta(bytes),b64=u.b64encode(bytes),header={format:"ALTERNATE30-DIRECT-H7-DURABLE-LOG-V1",kind,...pin,chunks:Math.ceil(b64.length/4096),...extra};
 let text=TAG+"_BEGIN "+u.encoded(header).slice(0,-1)+"\n";for(let i=0;i<header.chunks;i++)text+=TAG+"_CHUNK "+i+" "+b64.slice(i*4096,(i+1)*4096)+"\n";text+=TAG+"_END "+pin.sha256+"\n";return{text,header};
}
const coverage=new Uint8Array(987620);for(let i=0;i<coverage.length;i++)coverage[i]=(i*137+255)&255;
const maskBytes=new Uint8Array(30864);maskBytes[0]=5;maskBytes[30863]=1;
const entries=[["source.coverage",coverage],["flags.bin",new Uint8Array(246905)],["source.mask",maskBytes],["source.json",u.bytes('{"synthetic":"π; binary transport only"}\n')]],files={},objects=[];
for(const[name,bytes]of entries){const packed=gzip(bytes),gzipPin=u.rawMeta(packed),rawPin=u.rawMeta(bytes),file="objects/"+gzipPin.sha256+".gz",item=envelope("gzip-part",packed,{raw:rawPin,file});objects.push({name,bytes,packed,file,envelope:item});files[OUT+"/"+name]={raw:rawPin,parts:[{number:0,offset:0,raw:rawPin,gzip:gzipPin,file}]};}
const m={format:"ALTERNATE30-DIRECT-H7-DURABLE-RESTORE-V1",authority:binding.authority,source_run:"1",source_attempt:"1",source_head:source.head_sha,output:OUT,scope:{frame:a.frame,selected_positions:a.selected_positions,selected_mask:a.selected_mask_bytes,literal_selected_domain_only:true},complete_source:false,complete_ordinary_H7:false,whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,validation_error:"Synthetic partial fixture; no source execution.",raw_file_count:4,total_raw_bytes:entries.reduce((n,[,v])=>n+v.length,0),objects:4,files,limits:{max_files:24,max_file_bytes:8*M,max_raw_bytes:32*M,max_objects:64,max_gzip_bytes:8*M,max_stdout_bytes:12*M},artifact_required_for_restoration:false,restore_recipe:{module:P+"/delivery.py",module_pin:u.pin(a.code[P+"/delivery.py"]),mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},emission:{gzip_bytes:objects.reduce((n,p)=>n+p.packed.length,0),object_stdout_bytes:objects.reduce((n,p)=>n+u.bytes(p.envelope.text).length,0),manifest_stdout_bytes:0,total_application_stdout_bytes:0}};
let manifestEnvelope;
for(let i=0;i<8;i++){manifestEnvelope=envelope("manifest",u.bytes(u.encoded(m)),{complete_source:false,raw_files:4});const n=u.bytes(manifestEnvelope.text).length;if(m.emission.manifest_stdout_bytes===n)break;m.emission.manifest_stdout_bytes=n;m.emission.total_application_stdout_bytes=m.emission.object_stdout_bytes+n;}
const log=objects.map(p=>p.envelope.text).join("")+manifestEnvelope.text;
const results=[];
async function test(name,fn){await fn();results.push({name,pass:true});}
async function rejects(fn){let rejected=false;try{await fn();}catch{rejected=true;}u.ok(rejected,"Expected rejection");}
await test("exact_three_binary_bytes_and_UTF8_metadata",async()=>{const d=decode(log,u,makeSHA),p=manifestCheck(d,u,refs,observed),t=await stream(d,p,u,makeSHA);u.ok(t.allFilesHashChecked&&t.manifestClaimsComplete===false&&t.sourceCompletionAccepted===false,"Diagnostic-only authenticated partial");for(const[name,bytes]of entries.slice(0,3))u.ok(t.binaryBase64[OUT+"/"+name]===u.b64encode(bytes),"Exact binary preservation "+name);u.ok(t.captured[OUT+"/source.json"]===u.utf8decode(entries[3][1]),"Exact UTF8 text");u.ok(u.same(t.binarySummaries[OUT+"/flags.bin"].counts,[246905,0,0,0])&&t.binarySummaries[OUT+"/source.mask"].set_bits===3&&t.binarySummaries[OUT+"/source.mask"].padding_bits===7,"Bounded summaries");u.ok(t.objectSummary.captured_binary_bytes===1265389,"Exact three-binary total");});
await test("missing_whole_object_is_diagnostic",async()=>{const d=decode(objects.slice(1).map(p=>p.envelope.text).join("")+manifestEnvelope.text,u,makeSHA),p=manifestCheck(d,u,refs,observed),t=await stream(d,p,u,makeSHA);u.ok(!t.allFilesHashChecked&&u.same(t.missingFiles,[OUT+"/source.coverage"])&&t.sourceCompletionAccepted===false,"Missing binary diagnostic");});
await test("interrupted_envelope_is_diagnostic",async()=>{const text=objects[0].envelope.text,cut=text.lastIndexOf(TAG+"_END"),d=decode(text.slice(0,cut),u,makeSHA),p=manifestCheck(d,u,refs,observed),t=await stream(d,p,u,makeSHA);u.ok(!t.hasManifest&&!t.allFilesHashChecked&&d.incomplete_envelopes===1,"Interrupted partial retained");});
await test("exact_source_identity_mismatch_rejected",()=>rejects(()=>manifestCheck(decode(log,u,makeSHA),u,refs,{...observed,job_id:3})));
await test("binary_text_handoff_confusion_rejected",async()=>{const d=decode(log,u,makeSHA),p=manifestCheck(d,u,refs,observed);p.files[OUT+"/source.coverage"].capture=true;await rejects(()=>stream(d,p,u,makeSHA));});
await test("binary_allocation_length_guard",async()=>{const d=decode(log,u,makeSHA),p=manifestCheck(d,u,refs,observed);p.files[OUT+"/source.coverage"].pin.bytes=987621;await rejects(()=>stream(d,p,u,makeSHA));});
await test("rehash_gzip_bad_ISIZE_rejected_before_inflate",()=>{const item=objects[0],packed=new Uint8Array(item.packed);packed[packed.length-4]^=1;const pin=u.rawMeta(packed),e=envelope("gzip-part",packed,{raw:u.rawMeta(item.bytes),file:"objects/"+pin.sha256+".gz"});return rejects(()=>decode(e.text,u,makeSHA));});
await test("mask_padding_rejected_after_authenticated_bytes",async()=>{
 const d=decode(log,u,makeSHA),p=manifestCheck(d,u,refs,observed),name=OUT+"/source.mask";
 const changed=new Uint8Array(maskBytes);changed[changed.length-1]=128;
 const packed=gzip(changed),rawPin=u.rawMeta(changed),gzPin=u.rawMeta(packed),file="objects/"+gzPin.sha256+".gz";
 d.objects[file]={raw:rawPin,gzip:gzPin,file,compressedBase64:u.b64encode(packed)};
 p.files[name].pin=rawPin;p.files[name].parts=[{number:0,offset:0,raw:rawPin,gzip:gzPin,file}];
 await rejects(()=>stream(d,p,u,makeSHA));
});
await test("no_original_manifest_diagnostic",async()=>{
 const d=decode("",u,makeSHA),p=manifestCheck(d,u,refs,observed),t=await stream(d,p,u,makeSHA);
 u.ok(t.hasManifest===false&&t.allFilesHashChecked===false&&t.sourceCompletionAccepted===false,"No-manifest diagnostic");
});
return{format:"ALTERNATE30-DIRECT-H7-TRANSPORT-SYNTHETIC-TESTS-V1",synthetic_only:true,actual_original_outputs_read:false,native_or_public_certificate_replay:false,sourceCompletionAccepted:false,passed:results.length,total:results.length,results};
}