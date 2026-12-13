function checkMain60H6Manifest(decoded,u,refs,observed){
"use strict";
const M=1024*1024,P="exploration/recovered_second_frontier001/root_shared_early0_001/main60_h6_controller001",OUT=P+"/runs/actions-49069230958-1",ID={run_id:49069230958,job_id:150938674263,head_sha:"3d78e76d4cfb37cd877464ebada0ba165a980ff4",run_attempt:1,workflow_path:".github/workflows/main60_h6_controller001.yml"};
const {ok,same,parse}=u,keys=(o,ks,s)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),s);
u.checked(u.bytes(refs.authority),{bytes:266896,sha256:"ba590ca7227a78b741d3eb9f0018604935cad152f445a4f6aa3d8476847d2653"},M);
u.checked(u.bytes(refs.dependency),{bytes:209204,sha256:"4c087df1494ff713870c4cb58d5177fe5e797e82252b16ef59d34219e70c266b"},M);
const a=parse(refs.authority);
for(const [k,v]of Object.entries(ID))ok(observed[k]===v,"Exact original H6 identity "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
if(!decoded.manifest)return {format:"MAIN60-H6-MANIFEST-CHECK-V1",source:ID,output:OUT,hasManifest:false,sourceJobSuccess:success,files:{},references:{},missingFiles:[],unreferencedObjects:Object.keys(decoded.objects).sort(),manifestClaimsComplete:false};
const bundle=decoded.manifest;u.checked(u.bytes(bundle.rawText),bundle.pin,2*M);const m=parse(bundle.rawText);ok(same(m,bundle.value),"Exact raw manifest value");
keys(m,["format","authority","source_run","source_attempt","source_head","output","frame","complete_local_H6_controller","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","validation_error","raw_file_count","total_raw_bytes","objects","files","limits","artifact_required_for_restoration","child_restore_manifest","restore_recipe","emission"],"Exact manifest keys");
ok(m.format==="MAIN60-H6-DURABLE-RESTORE-V1"&&String(m.source_run)===String(ID.run_id)&&String(m.source_attempt)===String(ID.run_attempt)&&m.source_head===ID.head_sha&&m.output===OUT,"Manifest exact source");
ok(same(m.authority,u.rawMeta(u.bytes(refs.authority)))&&same(m.frame,a.frame),"Manifest authority/frame");ok(typeof m.complete_local_H6_controller==="boolean"&&m.whole_H6_router_complete===false&&m.ordinary_opening_complete===false&&m.concrete_Lean_instance===false,"Scope");
ok((m.complete_local_H6_controller&&m.validation_error===null)||(!m.complete_local_H6_controller&&typeof m.validation_error==="string"),"Validation error scope");
const limits={max_files:16,max_file_bytes:16*M,max_raw_bytes:32*M,max_objects:64,max_gzip_bytes:8*M,max_stdout_bytes:12*M};
ok(same(m.limits,limits)&&m.artifact_required_for_restoration===false,"Frozen archive bounds");
ok(same(m.child_restore_manifest,a.child_restore.manifest),"Exact completed child archive");
ok(same(m.restore_recipe,{module:P+"/delivery.py",module_pin:u.pin(a.code[P+"/delivery.py"]),mode:"restore",child_restore_required_first:true,manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true}),"Exact restore recipe");
ok(u.object(m.files)&&Number.isSafeInteger(m.raw_file_count)&&m.raw_file_count===Object.keys(m.files).length&&m.raw_file_count<=16,"File count");
ok(Number.isSafeInteger(m.total_raw_bytes)&&m.total_raw_bytes>=0&&m.total_raw_bytes<=32*M&&Number.isSafeInteger(m.objects)&&m.objects>=0&&m.objects<=64,"Totals");
const allowed=new Set(["geometry.json","h6_flags.bin","x7_multiplicity.bin","runtime.json","verified.json","performance.json","driver_report.json","failure.txt","child_restore.log","verify.log","termination_preflight.json"]),files={},references={},missingFiles=[];let total=0;
for(const [name,r]of Object.entries(m.files)){
 ok(name===P+"/verified.json"||(name.startsWith(OUT+"/")&&allowed.has(name.slice(OUT.length+1))),"Allowed exact H6 output path");
 if(name===P+"/verified.json")ok(m.complete_local_H6_controller,"Global descriptor requires complete claim");
 keys(r,["raw","parts"],"File record keys");keys(r.raw,["bytes","sha256"],"File pin keys");u.pinShape(r.raw,16*M);ok(Array.isArray(r.parts)&&r.parts.length===Math.ceil(r.raw.bytes/M),"Part count");
 let offset=0,missing=false;
 for(let i=0;i<r.parts.length;i++){
  const p=r.parts[i];keys(p,["number","offset","raw","gzip","file"],"Part record keys");keys(p.raw,["bytes","sha256"],"Raw pin keys");keys(p.gzip,["bytes","sha256"],"Gzip pin keys");
  u.pinShape(p.raw,M);u.pinShape(p.gzip,M+4096);ok(p.number===i&&p.offset===offset&&p.raw.bytes===Math.min(M,r.raw.bytes-offset)&&p.raw.bytes>0&&p.gzip.bytes>=18,"Exact part intervals");
  ok(p.file==="objects/"+p.gzip.sha256+".gz","Exact gzip path");const ref={raw:u.pin(p.raw),gzip:u.pin(p.gzip),file:p.file};if(references[p.file])ok(same(references[p.file],ref),"Repeated object identity");references[p.file]=ref;
  const found=decoded.objects[p.file];if(found)ok(same(found.raw,p.raw)&&same(found.gzip,p.gzip)&&found.file===p.file,"Bound original object");else missing=true;offset+=p.raw.bytes;
 }
 ok(offset===r.raw.bytes,"Complete file partition");total+=r.raw.bytes;ok(total<=32*M,"Total raw bound");
 files[name]={pin:u.pin(r.raw),parts:r.parts,capture:!name.endsWith(".bin"),binary:name.endsWith(".bin")};if(missing)missingFiles.push(name);
}
ok(total===m.total_raw_bytes&&Object.keys(references).length===m.objects,"Exact manifest totals");
function framing(kind,pin,extra){const n=4*Math.ceil(pin.bytes/3),chunks=Math.ceil(n/4096),header={format:"MAIN60-H6-DURABLE-LOG-V1",kind,...u.pin(pin),chunks,...extra};let size=u.bytes("MAIN60_H6_DURABLE_BEGIN "+u.encoded(header).slice(0,-1)).length+1+u.bytes("MAIN60_H6_DURABLE_END "+pin.sha256).length+1;for(let i=0;i<chunks;i++)size+=("MAIN60_H6_DURABLE_CHUNK "+i+" ").length+Math.min(4096,n-4096*i)+1;return size;}
let gzip=0,objectBytes=0;for(const p of Object.values(references)){gzip+=p.gzip.bytes;const size=framing("gzip-part",p.gzip,{raw:p.raw,file:p.file});objectBytes+=size;if(decoded.objects[p.file])ok(decoded.objects[p.file].framedBytes===size,"Canonical object framing");}
const manifestBytes=framing("manifest",bundle.pin,{complete_local_H6_controller:m.complete_local_H6_controller,raw_files:m.raw_file_count});
ok(bundle.framedBytes===manifestBytes&&same(m.emission,{gzip_bytes:gzip,object_stdout_bytes:objectBytes,manifest_stdout_bytes:manifestBytes,total_application_stdout_bytes:objectBytes+manifestBytes}),"Exact framing accounting");
ok(gzip<=8*M&&objectBytes+manifestBytes<=12*M,"Compressed/application bounds");
const unreferenced=Object.keys(decoded.objects).filter(n=>!references[n]).sort();
return{format:"MAIN60-H6-MANIFEST-CHECK-V1",source:ID,output:OUT,hasManifest:true,sourceJobSuccess:success,files,references,missingFiles:missingFiles.sort(),unreferencedObjects:unreferenced,allReferencedObjectsPresent:!missingFiles.length,manifestClaimsComplete:m.complete_local_H6_controller,expected_raw_bytes:total,expected_objects:m.objects,expected_files:m.raw_file_count};
}