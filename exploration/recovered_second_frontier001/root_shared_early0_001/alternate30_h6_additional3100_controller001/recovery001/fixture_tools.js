function makeH63100Fixture(refs,u,options){
"use strict";options=options||{};
const a=u.parse(refs.authority),P=a.prefix,binding=u.parse(refs.source_binding),S=binding.source,OUT=binding.output,
 A=u.rawMeta(u.bytes(refs.authority)),geometry=u.parse(refs.expected_geometry),expected=u.parse(refs.expected_interfaces),plan=u.parse(refs.expected_fixture_plan).fixtures,files={};
const pin=raw=>u.rawMeta(u.bytes(raw)),part=p=>({bytes:p.bytes,sha256:p.sha256}),map=m=>Object.fromEntries(Object.entries(m).map(([n,p])=>[n,part(p)]));
const put=(name,value)=>files[OUT+"/"+name]=u.encoded(value),meta=path=>pin(files[path]),merge=(...maps)=>Object.assign({},...maps);
const boundaries=Object.fromEntries(Object.entries(refs.dependencies).map(([role,raw])=>[role,map(u.parse(raw).proof_inputs)]));
const initial=merge(map(a.files),{[P+"/authority.json"]:A},...Object.values(boundaries)),loaded=Object.keys(initial).filter(p=>p.endsWith(".py")).sort();
const roles=["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002"],roleCounts={direct:248981,primary:90026,alternate:664,finite26:37,finite22:17,finite4:6,narrow:0,primary002:10569},
 domains={direct:186095,primary:53262,alternate:362,finite26:26,finite22:22,finite4:4,narrow:1,primary002:6188};
const PHASES=["geometry",...Array.from({length:20},(_,i)=>"runtime-"+String(i).padStart(3,"0")),"fixtures","guards","aggregate"],
 OUTPUTS=["geometry.json",...PHASES.filter(n=>n.startsWith("runtime-")).map(n=>n+".json"),"fixtures.json","guards.json"];
const geometricFields=["runtime_H6_starts","runtime_X7_interfaces","role_handoffs","distinct_H7_children","H6_after_O6_live_max","H7_live_max","forced_O6_starts","forced_X7_children","first_interface_by_role","root_transcript_sha256","interface_transcript_sha256"];
put("geometry.json",{format:"O30-H6-3100-GEOMETRY-RECEIPT-V1",frame:a.frame,...Object.fromEntries(geometricFields.map(k=>[k,geometry[k]])),independent_direction_lines_match:true,all_earlier_terminals_checked:true,all_legal_children_present:true,outside_selected_pair_frame:3455,hard_alternative_disjoint:true,proof_inputs:initial});
const DEPTHS=[[12783,5294,3],[12761,5319,0],[13466,4611,3],[12844,5236,0],[12700,5379,1],[11792,6287,1],[13159,4921,0],[13417,4662,1],[12129,5950,1],[12506,5574,0],[13685,4395,0],[12566,5514,0],[12883,5194,3],[14712,3368,0],[11940,6137,3],[12525,5555,0],[13818,4262,0],[12360,5720,0],[12337,5742,1],[4598,2180,2]];
const batchRows=[];
for(let i=0;i<20;i++){
const e=expected.runtime_batches[i],depths=Object.fromEntries(DEPTHS[i].map((v,k)=>[String(k),v]));
const digest=u.sha(u.bytes("synthetic counter callbacks "+i));
put("runtime-"+String(i).padStart(3,"0")+".json",{format:"O30-H6-3100-RUNTIME-BATCH-V1",frame:a.frame,...e,reply_remaining_counts:Object.fromEntries(Object.entries(depths).filter(([k,v])=>v)),counter_callback_sha256:digest,
all_child_payload_identities_preserved:true,inherited_policy_methods_unchanged:true,ordinary_terminal_timing_checked:true,runtime_restored:true,
runtime_access_scope:"authenticated_cache_inside_bounded_batches",strict_rehash_at_every_runtime_callback:false,strict_public_and_input_checks_at_boundaries:true,all110_counter_deviations_replayed_here:false,proof_inputs:initial});
batchRows.push([i,e.first_root,e.last_root,e.interface_sha256,e.handoff_sha256,digest]);
}
const fixtures=plan.map((p,i)=>({id:p.id,H6_index:p.H6_index,X7_move:p.X7_move,role:p.role,H7_index:p.H7_index,
 calls:options.allDraw||i%2?57:Math.max(2,p.expected_remaining+1),result:options.allDraw||i%2?"DRAW":"OWIN",
 remaining_path:Array.from({length:p.expected_remaining+1},(_,j)=>p.expected_remaining-j),step_sha256:u.sha(u.bytes("synthetic fullplay "+i))}));
const terminalKinds=[...new Set(fixtures.map(f=>f.result))].sort(),nested={};
for(const f of fixtures)if(u.same(f.remaining_path,[2,1,0]))(nested[f.role]??=[]).push(f.H7_index);
const nested_decrements=Object.fromEntries(Object.entries(nested).map(([r,list])=>[r,[...new Set(list)].sort((a,b)=>a-b)]));
const finiteKeys=["finite_nodes","finite_callbacks","finite_pure_terminals","finite_OWIN_terminals","finite_terminals","finite_callback_sha256","finite_terminal_sha256"];
put("fixtures.json",{format:"O30-H6-3100-FIXTURES-V1",frame:a.frame,
reachable_finite_entries:expected.reachable_finite_entries.map(r=>({role:r.role,H7_index:r.H7_index,statistics:r.statistics})),
...Object.fromEntries(finiteKeys.map(k=>[k,expected[k]])),ordinary_fixtures:fixtures,ordinary_fixture_count:82,ordinary_terminal_kinds:terminalKinds,nested_decrements,
all_child_payload_identities_preserved:true,all_reachable_finite_entries_wrapped:true,ordinary_terminal_timing_checked:true,runtime_restored:true,
runtime_access_scope:"authenticated_cache_inside_bounded_batches",strict_rehash_at_every_runtime_callback:false,strict_public_and_input_checks_at_boundaries:true,proof_inputs:initial});
const mutations=[];
for(const role of [...new Set(plan.map(r=>r.role))])for(const label of ["equal_value_policy_replacement",["finite26","finite22","finite4","narrow"].includes(role)?"finite_reply_mutation":"pure_mask_mutation","nested_container_identity","outer_field_mutation","child_field_mutation"])mutations.push(role+":"+label);
put("guards.json",{format:"O30-H6-3100-GUARDS-V1",frame:a.frame,mutation_rejections:mutations,mutation_rejection_count:35,
guard_rejections:["foreign_owner","fabricated_issued_owner","wrong_state_type","illegal_X_move","malformed_start","all3455_outside_pair_roots","actual_foreign_family_state","premature_DRAW","foreign_public_child","strict_public_unbound_module","cache_and_nested_runtime_exception_restored","cached_pure_primitive_identity","cached_phase_boundary_unbound_module","closed_family"],
outside_pair_roots_rejected:3455,issued_mutations_and_invalid_start_X_calls_rejected_before_public:true,inherited_policy_methods_unchanged:true,
runtime_restored_after_nested_exception:true,premature_DRAW_rejected:true,cached_phase_boundary_module_rejection_checked:true,all_role_hooks_authenticated:true,loaded_repository_python:loaded,proof_inputs:initial});
const outputs=Object.fromEntries(OUTPUTS.map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])),proof=merge(initial,outputs);
const flags=["all_start_boards_and_O6_legal","all_legal_X7_interfaces_checked","all_earlier_terminals_checked","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception","completed_children_required_in_verifier","ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected","all_role_hooks_authenticated","cached_public_phase_boundaries_recheck_loaded_modules","all_runtime_batches_complete","all_reachable_finite_entries_wrapped","nested_finite_decrements_checked","fresh_explicit_and_default_constructors_checked"];
put("verified.json",{format:"O30-H6-3100-COMPLETE-V1",complete_source:true,complete_local_H6_controller:true,frame:a.frame,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
runtime_H6_starts:3100,runtime_X7_interfaces:350300,runtime_batches:20,role_handoffs:roleCounts,provider_domain_sizes:domains,reply_remaining_counts:expected.reply_remaining_counts,max_start_remaining:3,
forced_counter_handoffs:101259,actual_counter_OWIN_samples:101259,all110_counter_deviations_replayed_here:false,reachable_finite_entries:34,
...Object.fromEntries(finiteKeys.map(k=>[k,expected[k]])),completed_child_inputs:boundaries,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,gate_outputs:outputs,
interface_sha256:expected.interface_sha256,handoff_sha256:expected.handoff_sha256,global_transcript_bound_by_exact_batch_digests:true,runtime_batch_transcript_sha256:u.sha(u.bytes(batchRows.map(u.encoded).join(""))),
ordinary_fixture_count:82,ordinary_fixtures:fixtures,ordinary_terminal_kinds:terminalKinds,mutation_rejection_count:35,
runtime_access_scope:"authenticated_cache_inside_bounded_batches",strict_rehash_at_every_runtime_callback:false,cached_phases:["runtime","fixtures"],strict_phases:["geometry","guards","aggregate"],
...Object.fromEntries(flags.map(f=>[f,true])),proof_inputs:proof});
files[P+"/complete.json"]=u.encoded({format:"O30-H6-3100-DEFAULT-V1",root:OUT,authority:A,verified:meta(OUT+"/verified.json")});
const defaults=merge(proof,{[OUT+"/verified.json"]:meta(OUT+"/verified.json"),[P+"/complete.json"]:meta(P+"/complete.json")});
put("default_contract.json",{format:"O30-H6-3100-DEFAULT-CHECK-V1",actual_explicit_constructor_checked:true,actual_no_argument_constructor_checked:true,strict_public_hook_exercised:true,
initial_handoffs_checked:82,counter_pure_and_actual_OWIN_branches_checked:true,selected_finite_prefixes_checked:true,receipt:meta(OUT+"/verified.json"),proof_inputs:defaults,ordinary_opening_complete:false,concrete_Lean_instance:false});
put("performance.json",{format:"O30-H6-3100-PERFORMANCE-V1",rss_kib:65536,initial_proof_inputs:366,receipt_proof_inputs:389,explicit_proof_inputs:390,default_proof_inputs:391,
fresh_explicit_default_passed:true,fresh_no_argument_default_passed:true,runtime_restored:true,child_certificates_replayed:false});
put("termination_preflight.json",{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
const cwd="/synthetic/h63100/",python="/usr/bin/python3",phases=PHASES.map(name=>{
 const kind=name.split("-")[0],argv=[python,"-B","-u",cwd+P+"/verify.py","--authority-sha256",A.sha256,"--output",cwd+OUT,"--phase",kind,...(kind==="runtime"?["--batch",String(Number(name.slice(8)))]:[])];
 files[OUT+"/"+name+".log"]=options.emptyLogs?"":u.encoded({phase:name,synthetic_metadata_only:true});
 return{name,argv,limit_seconds:630,returncode:0,seconds:0.01,log:meta(OUT+"/"+name+".log")};
});
put("driver_report.json",{format:"O30-H63100-DRIVER-V1",frame:a.frame,complete_source:true,complete_local_H6_controller:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,phases,artifact_downloads:0,
candidate_validity_inherited:false,child_validity_inherited_from_completed_receipts:true,failed:false,seconds:1,all_managed_children_stopped_before_export:true,unreaped_children:[]});
return{files,refs,observed:{...S,job_status:"completed",job_conclusion:"success"},synthetic_only:true,source_or_native_execution:false};
}

function packH63100Fixture(fixture,u,options){
"use strict";options=options||{};const M=1048576,TAG="O30_H63100_DURABLE",a=u.parse(fixture.refs.authority),launch=u.parse(fixture.refs.source_binding),P=a.prefix,OUT=launch.output,S=launch.source,complete=options.complete!==false,objects={},records={},filePins={},rawPartPins={};let total=0,partInflations=0,maxPart=0;
function gzip(raw){
 const blocks=Math.max(1,Math.ceil(raw.length/65535)),out=new Uint8Array(raw.length+18+5*blocks);out.set([31,139,8,0,0,0,0,0,0,255]);let p=10,at=0;
 for(let i=0;i<blocks;i++){const size=Math.min(65535,raw.length-at);out[p++]=i===blocks-1?1:0;out[p++]=size&255;out[p++]=size>>>8;out[p++]=(~size)&255;out[p++]=((~size)>>>8)&255;out.set(raw.subarray(at,at+size),p);p+=size;at+=size;}
 let crc=0xffffffff;for(const b of raw){crc^=b;for(let i=0;i<8;i++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 for(let i=0;i<4;i++){out[p+i]=(crc>>>(8*i))&255;out[p+4+i]=(raw.length>>>(8*i))&255;}return out;
}
function envelope(kind,raw,extra){
 const pin=u.rawMeta(raw),b64=u.b64encode(raw),header={format:"O30-H63100-DURABLE-LOG-V1",kind,...pin,chunks:Math.ceil(b64.length/4096),...extra};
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
const m={format:"O30-H63100-DURABLE-RESTORE-V1",authority:u.rawMeta(u.bytes(fixture.refs.authority)),source_run:String(S.run_id),source_attempt:String(S.run_attempt),source_head:S.head_sha,output:OUT,frame:a.frame,complete_source:complete,complete_local_H6_controller:complete,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,validation_error:complete?null:"Synthetic incomplete producer",raw_file_count:Object.keys(records).length,total_raw_bytes:total,objects:Object.keys(objects).length,files:records,limits:{max_files:64,max_file_bytes:8*M,max_raw_bytes:16*M,max_objects:96,max_gzip_bytes:8*M,max_stdout_bytes:12*M},artifact_required_for_restoration:false,restore_recipe:{module:P+"/delivery.py",module_pin:u.pin(a.code[P+"/delivery.py"]),mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},emission:{gzip_bytes:gzipBytes,object_stdout_bytes:objectBytes,manifest_stdout_bytes:0,total_application_stdout_bytes:0}};
const extra={complete_source:complete,raw_files:m.raw_file_count};let rawText,e;
for(let n=0;n<8;n++){rawText=u.encoded(m);e=envelope("manifest",u.bytes(rawText),extra);if(e.framedBytes===m.emission.manifest_stdout_bytes)break;m.emission.manifest_stdout_bytes=e.framedBytes;m.emission.total_application_stdout_bytes=objectBytes+e.framedBytes;}
u.ok(e.framedBytes===m.emission.manifest_stdout_bytes,"Synthetic framing fixed point");
const log=Object.values(objects).map(o=>o.log).join("")+e.log,transport={format:"O30-H63100-STREAMED-FILES-V1",manifest:{pin:e.pin,rawText,value:m,framedBytes:e.framedBytes},filePins,captured:{...fixture.files},binaryBase64:{},binarySummaries:{},missingFiles:[],allFilesHashChecked:true,hasManifest:true,source:S,sourceBinding:u.rawMeta(u.bytes(fixture.refs.source_binding)),sourceJobSuccess:fixture.observed.job_status==="completed"&&fixture.observed.job_conclusion==="success",manifestClaimsComplete:complete,unreferencedObjects:[],original_log:u.rawMeta(u.bytes(log)),objectSummary:{unique_objects:Object.keys(objects).length,raw_objects_checked:Object.keys(objects).length,unique_gzip_bytes:gzipBytes,raw_part_pins:rawPartPins,part_inflations:partInflations,maximum_raw_part_bytes:maxPart,verified_raw_file_bytes:total,captured_metadata_bytes:total,captured_binary_bytes:0},sourceCompletionAccepted:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:[]};
return{transport,log,manifest:m,objects,synthetic_only:true};
}
