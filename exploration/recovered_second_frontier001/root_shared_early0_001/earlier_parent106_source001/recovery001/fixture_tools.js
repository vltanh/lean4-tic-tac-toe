function makeParent106Fixture(refs,u,options){
"use strict";options=options||{};
const a=u.parse(refs.authority),e=u.parse(refs.expected_data),binding=u.parse(refs.source_binding),S=binding.source,P=a.prefix,OUT=binding.output,A=u.rawMeta(u.bytes(refs.authority)),files={};
const pin=raw=>u.rawMeta(u.bytes(raw)),meta=n=>pin(files[n]),part=p=>({bytes:p.bytes,sha256:p.sha256}),merge=(...m)=>Object.assign({},...m),put=(n,v)=>files[OUT+"/"+n]=u.encoded(v);
const scope=a.scope,stats=a.statistics,initial=e.initial_inputs,rows=e.rows,PHASES=e.phases,DATA=["source.json","index.json","policies.jsonl","source.txt"],RESULTS=["native.json","certificates.json","runtime.json","guards.json"];
let policies="",records=[];
for(let i=0;i<rows.length;i++){const raw=u.encoded(rows[i]);records.push({token:i+1,frame:rows[i][0],offset:u.bytes(policies).length,...pin(raw)});policies+=raw;}
put("source.json",{format:"EARLIER-PARENT106-EARLY104-DATA-V1",candidate_only:true,complete_source:false,scope,proof_inputs:initial,statistics:stats});
files[OUT+"/policies.jsonl"]=policies;
put("index.json",{format:"EARLIER-PARENT106-EARLY104-INDEX-V1",candidate_only:true,complete_source:false,scope,policies:pin(policies),rows:records,bindings:e.bindings,row_witnesses:e.row_witnesses});
const normalized=["102"];for(const[f,row]of rows){const q=row[0].find(p=>!scope.frames[f].before_o.includes(p));normalized.push([f,q,row[1],...row[2]].join(" "));}
normalized.push("330");for(const v of e.bindings)normalized.push([v.frame,v.index,v.cell,v.token,v.reply].join(" "));
normalized.push("102");for(const v of e.row_witnesses)normalized.push([v.token,v.frame,v.index,v.cell].join(" "));
files[OUT+"/source.txt"]=normalized.join("\n")+"\n";
const data=Object.fromEntries(DATA.map(n=>[OUT+"/"+n,meta(OUT+"/"+n)]));for(const n of DATA)u.ok(u.same(meta(OUT+"/"+n),e.data[n]),"Exact synthetic prepared bytes");
const prepared=merge(initial,data),native=selecting=>({format:"EARLIER-PARENT106-EARLY104-NATIVE-V1",candidate_selection_only:selecting,complete_matching_binding_gate:!selecting,...e.native,
XY_line_automorphism_checked:true,mirrored_actual_matching_checks:selecting?0:432,mirrored_matching_gate_complete:!selecting,
all_initial_X7_nonwinning:true,all_selected_X_nonwinning:true,saved_candidate_selector_used:false,bindings:e.bindings,row_witnesses:e.row_witnesses});
const selection={format:"EARLIER-PARENT106-EARLY104-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope,initial_inputs:initial,raw_candidate_rows:102,locally_checked_rows:102,native_selection:native(true),saved_candidate_selector_used:false,candidate_validity_inherited:false};
put("selection.json",selection);put("assembly.json",{...selection,data,retained_supports:102,selected_bindings:330,all_selected_leaves_have_candidates:true});
const independent={scope,statistics:stats,forced_bindings:[[0,26,30,[90]]],
all_initial_X7_nonwinning:true,all_selected_leaf_X_nonwinning:true,special_forced_reply:30,actual_two_endpoint_counter:true};
put("native.json",{format:"EARLIER-PARENT106-EARLY104-NATIVE-RECEIPT-V1",scope,native:native(false),independent_Python:independent,proof_inputs:prepared});
const CACHE="authenticated_cache_inside_bounded_phases";
put("certificates.json",{format:"EARLIER-PARENT106-EARLY104-CERTIFICATES-COMPLETE-V1",scope,...e.public,candidate_validity_inherited:false,saved_candidate_selector_used:false,virtual_policies_stop_at_O_wins:false,runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,proof_inputs:prepared});
const lines=[],lineKeys=new Set(),BOARD=Array.from({length:125},(_,i)=>i),sort=x=>[...new Set(x)].sort((a,b)=>a-b);
for(const dx of [-1,0,1])for(const dy of [-1,0,1])for(const dz of [-1,0,1]){
const delta=[dx,dy,dz];if(delta.find(x=>x)!==1)continue;
for(const p of BOARD){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5];if(xyz.some((v,j)=>v+4*delta[j]<0||v+4*delta[j]>=5))continue;
const edge=Array.from({length:5},(_,k)=>25*(xyz[0]+k*dx)+5*(xyz[1]+k*dy)+xyz[2]+k*dz),key=sort(edge).join(",");
if(!lineKeys.has(key)){lineKeys.add(key);lines.push(edge);}}}
u.ok(lines.length===109,"Synthetic board geometry");
const won=x=>lines.some(line=>line.every(p=>x.includes(p))),X=sort([...scope.x6,90]),O=sort([...scope.before_o5,scope.reply_O6,30]);
let seed=0x106104;function random(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function draw(x,o){const free=BOARD.filter(p=>!x.includes(p)&&!o.includes(p)),need=63-x.length;
for(let attempt=0;attempt<50000;attempt++){const trial=free.slice();for(let i=trial.length-1;i>0;i--){const j=random(i+1),v=trial[i];trial[i]=trial[j];trial[j]=v;}const xx=sort([...x,...trial.slice(0,need)]),oo=sort([...o,...trial.slice(need)]);if(!won(xx)&&!won(oo))return[xx,oo];}
throw Error("Synthetic terminal DRAW construction cap");}
function win(x,o){
const choices=lines.filter(line=>line.every(p=>!x.includes(p))).map(line=>sort([...o,...line])).sort((a,b)=>a.length-b.length||a.join(",").localeCompare(b.join(",")));
for(const oo of choices){const n=oo.length-7,xx=x.slice();if(n<2||n>55)continue;
for(const p of BOARD){if(xx.length===7+n)break;if(!xx.includes(p)&&!oo.includes(p)&&!won([...xx,p]))xx.push(p);}
if(xx.length===7+n&&!won(xx)&&won(oo))return[sort(xx),oo];}
throw Error("Synthetic terminal OWIN construction");}
const pure=e.runtime.pure_fixture_domains.map((v,i)=>({...v,virtual_result:"DRAW",ordinary_result:options.allDrawRows||i%2?"DRAW":"OWIN",
ordinary_steps:options.allDrawRows||i%2?v.virtual_steps:2,virtual_steps_after_actual_terminal:options.allDrawRows||i%2?0:v.virtual_steps-2}));
if(options.allDrawRows){pure[0].ordinary_result="OWIN";pure[0].ordinary_steps=2;pure[0].virtual_steps_after_actual_terminal=pure[0].virtual_steps-2;}
const ordinary=e.runtime.initial_counter_records.map((r,i)=>{
const[first,branch,q]=r,isDraw=options.drawFixture===i,[x,o]=isDraw?draw(sort([...X,first]),sort([...O,q])):win(sort([...X,first]),sort([...O,q]));
return{initial_X8:first,ordinary_steps:x.length-7,result:isDraw?"DRAW":"OWIN",max_consecutive_equal_previews:branch==="equal"?1:0,finite_book_adoptions:first===32||first===34?1:0,final_x:x,final_o:o};});
const kinds=[...new Set([...pure.map(v=>v.ordinary_result),...ordinary.map(v=>v.result)])].sort();
const xy=p=>25*((p/5|0)%5)+5*(p/25|0)+p%5;
const {ordinary_fixture_initial_cells,ordinary_fixture_step_bound,...mirrorExpected}=e.runtime.mirrored;
const mirrored={...mirrorExpected,ordinary_counter_fixtures:ordinary.map(v=>({...v,initial_X8:xy(v.initial_X8),final_x:sort(v.final_x.map(xy)),final_o:sort(v.final_o.map(xy))})),ordinary_fixture_sha256:u.sha(u.bytes("synthetic mirrored ordinary fullplays"))};
const rr={format:"EARLIER-PARENT106-EARLY104-RUNTIME-COMPLETE-V1",scope,statistics:stats,runtime_H6_starts:2,runtime_H7_interfaces:226,runtime_initial_counter_interfaces:222,
canonical_H6_starts:1,canonical_H7_interfaces:113,canonical_initial_counter_interfaces:111,initial_counter_case_scope:"canonical_root",mirrored,
initial_counter_cases:e.runtime.initial_counter_cases,initial_unequal_safeNext_checks:4400,pending_counter_callbacks:4360,pending_actual_OWIN:4320,pending_pure_handoffs:40,initial_opaque_adoptions:42,
initial_H7_records:e.runtime.initial_H7_records,initial_counter_records:e.runtime.initial_counter_records,initial_H7_sha256:e.runtime.initial_H7_sha256,initial_counter_sha256:e.runtime.initial_counter_sha256,safeNext_sha256:e.runtime.safeNext_sha256,pending_callbacks_sha256:e.runtime.pending_callbacks_sha256,
pure_full_board_fixtures:pure,pure_fixture_steps:5578,pure_fixture_sha256:u.sha(u.bytes("synthetic pure fullplays")),ordinary_counter_fixtures:ordinary,ordinary_fixture_sha256:u.sha(u.bytes("synthetic ordinary fullplays")),ordinary_terminal_kinds:kinds,
actual_free_cell_rank_checked:true,max_start_remaining:113,rank_semantics:"actual_free_cells",virtual_O_wins_do_not_stop:true,all_initial_interfaces_replayed:true,opaque_descendant_identity_preserved:true,
XY_projection_checked:true,mirrored_initial_interfaces_replayed:true,mirrored_ordinary_fullplays_checked:true,
runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,loaded_repository_python:Object.keys(prepared).filter(n=>n.endsWith(".py")).sort(),proof_inputs:prepared};
put("runtime.json",rr);
put("guards.json",{format:"EARLIER-PARENT106-EARLY104-GUARDS-COMPLETE-V1",scope,...e.guards,runtime_restored_after_nested_exception:true,issued_state_mutations_rejected:true,opaque_descendant_identity_preserved:true,full_virtual_pass_guard_checked:true,ordinary_X_before_O_checked:true,ordinary_terminal_stops:true,proof_inputs:prepared});
const receiptInputs=merge(prepared,Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])));
const flags=["all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh","ordinary_X_before_O_checked","virtual_O_wins_do_not_stop","equal_preview_invariant_checked","unequal_preview_safeNext_checked","full_virtual_pass_guard_checked","all_initial_interfaces_replayed","actual_free_cell_rank_checked","opaque_descendant_identity_preserved","issued_state_mutations_rejected","runtime_restored_after_nested_exception","ordinary_terminal_stops","XY_projection_checked","mirrored_native_matchings_fresh","mirrored_certificates_fresh","mirrored_initial_interfaces_replayed","mirrored_ordinary_fullplays_checked","mirrored_issued_state_guards_checked"];
const transcripts=["initial_H7_sha256","initial_counter_sha256","safeNext_sha256","pending_callbacks_sha256","pure_fixture_sha256","ordinary_fixture_sha256"];
put("verified.json",{format:"EARLIER-PARENT106-EARLY104-COMPLETE-V1",complete_source:true,complete_local_H6_controller:true,scope,statistics:stats,runtime_H6_starts:2,runtime_H7_interfaces:226,runtime_initial_counter_interfaces:222,
canonical_H6_starts:1,canonical_H7_interfaces:113,canonical_initial_counter_interfaces:111,initial_counter_case_scope:"canonical_root",mirrored,
initial_counter_cases:rr.initial_counter_cases,initial_unequal_safeNext_checks:4400,pending_counter_callbacks:4360,pending_actual_OWIN:4320,pending_pure_handoffs:40,pure_bindings:330,mirrored_pure_bindings:330,mirrored_actual_certificate_checks:432,mirrored_planar_local_games:510,mirrored_binding_sha256:e.public.mirrored_binding_sha256,mirrored_row_witness_sha256:e.public.mirrored_row_witness_sha256,selected_supports:102,used_supports:102,planar_local_games:510,rank_semantics:"actual_free_cells",max_start_remaining:113,
pure_full_board_fixtures:pure,ordinary_counter_fixtures:ordinary,ordinary_terminal_kinds:kinds,pure_fixture_steps:5578,binding_sha256:e.public.binding_sha256,row_witness_sha256:e.public.row_witness_sha256,
...Object.fromEntries(transcripts.map(k=>[k,rr[k]])),...Object.fromEntries(flags.map(k=>[k,true])),runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,candidate_validity_inherited:false,saved_candidate_selector_used:false,
whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,theorem_semantics:"CounterDefenseGeneral.two_endpoint_nonloss_of_books",concrete_Lean_LocalBooks_generated_by_this_gate:false,proof_inputs:receiptInputs});
files[P+"/complete.json"]=u.encoded({format:"EARLIER-PARENT106-EARLY104-DEFAULT-V1",root:OUT,authority:A,verified:meta(OUT+"/verified.json")});
const defaults=merge(receiptInputs,{[OUT+"/verified.json"]:meta(OUT+"/verified.json"),[P+"/complete.json"]:meta(P+"/complete.json")});
put("default_contract.json",{format:"EARLIER-PARENT106-EARLY104-DEFAULT-CONTRACT-V1",scope,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,rank_semantics:"actual_free_cells",max_start_remaining:113,counter_and_direct_branches_checked:true,mirrored_counter_and_direct_branches_checked:true,XY_projection_checked:true,supported_H6_roots:2,proof_inputs:defaults});
put("performance.json",{seconds:0.1,rss_kib:65536,fresh_no_argument_default_passed:true,fresh_explicit_constructor_passed:true,proof_inputs:41,default_proof_inputs:43});
put("termination_preflight.json",{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
const cwd="/synthetic/parent106/",python="/usr/bin/python3",phases=PHASES.map(name=>{
const argv=[python,"-B","-u",cwd+P+"/"+(name==="assemble"?"assemble.py":"verify.py"),"--authority-sha256",A.sha256,"--output",cwd+OUT,...(name==="assemble"?[]:["--phase",name])];
files[OUT+"/"+name+".log"]=options.emptyLogs?"":u.encoded({phase:name,synthetic_metadata_only:true});
return{name,argv,limit_seconds:name==="runtime"?1830:630,returncode:0,seconds:0.01,log:meta(OUT+"/"+name+".log")};});
put("driver_report.json",{format:"EARLIER-PARENT106-EARLY104-DRIVER-V1",scope,complete_source:true,complete_local_H6_controller:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
phases,artifact_downloads:0,candidate_validity_inherited:false,failed:false,seconds:1,all_managed_children_stopped_before_export:true,unreaped_children:[]});
return{files,refs,observed:{...S,job_status:"completed",job_conclusion:"success"},synthetic_only:true,source_or_native_execution:false};
}

function packParent106Fixture(fixture,u,options){
"use strict";options=options||{};const M=1048576,TAG="EARLIER_PARENT106_EARLY104_DURABLE",a=u.parse(fixture.refs.authority),launch=u.parse(fixture.refs.source_binding),P=a.prefix,OUT=launch.output,S=launch.source,complete=options.complete!==false,objects={},records={},filePins={},rawPartPins={};let total=0,partInflations=0,maxPart=0;
function gzip(raw){
 const blocks=Math.max(1,Math.ceil(raw.length/65535)),out=new Uint8Array(raw.length+18+5*blocks);out.set([31,139,8,0,0,0,0,0,0,255]);let p=10,at=0;
 for(let i=0;i<blocks;i++){const size=Math.min(65535,raw.length-at);out[p++]=i===blocks-1?1:0;out[p++]=size&255;out[p++]=size>>>8;out[p++]=(~size)&255;out[p++]=((~size)>>>8)&255;out.set(raw.subarray(at,at+size),p);p+=size;at+=size;}
 let crc=0xffffffff;for(const b of raw){crc^=b;for(let i=0;i<8;i++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 for(let i=0;i<4;i++){out[p+i]=(crc>>>(8*i))&255;out[p+4+i]=(raw.length>>>(8*i))&255;}return out;
}
function envelope(kind,raw,extra){
 const pin=u.rawMeta(raw),b64=u.b64encode(raw),header={format:"EARLIER-PARENT106-EARLY104-DURABLE-LOG-V1",kind,...pin,chunks:Math.ceil(b64.length/4096),...extra};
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
const m={format:"EARLIER-PARENT106-EARLY104-DURABLE-RESTORE-V1",authority:u.rawMeta(u.bytes(fixture.refs.authority)),source_run:String(S.run_id),source_attempt:String(S.run_attempt),source_head:S.head_sha,output:OUT,scope:a.scope,complete_source:complete,complete_local_H6_controller:complete,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,validation_error:complete?null:"Synthetic incomplete producer",raw_file_count:Object.keys(records).length,total_raw_bytes:total,objects:Object.keys(objects).length,files:records,limits:{max_files:32,max_file_bytes:4*M,max_raw_bytes:16*M,max_objects:64,max_gzip_bytes:4*M,max_stdout_bytes:8*M},artifact_required_for_restoration:false,restore_recipe:{module:P+"/delivery.py",module_pin:u.pin(a.code[P+"/delivery.py"]),mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},emission:{gzip_bytes:gzipBytes,object_stdout_bytes:objectBytes,manifest_stdout_bytes:0,total_application_stdout_bytes:0}};
const extra={complete_source:complete,raw_files:m.raw_file_count};let rawText,e;
for(let n=0;n<8;n++){rawText=u.encoded(m);e=envelope("manifest",u.bytes(rawText),extra);if(e.framedBytes===m.emission.manifest_stdout_bytes)break;m.emission.manifest_stdout_bytes=e.framedBytes;m.emission.total_application_stdout_bytes=objectBytes+e.framedBytes;}
u.ok(e.framedBytes===m.emission.manifest_stdout_bytes,"Synthetic framing fixed point");
const log=Object.values(objects).map(o=>o.log).join("")+e.log,transport={format:"EARLIER-PARENT106-EARLY104-STREAMED-FILES-V1",manifest:{pin:e.pin,rawText,value:m,framedBytes:e.framedBytes},filePins,captured:{...fixture.files},binaryBase64:{},binarySummaries:{},missingFiles:[],allFilesHashChecked:true,hasManifest:true,source:S,sourceBinding:u.rawMeta(u.bytes(fixture.refs.source_binding)),sourceJobSuccess:fixture.observed.job_status==="completed"&&fixture.observed.job_conclusion==="success",manifestClaimsComplete:complete,unreferencedObjects:[],original_log:u.rawMeta(u.bytes(log)),objectSummary:{unique_objects:Object.keys(objects).length,raw_objects_checked:Object.keys(objects).length,unique_gzip_bytes:gzipBytes,raw_part_pins:rawPartPins,part_inflations:partInflations,maximum_raw_part_bytes:maxPart,verified_raw_file_bytes:total,captured_metadata_bytes:total,captured_binary_bytes:0},sourceCompletionAccepted:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:[]};
return{transport,log,manifest:m,objects,synthetic_only:true};
}
