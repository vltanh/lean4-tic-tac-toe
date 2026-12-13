function makeRetiming44Fixture(refs,u,options){
"use strict";options=options||{};
const a=u.parse(refs.authority),P=a.prefix,binding=u.parse(refs.source_binding),S=binding.source,OUT=binding.output,
 A=u.rawMeta(u.bytes(refs.authority)),geometry=u.parse(refs.expected_geometry),handoffs=u.parse(refs.expected_handoffs),fixturePlan=u.parse(refs.expected_fixture_plan),files={};
const pin=raw=>u.rawMeta(u.bytes(raw)),part=p=>({bytes:p.bytes,sha256:p.sha256}),map=m=>Object.fromEntries(Object.entries(m).map(([n,p])=>[n,part(p)]));
const put=(name,value)=>files[OUT+"/"+name]=u.encoded(value),meta=path=>pin(files[path]),merge=(...maps)=>Object.assign({},...maps);
const boundaries=Object.fromEntries(Object.entries(refs.dependencies).map(([role,raw])=>[role,map(u.parse(raw).proof_inputs)]));
const initial=merge(map(a.files),{[P+"/authority.json"]:A},...Object.values(boundaries)),loaded=Object.keys(initial).filter(p=>p.endsWith(".py")).sort();
put("geometry.json",{...geometry,independent_endpoint_lines_match:true,proof_inputs:initial});
const fixtures=fixturePlan.map((f,i)=>({...f,calls:options.allDraw||i%2?57:2,result:options.allDraw||i%2?"DRAW":"OWIN"})),terminalKinds=[...new Set(fixtures.map(f=>f.result))].sort();
const mutations=[];
for(const role of ["direct","finite22","finite26","main60"])for(const label of ["equal_value_policy_replacement",role.startsWith("finite")?"finite_reply_mutation":"pure_mask_mutation","nested_container_identity","outer_field_mutation","child_field_mutation"])mutations.push(role+":"+label);
put("runtime.json",{format:"RETIMING44-ORDINARY-RUNTIME-V2",frame:a.frame,runtime_H6_starts:44,runtime_X7_interfaces:4972,role_handoffs:{main60:4928,direct:2,finite26:20,finite22:22},
 remaining_counts:handoffs.role_remaining_counts,nested_decrements:{main60:[2,1,0],finite26:[2,1,0],finite22:[2,1,0]},max_start_remaining:3,handoff_sha256:handoffs.handoff_transcript.sha256,
 ordinary_fixtures:fixtures,ordinary_terminal_kinds:terminalKinds,mutation_rejections:mutations,
 guard_rejections:["foreign_state","fabricated_issued_owner","wrong_state_type","illegal_X_move","outside_literal_start_domain","premature_DRAW","cached_public_unbound_module"],
 all_child_payload_identities_preserved:true,inherited_policy_methods_unchanged:true,ordinary_terminal_timing_checked:true,premature_DRAW_rejected:true,
 closed_foreign_and_fabricated_states_rejected:true,runtime_restored_after_nested_exception:true,loaded_repository_python:loaded,proof_inputs:initial});
const outputs=Object.fromEntries(["geometry.json","runtime.json"].map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])),proof=merge(initial,outputs);
const flags=["exact_actual_virtual_board_equalities","all_earlier_terminals_checked","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception","completed_children_required_in_verifier","ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected","all_role_hooks_authenticated","cached_public_access_rechecks_loaded_modules","all_special_indices_bound","nested_finite_decrements_checked","fresh_explicit_and_default_constructors_checked"];
put("verified.json",{format:"RETIMING44-ORDINARY-H6-COMPLETE-V2",complete_local_H6_controller:true,frame:a.frame,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 runtime_H6_starts:44,runtime_X7_interfaces:4972,role_handoffs:{main60:4928,direct:2,finite26:20,finite22:22},max_start_remaining:3,ordinary_fixture_count:88,
 completed_child_inputs:boundaries,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,gate_outputs:outputs,
 handoff_sha256:handoffs.handoff_transcript.sha256,ordinary_fixtures:fixtures,ordinary_terminal_kinds:terminalKinds,mutation_rejection_count:20,proof_inputs:proof,...Object.fromEntries(flags.map(f=>[f,true]))});
