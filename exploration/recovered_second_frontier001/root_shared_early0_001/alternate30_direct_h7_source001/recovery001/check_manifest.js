function checkAlternate30DirectH7Manifest(decoded,u,refs,observed){
"use strict";
const M=1024*1024,P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_direct_h7_source001",WORKFLOW=".github/workflows/alternate30_direct_h7_source001.yml";
const {ok,same,parse}=u,keys=(o,ks,s)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),s);
ok(typeof refs.source_binding==="string"&&u.bytes(refs.source_binding).length<=4096,"Bounded externally frozen source binding");
const binding=parse(refs.source_binding);
keys(binding,["format","source","authority","output","source_outputs_read"],"Exact source binding keys");
ok(binding.format==="ALTERNATE30-DIRECT-H7-SOURCE-BINDING-V1"&&binding.source_outputs_read===false,"Source binding format");
keys(binding.source,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Exact source ID keys");
const ID=binding.source;
for(const key of ["run_id","job_id","run_attempt"])ok(Number.isSafeInteger(ID[key])&&ID[key]>0,"Source integer "+key);
ok(typeof ID.head_sha==="string"&&/^[0-9a-f]{40}$/.test(ID.head_sha)&&ID.workflow_path===WORKFLOW,"Fixed source workflow/head shape");
const OUT=P+"/runs/actions-"+ID.run_id+"-"+ID.run_attempt;
ok(binding.output===OUT,"Exact bound source output");keys(binding.authority,["bytes","sha256"],"Authority pin keys");u.pinShape(binding.authority,M);
ok(same(binding.authority,{bytes:20315,sha256:"f30fc42c6d2e7c1d4922c0be9b76ee714ef5d9e4b10e5c08d3d04d61c9934d06"}),"Exact frozen authority pin");
u.checked(u.bytes(refs.authority),binding.authority,M);const a=parse(refs.authority);
ok(a.format==="ALTERNATE30-DIRECT-H7-AUTHORITY-V1"&&a.prefix===P&&a.candidate_inputs_supply_no_validity===true&&a.whole_H7_frame_complete===false&&a.whole_H6_router_complete===false&&a.ordinary_opening_complete===false&&a.concrete_Lean_instance===false,"Frozen authority namespace/scope");
for(const[k,v]of Object.entries(ID))ok(observed[k]===v,"Exact original source identity "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success",sourceBinding=u.rawMeta(u.bytes(refs.source_binding));
ok(decoded.format==="ALTERNATE30-DIRECT-H7-TRANSPORT-ENVELOPES-V1"&&decoded.source_completion_accepted===false&&decoded.objects_inflated===false,"Frozen decoder handoff");
if(!decoded.manifest)return{format:"ALTERNATE30-DIRECT-H7-MANIFEST-CHECK-V1",source:ID,sourceBinding,output:OUT,hasManifest:false,sourceJobSuccess:success,files:{},references:{},missingFiles:[],unreferencedObjects:Object.keys(decoded.objects).sort(),manifestClaimsComplete:false};
const bundle=decoded.manifest;u.checked(u.bytes(bundle.rawText),bundle.pin,2*M);const m=parse(bundle.rawText);ok(same(m,bundle.value),"Exact raw manifest value");
keys(m,["format","authority","source_run","source_attempt","source_head","output","scope","complete_source","complete_ordinary_H7","whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","validation_error","raw_file_count","total_raw_bytes","objects","files","limits","artifact_required_for_restoration","restore_recipe","emission"],"Exact manifest keys");
ok(m.format==="ALTERNATE30-DIRECT-H7-DURABLE-RESTORE-V1"&&m.source_run===String(ID.run_id)&&m.source_attempt===String(ID.run_attempt)&&m.source_head===ID.head_sha&&m.output===OUT,"Manifest exact source");
ok(same(m.authority,binding.authority)&&same(m.scope,{frame:a.frame,selected_positions:a.selected_positions,selected_mask:a.selected_mask_bytes,literal_selected_domain_only:true}),"Manifest authority/frames");
ok(typeof m.complete_source==="boolean"&&m.complete_ordinary_H7===m.complete_source&&m.whole_H7_frame_complete===false&&m.whole_H6_router_complete===false&&m.ordinary_opening_complete===false&&m.concrete_Lean_instance===false,"Literal selected H7 scope");
ok((m.complete_source&&m.validation_error===null)||(!m.complete_source&&typeof m.validation_error==="string"),"Validation error scope");
const limits={max_files:24,max_file_bytes:8*M,max_raw_bytes:32*M,max_objects:64,max_gzip_bytes:8*M,max_stdout_bytes:12*M};
ok(same(m.limits,limits)&&m.artifact_required_for_restoration===false,"Frozen archive bounds");
ok(same(m.restore_recipe,{module:P+"/delivery.py",module_pin:u.pin(a.code[P+"/delivery.py"]),mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true}),"Exact restore recipe");
ok(u.object(m.files)&&Number.isSafeInteger(m.raw_file_count)&&m.raw_file_count===Object.keys(m.files).length&&m.raw_file_count<=24,"File count");
ok(Number.isSafeInteger(m.total_raw_bytes)&&m.total_raw_bytes>=0&&m.total_raw_bytes<=32*M&&Number.isSafeInteger(m.objects)&&m.objects>=0&&m.objects<=64,"Totals");
const allowed=new Set(["source.json","source.coverage","source.mask","source.txt","native.json","flags.bin","certificates.json","runtime.json","ordinary.json","verified.json","performance.json","driver_report.json","failure.txt","assemble.log","verify.log","termination_preflight.json","selection.json","assembly.json"]),files={},references={},missingFiles=[];let total=0;
for(const[name,r]of Object.entries(m.files)){
 ok(name===P+"/complete.json"||(name.startsWith(OUT+"/")&&allowed.has(name.slice(OUT.length+1))),"Allowed exact output path");
 if(name===P+"/complete.json"||name===OUT+"/verified.json")ok(m.complete_source,"Completed descriptor/receipt requires complete claim");
 keys(r,["raw","parts"],"File record keys");keys(r.raw,["bytes","sha256"],"File pin keys");u.pinShape(r.raw,8*M);ok(Array.isArray(r.parts)&&r.parts.length===Math.ceil(r.raw.bytes/M),"Part count");
 let offset=0,missing=false;
 for(let i=0;i<r.parts.length;i++){
  const p=r.parts[i];keys(p,["number","offset","raw","gzip","file"],"Part record keys");keys(p.raw,["bytes","sha256"],"Raw pin keys");keys(p.gzip,["bytes","sha256"],"Gzip pin keys");
  u.pinShape(p.raw,M);u.pinShape(p.gzip,M+4096);ok(p.number===i&&p.offset===offset&&p.raw.bytes===Math.min(M,r.raw.bytes-offset)&&p.raw.bytes>0&&p.gzip.bytes>=18,"Exact part intervals");
  ok(p.file==="objects/"+p.gzip.sha256+".gz","Exact gzip path");
  const ref={raw:u.pin(p.raw),gzip:u.pin(p.gzip),file:p.file};if(references[p.file])ok(same(references[p.file],ref),"Repeated object identity");references[p.file]=ref;ok(Object.keys(references).length<=64,"Distinct referenced object bound");
  const found=decoded.objects[p.file];if(found)ok(same(found.raw,p.raw)&&same(found.gzip,p.gzip)&&found.file===p.file,"Bound original object");else missing=true;offset+=p.raw.bytes;
 }
 ok(offset===r.raw.bytes,"Complete file partition");total+=r.raw.bytes;ok(total<=32*M,"Total raw bound");
 const binary=name===OUT+"/source.coverage"||name===OUT+"/flags.bin"||name===OUT+"/source.mask";
 if(binary)ok(r.raw.bytes===(name.endsWith("/source.coverage")?987620:name.endsWith("/source.mask")?30864:246905),"Exact binary length before streaming");
 files[name]={pin:u.pin(r.raw),parts:r.parts,capture:!binary,binary};if(missing)missingFiles.push(name);
}
ok(total===m.total_raw_bytes&&Object.keys(references).length===m.objects,"Exact manifest totals");
function framing(kind,pin,extra){const n=4*Math.ceil(pin.bytes/3),chunks=Math.ceil(n/4096),header={format:"ALTERNATE30-DIRECT-H7-DURABLE-LOG-V1",kind,...u.pin(pin),chunks,...extra};let size=u.bytes("ALTERNATE30_DIRECT_H7_DURABLE_BEGIN "+u.encoded(header).slice(0,-1)).length+1+u.bytes("ALTERNATE30_DIRECT_H7_DURABLE_END "+pin.sha256).length+1;for(let i=0;i<chunks;i++)size+=("ALTERNATE30_DIRECT_H7_DURABLE_CHUNK "+i+" ").length+Math.min(4096,n-4096*i)+1;return size;}
let gzip=0,objectBytes=0;for(const p of Object.values(references)){gzip+=p.gzip.bytes;const size=framing("gzip-part",p.gzip,{raw:p.raw,file:p.file});objectBytes+=size;if(decoded.objects[p.file])ok(decoded.objects[p.file].framedBytes===size,"Canonical object framing");}
const manifestBytes=framing("manifest",bundle.pin,{complete_source:m.complete_source,raw_files:m.raw_file_count});
ok(bundle.framedBytes===manifestBytes&&same(m.emission,{gzip_bytes:gzip,object_stdout_bytes:objectBytes,manifest_stdout_bytes:manifestBytes,total_application_stdout_bytes:objectBytes+manifestBytes}),"Exact framing accounting");
ok(gzip<=8*M&&objectBytes+manifestBytes<=12*M,"Compressed/application bounds");
const unreferenced=Object.keys(decoded.objects).filter(n=>!references[n]).sort();
return{format:"ALTERNATE30-DIRECT-H7-MANIFEST-CHECK-V1",source:ID,sourceBinding,output:OUT,hasManifest:true,sourceJobSuccess:success,files,references,missingFiles:missingFiles.sort(),unreferencedObjects:unreferenced,allReferencedObjectsPresent:!missingFiles.length,manifestClaimsComplete:m.complete_source,expected_raw_bytes:total,expected_objects:m.objects,expected_files:m.raw_file_count};
}