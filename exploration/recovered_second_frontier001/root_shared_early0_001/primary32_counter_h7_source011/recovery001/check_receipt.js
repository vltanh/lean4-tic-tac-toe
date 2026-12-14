function checkPrimary32CounterRecovery(t,u,refs,observed){
"use strict";
const M=1024*1024,P="exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source011",W=".github/workflows/primary32_counter_h7_source011.yml";
const {ok,same,parse,encoded,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m),pin=s=>rawMeta(bytes(s));
const A={"bytes":29122,"sha256":"f312b1ab25fc90ac717952d146e7aa5662c38e5624ad477af0cfffb4ab3beea7"};
const E={"bytes":9375,"sha256":"7b5b9cbb4508f744254eeda690328f1707aaf759ee40592711fff0da8e645666"};
const R={"bytes":40814,"sha256":"e326b65c71000f2b45bb66ada4fd660fe0694cb83180a00ac7885aa9aa5166a3"};
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m);
const int=(x,lo,hi,m)=>ok(Number.isSafeInteger(x)&&x>=lo&&x<=hi,m);
const real=(x,lo,hi,m)=>ok(typeof x==="number"&&Number.isFinite(x)&&x>=lo&&x<=hi,m);
const digest=x=>u.sha(bytes(x.map(encoded).join("")));
const hp=x=>ok(typeof x==="string"&&/^[0-9a-f]{64}$/.test(x),"SHA256 shape");
function pmap(x){ok(u.object(x),"Pin map");const y={};for(const[n,p]of Object.entries(x)){ok(n&&!n.startsWith("/")&&!n.includes("\\")&&!n.split("/").some(q=>!q||q==="."||q===".."),"Safe input path");u.pinShape(p,64*M);y[n]=u.pin(p);}return y;}
function merge(...maps){const y={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(Object.hasOwn(y,n))eq(y[n],u.pin(p),"Conflicting input pin");y[n]=u.pin(p);}return y;}
keys(refs,["authority","candidates","domain","expected_data","residual","source_binding"],"Exact frozen raw references");
eq(pin(refs.authority),A,"Frozen authority");eq(pin(refs.expected_data),E,"Independently reproduced pre-output metadata");
eq(pin(refs.candidates),{"bytes":2413,"sha256":"3a45d66e98333982689c647ec8ebe39e12fbead0235396fa5421e7d61a9d2007"},"Original2 proposal bytes");
eq(pin(refs.domain),{"bytes":82905,"sha256":"e2dd33a8060063a0d913037e91e4cc6b100eed02c696046260f1ef57a7c1217c"},"Literal domain bytes");
eq(pin(refs.residual),R,"Frozen complete current160 residual");
const a=parse(refs.authority),e=parse(refs.expected_data),residual=parse(refs.residual),domain=parse(refs.domain),candidate=parse(refs.candidates);
ok(a.format==="PRIMARY32-COUNTER-AUTHORITY-V1"&&a.prefix===P&&a.candidate_inputs_supply_no_validity===true,"Authority namespace/proposal boundary");
eq(a.basis,"7718781aa8231d222aaad19bfc7a6fc5aab3030a","Frozen new source basis");
eq(a.scope,e.scope,"Frozen exact scope");eq(a.statistics,e.statistics,"Frozen statistics");
ok(e.format==="PRIMARY32-COUNTER-PREOUTPUT-DATA-AUDIT-V1"&&e.actual_selected_matchings_rechecked===2&&e.local_games_checked===false&&e.public_runtime_executed===false,"Independent data audit scope");
for(const k of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[k]===false,"Authority local scope");
const H7=[122405,165812],H8=[114401,156029],LAST=[49,109];
eq(a.expected_closures,{static:34,initial:35,prepared:39,receipt:43,explicit:44,default:45},"Exact residual-bound closures");
ok(a.residual_input.path===P+"/residual160.json","Explicit whole residual path");eq(u.pin(a.residual_input),R,"Whole residual authority pin");eq(u.pin(a.files[a.residual_input.path]),R,"Whole residual static premise");
ok(residual.format==="PRIMARY-AFTER009010-RESIDUAL-V1"&&residual.accepted_positions_are_external_premises===true&&residual.accepted_sources_revalidated_here===false&&residual.whole_frame_complete===false&&residual.ordinary_opening_complete===false&&residual.concrete_Lean_instance===false,"Current residual provenance boundary");
eq([residual.target_count,residual.regular_query_count,residual.hard_pair_count,residual.accepted_primary_positions],[160,70,90,60235],"Whole current160 residual census");eq(residual.hard_pair,[20,100],"Current hard pair");eq(residual.frame,e.scope.child_frame,"Current residual child frame");
eq(candidate.current_residual_input,{...R,git_blob:"119745150b1ddd02b7f3447e25f4eb0ddc46071f"},"Candidate binds whole current residual");eq(domain.current_residual_input,candidate.current_residual_input,"Domain binds whole current residual");
const acceptedExclusion={"H7_indices":[121632,121637,122630,123042,123332,123647,123987,124742,125072,191572],"H8_indices":[113711,113716,114616,115012,115292,115597,115927,116662,116984,180784],"accepted_positions_used_only_for_exclusion":true,"accepted_sources":[{"bytes":4198,"git_blob":"a71ac1dc6ebcaa4d40ab00e685e4fb3b32532ba1","path":"exploration/recovery_checkpoint/progress188/review/nine_accepted_source.json","sha256":"59bdadd399917aeac95a1568443c9d8e7cc117be0b28b5b381b032e12762edd5"},{"bytes":4264,"git_blob":"b687fd811d707578df9255371e09834147db3571","path":"exploration/recovery_checkpoint/progress189/review/ten_accepted_source.json","sha256":"a3c1202a951a6597957b9680b9e4604a24833fd6c9e6b570cb7fa4cf1871583a"}],"source_validity_inherited":false};
eq(a.accepted009010_exclusion,acceptedExclusion,"Exact accepted009010 exclusion without validity");
eq(candidate.disjoint_from_accepted009010,acceptedExclusion,"Candidate binds accepted009010 exclusion");
eq(domain.disjoint_from_accepted009010,acceptedExclusion,"Domain binds accepted009010 exclusion");
eq(residual.accepted_sources,acceptedExclusion.accepted_sources,"Exact accepted-source provenance pins");
eq(residual.removed_H8_indices,acceptedExclusion.H8_indices,"Exact ten accepted removals");
eq(residual.historical_residual,{bytes:45978,sha256:"e2955fbc734797399d668dbf1895476f5d506f83505fc1d6445da721addb947d",git_blob:"7f0c242221782da684350d2bbf57197f2ddb58aa"},"Exact historical170 premise");
ok(residual.full_primary_positions===60395&&residual.accepted_primary_positions+residual.target_count===60395,"Exact accepted-plus-residual census");
ok(H7.every(i=>!acceptedExclusion.H7_indices.includes(i))&&H8.every(i=>!acceptedExclusion.H8_indices.includes(i)),"Two roots and leaves disjoint from accepted009010");

