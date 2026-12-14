function makeExceptional6Fixture(refs,u,options){
"use strict";options=options||{};
const a=u.parse(refs.authority),e=u.parse(refs.expected_data),candidate=u.parse(refs.candidates),binding=u.parse(refs.source_binding),S=binding.source,P=a.prefix,OUT=binding.output,A=u.rawMeta(u.bytes(refs.authority)),files={};
const pin=raw=>u.rawMeta(u.bytes(raw)),meta=n=>pin(files[n]),merge=(...m)=>Object.assign({},...m),put=(n,v)=>files[OUT+"/"+n]=u.encoded(v);
const scope=a.scope,stats=a.statistics,initial=e.initial_inputs,rows=candidate.frames.flatMap((f,i)=>f.supports.map(row=>[i,row])),PHASES=e.phases,DATA=["source.json","index.json","policies.jsonl","source.txt"],RESULTS=["native.json","certificates.json","runtime.json","guards.json"];
u.ok(options.prepared_files&&typeof options.native_selection==="string","Frozen fixture preparation inputs required");
for(const name of DATA){const raw=options.prepared_files[name];u.checked(u.bytes(raw),e.prepared_files[name],1<<20);files[OUT+"/"+name]=raw;}
u.checked(u.bytes(options.native_selection),e.native_selection,1<<20);const selected=u.parse(options.native_selection);
u.ok(selected.candidate_selection_only===true&&selected.complete_matching_binding_gate===false&&selected.bindings.length===113&&selected.row_witnesses.length===37,"Exact fixture native selection");
const data=Object.fromEntries(DATA.map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])),prepared=merge(initial,data),native=selecting=>({...selected,candidate_selection_only:selecting,complete_matching_binding_gate:!selecting});
const selection={format:"EXCEPTIONAL-H5-ADAPTIVE6-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope,initial_inputs:initial,raw_candidate_rows:37,locally_checked_rows:37,native_selection:native(true),saved_candidate_selector_used:false,candidate_validity_inherited:false};
put("selection.json",selection);put("assembly.json",{...selection,data,retained_supports:37,selected_bindings:113,all_selected_leaves_have_candidates:true});
const counterCensus=scope.counters.flatMap(c=>scope.frames[c.frame].variables.map(p=>[c.root,c.initial_X7,p,p===34?c.forced_reply_O8:34,p===34?"pure":"OWIN",p===34?109:0]));
const independent={scope,statistics:stats,forced_bindings:[],counter_interfaces:counterCensus,all_initial_X7_nonwinning:true,all_counter_X8_nonwinning:true,all_selected_leaf_X_nonwinning:true,literal_H6_prefix_legal:true};
put("native.json",{format:"EXCEPTIONAL-H5-ADAPTIVE6-NATIVE-RECEIPT-V1",scope,native:native(false),independent_Python:independent,proof_inputs:prepared});
const CACHE="authenticated_cache_inside_bounded_phases",digest=rows=>u.sha(u.bytes(rows.map(u.encoded).join("")));
const witnessRecords=selected.row_witnesses.map(w=>[w.token,w.frame,w.index,w.cell,rows[w.token-1][1][0].find(p=>!scope.frames[w.frame].before_o.includes(p))]);
const direct=scope.roots.map((_,f)=>Object.fromEntries(selected.bindings.filter(v=>v.frame===f).map(v=>[v.cell,v]))),initialRecords=scope.roots.flatMap((_,f)=>scope.frames[f].variables.map(p=>scope.counters.some(c=>c.root===f&&c.initial_X7===p)?[f,p,32,"pending",111,0]:[f,p,direct[f][p].reply,"single",111,direct[f][p].token]));
const counterRecords=scope.counters.flatMap((c,i)=>scope.frames[c.frame].variables.map(p=>[c.root,c.initial_X7,p,p===34?c.forced_reply_O8:34,p===34?"single":"OWIN",p===34?109:0,p===34?32+i:0]));
put("certificates.json",{format:"EXCEPTIONAL-H5-ADAPTIVE6-CERTIFICATES-COMPLETE-V1",scope,...e.public,row_witness_records:witnessRecords,candidate_validity_inherited:false,saved_candidate_selector_used:false,virtual_policies_stop_at_O_wins:false,runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,proof_inputs:prepared});
const lines=[],lineKeys=new Set(),BOARD=Array.from({length:125},(_,i)=>i),sort=x=>[...new Set(x)].sort((a,b)=>a-b);
for(const dx of [-1,0,1])for(const dy of [-1,0,1])for(const dz of [-1,0,1]){
const delta=[dx,dy,dz];if(delta.find(x=>x)!==1)continue;
for(const p of BOARD){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5];if(xyz.some((v,j)=>v+4*delta[j]<0||v+4*delta[j]>=5))continue;
const edge=Array.from({length:5},(_,k)=>25*(xyz[0]+k*dx)+5*(xyz[1]+k*dy)+xyz[2]+k*dz),key=sort(edge).join(",");
if(!lineKeys.has(key)){lineKeys.add(key);lines.push(edge);}}}
u.ok(lines.length===109,"Synthetic board geometry");
const won=x=>lines.some(line=>line.every(p=>x.includes(p)));
let seed=0x400041;function random(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function draw(x,o){const free=BOARD.filter(p=>!x.includes(p)&&!o.includes(p)),need=63-x.length;
for(let attempt=0;attempt<50000;attempt++){const trial=free.slice();for(let i=trial.length-1;i>0;i--){const j=random(i+1),v=trial[i];trial[i]=trial[j];trial[j]=v;}const xx=sort([...x,...trial.slice(0,need)]),oo=sort([...o,...trial.slice(need)]);if(!won(xx)&&!won(oo))return[xx,oo];}
throw Error("Synthetic terminal DRAW construction cap");}
function win(x,o){
const choices=lines.filter(line=>line.every(p=>!x.includes(p))).map(line=>sort([...o,...line])).sort((a,b)=>a.length-b.length||a.join(",").localeCompare(b.join(",")));
for(const oo of choices){const n=oo.length-6,xx=x.slice();if(n<2||n>56)continue;
for(const p of BOARD){if(xx.length===6+n)break;if(!xx.includes(p)&&!oo.includes(p)&&!won([...xx,p]))xx.push(p);}
if(xx.length===6+n&&!won(xx)&&won(oo))return[sort(xx),oo];}
throw Error("Synthetic terminal OWIN construction");}
const pure=selected.row_witnesses.map((v,i)=>{const bound=v.frame<1?56:55,isDraw=options.allDrawRows||i%2;return{...v,virtual_steps:bound,virtual_result:"DRAW",ordinary_result:isDraw?"DRAW":"OWIN",ordinary_steps:isDraw?bound:2,virtual_steps_after_actual_terminal:isDraw?0:bound-2};});
if(options.allDrawRows){pure[0].ordinary_result="OWIN";pure[0].ordinary_steps=2;pure[0].virtual_steps_after_actual_terminal=54;}
const scenarios=scope.roots.flatMap((_,f)=>[...scope.frames[f].variables.filter(p=>!scope.counters.some(c=>c.root===f&&c.initial_X7===p)).map(p=>[f,p,null]),...scope.counters.filter(c=>c.root===f).flatMap(c=>scope.frames[c.frame].variables.map(p=>[f,c.initial_X7,p]))]);
const ordinary=scenarios.map(([root,first,second],i)=>{
const X=scope.frames[root].base_x,O=scope.frames[root].before_o;
if(second!==null&&second!==34)return{frame:root,initial_X7:first,initial_X8:second,ordinary_steps:2,result:"OWIN",final_x:sort([...X,first,second]),final_o:sort([...O,32,34])};
const xx=sort([...X,first,...(second===null?[]:[second])]),oo=sort([...O,...(second===null?[direct[root][first].reply]:[32,scope.counters.find(c=>c.root===root&&c.initial_X7===first).forced_reply_O8])]),isDraw=options.drawFixture===i||(Array.isArray(options.drawFixtures)&&options.drawFixtures.includes(i)),[x,o]=isDraw?draw(xx,oo):win(xx,oo);
return{frame:root,initial_X7:first,initial_X8:second,ordinary_steps:x.length-6,result:isDraw?"DRAW":"OWIN",final_x:x,final_o:o};});
const kinds=[...new Set([...pure.map(v=>v.ordinary_result),...ordinary.map(v=>v.result)])].sort();
const syntheticDigest=(name,values)=>u.sha(u.bytes("SYNTHETIC METADATA ONLY "+name+"\n"+u.encoded(values)));
const rr={format:"EXCEPTIONAL-H5-ADAPTIVE6-RUNTIME-COMPLETE-V1",scope,statistics:stats,runtime_H6_starts:1,runtime_H7_interfaces:113,runtime_counter_H8_interfaces:666,
initial_H7_records:initialRecords,initial_H7_sha256:digest(initialRecords),counter_H8_records:counterRecords,counter_H8_sha256:digest(counterRecords),
pure_full_board_fixtures:pure,pure_fixture_steps:2066,pure_fixture_sha256:syntheticDigest("pure fullplays",pure),ordinary_root_fixtures:ordinary,ordinary_root_fixture_count:773,ordinary_fixture_sha256:syntheticDigest("ordinary fullplays",ordinary),ordinary_fixture_steps:ordinary.reduce((n,v)=>n+v.ordinary_steps,0),ordinary_terminal_kinds:kinds,pure_policy_aliases_checked:37,
actual_free_cell_rank_checked:true,max_start_remaining:113,rank_semantics:"actual_free_cells",virtual_O_wins_do_not_stop:true,all_initial_interfaces_replayed:true,literal_H6_start_checked:true,all_counter_H8_interfaces_replayed:true,forced_handoff_identity_preserved:true,actual_counter_OWIN_checked:true,opaque_descendant_identity_preserved:true,
runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,loaded_repository_python:Object.keys(prepared).filter(n=>n.endsWith(".py")).sort(),proof_inputs:prepared};
put("runtime.json",rr);
put("guards.json",{format:"EXCEPTIONAL-H5-ADAPTIVE6-GUARDS-COMPLETE-V1",scope,...e.guards,synthetic_transition_guards_are_not_certificate_premises:true,runtime_restored_after_nested_exception:true,issued_state_mutations_rejected:true,opaque_descendant_identity_preserved:true,ordinary_X_before_O_checked:true,ordinary_terminal_stops:true,literal_H6_start_checked:true,forced_handoff_identity_preserved:true,actual_counter_OWIN_checked:true,failed_constructor_probe_disposal_checked:true,proof_inputs:prepared});
const receiptInputs=merge(prepared,Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])));
const flags=e.complete_flags,transcripts=["initial_H7_sha256","counter_H8_sha256","pure_fixture_sha256","ordinary_fixture_sha256"];
put("verified.json",{format:"EXCEPTIONAL-H5-ADAPTIVE6-COMPLETE-V1",complete_source:true,complete_local_H6_controller:true,scope,statistics:stats,runtime_H6_starts:1,runtime_H7_interfaces:113,runtime_counter_H8_interfaces:666,ordinary_root_fixture_count:773,
pure_bindings:113,selected_supports:37,used_supports:37,planar_local_games:185,rank_semantics:"actual_free_cells",max_start_remaining:113,
pure_full_board_fixtures:pure,ordinary_root_fixtures:ordinary,ordinary_fixture_steps:rr.ordinary_fixture_steps,ordinary_terminal_kinds:kinds,pure_fixture_steps:2066,binding_sha256:e.public.binding_sha256,row_witness_sha256:e.public.row_witness_sha256,
...Object.fromEntries(transcripts.map(k=>[k,rr[k]])),...Object.fromEntries(flags.map(k=>[k,true])),runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,candidate_validity_inherited:false,saved_candidate_selector_used:false,
whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,controller_semantics:"canonical_H5_91_X6_109_book_with107_direct_pure_children_and_six_single_hole_counters",concrete_Lean_LocalBooks_generated_by_this_gate:false,proof_inputs:receiptInputs});
files[P+"/complete.json"]=u.encoded({format:"EXCEPTIONAL-H5-ADAPTIVE6-DEFAULT-V1",root:OUT,authority:A,verified:meta(OUT+"/verified.json")});
const defaults=merge(receiptInputs,{[OUT+"/verified.json"]:meta(OUT+"/verified.json"),[P+"/complete.json"]:meta(P+"/complete.json")});
put("default_contract.json",{format:"EXCEPTIONAL-H5-ADAPTIVE6-DEFAULT-CONTRACT-V1",scope,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,rank_semantics:"actual_free_cells",max_start_remaining:113,literal_H6_start_checked:true,all_direct_and_counter_branches_checked:true,forced_handoff_identity_preserved:true,actual_counter_OWIN_checked:true,aggregate_reduction_without_live_family:true,phase_envelopes_released_after_validation:true,failed_constructor_probe_disposal_checked:true,proof_inputs:defaults});
put("performance.json",{seconds:0.1,rss_kib:65536,fresh_no_argument_default_passed:true,fresh_explicit_constructor_passed:true,proof_inputs:41,default_proof_inputs:43});
put("termination_preflight.json",{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
const cwd="/synthetic/exceptional6/",python="/usr/bin/python3",phases=PHASES.map(name=>{
const argv=[python,"-B","-u",cwd+P+"/"+(name==="assemble"?"assemble.py":"verify.py"),"--authority-sha256",A.sha256,"--output",cwd+OUT,...(name==="assemble"?[]:["--phase",name])];
files[OUT+"/"+name+".log"]=options.emptyLogs?"":u.encoded({phase:name,synthetic_metadata_only:true});
return{name,argv,limit_seconds:name==="runtime"?1830:630,returncode:0,seconds:0.01,log:meta(OUT+"/"+name+".log")};});
put("driver_report.json",{format:"EXCEPTIONAL-H5-ADAPTIVE6-DRIVER-V1",scope,complete_source:true,complete_local_H6_controller:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
phases,artifact_downloads:0,candidate_validity_inherited:false,failed:false,seconds:1,all_managed_children_stopped_before_export:true,unreaped_children:[]});
u.ok(Object.keys(files).length===22,"Exact22 synthetic exports");
return{files,refs,observed:{...S,job_status:"completed",job_conclusion:"success"},synthetic_only:true,source_or_native_execution:false};
}

function packExceptional6Fixture(fixture,u,options){
"use strict";options=options||{};const M=1048576,TAG="EXCEPTIONAL_H5_ADAPTIVE6_DURABLE",a=u.parse(fixture.refs.authority),launch=u.parse(fixture.refs.source_binding),P=a.prefix,OUT=launch.output,S=launch.source,complete=options.complete!==false,objects={},records={},filePins={},rawPartPins={};let total=0,partInflations=0,maxPart=0;
function gzip(raw){
 if(options.gzip)return options.gzip(raw);
 const blocks=Math.max(1,Math.ceil(raw.length/65535)),out=new Uint8Array(raw.length+18+5*blocks);out.set([31,139,8,0,0,0,0,0,0,255]);let p=10,at=0;
 for(let i=0;i<blocks;i++){const size=Math.min(65535,raw.length-at);out[p++]=i===blocks-1?1:0;out[p++]=size&255;out[p++]=size>>>8;out[p++]=(~size)&255;out[p++]=((~size)>>>8)&255;out.set(raw.subarray(at,at+size),p);p+=size;at+=size;}
 let crc=0xffffffff;for(const b of raw){crc^=b;for(let i=0;i<8;i++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 for(let i=0;i<4;i++){out[p+i]=(crc>>>(8*i))&255;out[p+4+i]=(raw.length>>>(8*i))&255;}return out;
}
function envelope(kind,raw,extra){
 const pin=u.rawMeta(raw),b64=u.b64encode(raw),header={format:"EXCEPTIONAL-H5-ADAPTIVE6-DURABLE-LOG-V1",kind,...pin,chunks:Math.ceil(b64.length/4096),...extra};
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
const m={format:"EXCEPTIONAL-H5-ADAPTIVE6-DURABLE-RESTORE-V1",authority:u.rawMeta(u.bytes(fixture.refs.authority)),source_run:String(S.run_id),source_attempt:String(S.run_attempt),source_head:S.head_sha,output:OUT,scope:a.scope,complete_source:complete,complete_local_H6_controller:complete,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,validation_error:complete?null:"Synthetic incomplete producer",raw_file_count:Object.keys(records).length,total_raw_bytes:total,objects:Object.keys(objects).length,files:records,limits:{max_files:32,max_file_bytes:4*M,max_raw_bytes:16*M,max_objects:64,max_gzip_bytes:4*M,max_stdout_bytes:8*M},artifact_required_for_restoration:false,restore_recipe:{module:P+"/delivery.py",module_pin:u.pin(a.code[P+"/delivery.py"]),mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},emission:{gzip_bytes:gzipBytes,object_stdout_bytes:objectBytes,manifest_stdout_bytes:0,total_application_stdout_bytes:0}};
const extra={complete_source:complete,raw_files:m.raw_file_count};let rawText,e;
for(let n=0;n<8;n++){rawText=u.encoded(m);e=envelope("manifest",u.bytes(rawText),extra);if(e.framedBytes===m.emission.manifest_stdout_bytes)break;m.emission.manifest_stdout_bytes=e.framedBytes;m.emission.total_application_stdout_bytes=objectBytes+e.framedBytes;}
u.ok(e.framedBytes===m.emission.manifest_stdout_bytes,"Synthetic framing fixed point");
const log=Object.values(objects).map(o=>o.log).join("")+e.log,transport={format:"EXCEPTIONAL-H5-ADAPTIVE6-STREAMED-FILES-V1",manifest:{pin:e.pin,rawText,value:m,framedBytes:e.framedBytes},filePins,captured:{...fixture.files},binaryBase64:{},binarySummaries:{},missingFiles:[],allFilesHashChecked:true,hasManifest:true,source:S,sourceBinding:u.rawMeta(u.bytes(fixture.refs.source_binding)),sourceJobSuccess:fixture.observed.job_status==="completed"&&fixture.observed.job_conclusion==="success",manifestClaimsComplete:complete,unreferencedObjects:[],original_log:u.rawMeta(u.bytes(log)),objectSummary:{unique_objects:Object.keys(objects).length,raw_objects_checked:Object.keys(objects).length,unique_gzip_bytes:gzipBytes,raw_part_pins:rawPartPins,part_inflations:partInflations,maximum_raw_part_bytes:maxPart,verified_raw_file_bytes:total,captured_metadata_bytes:total,captured_binary_bytes:0},sourceCompletionAccepted:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:[]};
return{transport,log,manifest:m,objects,synthetic_only:true};
}
