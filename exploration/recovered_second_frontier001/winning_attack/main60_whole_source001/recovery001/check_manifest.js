function checkMain60WholeManifest(decoded,u,refs,observed){
"use strict";
const M=1024*1024,P="exploration/recovered_second_frontier001/winning_attack/main60_whole_source001",SOURCE={run_id:49058286663,job_id:150903582601,head_sha:"226c73e4ff015e01a40e841285d467b1bc7f72e8",run_attempt:1,workflow_path:".github/workflows/main60_whole_source001.yml"},OUT=P+"/runs/actions-49058286663-1";
const {ok,same,parse}=u,keys=(o,ks,s)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),s);
u.checked(u.bytes(refs.authority),{bytes:301394,sha256:"39ec3647a5883df16cc44e6d6f7cdeca1444e35c1070c581de61a13b6d83cff5"},2*M);
u.checked(u.bytes(refs.premises),{bytes:348730,sha256:"0c00a2e18d7743b57c2da66c238f207ed8ea0086432370cdffc5489e0eb12c9f"},2*M);
const a=parse(refs.authority),p=parse(refs.premises),authorityPin=u.rawMeta(u.bytes(refs.authority)),limits={files:512,objects:512,raw:256*M,gzip:48*M,stdout:72*M,part:M,file:64*M,manifest:2*M};
for(const[k,v]of Object.entries(SOURCE))ok(observed[k]===v,"Exact observed source "+k);
ok(["queued","in_progress","completed"].includes(observed.job_status),"Observed source status");
ok(observed.job_conclusion===null||typeof observed.job_conclusion==="string","Observed source conclusion");
ok(a.format==="MAIN60-WHOLE-AUTHORITY-V1"&&a.prefix===P&&p.format==="MAIN60-WHOLE-PREMISES-V1"&&p.prefix===P,"Frozen authority/premises identity");
ok(a.basis===p.basis&&a.basis==="72f37624f73825d6ad4819bada43a852c4ead93b","Frozen basis125");
ok(Object.keys(p.bootstrap_inputs).length===63&&Object.keys(p.proof_inputs).length===791&&Object.keys(a.files).length===742,"Frozen input counts");
const sourceSuccess=observed.job_status==="completed"&&observed.job_conclusion==="success";
if(!decoded.manifest)return{format:"MAIN60-WHOLE-MANIFEST-CHECK-V1",source:SOURCE,output:OUT,hasManifest:false,sourceJobSuccess:sourceSuccess,sourceCompletionAccepted:false,missingManifest:true,authority:a,premises:p};
const bundle=decoded.manifest,m=bundle.value;
keys(m,["format","authority","source_run","source_attempt","source_head","output","raw_file_count","total_raw_bytes","objects","files","missing_bootstrap_paths","complete_source","validation_error","local_H7_only","ordinary_opening_complete","artifact_required_for_restoration","restore_recipe","emission"],"Manifest exact key set");
ok(m.format==="MAIN60-WHOLE-DURABLE-RESTORE-V1"&&same(m.authority,authorityPin),"Manifest authority identity");
ok(m.source_run===String(SOURCE.run_id)&&m.source_attempt===String(SOURCE.run_attempt)&&m.source_head===SOURCE.head_sha&&m.output===OUT,"Manifest exact source/output");
ok(m.local_H7_only===true&&m.ordinary_opening_complete===false&&m.artifact_required_for_restoration===false,"Manifest local/artifact scope");
ok(typeof m.complete_source==="boolean"&&(m.complete_source?m.validation_error===null:typeof m.validation_error==="string"),"Manifest completion/error relation");
ok(Number.isSafeInteger(m.raw_file_count)&&m.raw_file_count>=0&&m.raw_file_count<=limits.files&&u.object(m.files)&&Object.keys(m.files).length===m.raw_file_count,"Exact manifest file count");
ok(Number.isSafeInteger(m.total_raw_bytes)&&m.total_raw_bytes>=0&&m.total_raw_bytes<=limits.raw&&Number.isSafeInteger(m.objects)&&m.objects>=0&&m.objects<=limits.objects,"Manifest byte/object bounds");
const recipe={module:P+"/durable.py",module_pin:u.pin(a.code[P+"/durable.py"]),mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,each_complete_file_checked:true,overwrites_forbidden:true};
ok(same(m.restore_recipe,recipe),"Exact artifact-free restore recipe");
const ROOT_NAMES=new Set(["source.json","source.coverage","policies.jsonl","index.json","assembly.json","verified.json","default_contract.json","bootstrap.json","driver_report.json","failure.txt","termination_preflight.json"]),references=Object.create(null),files=Object.create(null),missingFiles=[],bootstrapIncluded=[];let total=0;
function safePath(name){ok(typeof name==="string"&&name&&!name.startsWith("/")&&!name.includes("\\")&&!/[\x00-\x1f\x7f]/.test(name)&&name.split("/").every(x=>x&&x!=="."&&x!==".."),"Safe manifest path");}
for(const[name,record]of Object.entries(m.files)){
 safePath(name);keys(record,["raw","parts"],"File record keys");keys(record.raw,["bytes","sha256"],"Whole-file pin keys");u.pinShape(record.raw,limits.file);
 if(Object.hasOwn(p.bootstrap_inputs,name)){ok(same(record.raw,u.pin(p.bootstrap_inputs[name])),"Exact bootstrap original pin");bootstrapIncluded.push(name);}
 else if(name===P+"/complete.json")ok(m.complete_source,"No global descriptor in partial source");
 else{ok(name.startsWith(OUT+"/"),"File stays inside exact source output");const relative=name.slice(OUT.length+1).split("/");ok(relative.length===1&&(ROOT_NAMES.has(relative[0])||relative[0].endsWith(".log"))||relative.length===2&&relative[0]==="checks"&&relative[1].endsWith(".json"),"Permitted output member");}
 ok(Array.isArray(record.parts)&&record.parts.length===Math.ceil(record.raw.bytes/limits.part),"Exact whole-file partition");
 let missing=false;
 for(let number=0;number<record.parts.length;number++){
  const part=record.parts[number];keys(part,["number","offset","raw","gzip","file"],"Part record keys");
  keys(part.raw,["bytes","sha256"],"Raw part keys");keys(part.gzip,["bytes","sha256"],"Gzip part keys");u.pinShape(part.raw,limits.part);u.pinShape(part.gzip,limits.part+4096);
  ok(part.number===number&&part.offset===number*limits.part&&part.raw.bytes===Math.min(limits.part,record.raw.bytes-part.offset)&&part.raw.bytes>0&&part.gzip.bytes>=18,"Exact part position/size");
  ok(part.offset+part.raw.bytes<=record.raw.bytes&&part.file==="objects/"+part.gzip.sha256+".gz","Bounded content-addressed part");
  const identity={raw:u.pin(part.raw),gzip:u.pin(part.gzip),file:part.file};
  if(Object.hasOwn(references,part.file))ok(same(references[part.file],identity),"Repeated object metadata agrees");else references[part.file]=identity;
  ok(Object.keys(references).length<=limits.objects,"Actual referenced object cap");
  if(Object.hasOwn(decoded.objects,part.file)){const value=decoded.objects[part.file];ok(same(value.raw,part.raw)&&same(value.gzip,part.gzip)&&value.file===part.file,"Object/envelope/manifest identity");}
  else missing=true;
 }
 total+=record.raw.bytes;ok(total<=limits.raw,"Cumulative raw file cap");files[name]={pin:u.pin(record.raw),parts:record.parts,capture:name===P+"/complete.json"||name.startsWith(OUT+"/")&&(name.slice(OUT.length+1).endsWith(".json"))};
 if(missing)missingFiles.push(name);
}
ok(total===m.total_raw_bytes&&Object.keys(references).length===m.objects,"Exact total raw bytes and distinct objects");
const missingBootstrap=Object.keys(p.bootstrap_inputs).filter(n=>!Object.hasOwn(m.files,n)).sort();
ok(Array.isArray(m.missing_bootstrap_paths)&&same(m.missing_bootstrap_paths,missingBootstrap),"Exact missing-bootstrap list");
ok(Object.hasOwn(m.files,P+"/complete.json")===m.complete_source,"Descriptor iff complete source");
if(m.complete_source)ok(missingBootstrap.length===0,"Complete source requires all63 bootstrap originals");
function frame(kind,pin,extra){
 const length=4*Math.ceil(pin.bytes/3),chunks=Math.ceil(length/4096),header={format:"MAIN60-WHOLE-DURABLE-LOG-V1",kind,...pin,chunks,...extra};
 let size=u.bytes("MAIN60_WHOLE_DURABLE_BEGIN "+u.encoded(header).slice(0,-1)).length+1+u.bytes("MAIN60_WHOLE_DURABLE_END "+pin.sha256).length+1;
 for(let n=0;n<chunks;n++)size+=("MAIN60_WHOLE_DURABLE_CHUNK "+n+" ").length+Math.min(4096,length-4096*n)+1;
 return size;
}
let gzipBytes=0,objectStdout=0;
for(const r of Object.values(references)){gzipBytes+=r.gzip.bytes;const size=frame("gzip-part",r.gzip,{raw:r.raw,file:r.file});objectStdout+=size;if(decoded.objects[r.file])ok(decoded.objects[r.file].framedBytes===size,"Canonical object framing length");}
const manifestStdout=frame("manifest",bundle.pin,{complete_source:m.complete_source,raw_files:m.raw_file_count});
ok(bundle.framedBytes===manifestStdout,"Canonical manifest framing length");ok(gzipBytes<=limits.gzip&&objectStdout+manifestStdout<=limits.stdout,"Actual compressed/application caps");
const emission={gzip_bytes:gzipBytes,object_stdout_bytes:objectStdout,manifest_stdout_bytes:manifestStdout,total_application_stdout_bytes:objectStdout+manifestStdout,max_gzip_bytes:limits.gzip,max_application_stdout_bytes:limits.stdout};
ok(same(m.emission,emission),"Exact source emission accounting");
const unreferencedObjects=Object.keys(decoded.objects).filter(n=>!Object.hasOwn(references,n)).sort();
return{format:"MAIN60-WHOLE-MANIFEST-CHECK-V1",source:SOURCE,output:OUT,hasManifest:true,sourceJobSuccess:sourceSuccess,sourceCompletionAccepted:false,authority:a,premises:p,files,references,missingFiles:missingFiles.sort(),missingBootstrap,unreferencedObjects,allReferencedObjectsPresent:missingFiles.length===0,manifestClaimsComplete:m.complete_source,expected_raw_bytes:total,expected_objects:m.objects,expected_files:m.raw_file_count,emission};
}