ok(candidate.format==="PRIMARY011-ADDITIVE-COLD-PROPOSALS-V1"&&candidate.candidate_only===true&&candidate.complete_source===false&&candidate.source_admission===false&&candidate.all_rows_are_proposals_only===true,"Two rows remain proposals");eq(candidate.frame,e.scope.child_frame,"Exact candidate frame");
eq(candidate.supports,[[[4,24,30,31,32,33,62,91],0,[391648,19814420,26837370,20994013,23805432]],[[4,30,31,32,33,62,91,104],1,[391648,19814420,26837370,20994013,23805432]]],"Exactly canonical24 and XY104 rows");
ok(domain.format==="PRIMARY32-2-COUNTER-DOMAIN-V1"&&domain.candidate_domain_only===true&&domain.complete_source===false,"Two-root candidate domain");
eq(e.H7_live_max,[0,0,0,2,0],"Literal H7 live histogram");eq(e.H8_live_max,[0,0,0,2,0],"Literal H8 live histogram");

function maskIndices(mask,universe,count,label){ok(u.object(mask)&&mask.encoding==="LSB0-COLEX-BITSET-V1"&&mask.universe===universe&&mask.bytes===Math.ceil(universe/8)&&typeof mask.base64==="string",label+" shape");const raw=u.b64decode(mask.base64);eq(rawMeta(raw),u.pin(mask),label+" bytes");const out=[];for(let i=0;i<raw.length*8;i++)if((raw[i>>3]>>(i&7))&1){ok(i<universe,label+" padding");out.push(i);}ok(out.length===count,label+" set bits");if(Object.hasOwn(mask,"set_bits"))eq(mask.set_bits,count,label+" count");return out;}
const targetIndices=maskIndices(residual.target_mask,234136,160,"Complete current target mask"),targetSet=new Set(targetIndices);
eq(maskIndices(domain.H7_mask,246905,2,"Selected H7 mask"),H7,"Exactly two source H7 roots");eq(maskIndices(domain.H8_mask,234136,2,"Selected H8 mask"),H8,"Exactly two forced H8 leaves");ok(H8.every(i=>targetSet.has(i)),"Every selected leaf remains in current160");
eq([domain.selected_positions,domain.counter_O7,domain.forced_X8,domain.max_reply_remaining],[2,32,34,1],"Exact finite counter scope");
eq(domain.frame,e.scope.frame,"Source H7 frame");eq(domain.child_frame,e.scope.child_frame,"Source H8 frame");
function choose(n,k){let x=1;for(let j=1;j<=k;j++)x=x*(n-j+1)/j;return x;}
function decode(index,frame){let r=index,limit=frame.variables.length,points=[];for(let k=3;k>0;k--){let t=limit-1;while(choose(t,k)>r)t--;ok(t>=k-1,"Colex domain");points.push(frame.variables[t]);r-=choose(t,k);limit=t;}ok(r===0,"Exact colex remainder");return [...frame.base_x,...points].sort((a,b)=>a-b);}
for(let i=0;i<2;i++){eq(decode(H7[i],e.scope.frame),[0,1,20,60,100,120,LAST[i]].sort((a,b)=>a-b),"Literal selected H7 board");eq(decode(H8[i],e.scope.child_frame),[0,1,20,34,60,100,120,LAST[i]].sort((a,b)=>a-b),"Literal forced H8 board");}
const hard=targetIndices.filter(i=>{const x=decode(i,residual.frame);return x.includes(20)&&x.includes(100);}),regular=targetIndices.filter(i=>!hard.includes(i));
eq([regular.length,hard.length],[70,90],"Independent current regular/hard partition");
ok(acceptedExclusion.H8_indices.every(i=>!targetSet.has(i)),"Accepted removals are absent from current160");
eq(e.statistics,{actual_OWIN_deviations:220,callbacks:222,counter_nodes:2,max_remaining:1,pure_handoffs:2,roots:2},"Exactly two finite counters");eq(e.candidate_tokens,[1,2],"Both original row identities retained");

