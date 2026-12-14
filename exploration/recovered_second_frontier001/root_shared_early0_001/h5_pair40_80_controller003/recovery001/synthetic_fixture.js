function makeH5Pair4080Fixture(refs,u,options){
"use strict";options=options||{};
const a=u.parse(refs.authority),geo=u.parse(refs.expected_geometry),plan=u.parse(refs.fixture_plan),binding=u.parse(refs.source_binding),S=binding.source,P=a.prefix,OUT=binding.output,A=u.rawMeta(u.bytes(refs.authority)),frame=a.frame,files={};
const pin=raw=>u.rawMeta(u.bytes(raw)),meta=n=>pin(files[n]),part=p=>({bytes:p.bytes,sha256:p.sha256}),map=m=>Object.fromEntries(Object.entries(m).map(([n,p])=>[n,part(p)])),merge=(...maps)=>Object.assign({},...maps),put=(n,v)=>files[OUT+"/"+n]=u.encoded(v),digest=v=>u.sha(u.bytes(u.encoded(v)));
const initial=merge(map(a.files),{[P+"/authority.json"]:A}),boundaries={o30:map(u.parse(refs.o30_dependency).proof_inputs),o30_3100:map(u.parse(refs.o30_3100_dependency).proof_inputs),o30_362:map(u.parse(refs.o30_362_dependency).proof_inputs),o30_184:map(u.parse(refs.o30_184_dependency).proof_inputs),o30_52:map(u.parse(refs.o30_52_dependency).proof_inputs),narrow90:map(u.parse(refs.narrow90_dependency).proof_inputs)};
u.ok(Object.keys(initial).length===656&&Object.keys(boundaries.o30).length===337&&Object.keys(boundaries.o30_3100).length===391&&Object.keys(boundaries.o30_362).length===402&&Object.keys(boundaries.o30_184).length===451&&Object.keys(boundaries.o30_52).length===475&&Object.keys(boundaries.narrow90).length===37,"Exact synthetic initial premises");
const SELECTED=[40,80],BATCH_MOVES=[40,40,80,80],PHASES=["geometry","runtime","fixtures000","fixtures001","fixtures002","fixtures003","guards","aggregate"],RESULTS=["geometry.json","runtime.json","fixtures000.json","fixtures001.json","fixtures002.json","fixtures003.json","guards.json"];
const loaded=[...["common.py","domains.py","source.py","verify.py"].map(n=>P+"/"+n),...["o30","o30_3100","o30_362","o30_184","o30_52","narrow90"].map(role=>a.providers[role].prefix+"/source.py")].sort();
for(const name of loaded)u.ok(Object.hasOwn(initial,name),"Synthetic loaded module is a bound premise");
const L=[],B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]);
for(let p=0;p<125;p++)for(let q=p+1;q<125;q++){const delta=C[q].map((v,j)=>(v-C[p][j])/4);if(delta.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[p][0]+k*delta[0])+5*(C[p][1]+k*delta[1])+C[p][2]+k*delta[2]));}
u.ok(L.length===109,"Independent synthetic terminal geometry");
const won=s=>L.some(l=>l.every(p=>s.has(p))),sort=s=>[...s].sort((a,b)=>a-b);
function finalBoard(p,mode){
 const fixedX=new Set([...frame.base_x,p.H5_move,...p.prefix_X_moves]),fixedO=new Set([...frame.before_o4,91,p.role==="narrow90"?90:30]);
 const finite=p.H7_role==="finite4",counter=!finite&&p.counter_case!=="ordinary",o7=p.H7_role==="alternate"?34:32,endpoint=p.H7_role==="alternate"?32:34;
 if(finite)for(const q of p.expected_finite_O_replies)fixedO.add(q);
 if(counter)fixedO.add(o7);
 u.ok(fixedX.size===5+p.prefix_X_moves.length&&[...fixedX].every(x=>!fixedO.has(x))&&!won(fixedX),"Pinned fixture prefix and disjoint actual O replies");
 if(p.counter_case==="finite_OWIN"){
  u.ok(fixedX.size===9&&fixedO.size===9&&won(fixedO)&&!won(fixedX),"Exact four-callback actual finite O9 win");
  return{final_x:sort(fixedX),final_o:sort(fixedO),X_callbacks:4,O_replies:4,result:"OWIN",opaque_child_adoptions:4};
 }
 u.ok(!won(fixedO),"Unfinished prefix has no earlier O win");
 if(p.counter_case==="OWIN"){
  fixedO.add(endpoint);u.ok(fixedX.size===8&&fixedO.size===8&&won(fixedO)&&!won(fixedX),"Exact three-callback actual O8 win");
  return{final_x:sort(fixedX),final_o:sort(fixedO),X_callbacks:3,O_replies:3,result:"OWIN",opaque_child_adoptions:3};
 }
 if(mode==="DRAW"){
  const free=B.filter(x=>!fixedX.has(x)&&!fixedO.has(x));let seed=(0x6d2b79f5^(p.id+1)*0x45d9f3b)>>>0;
  const random=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;};
  for(let trial=0;trial<100000;trial++){
   const shuffled=free.slice();for(let i=shuffled.length-1;i>0;i--){const j=random(i+1);[shuffled[i],shuffled[j]]=[shuffled[j],shuffled[i]];}
   const nx=63-fixedX.size,x=new Set([...fixedX,...shuffled.slice(0,nx)]),o=new Set([...fixedO,...shuffled.slice(nx)]);
   if(!won(x)&&!won(o)){u.ok(x.size===63&&o.size===62,"Balanced full DRAW");return{final_x:sort(x),final_o:sort(o),X_callbacks:58,O_replies:57,result:"DRAW",opaque_child_adoptions:57};}
  }
  throw Error("Bounded synthetic DRAW construction failed");
 }
 u.ok(mode==="OWIN","Known synthetic terminal kind");
 for(const line of L){
  if(line.some(x=>fixedX.has(x)))continue;
  const o=new Set([...fixedO,...line]),x=new Set(fixedX);
  for(const p of B){if(x.size===o.size)break;if(x.has(p)||o.has(p))continue;const next=new Set([...x,p]);if(!won(next))x.add(p);}
  if(x.size===o.size&&!won(x)&&won(o)){u.ok(x.size>=5+p.prefix_X_moves.length&&x.size<=62,"Synthetic ordinary OWIN size");return{final_x:sort(x),final_o:sort(o),X_callbacks:x.size-5,O_replies:o.size-5,result:"OWIN",opaque_child_adoptions:o.size-5};}
 }
 throw Error("Synthetic OWIN construction failed");
}
const mode=options.fixture_mode||"OWIN";
const plays=plan.rows.map(p=>{
 const kind=Array.isArray(mode)?mode[p.id]:(mode==="mixed"?(p.id===0?"DRAW":"OWIN"):mode),board=finalBoard(p,kind);
 const identity=Object.fromEntries(["id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index","counter_case","prefix_X_moves"].map(k=>[k,p[k]]));
 return{...identity,...board,finite_O_replies:p.expected_finite_O_replies.slice(),finite_remaining_path:p.expected_finite_rank_path.slice(),steps_sha256:digest(["SYNTHETIC_METADATA_ONLY",p.id,board.result,board.final_x,board.final_o])};
});
const kinds=[...new Set(plays.map(p=>p.result))].sort(),fixtureHash=digest(plays);
put("geometry.json",{...geo,proof_inputs:initial,loaded_repository_python:loaded});
put("runtime.json",{format:"H5-PAIR40-80-RUNTIME-V1",frame,runtime_H5_starts:2,runtime_X6_interfaces:230,role_handoffs:{o30:48,o30_3100:138,o30_362:28,o30_184:4,o30_52:10,narrow90:2},first_interfaces:geo.first_interfaces,first_interface_sha256:geo.first_interface_sha256,opaque_H6_payloads:230,all_start_boards_and_O5_legal:true,all_legal_X6_interfaces_checked:true,all_earlier_terminals_checked:true,all_child_payload_identities_preserved:true,inherited_policy_methods_unchanged:true,ordinary_terminal_timing_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,adoption_observer_calls_original_method_unchanged:true,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:loaded});
const batchDigests=[];
for(let j=0;j<4;j++){
 const v=BATCH_MOVES[j],rows=plays.slice(j*23,(j+1)*23);u.ok(rows.length===23&&rows.every(p=>p.H5_move===v),"Exact23 fixture batch count");
 const hash=digest(rows);batchDigests.push(hash);
 put("fixtures"+String(j).padStart(3,"0")+".json",{format:"H5-PAIR40-80-FIXTURES-V1",frame,fixture_batch_number:j,fixture_H5_move:v,fixture_ids:rows.map(p=>p.id),ordinary_fixture_count:rows.length,ordinary_fixtures:rows,ordinary_terminal_kinds:[...new Set(rows.map(p=>p.result))].sort(),fixture_transcript_sha256:hash,all_child_payload_identities_preserved:true,all_earlier_terminals_checked:true,ordinary_terminal_timing_checked:true,full_board_DRAW_guard_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:loaded});
}
put("guards.json",{format:"H5-PAIR40-80-GUARDS-V1",frame,outside_start_rejections:115,mutations_rejected_before_public_access:64,issued_state_and_descendant_mutations_rejected:true,closed_foreign_and_fabricated_states_rejected:true,ordinary_terminal_states_rejected:true,premature_DRAW_rejected:true,full_board_DRAW_guard_checked:true,nested_runtime_exception_restored:true,runtime_restored_after_nested_exception:true,unbound_repository_module_rejected:true,all_role_hooks_authenticated:true,inherited_policy_methods_unchanged:true,strict_public_hook_exercised:true,completed_children_required_in_verifier:true,foreign_wait_has_no_family_reference:true,foreign_constructor_sequenced_before_active:true,proof_inputs:initial,loaded_repository_python:loaded});
if(options.editReports)options.editReports(files,{P,OUT,initial,plays,frame});
const outputPins=Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])),receiptInputs=merge(initial,outputPins);
const flags=["all_start_boards_and_O5_legal","all_legal_X6_interfaces_checked","all_earlier_terminals_checked","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception","completed_children_required_in_verifier","ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected","all_role_hooks_authenticated","full_board_DRAW_guard_checked","fresh_explicit_and_default_constructors_checked","all_nested_finite_prefixes_checked","failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"];
put("verified.json",{format:"H5-PAIR40-80-COMPLETE-V1",complete_source:true,complete_local_H5_controller:true,frame,runtime_H5_starts:2,runtime_X6_interfaces:230,role_handoffs:{o30:48,o30_3100:138,o30_362:28,o30_184:4,o30_52:10,narrow90:2},max_start_remaining:4,geometric_X7_interfaces:25990,next_roles:{direct:21468,primary:3224,primary002:940,primary004:84,primary006:8,primary007:16,alternate:20,finite4:4,narrow90:226},ordinary_fixture_count:92,fixture_batches:4,fixture_batch_H5_moves:BATCH_MOVES,fixture_batch_sha256:batchDigests,nested_finite_fixture_count:12,nested_finite_route_instances:4,nested_finite_H7_indices:[122063,124058],finite_fixture_transcript_sha256:digest(plays.filter(p=>p.H7_role==="finite4")),ordinary_fixtures:plays,ordinary_terminal_kinds:kinds,first_interface_sha256:geo.first_interface_sha256,second_interface_sha256:geo.second_interface_sha256,fixture_transcript_sha256:fixtureHash,opaque_H6_payloads:230,outside_start_rejections:115,mutation_rejection_count:64,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,completed_child_inputs:boundaries,gate_outputs:outputPins,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:receiptInputs,...Object.fromEntries(flags.map(k=>[k,true]))});
files[P+"/complete.json"]=u.encoded({format:"H5-PAIR40-80-DEFAULT-V1",root:OUT,authority:A,verified:meta(OUT+"/verified.json")});
const defaults=merge(receiptInputs,{[OUT+"/verified.json"]:meta(OUT+"/verified.json"),[P+"/complete.json"]:meta(P+"/complete.json")});
put("default_contract.json",{format:"H5-PAIR40-80-DEFAULT-CONTRACT-V1",frame,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,max_start_remaining:4,all_H5_roots_and_child_roles_checked:true,strict_public_hook_exercised:true,failed_constructor_probe_disposal_checked:true,aggregate_reduction_without_live_family:true,phase_envelopes_released_after_validation:true,proof_inputs:defaults});
put("performance.json",{rss_kib:65536,fresh_explicit_and_no_argument_defaults_passed:true,initial_proof_inputs:656,proof_inputs:663,explicit_proof_inputs:664,default_proof_inputs:665});
put("termination_preflight.json",{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
const cwd="/synthetic/h5-pair40-80/",python="/usr/bin/python3",phases=PHASES.map(name=>{
 const argv=[python,"-B","-u",cwd+P+"/verify.py","--authority-sha256",A.sha256,"--output",cwd+OUT,"--phase",name];
 files[OUT+"/"+name+".log"]=options.emptyLogs?"":u.encoded({phase:name,synthetic_metadata_only:true});
 return{name,argv,limit_seconds:name==="runtime"||name.startsWith("fixtures")?630:330,returncode:0,seconds:0.01,log:meta(OUT+"/"+name+".log")};
});
put("driver_report.json",{format:"H5-PAIR40-80-DRIVER-V1",frame,complete_source:true,complete_local_H5_controller:true,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,phases,artifact_downloads:0,candidate_validity_inherited:false,child_validity_inherited_from_completed_receipts:true,failed:false,seconds:1,all_managed_children_stopped_before_export:true,unreaped_children:[]});
u.ok(Object.keys(files).length===21&&Object.keys(receiptInputs).length===663&&Object.keys(defaults).length===665,"Synthetic complete file/closure counts");
return{files,refs,observed:{...S,job_status:"completed",job_conclusion:"success"},synthetic_only:true,source_or_native_execution:false,fullplay_paths_executed:false};
}

function packH5Pair4080Fixture(fixture,u,options){
"use strict";options=options||{};const M=1048576,TAG="H5_PAIR40_80_DURABLE",a=u.parse(fixture.refs.authority),launch=u.parse(fixture.refs.source_binding),P=a.prefix,OUT=launch.output,S=launch.source,complete=options.complete!==false,objects={},records={},filePins={},rawPartPins={};let total=0,partInflations=0,maxPart=0;
function gzip(raw){
 const blocks=Math.max(1,Math.ceil(raw.length/65535)),out=new Uint8Array(raw.length+18+5*blocks);out.set([31,139,8,0,0,0,0,0,0,255]);let p=10,at=0;
 for(let i=0;i<blocks;i++){const size=Math.min(65535,raw.length-at);out[p++]=i===blocks-1?1:0;out[p++]=size&255;out[p++]=size>>>8;out[p++]=(~size)&255;out[p++]=((~size)>>>8)&255;out.set(raw.subarray(at,at+size),p);p+=size;at+=size;}
 let crc=0xffffffff;for(const b of raw){crc^=b;for(let i=0;i<8;i++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 for(let i=0;i<4;i++){out[p+i]=(crc>>>(8*i))&255;out[p+4+i]=(raw.length>>>(8*i))&255;}return out;
}
function envelope(kind,raw,extra){
 const pin=u.rawMeta(raw),b64=u.b64encode(raw),header={format:"H5-PAIR40-80-DURABLE-LOG-V1",kind,...pin,chunks:Math.ceil(b64.length/4096),...extra};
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
const m={format:"H5-PAIR40-80-DURABLE-RESTORE-V1",authority:u.rawMeta(u.bytes(fixture.refs.authority)),source_run:String(S.run_id),source_attempt:String(S.run_attempt),source_head:S.head_sha,output:OUT,frame:a.frame,complete_source:complete,complete_local_H5_controller:complete,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,validation_error:complete?null:"Synthetic incomplete producer",raw_file_count:Object.keys(records).length,total_raw_bytes:total,objects:Object.keys(objects).length,files:records,limits:{max_files:32,max_file_bytes:4*M,max_raw_bytes:16*M,max_objects:64,max_gzip_bytes:4*M,max_stdout_bytes:8*M},artifact_required_for_restoration:false,restore_recipe:{module:P+"/delivery.py",module_pin:u.pin(a.code[P+"/delivery.py"]),mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},emission:{gzip_bytes:gzipBytes,object_stdout_bytes:objectBytes,manifest_stdout_bytes:0,total_application_stdout_bytes:0}};
const extra={complete_source:complete,raw_files:m.raw_file_count};let rawText,e;
for(let n=0;n<8;n++){rawText=u.encoded(m);e=envelope("manifest",u.bytes(rawText),extra);if(e.framedBytes===m.emission.manifest_stdout_bytes)break;m.emission.manifest_stdout_bytes=e.framedBytes;m.emission.total_application_stdout_bytes=objectBytes+e.framedBytes;}
u.ok(e.framedBytes===m.emission.manifest_stdout_bytes,"Synthetic framing fixed point");
const log=Object.values(objects).map(o=>o.log).join("")+e.log,transport={format:"H5-PAIR40-80-STREAMED-FILES-V1",manifest:{pin:e.pin,rawText,value:m,framedBytes:e.framedBytes},filePins,captured:{...fixture.files},binaryBase64:{},binarySummaries:{},missingFiles:[],allFilesHashChecked:true,hasManifest:true,source:S,sourceBinding:u.rawMeta(u.bytes(fixture.refs.source_binding)),sourceJobSuccess:fixture.observed.job_status==="completed"&&fixture.observed.job_conclusion==="success",manifestClaimsComplete:complete,unreferencedObjects:[],original_log:u.rawMeta(u.bytes(log)),objectSummary:{unique_objects:Object.keys(objects).length,raw_objects_checked:Object.keys(objects).length,unique_gzip_bytes:gzipBytes,raw_part_pins:rawPartPins,part_inflations:partInflations,maximum_raw_part_bytes:maxPart,verified_raw_file_bytes:total,captured_metadata_bytes:total,captured_binary_bytes:0},sourceCompletionAccepted:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:[]};
return{transport,log,manifest:m,objects,synthetic_only:true};
}
