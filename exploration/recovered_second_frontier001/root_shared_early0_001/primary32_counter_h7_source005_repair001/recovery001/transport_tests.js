async function runPrimary32TransportTests(u,makeSHA,decode,check,stream,pack,gzip,authorityText){
"use strict";
const P="exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source005_repair001",A=u.rawMeta(u.bytes(authorityText));
const source={run_id:77001,job_id:77002,head_sha:"1".repeat(40),run_attempt:1,workflow_path:".github/workflows/primary32_counter_h7_source005_repair001.yml"};
const binding={format:"PRIMARY32-COUNTER-SOURCE-BINDING-V1",source,authority:A,output:P+"/runs/actions-77001-1",source_outputs_read:false};
const refs={authority:authorityText,source_binding:u.encoded(binding)},observed={...source,job_status:"completed",job_conclusion:"success"},OUT=binding.output;
const files={[OUT+"/source.json"]:u.encoded({synthetic:true}),[OUT+"/assemble.log"]:"",[OUT+"/runtime-000.log"]:"synthetic\n"};
const base=pack(files,u,refs,gzip,{complete:false});const results=[];
async function test(name,fn,reject){let failed=false,error=null;try{await fn();}catch(e){failed=true;error=String(e.message);}
 u.ok(failed===!!reject,"Transport regression "+name+": "+error);results.push({name,outcome:reject?"REJECTED_AS_REQUIRED":"PASS",...(error?{error}:{} )});}
await test("small_partial_end_to_end_preserves_empty_file",async()=>{
 const d=decode(base.log,u,makeSHA),p=check(d,u,refs,observed),t=await stream(d,p,u,makeSHA);u.ok(t.allFilesHashChecked&&t.manifestClaimsComplete===false&&u.same(t.captured,files),"Partial exact bytes");
});
await test("zero_byte_original_log_is_diagnostic",async()=>{const d=decode("",u,makeSHA),p=check(d,u,refs,observed),t=await stream(d,p,u,makeSHA);u.ok(!t.hasManifest&&!t.allFilesHashChecked&&t.original_log.bytes===0,"Empty log diagnostic");});
await test("timestamp_BOM_CRLF_framing",async()=>{const log="\ufeff"+base.log.trimEnd().split("\n").map(s=>"2026-12-13T00:00:00.000Z "+s).join("\r\n")+"\r\n";const d=decode(log,u,makeSHA),p=check(d,u,refs,observed),t=await stream(d,p,u,makeSHA);u.ok(u.same(t.captured,files),"Original timestamp transport");});
await test("torn_last_envelope_remains_diagnostic",async()=>{const end=base.log.lastIndexOf("PRIMARY32_COUNTER_DURABLE_END"),d=decode(base.log.slice(0,end),u,makeSHA);u.ok(!d.manifest&&d.incomplete_envelopes===1,"Torn last manifest");});
await test("malformed_chunk_order",()=>decode(base.log.replace("_CHUNK 0 ","_CHUNK 1 "),u,makeSHA),true);
await test("chunk_outside_envelope",()=>decode("PRIMARY32_COUNTER_DURABLE_CHUNK 0 AAAA\n",u,makeSHA),true);
await test("wrong_end_digest",()=>decode(base.log.replace(/_END [0-9a-f]{64}/,"_END "+"0".repeat(64)),u,makeSHA),true);
await test("unexpected_protocol_token",()=>decode("PRIMARY32_COUNTER_DURABLE_BOGUS x\n",u,makeSHA),true);
await test("log_preallocation_bound",()=>decode("x".repeat(16*1048576+1),u,makeSHA),true);
await test("wrong_external_job",()=>check(decode(base.log,u,makeSHA),u,refs,{...observed,job_id:77003}),true);
await test("string_run_ID_rejected",()=>{const b={...binding,source:{...source,run_id:"77001"}};check(decode(base.log,u,makeSHA),u,{...refs,source_binding:u.encoded(b)},observed);},true);
await test("failed_source_is_not_complete",()=>{const p=check(decode(base.log,u,makeSHA),u,refs,{...observed,job_conclusion:"failure"});u.ok(p.sourceJobSuccess===false,"Failed API diagnostic");});
await test("wrong_frozen_authority",()=>check(decode(base.log,u,makeSHA),u,{...refs,authority:authorityText+" "},observed),true);
function alterManifest(fn){const d=decode(base.log,u,makeSHA);fn(d.manifest.value);d.manifest.rawText=u.encoded(d.manifest.value);d.manifest.pin=u.rawMeta(u.bytes(d.manifest.rawText));return d;}
await test("wrong_manifest_scope",()=>check(alterManifest(m=>m.scope.selected_positions--),u,refs,observed),true);
await test("partial_cannot_publish_descriptor",()=>check(alterManifest(m=>{m.files[P+"/complete.json"]=m.files[OUT+"/source.json"];m.raw_file_count++;}),u,refs,observed),true);
await test("unlisted_path",()=>check(alterManifest(m=>{m.files[OUT+"/unknown.json"]=m.files[OUT+"/source.json"];m.raw_file_count++;}),u,refs,observed),true);
await test("shifted_part_offset",()=>check(alterManifest(m=>{m.files[OUT+"/source.json"].parts[0].offset=1;}),u,refs,observed),true);
await test("file_cap_before_allocate",()=>check(alterManifest(m=>{m.files[OUT+"/source.json"].raw.bytes=16*1048576+1;}),u,refs,observed),true);
await test("missing_object_preserved_diagnostic",async()=>{const d=decode(base.log,u,makeSHA);delete d.objects[Object.keys(d.objects)[0]];const p=check(d,u,refs,observed),t=await stream(d,p,u,makeSHA);u.ok(p.missingFiles.length>0&&!t.allFilesHashChecked,"Missing listed object");});
await test("raw_ISIZE_checked_before_inflate",()=>{
 const d=decode(base.log,u,makeSHA),o=d.objects[Object.keys(d.objects)[0]],z=u.b64decode(o.compressedBase64);z[z.length-1]^=1;const gp=u.rawMeta(z),header={format:"PRIMARY32-COUNTER-DURABLE-LOG-V1",kind:"gzip-part",...gp,chunks:Math.ceil(4*Math.ceil(gp.bytes/3)/4096),raw:o.raw,file:"objects/"+gp.sha256+".gz"},b64=u.b64encode(z);
 let log="PRIMARY32_COUNTER_DURABLE_BEGIN "+u.encoded(header).trimEnd()+"\n";for(let i=0;i<header.chunks;i++)log+="PRIMARY32_COUNTER_DURABLE_CHUNK "+i+" "+b64.slice(4096*i,4096*(i+1))+"\n";log+="PRIMARY32_COUNTER_DURABLE_END "+gp.sha256+"\n";decode(log,u,makeSHA);
},true);
return{format:"PRIMARY32-TRANSPORT-SYNTHETIC-REGRESSIONS-V1",synthetic_only:true,original_outputs_read:false,tests:results,passed:results.length};
}