ok(typeof refs.source_binding==="string"&&bytes(refs.source_binding).length<=4096,"External binding bound");
const bind=parse(refs.source_binding);
keys(bind,["format","source","authority","output","source_outputs_read"],"Source binding fields");
ok(bind.format==="PRIMARY32-COUNTER-SOURCE-BINDING-V1"&&bind.source_outputs_read===false,"Pre-output binding");
eq(bind.authority,A,"Bound authority");
const S=bind.source;keys(S,["run_id","job_id","head_sha","run_attempt","workflow_path"],"Source identity fields");
for(const k of ["run_id","job_id","run_attempt"])int(S[k],1,Number.MAX_SAFE_INTEGER,"Numeric source identity");
ok(typeof S.head_sha==="string"&&/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===W,"Frozen workflow and head shape");
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(bind.output,OUT,"Fixed original output");
for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed original source "+k);
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="PRIMARY32-COUNTER-STREAMED-FILES-V1"&&t.sourceCompletionAccepted===false,"Transport handoff");
eq(t.source,S,"Transport source");eq(t.sourceBinding,pin(refs.source_binding),"Transport external binding");eq(t.sourceJobSuccess,success,"Observed source status");
for(const k of ["ordinary_opening_complete","python_or_native_execution","public_certificate_replay"])ok(t[k]===false,"Transport validity boundary");
u.pinShape(t.original_log,16*M);
const baseline={format:"PRIMARY32-COUNTER-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),authority:A,expected_data:E,
 source_job_success:success,sourceCompletionAccepted:false,complete_ordinary_H7:false,
 whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 python_or_native_execution:false,public_certificate_replay:false,original_log:u.pin(t.original_log)};
