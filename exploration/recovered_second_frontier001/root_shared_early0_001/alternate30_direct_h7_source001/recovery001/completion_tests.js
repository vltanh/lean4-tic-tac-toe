async function testAlternate30DirectH7Consumer(check,fixtureFactory,decode,manifestCheck,stream,makeSHA,u,refs,selectorRaw,progress){
"use strict";
progress=progress||async function(){};
const build=fixtureFactory(u,refs,selectorRaw),binding=u.parse(refs.source_binding),OUT=binding.output,P=OUT.slice(0,OUT.lastIndexOf("/runs/")),results=[];
function expectRejected(f,label){try{check(f.transport,u,f.refs,f.observed);}catch(error){u.ok(error instanceof Error,"Error object");u.ok(String(error.message).includes(label),"Expected rejection "+label+", got "+error.message);return;}throw Error("Malformed receipt accepted: "+label);}
function mutate(name,change){return(stage,value)=>{if(stage===name)change(value);};}
async function test(name,action){await action();results.push({name,pass:true});await progress(results.slice());}
const selector=u.parse(selectorRaw),s16=u.b64decode(selector.base64),mask=u.b64decode(u.parse(refs.mask).base64),pool=u.parse(refs.candidates).supports;
let outside=0;while((mask[outside>>3]>>(outside&7))&1)outside++;
const badFourX=new Set([0,1,5,10,15,60,120]);let wrongFour=0;
for(let r=0;r<pool.length;r++){const[oo,axis,masks]=pool[r],q=oo.find(p=>![4,30,31,33,62,91].includes(p));if(q===20||badFourX.has(q))continue;let free=true;for(const p of badFourX){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5];let local=0;for(let a=0;a<3;a++)if(a!==axis)local=5*local+xyz[a];if((masks[xyz[axis]]>>>local)&1)free=false;}if(free){wrongFour=r+1;break;}}
u.ok(wrongFour>0,"Concrete wrong forced reply proposal");
const putToken=(raw,index,value)=>{for(let b=0;b<4;b++)raw[4*index+b]=(value>>>(8*b))&255;};
await test("full_size_18_file_stored_gzip_transport_and_consumer_success",async()=>{
 const f=build(null,true),decoded=decode(f.log,u,makeSHA),plan=manifestCheck(decoded,u,refs,f.observed),transport=await stream(decoded,plan,u,makeSHA),value=check(transport,u,refs,f.observed);
 u.ok(value.status==="ACCEPT_COMPLETE_PRODUCER_LITERAL_ORDINARY_H7_SOURCE"&&value.selected_positions===186095&&value.retained_supports===1651&&Object.keys(value.accepted_output_files).length===18,"Full-size synthetic success");
 u.ok(u.same(value.closures,{initial:34,prepared:38,receipt:43,default:45}),"Exact synthetic closures");
});
await test("empty_original_log_stays_diagnostic",async()=>{
 const observed={...binding.source,job_status:"completed",job_conclusion:"success"},d=decode("",u,makeSHA),p=manifestCheck(d,u,refs,observed),t=await stream(d,p,u,makeSHA);
 const value=check(t,u,refs,observed);u.ok(value.status==="DIAGNOSTIC_ONLY"&&value.sourceCompletionAccepted===false,"Empty-log diagnostic");
});
await test("complete_manifest_without_objects_cannot_promote",async()=>{
 const f=build(null,true),at=f.log.lastIndexOf("ALTERNATE30_DIRECT_H7_DURABLE_BEGIN "),d=decode(f.log.slice(at),u,makeSHA),p=manifestCheck(d,u,refs,f.observed),t=await stream(d,p,u,makeSHA),value=check(t,u,refs,f.observed);
 u.ok(value.status==="DIAGNOSTIC_ONLY"&&!value.sourceCompletionAccepted,"Header/manifest alone insufficient");
});
await test("wrong_original_job_rejected",()=>{const f=build();f.observed.job_id++;expectRejected(f,"Observed original job_id");});
await test("failed_original_job_cannot_promote",()=>{const f=build();f.observed.job_conclusion="failure";f.transport.sourceJobSuccess=false;expectRejected(f,"Successful completed original source job");});
await test("rehash_zero_token_on_selected_board_rejected",()=>expectRejected(build(mutate("binaries",b=>putToken(b.coverage,0,0))),"Selected token"));
await test("rehash_nonzero_token_outside_domain_rejected",()=>expectRejected(build(mutate("binaries",b=>putToken(b.coverage,outside,1))),"Zero token outside literal domain"));
await test("rehash_out_of_range_selected_token_rejected",()=>expectRejected(build(mutate("binaries",b=>putToken(b.coverage,0,1652))),"Selected token"));
await test("rehash_wrong_forced_hole_binding_rejected",()=>expectRejected(build(mutate("binaries",b=>putToken(b.coverage,243,wrongFour))),"Actual unique hole blocked"));
await test("rehash_literal_mask_padding_rejected",()=>expectRejected(build(mutate("binaries",b=>{b.mask[b.mask.length-1]|=128;})),"Source mask exact original"));
await test("rehash_geometry_flag_mutation_rejected",()=>expectRejected(build(mutate("binaries",b=>{b.flags[0]=2;})),"Frozen exact geometry flags"));
await test("rehash_source_initial_closure_omission_rejected",()=>expectRejected(build(mutate("source.json",v=>{delete v.proof_inputs[P+"/authority.json"];})),"Source initial inputs"));
await test("rehash_retained_candidate_order_change_rejected",()=>expectRejected(build(mutate("source.json",v=>{[v.supports[0],v.supports[1]]=[v.supports[1],v.supports[0]];})),"Retained original candidate order"));
await test("rehash_certificate_binding_digest_rejected",()=>expectRejected(build(mutate("certificates.json",v=>{v.direct_binding_sha256="0".repeat(64);} )),"Exact actual-board certificate receipt"));
await test("rehash_native_fresh_matching_flag_rejected",()=>expectRejected(build(mutate("native.json",v=>{v.native.complete_matching_binding_gate=false;})),"Exact fresh native/Python receipt"));
await test("rehash_runtime_actual_check_count_rejected",()=>expectRejected(build(mutate("runtime.json",v=>{v.direct_certificates--;})),"Exact runtime receipts"));
await test("rehash_runtime_prepared_closure_rejected",()=>expectRejected(build(mutate("runtime.json",v=>{delete v.proof_inputs[OUT+"/source.mask"];})),"Exact runtime receipts"));
await test("rehash_unbound_loaded_python_module_rejected",()=>expectRejected(build(mutate("runtime.json",v=>{v.loaded_repository_python.push("unbound.py");v.loaded_repository_python.sort();})),"Bound loaded repository module"));
await test("rehash_ordinary_payload_identity_flag_rejected",()=>expectRejected(build(mutate("ordinary.json",v=>{v.all_child_payload_identities_preserved=false;})),"Exact ordinary receipt"));
await test("rehash_dynamic_bridge_flag_rejected",()=>expectRejected(build(mutate("ordinary.json",v=>{v.authenticated_parent_bridge_checked=false;})),"Exact ordinary receipt"));
await test("rehash_premature_draw_guard_rejected",()=>expectRejected(build(mutate("ordinary.json",v=>{v.premature_DRAW_rejected=false;})),"Exact ordinary receipt"));
await test("coherently_rehashed_fixture_short_play_rejected",()=>expectRejected(build(mutate("fixture_plays",v=>{v[0].virtual_steps=55;})),"Fixture source and virtual scope"));
await test("coherently_rehashed_fixture_XWIN_rejected",()=>expectRejected(build(mutate("fixture_plays",v=>{v[0].ordinary_result="XWIN";})),"Ordinary fixture terminal"));
await test("rehash_whole_frame_completion_overclaim_rejected",()=>expectRejected(build(mutate("verified.json",v=>{v.whole_H7_frame_complete=true;})),"Exact complete producer receipt"));
await test("rehash_aggregate_proof_closure_omission_rejected",()=>expectRejected(build(mutate("verified.json",v=>{delete v.proof_inputs[OUT+"/certificates.json"];})),"Exact complete producer receipt"));
await test("rehash_default_receipt_pointer_rejected",()=>expectRejected(build(mutate("complete.json",v=>{v.verified.sha256="0".repeat(64);} )),"Exact completed default descriptor"));
await test("rehash_false_default_execution_rejected",()=>expectRejected(build(mutate("performance.json",v=>{v.fresh_no_argument_source_and_ordinary_defaults_passed=false;})),"Both defaults and exact closures"));
await test("rehash_wrong_default_closure_size_rejected",()=>expectRejected(build(mutate("performance.json",v=>{v.default_proof_inputs=44;})),"Both defaults and exact closures"));
await test("rehash_failed_verifier_phase_rejected",()=>expectRejected(build(mutate("driver_report.json",v=>{v.phases[1].returncode=1;})),"Successful phase order"));
await test("rehash_phase_authority_substitution_rejected",()=>expectRejected(build(mutate("driver_report.json",v=>{v.phases[0].argv[5]="0".repeat(64);} )),"Exact phase invocation"));
await test("rehash_unstopped_managed_child_rejected",()=>expectRejected(build(mutate("driver_report.json",v=>{v.all_managed_children_stopped_before_export=false;})),"Completed stopped producer process"));
await test("rehash_missing_real_termination_case_rejected",()=>expectRejected(build(mutate("termination_preflight.json",v=>{v.wait=false;})),"Real isolated termination cases"));
await test("rehash_empty_success_phase_log_rejected",()=>expectRejected(build(mutate("verify.log:text",v=>{v.text="";})),"Verification completed stdout marker"));
await test("authenticated_orphan_object_cannot_promote",()=>expectRejected(build(mutate("transport",v=>{v.unreferencedObjects=["objects/"+"a".repeat(64)+".gz"];})),"No orphan objects"));
await test("mismatched_local_completion_flags_rejected",()=>{const f=build(),m=f.transport.manifest;m.value.complete_ordinary_H7=false;m.rawText=u.encoded(m.value);m.pin=u.rawMeta(u.bytes(m.rawText));expectRejected(f,"Manifest local completion flags");});
await test("complete_17_member_claim_rejected",()=>{const f=build(),t=f.transport,m=t.manifest,name=OUT+"/native.json";delete m.value.files[name];m.value.raw_file_count--;delete t.filePins[name];delete t.captured[name];m.rawText=u.encoded(m.value);m.pin=u.rawMeta(u.bytes(m.rawText));expectRejected(f,"Exact18 manifest members");});
await test("partial_manifest_stays_diagnostic",()=>{const f=build(),t=f.transport,m=t.manifest;m.value.complete_source=false;m.value.complete_ordinary_H7=false;m.value.validation_error="synthetic partial export";m.rawText=u.encoded(m.value);m.pin=u.rawMeta(u.bytes(m.rawText));t.manifestClaimsComplete=false;const value=check(t,u,refs,f.observed);u.ok(value.status==="DIAGNOSTIC_ONLY"&&value.sourceCompletionAccepted===false,"Partial diagnostic");});
return {format:"ALTERNATE30-DIRECT-H7-COMPLETION-CONSUMER-SYNTHETIC-TESTS-V1",source_binding:u.rawMeta(u.bytes(refs.source_binding)),synthetic_only:true,actual_original_outputs_read:false,producer_validity_executed:false,python_or_native_execution:false,public_certificate_replay:false,fixture_domain:186095,fixture_original_supports:1651,fixture_output_files:18,passed:results.length,total:results.length,results};
}
