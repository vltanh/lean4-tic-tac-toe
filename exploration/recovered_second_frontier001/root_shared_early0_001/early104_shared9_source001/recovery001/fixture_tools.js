function makeShared9Fixture(refs,u,options){
"use strict";options=options||{};
const a=u.parse(refs.authority),e=u.parse(refs.expected_data),candidate=u.parse(refs.candidates),binding=u.parse(refs.source_binding),S=binding.source,P=a.prefix,OUT=binding.output,A=u.rawMeta(u.bytes(refs.authority)),files={};
const pin=raw=>u.rawMeta(u.bytes(raw)),meta=n=>pin(files[n]),part=p=>({bytes:p.bytes,sha256:p.sha256}),merge=(...m)=>Object.assign({},...m),put=(n,v)=>files[OUT+"/"+n]=u.encoded(v),copy=v=>u.parse(u.encoded(v));
const scope=a.scope,stats=a.statistics,initial=e.initial_inputs,rows=candidate.frames.flatMap((f,i)=>f.supports.map(row=>[i,row])),PHASES=e.phase_names,DATA=["source.json","index.json","policies.jsonl","source.txt"],RESULTS=["native.json",...Array.from({length:5},(_,i)=>"certificates"+String(i).padStart(3,"0")+".json"),...Array.from({length:9},(_,i)=>"runtime"+String(i).padStart(3,"0")+".json"),"guards.json"];
u.ok(rows.length===540&&PHASES.length===18&&RESULTS.length===16,"Exact synthetic Shared9 scope");
let policies="",records=[],offset=0;
for(let i=0;i<rows.length;i++){const raw=u.encoded(rows[i]),p=pin(raw);records.push({token:i+1,frame:rows[i][0],offset,...p});policies+=raw;offset+=p.bytes;}
put("source.json",{format:"EARLY104-SHARED9-DATA-V1",candidate_only:true,complete_source:false,scope,proof_inputs:initial,statistics:stats});
files[OUT+"/policies.jsonl"]=policies;
put("index.json",{format:"EARLY104-SHARED9-INDEX-V1",candidate_only:true,complete_source:false,scope,policies:pin(policies),rows:records,bindings:e.native_select.bindings,row_witnesses:e.native_select.row_witnesses});
const normalized=[String(rows.length)];for(const[f,row]of rows){const qs=row[0].filter(p=>!scope.frames[f].before_o.includes(p));u.ok(qs.length===1,"One synthetic row reply");normalized.push([f,qs[0],row[1],...row[2]].join(" "));}
normalized.push(String(e.native_select.bindings.length));for(const v of e.native_select.bindings)normalized.push([v.frame,v.index,...v.cells,v.token,v.reply].join(" "));
normalized.push(String(e.native_select.row_witnesses.length));for(const v of e.native_select.row_witnesses)normalized.push([v.token,v.frame,v.index,...v.cells].join(" "));
files[OUT+"/source.txt"]=normalized.join("\n")+"\n";
const data=Object.fromEntries(DATA.map(n=>[OUT+"/"+n,meta(OUT+"/"+n)]));for(const n of DATA)u.ok(u.same(meta(OUT+"/"+n),part(e.data[n])),"Exact synthetic prepared bytes "+n);
const prepared=merge(initial,data);u.ok(Object.keys(prepared).length===37,"Synthetic prepared closure");
const selection={format:"EARLY104-SHARED9-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope,initial_inputs:initial,raw_candidate_rows:540,locally_checked_rows:540,native_selection:e.native_select,saved_candidate_selector_used:false,candidate_validity_inherited:false};
put("selection.json",selection);put("assembly.json",{...selection,data,retained_supports:540,selected_bindings:2862,all_selected_leaves_have_candidates:true});
put("native.json",{format:"EARLY104-SHARED9-NATIVE-RECEIPT-V1",scope,native:e.native_check,independent_Python:e.census,proof_inputs:prepared});
const CACHE="authenticated_cache_inside_bounded_phases",publicSummaries=[],runtimeSummaries=[],familySummaries=[],allKinds=new Set(),pureCounts={},ordinaryCounts={};
for(const cc of e.public_batches){put("certificates"+String(cc.batch_id).padStart(3,"0")+".json",{format:"EARLY104-SHARED9-CERTIFICATES-BATCH-V1",scope,...cc,mirrored_certificates_fresh:true,candidate_validity_inherited:false,saved_candidate_selector_used:false,virtual_policies_stop_at_O_wins:false,runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,proof_inputs:prepared});publicSummaries.push(Object.fromEntries(["batch_id","fresh_rows","selected_bindings","row_witness_sha256","binding_sha256","mirrored_row_witness_sha256","mirrored_binding_sha256"].map(k=>[k,cc[k]])));}
const lines=[],lineKeys=new Set(),BOARD=Array.from({length:125},(_,i)=>i),sort=x=>[...new Set(x)].sort((a,b)=>a-b);
for(const dx of [-1,0,1])for(const dy of [-1,0,1])for(const dz of [-1,0,1]){
const delta=[dx,dy,dz];if(delta.find(x=>x)!==1)continue;
for(const p of BOARD){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5];if(xyz.some((v,j)=>v+4*delta[j]<0||v+4*delta[j]>=5))continue;
const edge=Array.from({length:5},(_,k)=>25*(xyz[0]+k*dx)+5*(xyz[1]+k*dy)+xyz[2]+k*dz),key=sort(edge).join(",");
if(!lineKeys.has(key)){lineKeys.add(key);lines.push(edge);}}}
u.ok(lines.length===109,"Synthetic board geometry");
const won=x=>lines.some(line=>line.every(p=>x.includes(p))),xy=p=>25*((p/5|0)%5)+5*(p/25|0)+p%5;
let seed=0x900104;function random(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n;}
function draw(x,o){const free=BOARD.filter(p=>!x.includes(p)&&!o.includes(p)),need=63-x.length;
for(let attempt=0;attempt<50000;attempt++){const trial=free.slice();for(let i=trial.length-1;i>0;i--){const j=random(i+1),v=trial[i];trial[i]=trial[j];trial[j]=v;}const xx=sort([...x,...trial.slice(0,need)]),oo=sort([...o,...trial.slice(need)]);if(!won(xx)&&!won(oo))return[xx,oo];}
throw Error("Synthetic terminal DRAW construction cap");}
function win(x,o){
const choices=lines.filter(line=>line.every(p=>!x.includes(p))).map(line=>sort([...o,...line])).sort((a,b)=>a.length-b.length||a.join(",").localeCompare(b.join(",")));
for(const oo of choices){const n=oo.length-7,xx=x.slice();if(n<2||n>55)continue;
for(const p of BOARD){if(xx.length===7+n)break;if(!xx.includes(p)&&!oo.includes(p)&&!won([...xx,p]))xx.push(p);}
if(xx.length===7+n&&!won(xx)&&won(oo))return[sort(xx),oo];}
throw Error("Synthetic terminal OWIN construction");}
const transcriptKeys=["initial_H7_sha256","initial_counter_sha256","safeNext_sha256","pending_callbacks_sha256","pure_fixture_sha256","ordinary_fixture_sha256"];
const syntheticHash=(kind,value)=>u.sha(u.bytes("SYNTHETIC METADATA ONLY "+kind+"\n"+u.encoded(value)));
for(let j=0;j<9;j++){
 const r=e.runtime_batches[j],value=r.family.family_value,X=sort([...r.family.x6,90]),O=[4,30,31,33,62,91,104];
 const pure=r.pure_fixture_domains.map((v,i)=>({...v,virtual_result:"DRAW",ordinary_result:options.allDrawRows||i%2?"DRAW":"OWIN",ordinary_steps:options.allDrawRows||i%2?v.virtual_steps:2,virtual_steps_after_actual_terminal:options.allDrawRows||i%2?0:v.virtual_steps-2}));
 if(options.allDrawRows&&j===0){pure[0].ordinary_result="OWIN";pure[0].ordinary_steps=2;pure[0].virtual_steps_after_actual_terminal=pure[0].virtual_steps-2;}
 const ordinary=r.ordinary_fixture_starts.map((first,i)=>{
  const isDraw=(options.drawFixture===i&&(options.drawFamily===undefined?j===0:options.drawFamily===value))||(Array.isArray(options.drawFixtures)&&options.drawFixtures.some(v=>v.family_value===value&&v.index===i));
  const[x,o]=isDraw?draw(sort([...X,first.initial_X8]),sort([...O,first.first_reply])):win(sort([...X,first.initial_X8]),sort([...O,first.first_reply]));
  return{initial_X8:first.initial_X8,ordinary_steps:x.length-7,result:isDraw?"DRAW":"OWIN",max_consecutive_equal_previews:first.counter_case==="equal"?1:0,finite_book_adoptions:first.counter_case==="endpoint"?1:0,final_x:x,final_o:o};
 });
 const kinds=[...new Set([...pure.map(v=>v.ordinary_result),...ordinary.map(v=>v.result)])].sort();
 const mirrored={runtime_H6_starts:1,runtime_H7_interfaces:113,runtime_initial_counter_interfaces:111,pending_callbacks:r.pending_counter_callbacks,safeNext_checks:r.initial_unequal_safeNext_checks,
 ordinary_counter_fixtures:ordinary.map(v=>({...v,initial_X8:xy(v.initial_X8),final_x:sort(v.final_x.map(xy)),final_o:sort(v.final_o.map(xy))})),...copy(r.mirrored),ordinary_fixture_sha256:syntheticHash("mirrored ordinary "+value,ordinary),exact_XY_state_projection_checked:true,all_mirrored_actual_X_before_O_checked:true,actual_free_cell_rank_checked:true};
 const rr={format:"EARLY104-SHARED9-RUNTIME-BATCH-V1",scope,statistics:stats,batch_id:j,batch_count:9,family:r.family,runtime_H6_starts:2,runtime_H7_interfaces:226,runtime_initial_counter_interfaces:222,
 canonical_H6_starts:1,canonical_H7_interfaces:113,canonical_initial_counter_interfaces:111,initial_counter_case_scope:"one_canonical_family",mirrored,
 initial_counter_cases:r.initial_counter_cases,initial_unequal_safeNext_checks:r.initial_unequal_safeNext_checks,pending_counter_callbacks:r.pending_counter_callbacks,pending_actual_OWIN:r.pending_actual_OWIN,pending_pure_handoffs:r.pending_pure_handoffs,initial_opaque_adoptions:r.initial_opaque_adoptions,
 initial_H7_records:r.initial_H7_records,initial_counter_records:r.initial_counter_records,initial_H7_sha256:r.initial_H7_sha256,initial_counter_sha256:r.initial_counter_sha256,safeNext_sha256:r.safeNext_sha256,pending_callbacks_sha256:r.pending_callbacks_sha256,
 pure_full_board_fixtures:pure,pure_fixture_steps:r.pure_fixture_steps,pure_fixture_sha256:syntheticHash("pure "+value,pure),ordinary_counter_fixtures:ordinary,ordinary_fixture_sha256:syntheticHash("ordinary "+value,ordinary),ordinary_terminal_kinds:kinds,
 actual_free_cell_rank_checked:true,max_start_remaining:113,rank_semantics:"actual_free_cells",virtual_O_wins_do_not_stop:true,all_initial_interfaces_replayed:true,opaque_descendant_identity_preserved:true,
 XY_projection_checked:true,mirrored_initial_interfaces_replayed:true,mirrored_ordinary_fullplays_checked:true,family_identity_checked:true,
 runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,loaded_repository_python:Object.keys(prepared).filter(n=>n.endsWith(".py")).sort(),proof_inputs:prepared};
 put("runtime"+String(j).padStart(3,"0")+".json",rr);
 for(const k of kinds)allKinds.add(k);
 for(const v of pure)pureCounts[v.ordinary_result]=(pureCounts[v.ordinary_result]||0)+1;
 for(const v of ordinary)ordinaryCounts[v.result]=(ordinaryCounts[v.result]||0)+1;
 familySummaries.push({family_value:value,counter_cases:r.initial_counter_cases,pure_fixtures:pure.length,pure_steps:r.pure_fixture_steps,ordinary_fixtures:111,mirrored_ordinary_fixtures:111});
 runtimeSummaries.push({batch_id:j,family_value:value,...Object.fromEntries(transcriptKeys.map(k=>[k,rr[k]])),mirrored:Object.fromEntries(["initial_H7_sha256","initial_counter_sha256","safeNext_sha256","pending_callbacks_sha256","ordinary_fixture_sha256"].map(k=>[k,mirrored[k]]))});
}
put("guards.json",{format:"EARLY104-SHARED9-GUARDS-COMPLETE-V1",scope,checks:e.guard_names,checks_count:33,mutations_rejected_before_public_access:15,synthetic_transition_guards_are_not_certificate_premises:true,synthetic_full_pass_rank:[3,1,0],runtime_restored_after_nested_exception:true,issued_state_mutations_rejected:true,family_identity_checked:true,opaque_descendant_identity_preserved:true,full_virtual_pass_guard_checked:true,ordinary_X_before_O_checked:true,mirrored_issued_state_guards_checked:true,mirrored_full_pass_rank:[3,1,0],ordinary_terminal_stops:true,proof_inputs:prepared});
const receiptInputs=merge(prepared,Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])));u.ok(Object.keys(receiptInputs).length===53,"Synthetic receipt closure");
put("verified.json",{format:"EARLY104-SHARED9-COMPLETE-V1",complete_source:true,complete_local_H6_controller:true,scope,statistics:stats,
runtime_H6_starts:18,runtime_H7_interfaces:2034,runtime_initial_counter_interfaces:1998,canonical_H6_starts:9,canonical_H7_interfaces:1017,canonical_initial_counter_interfaces:999,initial_counter_case_scope:"all_nine_canonical_roots",
initial_counter_cases:{endpoint:18,equal:558,unequal:423,full_pass:0},initial_unequal_safeNext_checks:46530,pending_counter_callbacks:46107,pending_actual_OWIN:45684,pending_pure_handoffs:423,initial_opaque_adoptions:441,
pure_bindings:2862,family_pure_bindings:2970,selected_supports:540,used_supports:540,planar_local_games:2700,mirrored_pure_bindings:2862,mirrored_actual_certificate_checks:3402,mirrored_planar_local_games:2700,
mirrored:{runtime_H6_starts:9,runtime_H7_interfaces:1017,runtime_initial_counter_interfaces:999,pending_callbacks:46107,safeNext_checks:46530,ordinary_counter_fixture_count:999,actual_free_cell_rank_checked:true,all_mirrored_actual_X_before_O_checked:true,exact_XY_state_projection_checked:true},
pure_full_board_fixture_count:540,ordinary_counter_fixture_count:999,pure_fixture_steps:29536,ordinary_terminal_kinds:[...allKinds].sort(),public_batches:5,runtime_batches:9,
family_runtime_summaries:familySummaries,public_batch_records:publicSummaries,runtime_batch_records:runtimeSummaries,
binding_sha256:e.binding_sha256,row_witness_sha256:e.row_witness_sha256,mirrored_binding_sha256:e.mirrored_binding_sha256,mirrored_row_witness_sha256:e.mirrored_row_witness_sha256,
rank_semantics:"actual_free_cells",max_start_remaining:113,...Object.fromEntries(e.complete_flags.map(k=>[k,true])),
runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,candidate_validity_inherited:false,saved_candidate_selector_used:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
theorem_semantics:"FiveCube.CounterDefense.two_endpoint_nonloss_of_books",concrete_Lean_LocalBooks_generated_by_this_gate:false,proof_inputs:receiptInputs});
files[P+"/complete.json"]=u.encoded({format:"EARLY104-SHARED9-DEFAULT-V1",root:OUT,authority:A,verified:meta(OUT+"/verified.json")});
const defaults=merge(receiptInputs,{[OUT+"/verified.json"]:meta(OUT+"/verified.json"),[P+"/complete.json"]:meta(P+"/complete.json")});u.ok(Object.keys(defaults).length===55,"Synthetic default closure");
put("default_contract.json",{format:"EARLY104-SHARED9-DEFAULT-CONTRACT-V1",scope,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,rank_semantics:"actual_free_cells",max_start_remaining:113,counter_and_direct_branches_checked:true,mirrored_counter_and_direct_branches_checked:true,XY_projection_checked:true,family_identity_checked:true,supported_H6_roots:18,sequential_closed_family_disposal_checked:true,proof_inputs:defaults});
put("performance.json",{seconds:0.1,rss_kib:65536,fresh_no_argument_default_passed:true,fresh_explicit_constructor_passed:true,sequential_closed_family_disposal_checked:true,proof_inputs:53,default_proof_inputs:55});
put("termination_preflight.json",{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
const cwd="/synthetic/shared9/",python="/usr/bin/python3",phases=PHASES.map(name=>{
 const argv=[python,"-B","-u",cwd+P+"/"+(name==="assemble"?"assemble.py":"verify.py"),"--authority-sha256",A.sha256,"--output",cwd+OUT,...(name==="assemble"?[]:["--phase",name])];
 files[OUT+"/"+name+".log"]=options.emptyLogs?"":u.encoded({phase:name,synthetic_metadata_only:true});
 return{name,argv,limit_seconds:name.startsWith("runtime")?1830:630,returncode:0,seconds:0.01,log:meta(OUT+"/"+name+".log")};
});
put("driver_report.json",{format:"EARLY104-SHARED9-DRIVER-V1",scope,complete_source:true,complete_local_H6_controller:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
phases,phase_count:18,public_batches:5,runtime_batches:9,artifact_downloads:0,candidate_validity_inherited:false,failed:false,seconds:1,all_managed_children_stopped_before_export:true,unreaped_children:[]});
u.ok(Object.keys(files).length===46,"Synthetic exact46 file set");
return{files,refs,observed:{...S,job_status:"completed",job_conclusion:"success"},synthetic_only:true,source_or_native_execution:false,synthetic_counts:{pure:pureCounts,ordinary:ordinaryCounts}};
}

function packShared9Fixture(fixture,u,options){
"use strict";options=options||{};const M=1048576,TAG="EARLY104_SHARED9_DURABLE",a=u.parse(fixture.refs.authority),launch=u.parse(fixture.refs.source_binding),P=a.prefix,OUT=launch.output,S=launch.source,complete=options.complete!==false,objects={},records={},filePins={},rawPartPins={};let total=0,partInflations=0,maxPart=0;
function gzip(raw){
 const blocks=Math.max(1,Math.ceil(raw.length/65535)),out=new Uint8Array(raw.length+18+5*blocks);out.set([31,139,8,0,0,0,0,0,0,255]);let p=10,at=0;
 for(let i=0;i<blocks;i++){const size=Math.min(65535,raw.length-at);out[p++]=i===blocks-1?1:0;out[p++]=size&255;out[p++]=size>>>8;out[p++]=(~size)&255;out[p++]=((~size)>>>8)&255;out.set(raw.subarray(at,at+size),p);p+=size;at+=size;}
 let crc=0xffffffff;for(const b of raw){crc^=b;for(let i=0;i<8;i++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 for(let i=0;i<4;i++){out[p+i]=(crc>>>(8*i))&255;out[p+4+i]=(raw.length>>>(8*i))&255;}return out;
}
function envelope(kind,raw,extra){
 const pin=u.rawMeta(raw),b64=u.b64encode(raw),header={format:"EARLY104-SHARED9-DURABLE-LOG-V1",kind,...pin,chunks:Math.ceil(b64.length/4096),...extra};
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
const m={format:"EARLY104-SHARED9-DURABLE-RESTORE-V1",authority:u.rawMeta(u.bytes(fixture.refs.authority)),source_run:String(S.run_id),source_attempt:String(S.run_attempt),source_head:S.head_sha,output:OUT,scope:a.scope,complete_source:complete,complete_local_H6_controller:complete,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,validation_error:complete?null:"Synthetic incomplete producer",raw_file_count:Object.keys(records).length,total_raw_bytes:total,objects:Object.keys(objects).length,files:records,limits:{max_files:64,max_file_bytes:4*M,max_raw_bytes:16*M,max_objects:64,max_gzip_bytes:4*M,max_stdout_bytes:8*M},artifact_required_for_restoration:false,restore_recipe:{module:P+"/delivery.py",module_pin:u.pin(a.code[P+"/delivery.py"]),mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},emission:{gzip_bytes:gzipBytes,object_stdout_bytes:objectBytes,manifest_stdout_bytes:0,total_application_stdout_bytes:0}};
const extra={complete_source:complete,raw_files:m.raw_file_count};let rawText,e;
for(let n=0;n<8;n++){rawText=u.encoded(m);e=envelope("manifest",u.bytes(rawText),extra);if(e.framedBytes===m.emission.manifest_stdout_bytes)break;m.emission.manifest_stdout_bytes=e.framedBytes;m.emission.total_application_stdout_bytes=objectBytes+e.framedBytes;}
u.ok(e.framedBytes===m.emission.manifest_stdout_bytes,"Synthetic framing fixed point");
const log=Object.values(objects).map(o=>o.log).join("")+e.log,transport={format:"EARLY104-SHARED9-STREAMED-FILES-V1",manifest:{pin:e.pin,rawText,value:m,framedBytes:e.framedBytes},filePins,captured:{...fixture.files},binaryBase64:{},binarySummaries:{},missingFiles:[],allFilesHashChecked:true,hasManifest:true,source:S,sourceBinding:u.rawMeta(u.bytes(fixture.refs.source_binding)),sourceJobSuccess:fixture.observed.job_status==="completed"&&fixture.observed.job_conclusion==="success",manifestClaimsComplete:complete,unreferencedObjects:[],original_log:u.rawMeta(u.bytes(log)),objectSummary:{unique_objects:Object.keys(objects).length,raw_objects_checked:Object.keys(objects).length,unique_gzip_bytes:gzipBytes,raw_part_pins:rawPartPins,part_inflations:partInflations,maximum_raw_part_bytes:maxPart,verified_raw_file_bytes:total,captured_metadata_bytes:total,captured_binary_bytes:0},sourceCompletionAccepted:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:[]};
return{transport,log,manifest:m,objects,synthetic_only:true};
}