ok(Array.isArray(t.missingFiles)&&Array.isArray(t.unreferencedObjects)&&u.object(t.filePins)&&u.object(t.captured),"Bounded transport collections");
const diagnostics=[];if(!success)diagnostics.push("original_job_not_success");if(!t.hasManifest)diagnostics.push("no_manifest");
if(!t.manifestClaimsComplete)diagnostics.push("manifest_not_complete");if(!t.allFilesHashChecked)diagnostics.push("original_files_incomplete");
if(t.missingFiles.length)diagnostics.push("missing_original_files");if(t.unreferencedObjects.length)diagnostics.push("unreferenced_original_objects");
if(diagnostics.length)return{...baseline,status:"RECOVERED_DIAGNOSTICS_ONLY",diagnostics,verified_files:Object.keys(t.filePins).length};
ok(t.original_log.bytes>0&&u.object(t.manifest),"Completed original log and manifest");
eq(pin(t.manifest.rawText),u.pin(t.manifest.pin),"Raw authenticated manifest");const m=parse(t.manifest.rawText);eq(m,t.manifest.value,"Manifest parse handoff");
ok(m.format==="PRIMARY32-COUNTER-DURABLE-RESTORE-V1"&&m.complete_source===true&&m.complete_ordinary_H7===true&&m.validation_error===null,"Complete ordinary manifest");
eq([m.source_run,m.source_attempt,m.source_head,m.output],[String(S.run_id),String(S.run_attempt),S.head_sha,OUT],"Manifest original source");
eq(m.authority,A,"Manifest authority");eq(m.scope,e.scope,"Manifest exact scope");
for(const k of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(m[k]===false,"Manifest local scope");
eq(m.limits,{max_files:160,max_file_bytes:16*M,max_raw_bytes:32*M,max_objects:192,max_gzip_bytes:8*M,max_stdout_bytes:12*M},"Frozen export caps");
const phases=["assemble","native",...Array.from({length:1},(_,i)=>"public-"+String(i).padStart(3,"0")),...Array.from({length:1},(_,i)=>"runtime-"+String(i).padStart(3,"0")),"guards","aggregate"];
const results=["native.json",...phases.filter(n=>n.startsWith("public-")||n.startsWith("runtime-")).map(n=>n+".json"),"guards.json"];
const data=["source.json","index.json","policies.jsonl","source.txt"],runNames=[...data,...results,...phases.map(n=>n+".log"),"verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json","selection.json","assembly.json"];
const paths=[...runNames.map(n=>OUT+"/"+n),P+"/complete.json"].sort();
ok(phases.length===6&&results.length===4&&paths.length===22&&new Set(paths).size===22,"Exact complete export roster");
eq(Object.keys(t.filePins).sort(),paths,"Exactly22 original files");eq(Object.keys(t.captured).sort(),paths,"All22 text files captured");eq(Object.keys(m.files).sort(),paths,"Manifest complete roster");
eq(t.binaryBase64,{},"No binary captures");eq(t.binarySummaries,{},"No binary summaries");
let total=0,partCount=0;const objects={},parts={};
for(const name of paths){
 const raw=t.captured[name],p=t.filePins[name],record=m.files[name];ok(typeof raw==="string","Text member");
 u.pinShape(p,16*M);eq(pin(raw),u.pin(p),"Exact captured original bytes");eq(record.raw,u.pin(p),"Manifest complete-file pin");total+=p.bytes;
 ok(Array.isArray(record.parts)&&record.parts.length===Math.ceil(p.bytes/M),"Part count");let offset=0;
 for(let i=0;i<record.parts.length;i++){
  const q=record.parts[i];int(q.raw.bytes,1,M,"Raw part bound");int(q.gzip.bytes,18,M+4096,"Gzip part bound");
  ok(q.number===i&&q.offset===offset&&q.raw.bytes===Math.min(M,p.bytes-offset)&&q.file==="objects/"+q.gzip.sha256+".gz","Exact part offsets");
  if(objects[q.file])eq(objects[q.file],{raw:q.raw,gzip:q.gzip},"Repeated compressed object identity");objects[q.file]={raw:q.raw,gzip:q.gzip};parts[q.file]=q.raw;
  offset+=q.raw.bytes;partCount++;
 }ok(offset===p.bytes,"Full exact partition");
}
ok(total<=32*M&&m.raw_file_count===22&&m.total_raw_bytes===total,"All-file raw total");
const os=t.objectSummary;const names=Object.keys(objects),gzip=names.reduce((n,k)=>n+objects[k].gzip.bytes,0);
ok(names.length<=192&&m.objects===names.length&&gzip<=8*M,"Distinct object/gzip bounds");
eq(os.raw_part_pins,parts,"All exact raw part identities");
eq([os.unique_objects,os.raw_objects_checked,os.unique_gzip_bytes,os.part_inflations,os.verified_raw_file_bytes,os.captured_metadata_bytes,os.captured_binary_bytes],
 [names.length,names.length,gzip,partCount,total,total,0],"Exact streaming accounting");
eq(os.maximum_raw_part_bytes,Math.max(0,...Object.values(parts).map(p=>p.bytes)),"Maximum inflated part");eq(t.diagnostic_failures,[],"No transport failures");
function get(n){return parse(t.captured[n===P+"/complete.json"?n:OUT+"/"+n]);}
const statics=pmap(a.files);ok(Object.keys(statics).length===34,"34 static dependencies");const initial=merge(statics,{[P+"/authority.json"]:A});
eq(initial,e.initial_proof_inputs,"35 exact initial inputs");ok(Object.keys(initial).length===35,"Initial closure");
for(const n of data)eq(t.filePins[OUT+"/"+n],e.data[n],"Exact independently reconstructed data "+n);
const prepared=merge(initial,Object.fromEntries(data.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])));ok(Object.keys(prepared).length===39,"Prepared closure");
const receiptInputs=merge(prepared,Object.fromEntries(results.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])));ok(Object.keys(receiptInputs).length===43,"Receipt closure");
const idx=get("index.json");eq(idx.candidate_tokens,e.candidate_tokens,"Retained original token identities");
ok(idx.bindings.length===2&&idx.rows.length===2,"Original exact selector sizes");
eq(idx.bindings.map(v=>[v.index,v.H8_index,v.token,v.reply]),H7.map((h,i)=>[h,H8[i],[2,1][i],[104,24][i]]),"Exact current two first-fit bindings");
function nativeExpected(selecting){return{format:"PRIMARY32-COUNTER-NATIVE-V1",candidate_selection_only:selecting,complete_matching_binding_gate:!selecting,
 raw_positions:246905,selected_positions:2,excluded_positions:246903,actual_X8_callbacks:222,actual_OWIN_deviations:220,
 forced_pure_handoffs:2,fresh_actual_matchings:2,unresolved:0,used_supports:2,H7_live_max:e.H7_live_max,H8_live_max:e.H8_live_max,
 all_selected_X7_nonwinning:true,all_actual_X8_nonwinning:true,saved_candidate_selector_used:false,
 bindings:selecting?idx.bindings.map(v=>({...v,token:e.candidate_tokens[v.token-1]})):idx.bindings};}
