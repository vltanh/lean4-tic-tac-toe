function testH62552BinderMetadata(u,git,bind,refs){
"use strict";
const a=u.parse(refs.template),p=a.primary_premise,F=p.prefix,OUT=F+"/runs/actions-"+p.source.run_id+"-"+p.source.run_attempt,part=u.pin;
const meta=s=>u.rawMeta(u.bytes(s)),enc=u.encoded,check=(v,m)=>{if(!v)throw Error(m);};
const proof={};for(const [path,pin]of Object.entries(p.static_files))proof[path]=part(pin);
proof[p.authority.path]=part(p.authority);
for(const [name,pin]of Object.entries(p.preoutput_data))proof[OUT+"/"+name]=part(pin);
for(const name of p.gate_outputs)proof[OUT+"/"+name]=meta(enc({synthetic_metadata_only:true,name}));
check(Object.keys(proof).length===97,"97 synthetic receipt paths");
const receipt={format:"PRIMARY32-COUNTER-COMPLETE-V1",complete_source:true,complete_declared_domain:true,complete_ordinary_H7:true,scope:u.parse(refs.primary_expected_data).scope,max_reply_remaining:1,
 whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 runtime_source_replies:53262,runtime_pure_handoffs:53262,selected_supports:3761,runtime_counter_callbacks:106524,runtime_actual_OWIN_samples:53262,native_counter_callbacks:5912082,native_actual_OWIN_deviations:5858820,public_batches:30,runtime_batches:27,
 proof_inputs:proof,synthetic_binder_metadata_only:true};
for(const k of ["all_native_interfaces_fresh","all_native_matchings_fresh","all_selected_supports_public_checked","all_OWIN_deviations_actual","all_runtime_forced_handoffs_replayed","all_runtime_OWIN_samples_actual","all_required_batches_complete","issued_state_mutations_rejected","fresh_explicit_and_no_argument_defaults_checked"])receipt[k]=true;
const verified=enc(receipt),descriptor=enc({format:"PRIMARY32-COUNTER-DEFAULT-V1",root:OUT,authority:part(p.authority),verified:meta(verified)});
const defaults={...proof,[OUT+"/verified.json"]:meta(verified),[F+"/complete.json"]:meta(descriptor)};
const acceptance={format:"PRIMARY32-COUNTER-INDEPENDENT-RECOVERY-V1",status:"ACCEPTED_COMPLETED_ORDINARY_H7_SOURCE",source_job_success:true,sourceCompletionAccepted:true,complete_ordinary_H7:true,
 source:p.source,authority:part(p.authority),expected_data:part(p.expected_data),
 whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 selected_H7_roots:53262,raw_H7_roots:246905,selected_supports:3761,raw_candidate_rows:3800,native_counter_callbacks:5912082,native_actual_OWIN_deviations:5858820,runtime_pure_handoffs:53262,runtime_actual_OWIN_samples:53262,runtime_counter_callbacks:106524,public_support_fixtures:3761,phases:61,files:132,proof_inputs:97,default_proof_inputs:99,default_inputs:defaults,receipt:meta(verified),default_descriptor:meta(descriptor),synthetic_binder_metadata_only:true};
const base={...refs,basis:"1111111111111111111111111111111111111111",primary_acceptance:enc(acceptance),primary_default:enc(defaults),primary_verified:verified,primary_descriptor:descriptor};
const value=bind(u,git,base),final=u.parse(value.authority);
check(u.same(value.audit.input_counts,{static:315,initial:316,receipt:335,explicit:336,default:337}),"Projected closure exact");
check(value.audit.existing_files===308&&value.audit.new_or_revised_files===7,"Basis/current split");
check(final.bound_completed_children===true&&final.all_logical_inputs_present_before_execution===true&&!Object.hasOwn(final,"pending_role"),"Only explicit binding completes");
check(value.workflow===refs.workflow.replace("__AUTHORITY_SHA256__",value.authority_pin.sha256).replace("__BASIS_COMMIT__",base.basis),"Only two workflow literals");
const failures=[];
function reject(name,changes){try{bind(u,git,{...base,...changes});throw Error("Accepted bad fixture "+name);}catch(e){if(String(e.message).startsWith("Accepted bad fixture"))throw e;failures.push({name,rejection:String(e.message)});}}
reject("unaccepted_primary",{primary_acceptance:enc({...acceptance,sourceCompletionAccepted:false})});
reject("wrong_original_job",{primary_acceptance:enc({...acceptance,source:{...p.source,job_id:p.source.job_id+1}})});
reject("wrong_default_boundary",{primary_default:enc({...defaults,[OUT+"/invented.json"]:meta("x")})});
reject("changed_original_verified_bytes",{primary_verified:verified+" "});
const changed=JSON.parse(JSON.stringify(defaults));changed[p.authority.path].sha256="0".repeat(64);
reject("authority_not_in_exact_default",{primary_default:enc(changed),primary_acceptance:enc({...acceptance,default_inputs:changed})});
const deps={...refs.dependencies};deps.direct=enc({...u.parse(deps.direct),accepted_completed_source:false});
reject("changed_completed_sibling",{dependencies:deps});
return {format:"O30-H6-2552-BINDER-SYNTHETIC-TESTS-V1",passed:7,positive:{input_counts:value.audit.input_counts,child_union:value.audit.child_union,existing_files:308,new_or_revised_files:7,two_workflow_literals_only:true},negative:failures,synthetic_metadata_only:true,no_source_or_default_files_written:true,actual_primary_accepted:false,original_outputs_read:false,Python_or_native_executed:false};
}