function bindH6362Authority(u,git,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),part=p=>({bytes:p.bytes,sha256:p.sha256}),pin=r=>({...u.rawMeta(u.bytes(r)),git_blob:git.gitBlob(u.bytes(r))});
const PINS={"baseline_authority":{"bytes":177330,"sha256":"95fb35149693e259af51b3f680ed686154f21337a3df80a7e0cf96a20611b94a","git_blob":"e31d1bdc0a6d668403d6f937f48c9da0adc8eabd"},"baseline_workflow":{"bytes":8617,"sha256":"7f05cabce3f2beda9d9b1d3905cb651d498aba2bb8f04e86b4f4987705470597","git_blob":"78712d352163c1dedf45275bfdbdcb3050ce2e5a"},"core_delivery":{"bytes":5454,"sha256":"8e41f2de4bb2d4444877612127d919d9f1b55425cbc8f7020a71d96b579d492e","git_blob":"2902e97d16f534d1376aa95a9474b6901d74d8bf"},"primary004_acceptance":{"bytes":11007,"sha256":"89a35f2c2849e0b5944bd397f8f9785dfd69f60b5e22d9ad51ce2aca7d0fdefc","git_blob":"1cbd80fb5e2bf0d623a572d8b1d116d3619579e9"},"primary004_default":{"bytes":9514,"sha256":"5085caff1dec90f1f07ec1e73d7205c8987f4c1cf60b3d846466d565b1d4008a","git_blob":"b2b78e7b6c1a718f09e7a0e7cb220f59d7266f60"},"primary004_authority":{"bytes":26026,"sha256":"896f18fa6e60d8156cf6993ffa03e5da2532e5bf219daceddcd3fa781713a9af","git_blob":"84e553848f4f8e257d30302b742f3b95fb0411bf"},"primary004_verified":{"bytes":93732,"sha256":"37cb5588a79061e76a2b8c42f6d6ab0092abf2116005a2c929c365219986208f","git_blob":"a4286eadda881bcfe03bb79f820407ef28f84aa8"},"primary004_descriptor":{"bytes":380,"sha256":"40dfabd67831a09b1eb77a3d0f7b54c2a530c6aa6805671893be6f105fe03511","git_blob":"d2296002a1b32678e72e16707f4c450f61b70fa6"},"basis_readbacks":{"bytes":100514,"sha256":"c02931f2a1df5ce755483e1757836a414c864556ed1d5c739c760657d5d43c27","git_blob":"14ebce5446195757b0b62f27127cb73f7e86c3a6"}};
for(const[k,p]of Object.entries(PINS))eq(pin(refs[k]),p,"Exact raw binding premise "+k);
const old=u.parse(refs.baseline_authority),core=u.parse(refs.core_delivery),basis=u.parse(refs.basis_readbacks);
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional362_controller001",BASIS="245a3ad42ca33cae1d2d5f96f12ef93c823f9300";
const roles=["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004"],counts={direct:45,primary:99,alternate:41,finite26:65,finite22:63,finite4:50,narrow:47,primary002:69,primary004:47};
ok(old.format==="O30-H6-3100-AUTHORITY-V1"&&old.bound_completed_children===true,"Accepted predecessor authority");
ok(core.prefix===P&&core.authority_binding_pending===true,"Reviewed exact core");
ok(basis.basis===BASIS&&basis.file_count===372&&basis.all_raw_SHA_checked===true&&basis.all_raw_Git_computed===true,"Exact immutable archive basis");
const own=["__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py"];
const data=["roots362.json","routing.json","review/expected_geometry.json","review/expected_interfaces.json","review/fixture_plan.json"];
const current=[...own,...data,...roles.map(r=>"dependencies/"+r+".json")].sort();
eq(Object.keys(refs.current_files).sort(),current,"Exact21 new static files");
for(const name of current)eq(pin(refs.current_files[name]),core.files[name],"Frozen current static file "+name);
const dependencies={},boundaries={},providers={},staticFiles={};
function merge(target,map){for(const[n,p]of Object.entries(map)){ok(n&&!n.startsWith("/")&&!n.includes("\\")&&!n.split("/").some(v=>!v||v==="."||v===".."),"Safe exact path");u.pinShape(p,16<<20);if(target[n])eq(part(target[n]),part(p),"Conflicting dependency");target[n]={...p};}return target;}
for(const role of roles){
 const dep=u.parse(refs.current_files["dependencies/"+role+".json"]);dependencies[role]=dep;
 ok(dep.format==="O30-H6-362-COMPLETED-H7-PREMISE-V1"&&dep.role===role&&dep.accepted_completed_source===true,"Completed dependency "+role);
 eq(Object.keys(dep.proof_inputs).length,counts[role],"Exact child boundary "+role);
 for(const field of ["authority","receipt","default_descriptor"])eq(dep.proof_inputs[dep[field].path],part(dep[field]),"Child metadata member");
 boundaries[role]=dep.proof_inputs;merge(staticFiles,dep.proof_inputs);
}
const priorRoles=roles.filter(r=>r!=="primary004");
eq(Object.keys(refs.baseline_dependencies).sort(),priorRoles.slice().sort(),"Eight accepted predecessor dependencies");
for(const role of priorRoles){
 const raw=refs.baseline_dependencies[role],entry=old.providers[role];eq(part(pin(raw)),part(entry.dependency),"Exact predecessor dependency "+role);
 const expected=u.parse(raw);expected.format="O30-H6-362-COMPLETED-H7-PREMISE-V1";
 eq(dependencies[role],expected,"Only dependency namespace changed "+role);
}
const accept=u.parse(refs.primary004_acceptance),dw=u.parse(refs.primary004_default),pa=u.parse(refs.primary004_authority),receipt=u.parse(refs.primary004_verified),descriptor=u.parse(refs.primary004_descriptor),pd=dependencies.primary004;
ok(accept.status==="ACCEPTED_COMPLETED_ORDINARY_H7_SOURCE"&&accept.sourceCompletionAccepted===true&&accept.source_job_success===true&&accept.complete_ordinary_H7===true,"Independent accepted Source004");
for(const k of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(accept[k]===false,"Accepted local scope");
eq(part(dw.independent_recovery),part(pin(refs.primary004_acceptance)),"Default wrapper acceptance pin");
ok(dw.default_input_count===47&&dw.sourceCompletionAccepted===true,"Accepted default47");
eq(dw.source,accept.source,"Exact original source");eq(dw.source_binding,accept.source_binding,"Exact original source binding");
eq(dw.default_inputs,accept.default_inputs,"Accepted maps agree");eq(pd.proof_inputs,dw.default_inputs,"Bound default47");
eq(accept.authority,part(pin(refs.primary004_authority)),"Accepted authority");eq(accept.receipt,part(pin(refs.primary004_verified)),"Accepted receipt");eq(accept.default_descriptor,part(pin(refs.primary004_descriptor)),"Accepted descriptor");
eq(part(pd.authority),accept.authority,"Dependency authority");eq(part(pd.receipt),accept.receipt,"Dependency receipt");eq(part(pd.default_descriptor),accept.default_descriptor,"Dependency descriptor");
const OUT=pd.prefix+"/runs/actions-"+accept.source.run_id+"-"+accept.source.run_attempt;
eq(pd.receipt.path,OUT+"/verified.json","Actual original receipt path");eq(pd.default_descriptor.path,pd.prefix+"/complete.json","Actual default path");
eq(descriptor,{format:"PRIMARY32-COUNTER-DEFAULT-V1",root:OUT,authority:accept.authority,verified:accept.receipt},"Exact completed descriptor");
ok(receipt.format==="PRIMARY32-COUNTER-COMPLETE-V1"&&receipt.complete_source===true&&receipt.complete_declared_domain===true&&receipt.complete_ordinary_H7===true,"Completed child receipt");
const rc={runtime_source_replies:525,runtime_pure_handoffs:525,selected_supports:418,runtime_counter_callbacks:1050,runtime_actual_OWIN_samples:525,native_counter_callbacks:58275,native_actual_OWIN_deviations:57750,public_batches:4,runtime_batches:1,max_reply_remaining:1};
for(const[k,v]of Object.entries(rc))eq(receipt[k],v,"Accepted child count "+k);
for(const k of ["all_native_interfaces_fresh","all_native_matchings_fresh","all_selected_supports_public_checked","all_OWIN_deviations_actual","all_runtime_forced_handoffs_replayed","all_runtime_OWIN_samples_actual","all_required_batches_complete","issued_state_mutations_rejected","fresh_explicit_and_no_argument_defaults_checked"])ok(receipt[k]===true,"Child completion flag "+k);
eq({...receipt.proof_inputs,[pd.receipt.path]:part(pd.receipt),[pd.default_descriptor.path]:part(pd.default_descriptor)},pd.proof_inputs,"Exact45+receipt+descriptor");
eq(Object.keys(staticFiles).length,372,"Conflict-free nine-child union");
eq(Object.keys(staticFiles).sort(),Object.keys(basis.files).sort(),"Every child premise read from exact basis");
for(const[n,p]of Object.entries(staticFiles)){eq(part(p),part(basis.files[n]),"Basis original raw identity");staticFiles[n]=basis.files[n];}
for(const name of current)staticFiles[P+"/"+name]=pin(refs.current_files[name]);
const code=Object.fromEntries(own.map(n=>[P+"/"+n,pin(refs.current_files[n])]));
for(const role of roles){
 const dep=dependencies[role],oldCode=role==="primary004"?pa.code:old.providers[role].code,providerCode={};
 for(const[n,p]of Object.entries(oldCode)){eq(part(p),part(dep.proof_inputs[n]),"Provider code belongs to exact default");providerCode[n]=staticFiles[n];}
 providers[role]={prefix:dep.prefix,module:dep.module,code:providerCode,dependency:{path:P+"/dependencies/"+role+".json",...pin(refs.current_files["dependencies/"+role+".json"])}};
}
const frame=u.parse(refs.current_files["review/expected_geometry.json"]).frame;
eq(frame.selected_H6_roots,362,"Exact selected root scope");
const inputCounts={static:393,initial:394,receipt:400,explicit:401,default:402};
eq(Object.keys(staticFiles).length,inputCounts.static,"393 static inputs");
const resource={internal_phase_seconds:600,managed_phase_seconds:630,managed_phases:7,overall_seconds:4800,whole_workflow_minutes:100,runtime_batches:3,roots_per_runtime_batch:160,last_runtime_batch_roots:42,complete_export_files:19,export_limits:old.resource_plan.export_limits,runtime_access_scope:"authenticated_cache_inside_bounded_batches",strict_rehash_at_every_runtime_callback:false,cached_phases:["runtime","fixtures"],strict_phases:["geometry","guards","aggregate"],child_certificates_replayed:false,rss_admission_kib:245760,RSS_admission_is_not_an_OS_memory_limit:true};
const a={format:"O30-H6-362-AUTHORITY-V1",prefix:P,basis:BASIS,frame,code,providers,files:staticFiles,absent_initializers:old.absent_initializers,
expected_geometry:{path:P+"/review/expected_geometry.json",...pin(refs.current_files["review/expected_geometry.json"])},
expected_interfaces:{path:P+"/review/expected_interfaces.json",...pin(refs.current_files["review/expected_interfaces.json"])},
expected_fixture_plan:{path:P+"/review/fixture_plan.json",...pin(refs.current_files["review/fixture_plan.json"])},
expected_child_boundary_counts:counts,expected_input_counts:inputCounts,projected_input_counts:inputCounts,
bound_completed_children:true,all_logical_inputs_present_before_execution:true,execution_status:"ready_for_fresh_literal362_gate",
existing_files:Object.keys(basis.files).sort(),new_files:current.map(n=>P+"/"+n).sort(),published_unchanged_own_paths:[],new_files_mean_new_or_revised_bytes:true,
accepted_primary002:old.accepted_primary002,
accepted_primary004:{source:accept.source,recovery:pin(refs.primary004_acceptance),default_map:pin(refs.primary004_default),receipt:{path:pd.receipt.path,...pin(refs.primary004_verified)},descriptor:{path:pd.default_descriptor.path,...pin(refs.primary004_descriptor)},default_input_count:47},
resource_plan:resource,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
const authority=u.encoded(a),authorityPin=pin(authority),workflowEdits=[];let workflow=refs.baseline_workflow;
function replace(before,after){const n=workflow.split(before).length-1;ok(n>0,"Workflow port "+before);workflow=workflow.split(before).join(after);workflowEdits.push({before,after,count:n});}
replace("3100","362");replace("350300","40906");replace("eight completed","nine completed");
replace('{"direct","primary","alternate","finite26","finite22","finite4","narrow","primary002"}','{"direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004"}');
replace("699c77506d2437713c6b3a61291c99ccec4dee97",BASIS);
replace("95fb35149693e259af51b3f680ed686154f21337a3df80a7e0cf96a20611b94a",authorityPin.sha256);
replace("timeout-minutes: 150","timeout-minutes: 100");replace("timeout-minutes: 125","timeout-minutes: 85");replace("7440s","5040s");
const initial=merge({},staticFiles);initial[P+"/authority.json"]=part(authorityPin);
return{authority,authority_pin:authorityPin,workflow,workflow_pin:pin(workflow),workflow_edits:workflowEdits,
 audit:{format:"O30-H6-362-FINAL-BINDING-AUDIT-V1",basis:BASIS,nine_completed_boundaries_exact:true,child_boundary_counts:counts,child_union:372,input_counts:inputCounts,existing_files:372,new_files:21,selected_H6_roots:362,legal_X7_interfaces:40906,runtime_batches:3,complete_exports:19,managed_phases:7,all_child_code_and_metadata_in_defaults:true,all_logical_inputs_present_before_execution:true,archive_restore_required:false,original_output_endpoints_read:false,complete_controller:false,ordinary_opening_complete:false,concrete_Lean_instance:false}};
}