const selection=get("selection.json"),assembly=get("assembly.json");
const expectedSelection={format:"PRIMARY32-COUNTER-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope:e.scope,initial_inputs:initial,
 raw_candidate_rows:2,locally_checked_rows:0,local_games_deferred_to_public_batches:true,native_selection:nativeExpected(true),
 saved_candidate_selector_used:false,candidate_validity_inherited:false};
eq(selection,expectedSelection,"Fresh selection metadata with original tokens");
eq(assembly,{...expectedSelection,data:Object.fromEntries(data.map(n=>[OUT+"/"+n,t.filePins[OUT+"/"+n]])),retained_supports:2,unused_candidate_rows:0,retained_proposal_values_unchanged:true,counter_positions:2,all_selected_roots_have_candidates:true},"Exact assembly");
const native=get("native.json");
eq(native,{format:"PRIMARY32-COUNTER-NATIVE-RECEIPT-V1",scope:e.scope,native:nativeExpected(false),
 independent_Python:{scope:e.scope,statistics:e.statistics,H7_live_max:e.H7_live_max,H8_live_max:e.H8_live_max,
 all_selected_X7_nonwinning:true,all_counter_endpoints_legal:true},proof_inputs:prepared},"Native receipt actual bindings and complete census");
function loaded(row){const v=row.loaded_repository_python;ok(Array.isArray(v)&&v.length<=39,"Loaded Python bound");eq(v,[...new Set(v)].sort(),"Loaded Python ordered set");for(const n of v)ok(typeof n==="string"&&n.endsWith(".py")&&Object.hasOwn(prepared,n),"Loaded module pinned");ok(v.includes(P+"/verify.py")&&v.includes(P+"/source.py"),"Gate/source modules in loaded closure");}
function cache(row){ok(row.authenticated_public_cache_phase_boundaries_checked===true&&row.public_lookup_mode==="bounded_authenticated_cache"&&row.strict_original_public_at_phase_boundaries===true&&row.all_callback_strict_rehash_claimed===false,"Explicit verifier-only cache boundary");}
const plays=[],publicHashes=[],runtimeHashes=[];
for(let batch=0;batch<1;batch++){
 const n="public-"+String(batch).padStart(3,"0")+".json",r=get(n),expected=e.public_batches[batch];
 ok(r.format==="PRIMARY32-COUNTER-PUBLIC-BATCH-V1"&&r.batch===batch,"Public batch identity");eq(r.scope,e.scope,"Public scope");eq(r.proof_inputs,prepared,"Public input closure");
 eq(r.tokens,expected.tokens,"Exact retained token batch");eq(r.public_certificate_witnesses,expected.public_certificate_witnesses,"All batch witnesses");eq(r.local_game_supports,expected.public_certificate_witnesses,"Local support count");eq(r.certificate_transcript_sha256,expected.certificate_transcript_sha256,"Fresh actual witness transcript");
 for(const k of ["all_selected_supports_in_batch_public_checked","all_child_payload_identities_preserved","ordinary_OWIN_stops","full_board_DRAW_guard_checked","runtime_restored"])ok(r[k]===true,"Public gate assertion "+k);
 ok(r.candidate_validity_inherited===false,"No historical validity");cache(r);loaded(r);hp(r.fixture_step_sha256);
 ok(Array.isArray(r.virtual_full_board_plays)&&r.virtual_full_board_plays.length===expected.tokens.length,"Every selected support fixture");let opaque=0;
 for(let j=0;j<r.virtual_full_board_plays.length;j++){
  const f=r.virtual_full_board_plays[j],plan=e.fixtures[batch*128+j];
  keys(f,["source_index","token","initial_pure_X_marks","virtual_steps","virtual_result","ordinary_result","ordinary_pure_steps","virtual_steps_after_ordinary_terminal"],"Fixture fields");
  for(const[k,v]of Object.entries(plan))eq(f[k],v,"Exact fixture start "+k);
  ok(f.virtual_result==="DRAW","Full-board virtual result");int(f.ordinary_pure_steps,1,55,"Ordinary fixture steps");int(f.virtual_steps_after_ordinary_terminal,0,54,"Postterminal virtual steps");
  ok(f.ordinary_pure_steps+f.virtual_steps_after_ordinary_terminal===55,"Complete virtual fixture");
  ok((f.ordinary_result==="DRAW"&&f.ordinary_pure_steps===55&&f.virtual_steps_after_ordinary_terminal===0)||(f.ordinary_result==="OWIN"&&f.ordinary_pure_steps<=54),"Ordinary terminal timing");
  opaque+=1+f.ordinary_pure_steps-(f.ordinary_result==="DRAW"?1:0);plays.push(f);
 }
 eq(r.ordinary_terminal_kinds,[...new Set(r.virtual_full_board_plays.map(f=>f.ordinary_result))].sort(),"Public terminal kinds");
 eq(r.opaque_public_payloads,opaque,"Exact issued public payload accounting");
 publicHashes.push([batch,r.certificate_transcript_sha256,r.fixture_step_sha256]);
}
for(let batch=0;batch<1;batch++){
 const r=get("runtime-"+String(batch).padStart(3,"0")+".json"),expected=e.runtime_batches[batch];
 ok(r.format==="PRIMARY32-COUNTER-RUNTIME-BATCH-V1","Runtime batch format");eq(r.scope,e.scope,"Runtime scope");eq(r.proof_inputs,prepared,"Runtime prepared closure");
 for(const[k,v]of Object.entries(expected))eq(r[k],v,"Runtime deterministic transcript "+k);
 eq(r.opaque_public_payloads,expected.source_replies,"Runtime actual issued public handoffs");
 ok(r.sample_rule==="forced34_then_smallest_legal_non34","Runtime exact sample rule");
 for(const k of ["all_source_states_issued","all_child_payload_identities_preserved","all_forced_handoffs_replayed","all_sampled_OWIN_boards_actual","ordinary_OWIN_stops","runtime_restored","all110_deviations_per_root_checked_by_native"])ok(r[k]===true,"Runtime assertion "+k);
 ok(r.Python_all110_deviations_claimed===false,"Python sampling scope");cache(r);loaded(r);
 runtimeHashes.push([batch,r.binding_sha256,r.sample_callback_sha256]);
}
const guard=get("guards.json");
ok(guard.format==="PRIMARY32-COUNTER-GUARDS-COMPLETE-V1","Guard format");eq(guard.scope,e.scope,"Guard scope");eq(guard.proof_inputs,prepared,"Guard prepared closure");
eq([guard.outside_domain_rejections,guard.mutations_rejected_before_public_access],[246903,5],"All outside-domain and before-public guards");
for(const k of ["issued_state_mutations_rejected","closed_foreign_and_fabricated_states_rejected","premature_DRAW_rejected","cached_public_unbound_module_rejected","authenticated_parent_hook_checked","runtime_restored_after_nested_exception","authenticated_cache_restored_after_nested_exception","strict_public_hook_exercised"])ok(guard[k]===true,"Guard assertion "+k);loaded(guard);
ok(plays.length===2,"Full public support census");
const expectedReceipt={format:"PRIMARY32-COUNTER-COMPLETE-V1",complete_source:true,complete_declared_domain:true,complete_ordinary_H7:true,scope:e.scope,statistics:e.statistics,
 selected_supports:2,raw_candidate_rows:2,unused_candidate_rows:0,public_batches:1,runtime_batches:1,public_certificate_witnesses:2,
 native_counter_callbacks:222,native_actual_OWIN_deviations:220,runtime_source_replies:2,runtime_counter_callbacks:4,runtime_actual_OWIN_samples:2,runtime_pure_handoffs:2,
 runtime_outside_domain_rejections:246903,max_reply_remaining:1,all_native_interfaces_fresh:true,all_native_matchings_fresh:true,all_selected_supports_public_checked:true,all_OWIN_deviations_actual:true,
 all_runtime_forced_handoffs_replayed:true,all_runtime_OWIN_samples_actual:true,Python_all110_deviations_per_root_claimed:false,all_child_payload_identities_preserved:true,ordinary_OWIN_stops:true,
 full_board_DRAW_guard_checked:true,runtime_restored_after_nested_exception:true,issued_state_mutations_rejected:true,all_required_batches_complete:true,fresh_explicit_and_no_argument_defaults_checked:true,
 bounded_authenticated_public_cache_used:true,production_public_hook_unchanged:true,cached_phases:["public","runtime"],strict_phases:["guards","aggregate"],all_runtime_callback_strict_rehash_claimed:false,
 candidate_validity_inherited:false,saved_candidate_selector_used:false,retained_proposal_values_unchanged:true,binding_sha256:e.binding_sha256,
 public_batch_transcript_sha256:digest(publicHashes),runtime_batch_transcript_sha256:digest(runtimeHashes),
 virtual_full_board_plays:plays,ordinary_terminal_kinds:[...new Set(plays.map(f=>f.ordinary_result))].sort(),
 whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:receiptInputs};
