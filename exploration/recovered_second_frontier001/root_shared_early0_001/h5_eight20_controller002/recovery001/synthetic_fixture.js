function makeH5Eight20LazyFixture(refs,u,options){
"use strict";options=options||{};
const a=u.parse(refs.authority),geo=u.parse(refs.expected_geometry),plan=u.parse(refs.fixture_plan),binding=u.parse(refs.source_binding),S=binding.source,P=a.prefix,OUT=binding.output,A=u.rawMeta(u.bytes(refs.authority)),frame=a.frame,files={};
const pin=raw=>u.rawMeta(u.bytes(raw)),meta=n=>pin(files[n]),part=p=>({bytes:p.bytes,sha256:p.sha256}),map=m=>Object.fromEntries(Object.entries(m).map(([n,p])=>[n,part(p)])),merge=(...maps)=>Object.assign({},...maps),put=(n,v)=>files[OUT+"/"+n]=u.encoded(v),digest=v=>u.sha(u.bytes(u.encoded(v)));
const ROLES=["o30","o30_3100","o30_362","o30_184","o30_52","o30_34","o30_20","narrow90","shared9"],initial=merge(map(a.files),{[P+"/authority.json"]:A}),boundaries=Object.fromEntries(ROLES.map(role=>[role,map(u.parse(refs[role+"_dependency"]).proof_inputs)]));
u.ok(Object.keys(initial).length===834&&u.same(Object.fromEntries(ROLES.map(role=>[role,Object.keys(boundaries[role]).length])),{o30:337,o30_3100:391,o30_362:402,o30_184:451,o30_52:475,o30_34:500,o30_20:552,narrow90:37,shared9:55}),"Exact synthetic initial premises");
const LIFETIME={"handle_mutations_rejected_before_public":10,"inactive_static_mutations_rejected":6,"coexisting_provider_roles":2,"same_role_issued_states":2,"independent_role_resumptions":3,"retired_and_reopened_role_generations":1,"normal_provider_constructions":3,"normal_provider_retirements":3,"close_invalidated_retained_states":2,"closed_parent_API_rejections":5,"all_static_constructors_checked":9,"cleanup_error_channel_checks":1,"state_owned_provider_identity_checked":true,"unused_provider_graphs_collected":true,"parent_close_detaches_retained_provider_graphs":true,"cleanup_failures_observable":true},CONSTRUCTOR_CHECKS={"H5_starts_checked":8,"role_handoffs_checked":54,"static_provider_constructors_checked":9,"callback_provider_constructions":9,"callback_provider_retirements":9,"all_declared_roles_checked":true,"no_live_provider_graphs_retained":true};
const BATCH_MOVES=plan.fixture_batches.map(b=>b.H5_move),PHASES=a.resource_plan.phases,RESULTS=PHASES.filter(n=>n!=="aggregate").map(n=>n+".json");
const loaded=[...["common.py","domains.py","source.py","verify.py"].map(n=>P+"/"+n),...ROLES.map(role=>a.providers[role].prefix+"/source.py")].sort();
for(const name of loaded)u.ok(Object.hasOwn(initial,name),"Synthetic loaded module is a bound premise");
const L=[],B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]);
for(let p=0;p<125;p++)for(let q=p+1;q<125;q++){const delta=C[q].map((v,j)=>(v-C[p][j])/4);if(delta.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[p][0]+k*delta[0])+5*(C[p][1]+k*delta[1])+C[p][2]+k*delta[2]));}
u.ok(L.length===109,"Independent synthetic terminal geometry");
const won=s=>L.some(l=>l.every(p=>s.has(p))),sort=s=>[...s].sort((a,b)=>a-b),first=new Map(geo.first_interfaces.map(row=>[row[0]+":"+row[1],row]));
function finalBoard(p,mode){
 const route=first.get(p.H5_move+":"+p.X6_move),fixedX=new Set([...frame.base_x,p.H5_move,...p.prefix_X_moves]),fixedO=new Set([...frame.before_o4,91,route[4]]);
 const finite=p.scenario.startsWith("finite_"),early=p.role==="shared9",counter=["forced","OWIN"].includes(p.scenario),q7=p.H7_role==="alternate"?34:32,endpoint=p.H7_role==="alternate"?32:34;
 if(finite)for(const q of p.expected_finite_O_replies)fixedO.add(q);
 if(early)for(const q of p.early_prefix_contract.actual_O_replies)fixedO.add(q);
 if(counter)fixedO.add(q7);
 if(p.scenario==="OWIN")fixedO.add(endpoint);
 u.ok(fixedX.size===5+p.prefix_X_moves.length&&[...fixedX].every(x=>!fixedO.has(x))&&!won(fixedX),"Pinned fixture prefix and disjoint actual O replies");
 const fixedWin=["OWIN","finite_OWIN","early_pending_OWIN"].includes(p.scenario);
 if(fixedWin){
  u.ok(fixedX.size===fixedO.size&&won(fixedO),"Exact actual fixed-prefix OWIN");
  return{final_x:sort(fixedX),final_o:sort(fixedO),X_callbacks:p.prefix_X_moves.length,O_replies:p.prefix_X_moves.length,result:"OWIN",opaque_child_adoptions:p.prefix_X_moves.length};
 }
 u.ok(!won(fixedO),"Unfinished prefix has no earlier O win");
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
  for(const point of B){if(x.size===o.size)break;if(x.has(point)||o.has(point))continue;const next=new Set([...x,point]);if(!won(next))x.add(point);}
  if(x.size===o.size&&!won(x)&&won(o)){u.ok(x.size>=5+p.prefix_X_moves.length&&x.size<=62,"Synthetic ordinary OWIN size");return{final_x:sort(x),final_o:sort(o),X_callbacks:x.size-5,O_replies:o.size-5,result:"OWIN",opaque_child_adoptions:o.size-5};}
 }
 throw Error("Synthetic OWIN construction failed");
}
const mode=options.fixture_mode||"OWIN";
const plays=plan.rows.map(p=>{
 const kind=Array.isArray(mode)?mode[p.id]:(mode==="mixed"?(p.id===0?"DRAW":"OWIN"):mode),board=finalBoard(p,kind);
 const identity=Object.fromEntries(["id","H5_move","X6_move","role","first_child_index","H7_role","child_H7_index","scenario","prefix_X_moves","early_prefix_contract","finite_entry_pin"].map(k=>[k,p[k]]));
 return{...identity,...board,rank_semantics:"actual_free_cells",child_rank_semantics:geo.child_rank_semantics[p.role],observed_prefix_O_replies:p.early_prefix_contract?p.early_prefix_contract.actual_O_replies.slice():[],observed_prefix_child_kinds:p.early_prefix_contract?p.early_prefix_contract.canonical_kinds.slice():[],finite_O_replies:p.expected_finite_O_replies.slice(),finite_remaining_path:p.expected_finite_rank_path.slice(),steps_sha256:digest(["SYNTHETIC_METADATA_ONLY",p.id,board.result,board.final_x,board.final_o])};
});
const kinds=[...new Set(plays.map(p=>p.result))].sort(),fixtureHash=digest(plays);
put("geometry.json",{...geo,proof_inputs:initial,loaded_repository_python:loaded});
put("runtime.json",{format:"H5-EIGHT20-LAZY-RUNTIME-V1",frame,runtime_H5_starts:8,runtime_X6_interfaces:920,role_handoffs:geo.child_roles,first_interfaces:geo.first_interfaces,first_interface_sha256:geo.first_interface_sha256,opaque_H6_payloads:920,rank_semantics:"actual_free_cells",max_start_remaining:115,rank_after_first_O6:113,child_rank_semantics:geo.child_rank_semantics,child_max_remaining:geo.child_max_remaining,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,shared_family_identity_checked:true,static_role_grouping_checked:true,weak_adoption_observer_checked:true,runtime_provider_constructions:9,runtime_provider_retirements:9,all_start_boards_and_O5_legal:true,all_legal_X6_interfaces_checked:true,all_earlier_terminals_checked:true,all_child_payload_identities_preserved:true,inherited_policy_methods_unchanged:true,ordinary_terminal_timing_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,adoption_observer_calls_original_method_unchanged:true,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:loaded});
const batchDigests=[];
for(const batch of plan.fixture_batches){
 const j=batch.number,v=batch.H5_move,rows=batch.row_ids.map(i=>plays[i]);u.ok(rows.length>=1&&rows.length<=20&&rows.length===batch.ordinary_fixture_count&&rows.every(p=>p.H5_move===v),"Exact bounded fixture batch");
 const hash=digest(rows);batchDigests.push(hash);
 put(batch.phase+".json",{format:"H5-EIGHT20-LAZY-FIXTURES-V1",frame,fixture_batch_number:j,fixture_H5_move:v,fixture_ids:rows.map(p=>p.id),ordinary_fixture_count:rows.length,ordinary_fixtures:rows,ordinary_terminal_kinds:[...new Set(rows.map(p=>p.result))].sort(),fixture_transcript_sha256:hash,all_child_payload_identities_preserved:true,all_earlier_terminals_checked:true,ordinary_terminal_timing_checked:true,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,all_early_prefix_contracts_checked:true,all_reachable_finite_prefixes_checked:true,shared_family_identity_checked:true,full_board_DRAW_guard_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:loaded});
}
put("guards.json",{format:"H5-EIGHT20-LAZY-GUARDS-V1",frame,outside_start_rejections:109,mutations_rejected_before_public_access:102,issued_state_and_descendant_mutations_rejected:true,early_state_projections_checked:2,early_virtual_descendant_seals_checked:true,shared_family_identity_checked:true,finite_payload_states_checked:0,actual_free_cell_rank_checked:true,heterogeneous_child_state_contracts_checked:true,closed_foreign_and_fabricated_states_rejected:true,ordinary_terminal_states_rejected:true,premature_DRAW_rejected:true,premature_DRAW_child_roles:["narrow90","shared9"],premature_DRAW_projections_checked:3,full_board_DRAW_guard_checked:true,nested_runtime_exception_restored:true,runtime_restored_after_nested_exception:true,unbound_repository_module_rejected:true,all_role_hooks_authenticated:true,inherited_policy_methods_unchanged:true,strict_public_hook_exercised:true,completed_children_required_in_verifier:true,provider_lifetime:LIFETIME,all_declared_boundaries_and_APIs_checked:true,weak_observers_do_not_retain_providers:true,proof_inputs:initial,loaded_repository_python:loaded});
if(options.editReports)options.editReports(files,{P,OUT,initial,plays,frame});
const outputPins=Object.fromEntries(RESULTS.map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])),receiptInputs=merge(initial,outputPins);
const flags=["all_start_boards_and_O5_legal","all_legal_X6_interfaces_checked","all_earlier_terminals_checked","all_child_payload_identities_preserved","inherited_policy_methods_unchanged","closed_foreign_and_fabricated_states_rejected","runtime_restored_after_nested_exception","completed_children_required_in_verifier","ordinary_terminal_timing_checked","issued_state_and_descendant_mutations_rejected","all_role_hooks_authenticated","full_board_DRAW_guard_checked","fresh_explicit_and_default_constructors_checked","actual_free_cell_rank_checked","heterogeneous_child_state_contracts_checked","early_virtual_descendant_seals_checked","shared_family_identity_checked","all_reachable_finite_prefixes_checked","sequential_closed_family_disposal_checked","failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation","all_declared_boundaries_and_APIs_checked","weak_observers_do_not_retain_providers","state_owned_provider_handles_checked","multiple_issued_provider_states_checked","retired_provider_generation_checked","deterministic_parent_close_checked","all_static_provider_constructors_checked","provider_graphs_retired_between_constructor_probes"];
put("verified.json",{format:"H5-EIGHT20-LAZY-COMPLETE-V1",complete_source:true,complete_local_H5_controller:true,frame,runtime_H5_starts:8,runtime_X6_interfaces:920,role_handoffs:geo.child_roles,rank_semantics:"actual_free_cells",max_start_remaining:115,child_rank_semantics:geo.child_rank_semantics,geometric_X7_interfaces:103960,next_roles:geo.next_roles,ordinary_fixture_count:392,ordinary_fixtures:plays,ordinary_terminal_kinds:kinds,fixture_batches:22,fixture_batch_H5_moves:BATCH_MOVES,fixture_batch_sha256:batchDigests,finite_fixture_count:0,finite_route_instances:0,finite_H7_indices:[],finite_fixture_transcript_sha256:digest(plays.filter(p=>p.scenario.startsWith("finite_"))),first_interface_sha256:geo.first_interface_sha256,second_interface_sha256:geo.second_interface_sha256,fixture_transcript_sha256:fixtureHash,opaque_H6_payloads:920,outside_start_rejections:109,mutation_rejection_count:102,early_state_projections_checked:2,finite_payload_states_checked:0,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,child_validity_inherited_from_completed_receipts:true,child_certificates_replayed:false,completed_child_inputs:boundaries,gate_outputs:outputPins,provider_lifetime:LIFETIME,runtime_provider_constructions:9,runtime_provider_retirements:9,failed_explicit_provider_constructors_checked:9,failed_default_missing_descriptor_checked:1,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:receiptInputs,...Object.fromEntries(flags.map(k=>[k,true]))});
files[P+"/complete.json"]=u.encoded({format:"H5-EIGHT20-LAZY-DEFAULT-V1",root:OUT,authority:A,verified:meta(OUT+"/verified.json")});
const defaults=merge(receiptInputs,{[OUT+"/verified.json"]:meta(OUT+"/verified.json"),[P+"/complete.json"]:meta(P+"/complete.json")});
put("default_contract.json",{format:"H5-EIGHT20-LAZY-DEFAULT-CONTRACT-V1",frame,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,rank_semantics:"actual_free_cells",max_start_remaining:115,child_rank_semantics:geo.child_rank_semantics,all_H5_roots_and_child_roles_checked:true,strict_public_hook_exercised:true,failed_constructor_probe_disposal_checked:true,aggregate_reduction_without_live_family:true,phase_envelopes_released_after_validation:true,explicit_constructor_checks:CONSTRUCTOR_CHECKS,default_constructor_checks:CONSTRUCTOR_CHECKS,all_static_provider_constructors_checked:true,provider_graphs_retired_between_constructor_probes:true,proof_inputs:defaults});
put("performance.json",{rss_kib:65536,fresh_explicit_and_no_argument_defaults_passed:true,initial_proof_inputs:834,proof_inputs:859,explicit_proof_inputs:860,default_proof_inputs:861});
put("termination_preflight.json",{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
const cwd="/synthetic/h5-eight20-lazy/",python="/usr/bin/python3",phases=PHASES.map(name=>{
 const argv=[python,"-B","-u",cwd+P+"/verify.py","--authority-sha256",A.sha256,"--output",cwd+OUT,"--phase",name];
 files[OUT+"/"+name+".log"]=options.emptyLogs?"":u.encoded({phase:name,synthetic_metadata_only:true});
 return{name,argv,limit_seconds:a.resource_plan.parent_watchdogs[name],returncode:0,seconds:0.01,log:meta(OUT+"/"+name+".log")};
});
put("driver_report.json",{format:"H5-EIGHT20-LAZY-DRIVER-V1",frame,complete_source:true,complete_local_H5_controller:true,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,phases,artifact_downloads:0,candidate_validity_inherited:false,child_validity_inherited_from_completed_receipts:true,failed:false,seconds:1,all_managed_children_stopped_before_export:true,unreaped_children:[]});
u.ok(Object.keys(files).length===57&&Object.keys(receiptInputs).length===859&&Object.keys(defaults).length===861,"Synthetic complete file/closure counts");
return{files,refs,observed:{...S,job_status:"completed",job_conclusion:"success"},synthetic_only:true,source_or_native_execution:false,fullplay_paths_executed:false};
}

function packH5Eight20LazyFixture(fixture,u,options){
"use strict";options=options||{};const M=1048576,TAG="H5_EIGHT20_LAZY_DURABLE",a=u.parse(fixture.refs.authority),launch=u.parse(fixture.refs.source_binding),P=a.prefix,OUT=launch.output,S=launch.source,complete=options.complete!==false,objects={},records={},filePins={},rawPartPins={};let total=0,partInflations=0,maxPart=0;
const gzip=(function primary32SyntheticGzip(raw){
"use strict";
if((!Array.isArray(raw)&&!(raw instanceof Uint8Array))||raw.length>1048576)throw Error("Synthetic gzip part bound");raw=Uint8Array.from(raw);
const n=raw.length,buf=new Uint8Array(n+Math.ceil(n/8)+65536);let at=10,word=0,bits=0;
buf.set([31,139,8,0,0,0,0,0,0,255]);
function put(v,k){word|=v<<bits;bits+=k;while(bits>=8){buf[at++]=word&255;word>>>=8;bits-=8;}}
function rev(v,k){let r=0;for(let j=0;j<k;j++){r=(r<<1)|(v&1);v>>>=1;}return r;}
function sym(s){if(s<144)put(rev(s+48,8),8);else if(s<256)put(rev(s-144+400,9),9);else if(s<280)put(rev(s-256,7),7);else put(rev(s-280+192,8),8);}
const lb=[3,4,5,6,7,8,9,10,11,13,15,17,19,23,27,31,35,43,51,59,67,83,99,115,131,163,195,227,258];
const le=[0,0,0,0,0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3,4,4,4,4,5,5,5,5,0];
const db=[1,2,3,4,5,7,9,13,17,25,33,49,65,97,129,193,257,385,513,769,1025,1537,2049,3073,4097,6145,8193,12289,16385,24577];
const de=[0,0,0,0,1,1,2,2,3,3,4,4,5,5,6,6,7,7,8,8,9,9,10,10,11,11,12,12,13,13];
const heads=new Int32Array(65536),prev=new Int32Array(n);heads.fill(-1);prev.fill(-1);
const hash=i=>(raw[i]*251+raw[i+1]*17+raw[i+2])&65535;
function insert(i){if(i+2<n){const h=hash(i);prev[i]=heads[h];heads[h]=i;}}
put(3,3);
for(let i=0;i<n;){
 let best=0,where=-1;
 if(i+2<n){let p=heads[hash(i)],steps=0;const stop=Math.max(0,i-32768),limit=Math.min(258,n-i);
  while(p>=stop&&p>=0&&steps++<64){if(raw[p]===raw[i]&&raw[p+best]===raw[i+best]){let k=0;while(k<limit&&raw[p+k]===raw[i+k])k++;if(k>best){best=k;where=p;if(best===limit)break;}}p=prev[p];}}
 if(best>=3){let li=0;while(li+1<lb.length&&lb[li+1]<=best)li++;sym(257+li);put(best-lb[li],le[li]);const distance=i-where;let di=0;while(di+1<db.length&&db[di+1]<=distance)di++;put(rev(di,5),5);put(distance-db[di],de[di]);for(let j=0;j<best;j++)insert(i+j);i+=best;}
 else{sym(raw[i]);insert(i);i++;}
}
sym(256);if(bits)buf[at++]=word&255;
const table=new Uint32Array(256);for(let j=0;j<256;j++){let c=j;for(let k=0;k<8;k++)c=(c>>>1)^((c&1)?0xedb88320:0);table[j]=c>>>0;}
let crc=0xffffffff;for(const b of raw)crc=table[(crc^b)&255]^(crc>>>8);crc=(crc^0xffffffff)>>>0;
function footer(out,pos){for(let j=0;j<4;j++)out[pos+j]=(crc>>>(8*j))&255;for(let j=0;j<4;j++)out[pos+4+j]=(n>>>(8*j))&255;}
const blocks=Math.max(1,Math.ceil(n/65535)),storedLen=18+5*blocks+n;
if(at+8>storedLen){const out=new Uint8Array(storedLen);out.set(buf.subarray(0,10));let p=10,off=0;for(let j=0;j<blocks;j++){const len=Math.min(65535,n-off);out[p++]=j===blocks-1?1:0;out[p++]=len&255;out[p++]=len>>>8;out[p++]=(~len)&255;out[p++]=((~len)>>>8)&255;out.set(raw.subarray(off,off+len),p);p+=len;off+=len;}footer(out,p);return out;}
footer(buf,at);return buf.slice(0,at+8);
});
function envelope(kind,raw,extra){
 const pin=u.rawMeta(raw),b64=u.b64encode(raw),header={format:"H5-EIGHT20-LAZY-DURABLE-LOG-V1",kind,...pin,chunks:Math.ceil(b64.length/4096),...extra};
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
const m={format:"H5-EIGHT20-LAZY-DURABLE-RESTORE-V1",authority:u.rawMeta(u.bytes(fixture.refs.authority)),source_run:String(S.run_id),source_attempt:String(S.run_attempt),source_head:S.head_sha,output:OUT,frame:a.frame,complete_source:complete,complete_local_H5_controller:complete,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,validation_error:complete?null:"Synthetic incomplete producer",raw_file_count:Object.keys(records).length,total_raw_bytes:total,objects:Object.keys(objects).length,files:records,limits:{max_files:64,max_file_bytes:4*M,max_raw_bytes:16*M,max_objects:64,max_gzip_bytes:4*M,max_stdout_bytes:8*M},artifact_required_for_restoration:false,restore_recipe:{module:P+"/delivery.py",module_pin:u.pin(a.code[P+"/delivery.py"]),mode:"restore",manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},emission:{gzip_bytes:gzipBytes,object_stdout_bytes:objectBytes,manifest_stdout_bytes:0,total_application_stdout_bytes:0}};
const extra={complete_source:complete,raw_files:m.raw_file_count};let rawText,e;
for(let n=0;n<8;n++){rawText=u.encoded(m);e=envelope("manifest",u.bytes(rawText),extra);if(e.framedBytes===m.emission.manifest_stdout_bytes)break;m.emission.manifest_stdout_bytes=e.framedBytes;m.emission.total_application_stdout_bytes=objectBytes+e.framedBytes;}
u.ok(e.framedBytes===m.emission.manifest_stdout_bytes,"Synthetic framing fixed point");
const log=Object.values(objects).map(o=>o.log).join("")+e.log,transport={format:"H5-EIGHT20-LAZY-STREAMED-FILES-V1",manifest:{pin:e.pin,rawText,value:m,framedBytes:e.framedBytes},filePins,captured:{...fixture.files},binaryBase64:{},binarySummaries:{},missingFiles:[],allFilesHashChecked:true,hasManifest:true,source:S,sourceBinding:u.rawMeta(u.bytes(fixture.refs.source_binding)),sourceJobSuccess:fixture.observed.job_status==="completed"&&fixture.observed.job_conclusion==="success",manifestClaimsComplete:complete,unreferencedObjects:[],original_log:u.rawMeta(u.bytes(log)),objectSummary:{unique_objects:Object.keys(objects).length,raw_objects_checked:Object.keys(objects).length,unique_gzip_bytes:gzipBytes,raw_part_pins:rawPartPins,part_inflations:partInflations,maximum_raw_part_bytes:maxPart,verified_raw_file_bytes:total,captured_metadata_bytes:total,captured_binary_bytes:0},sourceCompletionAccepted:false,ordinary_opening_complete:false,python_or_native_execution:false,public_certificate_replay:false,diagnostic_failures:[]};
return{transport,log,manifest:m,objects,synthetic_only:true};
}
