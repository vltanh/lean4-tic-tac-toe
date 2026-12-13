async function regressionMain60WholeTransport(decode,checkManifest,streamFiles,u,makeSHA,refs,progress){
"use strict";progress=progress||async function(){};
const M=1024*1024,P="exploration/recovered_second_frontier001/winning_attack/main60_whole_source001",OUT=P+"/runs/actions-49058286663-1",TAG="MAIN60_WHOLE_DURABLE",results=[],clone=x=>JSON.parse(JSON.stringify(x));
const observed={run_id:49058286663,job_id:150903582601,head_sha:"226c73e4ff015e01a40e841285d467b1bc7f72e8",run_attempt:1,workflow_path:".github/workflows/main60_whole_source001.yml",job_status:"completed",job_conclusion:"failure"};
const premises=u.parse(refs.premises),authority=u.parse(refs.authority),aPin=u.rawMeta(u.bytes(refs.authority));
function gzipStored(raw){
 const count=Math.max(1,Math.ceil(raw.length/65535)),out=new Uint8Array(10+5*count+raw.length+8);
 out.set([31,139,8,0,0,0,0,0,0,3]);let at=10,offset=0;
 for(let n=0;n<count;n++){const size=Math.min(65535,raw.length-offset);out[at++]=n===count-1?1:0;out[at++]=size&255;out[at++]=size>>>8;const inverse=size^65535;out[at++]=inverse&255;out[at++]=inverse>>>8;out.set(raw.subarray(offset,offset+size),at);at+=size;offset+=size;}
 let crc=0xffffffff;for(const byte of raw){crc^=byte;for(let k=0;k<8;k++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 for(let n=0;n<4;n++)out[at+n]=(crc>>>(n*8))&255;at+=4;for(let n=0;n<4;n++)out[at+n]=(raw.length>>>(n*8))&255;
 return out;
}
function envelope(kind,raw,extra,headerMutate){
 const pin=u.rawMeta(raw),text=u.b64encode(raw),header={format:"MAIN60-WHOLE-DURABLE-LOG-V1",kind,...pin,chunks:Math.ceil(text.length/4096),...extra};if(headerMutate)headerMutate(header);
 const lines=[TAG+"_BEGIN "+u.encoded(header).slice(0,-1)];for(let n=0;n<Math.ceil(text.length/4096);n++)lines.push(TAG+"_CHUNK "+n+" "+text.slice(4096*n,4096*(n+1)));lines.push(TAG+"_END "+pin.sha256);return lines.join("\n")+"\n";
}
function object(raw){
 const packed=gzipStored(raw),gzip=u.rawMeta(packed),rawPin=u.rawMeta(raw),file="objects/"+gzip.sha256+".gz";
 return{gzip,raw:rawPin,file,packed,log:envelope("gzip-part",packed,{raw:rawPin,file})};
}
function fixture(records){
 const objects=Object.create(null),files=Object.create(null);let total=0;
 for(const item of records){
  const raw=typeof item.raw==="string"?u.bytes(item.raw):item.raw,parts=[];
  for(let offset=0;offset<raw.length;offset+=M){const o=object(raw.subarray(offset,Math.min(raw.length,offset+M)));objects[o.file]=o;parts.push({number:parts.length,offset,raw:o.raw,gzip:o.gzip,file:o.file});}
  files[item.name]={raw:u.rawMeta(raw),parts};total+=raw.length;
 }
 const manifest={format:"MAIN60-WHOLE-DURABLE-RESTORE-V1",authority:aPin,source_run:"49058286663",source_attempt:"1",source_head:observed.head_sha,output:OUT,raw_file_count:records.length,total_raw_bytes:total,objects:Object.keys(objects).length,files,missing_bootstrap_paths:Object.keys(premises.bootstrap_inputs).sort(),complete_source:false,validation_error:"Synthetic partial diagnostic",local_H7_only:true,ordinary_opening_complete:false,artifact_required_for_restoration:false,restore_recipe:{module:P+"/durable.py",module_pin:u.pin(authority.code[P+"/durable.py"]),mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,each_complete_file_checked:true,overwrites_forbidden:true}};
 return{manifest,objects};
}
function render(f,mutate){
 const m=clone(f.manifest);if(mutate)mutate(m);
 const objectLogs=Object.values(f.objects).map(o=>o.log),gzipBytes=Object.values(f.objects).reduce((n,o)=>n+o.gzip.bytes,0),objectBytes=objectLogs.reduce((n,s)=>n+u.bytes(s).length,0);
 m.emission={gzip_bytes:gzipBytes,object_stdout_bytes:objectBytes,manifest_stdout_bytes:0,total_application_stdout_bytes:0,max_gzip_bytes:48*M,max_application_stdout_bytes:72*M};
 let text;
 for(let n=0;n<8;n++){text=envelope("manifest",u.bytes(u.encoded(m)),{complete_source:m.complete_source,raw_files:m.raw_file_count});const size=u.bytes(text).length;if(m.emission.manifest_stdout_bytes===size)break;m.emission.manifest_stdout_bytes=size;m.emission.total_application_stdout_bytes=objectBytes+size;if(n===7)throw Error("Synthetic framing did not stabilize");}
 return{manifest:m,manifestLog:text,objectLogs,log:objectLogs.join("")+text};
}
async function pass(name,fn){await fn();results.push({name,status:"PASS"});await progress({tests:results.length,last:name});}
async function reject(name,fn){let rejected=false;try{await fn();}catch(_){rejected=true;}u.ok(rejected,"Must reject "+name);results.push({name,status:"PASS_REJECTED"});await progress({tests:results.length,last:name});}
const base=fixture([{name:OUT+"/failure.txt",raw:"synthetic diagnostic\n"},{name:OUT+"/mirror.log",raw:"synthetic diagnostic\n"},{name:OUT+"/empty.log",raw:""},{name:OUT+"/driver_report.json",raw:'{"failed":true}\n'}]),good=render(base),first=Object.values(base.objects)[0];
const planOf=(log,obs=observed,reference=refs)=>{const d=decode(log,u,makeSHA);return{d,p:checkManifest(d,u,reference,obs)};};
await pass("empty log has no manifest or source promotion",async()=>{const {d,p}=planOf("");const t=await streamFiles(d,p,u,makeSHA);u.ok(!t.hasManifest&&!t.allFilesHashChecked&&!t.sourceCompletionAccepted,"Empty scope");});
await pass("authenticated partial files preserve exact hashes and duplicate objects",async()=>{const{d,p}=planOf(good.log);const t=await streamFiles(d,p,u,makeSHA);u.ok(t.allFilesHashChecked&&Object.keys(t.filePins).length===4&&t.objectSummary.raw_objects_checked===2,"Partial exact files");u.ok(t.captured[OUT+"/driver_report.json"]==='{"failed":true}\n'&&!t.manifestClaimsComplete&&!t.sourceCompletionAccepted&&!t.sourceJobSuccess,"Partial capture/scope");});
await pass("timestamps and initial BOM preserve envelope identities",async()=>{const log="\uFEFF"+good.log.trimEnd().split("\n").map(s=>"2026-12-13T04:01:02.0000000Z "+s).join("\n")+"\n";const{d,p}=planOf(log);u.ok(d.unique_objects===2&&p.expected_files===4,"Timestamped source");});
await pass("identical object retry deduplicates",async()=>{const{d,p}=planOf(first.log+good.log);u.ok(d.unique_objects===2&&d.complete_envelopes===4&&p.unreferencedObjects.length===0,"Object retry");});
await pass("identical manifest retry is exact",async()=>{const{d}=planOf(good.log+good.manifestLog);u.ok(d.complete_envelopes===4,"Manifest retry");});
await pass("missing object leaves exact missing file subset",async()=>{const{d,p}=planOf(good.objectLogs.slice(1).join("")+good.manifestLog);const t=await streamFiles(d,p,u,makeSHA);u.ok(t.missingFiles.length===2&&!t.allFilesHashChecked&&!t.sourceCompletionAccepted,"Missing original object");});
await pass("missing manifest preserves authenticated available objects",async()=>{const{d,p}=planOf(good.objectLogs.join(""));const t=await streamFiles(d,p,u,makeSHA);u.ok(!t.hasManifest&&t.objectSummary.raw_objects_checked===2&&!t.allFilesHashChecked,"Object-only partial");});
await pass("restarted partial envelope never becomes a separate complete source",async()=>{const prefix=first.log.split("\n").slice(0,2).join("\n")+"\n";const{d,p}=planOf(prefix+good.log);u.ok(d.incomplete_envelopes===1&&p.expected_files===4,"Restart framing");});
await pass("diagnostic boundary retains partial attempt",async()=>{const prefix=first.log.split("\n").slice(0,2).join("\n")+"\ndiagnostic interruption\n";const{d}=planOf(prefix+good.log);u.ok(d.incomplete_envelopes===1,"Diagnostic interruption");});
await pass("torn manifest cannot supply a receipt",async()=>{const log=good.objectLogs.join("")+good.manifestLog.split("\n").slice(0,2).join("\n")+"\n";const{d,p}=planOf(log);u.ok(d.incomplete_envelopes===1&&!p.hasManifest,"Torn manifest");});
await pass("one MiB boundary streams two exact parts",async()=>{const raw=new Uint8Array(M+17);for(let n=0;n<raw.length;n++)raw[n]=n%251;const f=fixture([{name:OUT+"/boundary.log",raw}]),v=render(f),{d,p}=planOf(v.log),t=await streamFiles(d,p,u,makeSHA);u.ok(t.allFilesHashChecked&&t.objectSummary.raw_objects_checked===2&&t.objectSummary.maximum_raw_part_bytes===M&&t.objectSummary.verified_raw_file_bytes===M+17,"Boundary bytes");});
await reject("chunk outside envelope",async()=>decode(TAG+"_CHUNK 0 AAAA\n",u,makeSHA));
await reject("chunk ordinal mismatch",async()=>decode(good.log.replace(TAG+"_CHUNK 0 ",TAG+"_CHUNK 1 "),u,makeSHA));
await reject("END digest mismatch",async()=>decode(good.log.replace(TAG+"_END "+first.gzip.sha256,TAG+"_END "+"0".repeat(64)),u,makeSHA));
await reject("missing chunk before END",async()=>decode(first.log.split("\n").filter(s=>!s.startsWith(TAG+"_CHUNK")).join("\n"),u,makeSHA));
await reject("noncanonical or invalid base64",async()=>decode(good.log.replace(TAG+"_CHUNK 0 ",TAG+"_CHUNK 0 ="),u,makeSHA));
await reject("duplicate JSON header key",async()=>decode(good.log.replace('"format":','"format":"bad","format":'),u,makeSHA));
await reject("raw part above one MiB rejected before inflate",async()=>{const bad=envelope("gzip-part",first.packed,{raw:{bytes:M+1,sha256:first.raw.sha256},file:first.file});decode(bad,u,makeSHA);});
await reject("gzip ISIZE mismatch rejected before inflate",async()=>{const bad=envelope("gzip-part",first.packed,{raw:{bytes:first.raw.bytes+1,sha256:first.raw.sha256},file:first.file});decode(bad,u,makeSHA);});
await reject("content-addressed gzip name mismatch",async()=>decode(envelope("gzip-part",first.packed,{raw:first.raw,file:"objects/"+"0".repeat(64)+".gz"}),u,makeSHA));
await reject("conflicting repeated object metadata",async()=>{const bad=envelope("gzip-part",first.packed,{raw:{...first.raw,sha256:"0".repeat(64)},file:first.file});decode(first.log+bad,u,makeSHA);});
await reject("conflicting complete manifest retry",async()=>{const other=render(base,m=>{m.validation_error="Other synthetic failure";});decode(good.log+other.manifestLog,u,makeSHA);});
await reject("unexpected envelope protocol line",async()=>decode(TAG+"_UNKNOWN x\n",u,makeSHA));
await reject("manifest source head mismatch",async()=>planOf(render(base,m=>{m.source_head="0".repeat(40);}).log));
await reject("observed job mismatch",async()=>planOf(good.log,{...observed,job_id:observed.job_id+1}));
await reject("frozen authority byte drift",async()=>planOf(good.log,observed,{...refs,authority:refs.authority+" "}));
await reject("path traversal forbidden",async()=>planOf(render(base,m=>{const n=OUT+"/mirror.log";m.files["../mirror.log"]=m.files[n];delete m.files[n];}).log));
await reject("foreign repository output path forbidden",async()=>planOf(render(base,m=>{const n=OUT+"/mirror.log";m.files["foreign/mirror.log"]=m.files[n];delete m.files[n];}).log));
await reject("part offset mismatch",async()=>planOf(render(base,m=>{m.files[OUT+"/mirror.log"].parts[0].offset=1;}).log));
await reject("whole-file cap before streaming",async()=>planOf(render(base,m=>{m.files[OUT+"/mirror.log"].raw.bytes=64*M+1;}).log));
await reject("cumulative raw cap before streaming",async()=>planOf(render(base,m=>{m.total_raw_bytes=256*M+1;}).log));
await reject("declared object count must equal references",async()=>planOf(render(base,m=>{m.objects++;}).log));
await reject("exact missing-bootstrap set required",async()=>planOf(render(base,m=>{m.missing_bootstrap_paths.pop();}).log));
await reject("partial source cannot install global default",async()=>planOf(render(base,m=>{const n=OUT+"/driver_report.json";m.files[P+"/complete.json"]=m.files[n];delete m.files[n];}).log));
await reject("complete flag without all bootstrap/descriptor forbidden",async()=>planOf(render(base,m=>{m.complete_source=true;m.validation_error=null;}).log));
await reject("restore module pin drift",async()=>planOf(render(base,m=>{m.restore_recipe.module_pin.sha256="0".repeat(64);}).log));
await reject("whole-file hash mismatch rejected after parts",async()=>{const {d,p}=planOf(render(base,m=>{m.files[OUT+"/mirror.log"].raw.sha256="0".repeat(64);}).log);await streamFiles(d,p,u,makeSHA);});
await pass("unreferenced objects remain explicit partial diagnostics",async()=>{const extra=object(u.bytes("unreferenced diagnostic\n")),{d,p}=planOf(extra.log+good.log);const t=await streamFiles(d,p,u,makeSHA);u.ok(t.allFilesHashChecked&&t.unreferencedObjects.length===1&&t.objectSummary.raw_objects_checked===3&&!t.sourceCompletionAccepted,"Unreferenced diagnostic scope");});
await reject("gzip CRC mismatch cannot produce a checked file",async()=>{const f=fixture([{name:OUT+"/crc.log",raw:"crc fixture\n"}]),o=Object.values(f.objects)[0],packed=o.packed.slice();packed[packed.length-8]^=1;const replacement={...o,packed,gzip:u.rawMeta(packed)};replacement.file="objects/"+replacement.gzip.sha256+".gz";replacement.log=envelope("gzip-part",packed,{raw:replacement.raw,file:replacement.file});f.objects={[replacement.file]:replacement};const part=f.manifest.files[OUT+"/crc.log"].parts[0];part.gzip=replacement.gzip;part.file=replacement.file;const{d,p}=planOf(render(f).log);await streamFiles(d,p,u,makeSHA);});
await pass("stream preinflate guard is enforced independently",async()=>{let calls=0;const guarded={...u,gunzip64:()=>{calls++;throw Error("Inflater must not be reached");}},d=decode(good.log,u,makeSHA),p=checkManifest(d,u,refs,observed),key=p.files[Object.keys(p.files).sort().find(n=>p.files[n].parts.length>0)].parts[0].file,packed=u.b64decode(d.objects[key].compressedBase64);packed[packed.length-1]=1;d.objects[key].compressedBase64=u.b64encode(packed);d.objects[key].gzip=u.rawMeta(packed);let rejected=false;try{await streamFiles(d,p,guarded,makeSHA);}catch(_){rejected=true;}u.ok(rejected&&calls===0,"No inflate on oversized ISIZE");});
return{format:"MAIN60-WHOLE-RECOVERY-TRANSPORT-REGRESSION-V1",status:"PASS",test_count:results.length,tests:results,actual_source_log_decoded:false,native_or_certificate_replay:false,source_completion_accepted:false,scope:"Synthetic framing, provenance/path/cap invariants, partial handling, gzip CRC and streamed complete-file hashes only."};
}