files[P+"/complete.json"]=u.encoded({format:"RETIMING44-ORDINARY-DEFAULT-V2",root:OUT,authority:A,verified:meta(OUT+"/verified.json")});
const defaults=merge(proof,{[OUT+"/verified.json"]:meta(OUT+"/verified.json"),[P+"/complete.json"]:meta(P+"/complete.json")});
put("default_contract.json",{format:"RETIMING44-ORDINARY-DEFAULT-CHECK-V2",actual_explicit_constructor_checked:true,actual_no_argument_constructor_checked:true,starts_checked:44,
 receipt:meta(OUT+"/verified.json"),proof_inputs:defaults,ordinary_opening_complete:false,concrete_Lean_instance:false});
put("performance.json",{format:"RETIMING44-ORDINARY-PERFORMANCE-V2",seconds:1,rss_kib:65536,fresh_explicit_default_passed:true,fresh_no_argument_default_passed:true,runtime_restored:true,child_certificates_replayed:false});
put("termination_preflight.json",{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
const cwd="/synthetic/retiming44/",python="/usr/bin/python3",main=u.parse(refs.dependencies.main60);
const phaseArgs=[
 [python,"-B","-u",cwd+a.providers.main60.prefix+"/durable.py","restore","--authority-sha256",main.authority.sha256,"--manifest",cwd+a.main60_restore.manifest.path,"--manifest-sha256",a.main60_restore.manifest.sha256],
 [python,"-B","-u",cwd+P+"/verify.py","--authority-sha256",A.sha256,"--output",cwd+OUT]];
const phases=["child_restore","verify"].map((name,i)=>{
 files[OUT+"/"+name+".log"]=options.emptyLogs?"":u.encoded({phase:name,synthetic_metadata_only:true});
 return{name,argv:phaseArgs[i],limit_seconds:i?3600:900,returncode:0,seconds:0.01,log:meta(OUT+"/"+name+".log")};
});
put("driver_report.json",{format:"RETIMING44-DRIVER-V2",frame:a.frame,whole_H6_router_complete:false,ordinary_opening_complete:false,phases,artifact_downloads:0,
 child_certificates_replayed:false,main60_archive_restored:true,complete_local_H6_controller:true,failed:false,seconds:1,all_managed_children_stopped_before_export:true,unreaped_children:[]});
return{files,refs,observed:{...S,job_status:"completed",job_conclusion:"success"},synthetic_only:true,source_or_native_execution:false};
}

function packRetiming44Fixture(fixture,u,options){
"use strict";options=options||{};const M=1048576,TAG="RETIMING44_DURABLE",a=u.parse(fixture.refs.authority),launch=u.parse(fixture.refs.source_binding),P=a.prefix,OUT=launch.output,S=launch.source,complete=options.complete!==false,objects={},records={},filePins={},rawPartPins={};let total=0,partInflations=0,maxPart=0;
function gzip(raw){
 const blocks=Math.max(1,Math.ceil(raw.length/65535)),out=new Uint8Array(raw.length+18+5*blocks);out.set([31,139,8,0,0,0,0,0,0,255]);let p=10,at=0;
 for(let i=0;i<blocks;i++){const size=Math.min(65535,raw.length-at);out[p++]=i===blocks-1?1:0;out[p++]=size&255;out[p++]=size>>>8;out[p++]=(~size)&255;out[p++]=((~size)>>>8)&255;out.set(raw.subarray(at,at+size),p);p+=size;at+=size;}
 let crc=0xffffffff;for(const b of raw){crc^=b;for(let i=0;i<8;i++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 for(let i=0;i<4;i++){out[p+i]=(crc>>>(8*i))&255;out[p+4+i]=(raw.length>>>(8*i))&255;}return out;
}
function envelope(kind,raw,extra){
 const pin=u.rawMeta(raw),b64=u.b64encode(raw),header={format:"RETIMING44-DURABLE-LOG-V2",kind,...pin,chunks:Math.ceil(b64.length/4096),...extra};
 let log=TAG+"_BEGIN "+u.encoded(header).slice(0,-1)+"\n";for(let n=0;n<header.chunks;n++)log+=TAG+"_CHUNK "+n+" "+b64.slice(n*4096,(n+1)*4096)+"\n";log+=TAG+"_END "+pin.sha256+"\n";return{log,pin,framedBytes:u.bytes(log).length};
}
for(const name of Object.keys(fixture.files).sort()){
 const raw=u.bytes(fixture.files[name]),pin=u.rawMeta(raw),parts=[];filePins[name]=pin;total+=raw.length;
 for(let offset=0;offset<raw.length;offset+=M){
  const block=raw.subarray(offset,Math.min(offset+M,raw.length)),rawPin=u.rawMeta(block),zipped=gzip(block),zipPin=u.rawMeta(zipped),file="objects/"+zipPin.sha256+".gz";
  parts.push({number:parts.length,offset,raw:rawPin,gzip:zipPin,file});rawPartPins[file]=rawPin;partInflations++;maxPart=Math.max(maxPart,block.length);
  if(!objects[file])objects[file]={bytes:zipped,raw:rawPin,file,...envelope("gzip-part",zipped,{raw:rawPin,file})};
 }records[name]={raw:pin,parts};
}
const gzipBytes=Object.values(objects).reduce((n,o)=>n+o.bytes.length,0),objectBytes=Object.values(objects).reduce((n,o)=>n+o.framedBytes,0);
const m={format:"RETIMING44-DURABLE-RESTORE-V2",authority:u.rawMeta(u.bytes(fixture.refs.authority)),source_run:String(S.run_id),source_attempt:String(S.run_attempt),source_head:S.head_sha,output:OUT,frame:a.frame,complete_local_H6_controller:complete,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,validation_error:complete?null:"Synthetic incomplete producer",raw_file_count:Object.keys(records).length,total_raw_bytes:total,objects:Object.keys(objects).length,files:records,limits:{max_files:16,max_file_bytes:16*M,max_raw_bytes:32*M,max_objects:64,max_gzip_bytes:8*M,max_stdout_bytes:12*M},artifact_required_for_restoration:false,child_restore_manifest:a.main60_restore.manifest,restore_recipe:{module:P+"/delivery.py",module_pin:u.pin(a.code[P+"/delivery.py"]),mode:"restore",child_restore_required_first:true,manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},emission:{gzip_bytes:gzipBytes,object_stdout_bytes:objectBytes,manifest_stdout_bytes:0,total_application_stdout_bytes:0}};
const extra={complete_local_H6_controller:complete,raw_files:m.raw_file_count};let rawText,e;
for(let n=0;n<8;n++){rawText=u.encoded(m);e=envelope("manifest",u.bytes(rawText),extra);if(e.framedBytes===m.emission.manifest_stdout_bytes)break;m.emission.manifest_stdout_bytes=e.framedBytes;m.emission.total_application_stdout_bytes=objectBytes+e.framedBytes;}
u.ok(e.framedBytes===m.emission.manifest_stdout_bytes,"Synthetic framing fixed point");
const log=Object.values(objects).map(o=>o.log).join("")+e.log,transport={format:"RETIMING44-STREAMED-FILES-V2",manifest:{pin:e.pin,rawText,value:m,framedBytes:e.framedBytes},filePins,captured:{...fixture.files},binaryBase64:{},binarySummaries:{},missingFiles:[],allFilesHashChecked:true,hasManifest:true,source:S,sourceBinding:u.rawMeta(u.bytes(fixture.refs.source_binding)),sourceJobSuccess:fixture.observed.job_status==="completed"&&fixture.observed.job_conclusion==="success",manifestClaimsComplete:complete,unreferencedObjects:[],original_log:u.rawMeta(u.bytes(log)),objectSummary:{unique_objects:Object.keys(objects).length,raw_objects_checked:Object.keys(objects).length,unique_gzip_bytes:gzipBytes,raw_part_pins:rawPartPins,part_inflations:partInflations,maximum_raw_part_bytes:maxPart,verified_raw_file_bytes:total,captured_metadata_bytes:total,captured_binary_bytes:0},sourceCompletionAccepted:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:[]};
return{transport,log,manifest:m,objects,synthetic_only:true};
}