const receipt=get("verified.json");eq(receipt,expectedReceipt,"Exact aggregate receipt bound to every batch");
const explicit=merge(receiptInputs,{[OUT+"/verified.json"]:t.filePins[OUT+"/verified.json"]});ok(Object.keys(explicit).length===44,"Explicit closure");
eq(get(P+"/complete.json"),{format:"PRIMARY32-COUNTER-DEFAULT-V1",root:OUT,authority:A,verified:t.filePins[OUT+"/verified.json"]},"Exact default descriptor");
const defaults=merge(explicit,{[P+"/complete.json"]:t.filePins[P+"/complete.json"]});ok(Object.keys(defaults).length===45,"No-argument closure");
eq(get("default_contract.json"),{format:"PRIMARY32-COUNTER-DEFAULT-CONTRACT-V1",scope:e.scope,real_explicit_constructor_passed:true,real_no_argument_constructor_passed:true,max_reply_remaining:1,forced_pure_and_actual_OWIN_branches_checked:true,strict_public_hook_exercised:true,proof_inputs:defaults},"Real strict defaults and current proof closure");
const perf=get("performance.json");keys(perf,["rss_kib","fresh_explicit_and_no_argument_defaults_passed","prepared_proof_inputs","proof_inputs","explicit_proof_inputs","default_proof_inputs"],"Performance fields");
int(perf.rss_kib,1,245760,"Final gate RSS bound");eq([perf.fresh_explicit_and_no_argument_defaults_passed,perf.prepared_proof_inputs,perf.proof_inputs,perf.explicit_proof_inputs,perf.default_proof_inputs],[true,39,43,44,45],"Measured default boundary sizes");
eq(get("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Real stop/reap preflight");
const driver=get("driver_report.json");
ok(driver.format==="PRIMARY32-COUNTER-DRIVER-V1","Driver format");eq(driver.frame,e.scope.frame,"Driver exact frame");eq(driver.scope,e.scope,"Driver local scope");
eq([driver.complete_source,driver.complete_ordinary_H7,driver.failed,driver.all_managed_children_stopped_before_export,driver.artifact_downloads,driver.candidate_validity_inherited],[true,true,false,true,0,false],"Stopped complete driver");
for(const k of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(driver[k]===false,"Driver local scope");
eq(driver.unreaped_children,[],"No live managed processes");real(driver.seconds,0,7260,"Driver overall time");
ok(Array.isArray(driver.phases)&&driver.phases.length===6,"All6 phase records");let root=null,python=null;
for(let i=0;i<phases.length;i++){
 const r=driver.phases[i],name=phases[i],kind=name.split("-")[0],watchdog=["assemble","native","public","aggregate"].includes(kind)?630:330;
 eq(r.name,name,"Exact phase ordering");ok(r.returncode===0&&r.failed!==true,"Successful phase exit");
 real(r.limit_seconds,0.000001,watchdog,"Per-phase watchdog");real(r.seconds,0,r.limit_seconds+25,"Stopped phase duration");eq(r.log,t.filePins[OUT+"/"+name+".log"],"Exact original phase log bytes");
 const argv=r.argv;ok(Array.isArray(argv)&&argv.every(v=>typeof v==="string")&&argv.length>=8,"Bounded phase command");
 if(i===0){ok(argv[0].startsWith("/")&&/\/python(?:[0-9.]*)?$/.test(argv[0]),"Absolute Python executable");python=argv[0];const suffix=P+"/assemble.py";ok(argv[3].endsWith("/"+suffix),"Absolute fixed assembler");root=argv[3].slice(0,-suffix.length);ok(root.startsWith("/")&&root.endsWith("/")&&!root.includes("/../"),"Absolute checkout root");}
 const expected=[python,"-B","-u",root+P+"/"+(kind==="assemble"?"assemble.py":"verify.py"),"--authority-sha256",A.sha256,"--output",root+OUT];
 if(kind!=="assemble"){expected.push("--phase",kind);if(kind==="public"||kind==="runtime")expected.push("--batch",String(Number(name.split("-")[1])));}
 eq(argv,expected,"Exact current-phase command");
}
return{...baseline,status:"ACCEPTED_COMPLETED_ORDINARY_H7_SOURCE",sourceCompletionAccepted:true,complete_ordinary_H7:true,
 selected_H7_roots:2,raw_H7_roots:246905,selected_supports:2,raw_candidate_rows:2,
 residual_target_count:160,residual_is_frozen_historical_premise:true,selected_historical_residual_roots:2,unselected_historical_residual:158,accepted_primary_provenance:60235,accepted009010_disjoint:true,accepted009010_validity_inherited:false,rank_semantics:"finite_counter_handoff_stage",
 native_counter_callbacks:222,native_actual_OWIN_deviations:220,
 runtime_pure_handoffs:2,runtime_actual_OWIN_samples:2,runtime_counter_callbacks:4,
 public_support_fixtures:2,ordinary_terminal_kinds:receipt.ordinary_terminal_kinds,
 phases:6,files:22,verified_raw_file_bytes:total,proof_inputs:43,default_proof_inputs:45,
 binding_sha256:e.binding_sha256,receipt:t.filePins[OUT+"/verified.json"],default_descriptor:t.filePins[P+"/complete.json"],
 default_inputs:defaults,manifest:u.pin(t.manifest.pin),
 validity_source:"Fresh authenticated original producer execution: native actual-board gates and public local games/runtime fixtures. Independent recovery authenticates bytes, scope, deterministic data/binding transcripts and receipt closure; it does not execute native/public certificates.",
 verifier_cache_scope:{phases:["public","runtime"],strict_original_hook_at_boundaries:true,strict_phases:["guards","aggregate"],all_callback_strict_rehash_claimed:false}};
}