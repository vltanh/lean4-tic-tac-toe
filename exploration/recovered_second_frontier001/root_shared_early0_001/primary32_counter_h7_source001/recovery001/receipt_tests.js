async function runPrimary32ReceiptCases(indices,u,consume,pack,gzip,makeFixture,materialize,auditRefs,refs,state){
"use strict";
const names=["complete_metadata","failed_job_diagnostic","no_manifest_diagnostic","missing_objects_diagnostic","unreferenced_objects_diagnostic",
 "wrong_source_identity","changed_authority","changed_expected_data","changed_exact_index","native_callback_count","native_actual_binding",
 "public_missing_token","public_wrong_fixture_start","premature_DRAW_fixture","false_strict_callback_claim","runtime_binding_digest",
 "runtime_full_enumeration_claim","guard_mutation_count","guard_outside_count","aggregate_scope_promotion","aggregate_binding_digest",
 "aggregate_closure_missing","wrong_default_root","default_missing_pin","driver_failed","driver_unreaped","phase_reordered",
 "phase_wrong_batch_argv","phase_watchdog_exceeded","phase_log_identity","RSS_cap","strict_default_guard","candidate_validity_inherited",
 "wrong_source_txt","wrong_source_binding_output","receipt_omitted","all_DRAW_fixtures","empty_phase_logs"];
u.ok(Array.isArray(indices)&&indices.length<=5&&indices.every(i=>Number.isInteger(i)&&i>=0&&i<names.length),"Bounded selected regression batch");
const data=materialize(auditRefs,u),base=makeFixture(refs,u,data,{}),observed=base.observed,files0=base.files,cache=state?(state.cache||(state.cache={})):{};
const output=[];
for(const index of indices){
 const files={...files0},refs1={...refs},obs={...observed};let transportEdit=null,expect="reject",expectedMessage=null,selectedFixture=null;
 const B=u.parse(refs.source_binding),OUT=B.output,P=OUT.split("/runs/")[0];
 function edit(name,fn){const path=name.startsWith(P+"/")?name:OUT+"/"+name;const value=u.parse(files[path]);fn(value);files[path]=u.encoded(value);}
 switch(index){
 case 0:expect="accept";break;
 case 1:expect="diagnostic";obs.job_conclusion="failure";transportEdit=t=>{t.sourceJobSuccess=false;};break;
 case 2:expect="diagnostic";transportEdit=t=>{t.hasManifest=false;t.manifest=null;t.allFilesHashChecked=false;};break;
 case 3:expect="diagnostic";transportEdit=t=>{t.missingFiles=[OUT+"/source.json"];t.allFilesHashChecked=false;};break;
 case 4:expect="diagnostic";transportEdit=t=>{t.unreferencedObjects=["objects/"+"a".repeat(64)+".gz"];};break;
 case 5:obs.job_id++;expectedMessage="Observed original source job_id";break;
 case 6:refs1.authority+=" ";expectedMessage="Frozen authority";break;
 case 7:refs1.expected_data+=" ";expectedMessage="Independently reproduced pre-output metadata";break;
 case 8:edit("index.json",v=>v.bindings[0].token=v.bindings[0].token===1?2:1);expectedMessage="Exact independently reconstructed data";break;
 case 9:edit("native.json",v=>v.native.actual_X8_callbacks--);expectedMessage="Native receipt";break;
 case 10:edit("native.json",v=>v.native.bindings[0].reply=0);expectedMessage="Native receipt";break;
 case 11:edit("public-000.json",v=>v.tokens.pop());expectedMessage="Exact retained token batch";break;
 case 12:edit("public-000.json",v=>v.virtual_full_board_plays[0].source_index++);expectedMessage="Exact fixture start";break;
 case 13:edit("public-000.json",v=>{v.virtual_full_board_plays[0].ordinary_result="DRAW";v.virtual_full_board_plays[0].ordinary_pure_steps=1;v.virtual_full_board_plays[0].virtual_steps_after_ordinary_terminal=54;});expectedMessage="Ordinary terminal timing";break;
 case 14:edit("public-000.json",v=>v.all_callback_strict_rehash_claimed=true);expectedMessage="Explicit verifier-only cache boundary";break;
 case 15:edit("runtime-000.json",v=>v.binding_sha256="0".repeat(64));expectedMessage="Runtime deterministic transcript";break;
 case 16:edit("runtime-000.json",v=>v.Python_all110_deviations_claimed=true);expectedMessage="Python sampling scope";break;
 case 17:edit("guards.json",v=>v.mutations_rejected_before_public_access=4);expectedMessage="All outside-domain";break;
 case 18:edit("guards.json",v=>v.outside_domain_rejections--);expectedMessage="All outside-domain";break;
 case 19:edit("verified.json",v=>v.whole_H6_router_complete=true);expectedMessage="Exact aggregate receipt";break;
 case 20:edit("verified.json",v=>v.binding_sha256="0".repeat(64));expectedMessage="Exact aggregate receipt";break;
 case 21:edit("verified.json",v=>delete v.proof_inputs[Object.keys(v.proof_inputs)[0]]);expectedMessage="Exact aggregate receipt";break;
 case 22:edit(P+"/complete.json",v=>v.root+="-wrong");expectedMessage="Exact default descriptor";break;
 case 23:edit("default_contract.json",v=>delete v.proof_inputs[Object.keys(v.proof_inputs)[0]]);expectedMessage="Real strict defaults";break;
 case 24:edit("driver_report.json",v=>v.failed=true);expectedMessage="Stopped complete driver";break;
 case 25:edit("driver_report.json",v=>v.unreaped_children=[123]);expectedMessage="No live managed processes";break;
 case 26:edit("driver_report.json",v=>{const q=v.phases[2];v.phases[2]=v.phases[3];v.phases[3]=q;});expectedMessage="Exact phase ordering";break;
 case 27:edit("driver_report.json",v=>v.phases[2].argv[v.phases[2].argv.length-1]="29");expectedMessage="Exact current-phase command";break;
 case 28:edit("driver_report.json",v=>v.phases[0].limit_seconds=631);expectedMessage="Per-phase watchdog";break;
 case 29:edit("driver_report.json",v=>v.phases[0].log.sha256="0".repeat(64));expectedMessage="Exact original phase log";break;
 case 30:edit("performance.json",v=>v.rss_kib=245761);expectedMessage="Final gate RSS";break;
 case 31:edit("default_contract.json",v=>v.strict_public_hook_exercised=false);expectedMessage="Real strict defaults";break;
 case 32:edit("public-000.json",v=>v.candidate_validity_inherited=true);expectedMessage="No historical validity";break;
 case 33:files[OUT+"/source.txt"]+="0\n";expectedMessage="Exact independently reconstructed data";break;
 case 34:{const b=u.parse(refs.source_binding);b.output+="-wrong";refs1.source_binding=u.encoded(b);expectedMessage="Fixed original output";break;}
 case 35:delete files[OUT+"/verified.json"];expectedMessage="Exactly132 original files";break;
 case 36:expect="accept";selectedFixture=makeFixture(refs,u,data,{allDraw:true});break;
 case 37:expect="accept";selectedFixture=makeFixture(refs,u,data,{emptyLogs:true});break;
 }
 const packet=pack(selectedFixture?selectedFixture.files:files,u,refs,gzip,{cache});
 if(transportEdit)transportEdit(packet.transport);let result=null,error=null;
 try{result=consume(packet.transport,u,refs1,selectedFixture?selectedFixture.observed:obs);}catch(e){error=String(e.message);}
 if(expect==="reject"){u.ok(error!==null,"Expected semantic rejection: "+names[index]);if(expectedMessage)u.ok(error.includes(expectedMessage),"Wrong rejection boundary "+names[index]+": "+error);}
 else{u.ok(!error,"Positive/diagnostic regression "+names[index]+": "+error);u.ok(result.sourceCompletionAccepted===(expect==="accept"),"Completion boundary "+names[index]);}
 output.push({index,name:names[index],expected:expect,outcome:expect==="reject"?"REJECTED_AS_REQUIRED":expect==="accept"?"ACCEPTED_SYNTHETIC_METADATA":"DIAGNOSTIC_ONLY",...(error?{error}:{} )});
}
return{format:"PRIMARY32-RECEIPT-SYNTHETIC-REGRESSIONS-V1",synthetic_only:true,original_outputs_read:false,transport_scope:"Direct consumer tests use real per-file compressed hashes/framing metadata; they do not independently decode/inflate every case.",cases:output,passed:output.length};
}