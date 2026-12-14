function bindH6184Authority(u,git,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),part=p=>({bytes:p.bytes,sha256:p.sha256}),pin=r=>({...u.rawMeta(u.bytes(r)),git_blob:git.gitBlob(u.bytes(r))}),exact=p=>({bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob});
const PINS={"baseline_authority":{"bytes":190432,"sha256":"0a48e45c5f3f1b5d3bf2f5deafa7f0c27dedd197dde3e00891d987f44f9eda31","git_blob":"7f71979229371a5f6dd2f07b8e396784afd75461"},"core_delivery":{"bytes":10305,"sha256":"fc6137e740f09749605ee9f92324182bf8a323ab1f3882207f4de97144fdfff3","git_blob":"6abc7b710217d1272cfeb7526f34084906913a10"},"workflow_template":{"bytes":8573,"sha256":"95e18dd6a9ed8f2f1aa9dd04a8d9c010e1e8e594e6033a3bb3f06a8024965dcc","git_blob":"80fcf7c571ae0a7502c10b266967e7f33dd7437d"},"basis_readbacks":{"bytes":113521,"sha256":"e2764e02f0c21b7d6f5c50118901546216fb70c0901add143d3c62cfd8fde05d","git_blob":"696c7ba34cef0a23d699b3ad98db71eb5177d529"},"primary005_acceptance":{"bytes":10528,"sha256":"f2338a38fdc3302d1a82abdb676cdc76e1edc0dbfeab1cd340ca5ecc977f108c","git_blob":"38b14d50d2f827ec6fc01a7daec55fd133fd424a"},"primary005_bare_default":{"bytes":8204,"sha256":"53db1a6d7f9ad25efe6ca4c80126ece08452cc1e86f2508f438582ca37459f4d","git_blob":"1e1cc9b3f3ba0422c6cd8c8ad8ac6a706f8b294e"},"primary005_authority":{"bytes":27967,"sha256":"b9a6d23589176b9814a4649ec9c0b820b1f7654fab0ccf19aec6b8f26566975e","git_blob":"238a8ed0b3eb33594c0cb32067944eeef31285eb"},"primary005_verified":{"bytes":13558,"sha256":"a5526bd2d05332d57b5ed1bae7610e2cc3884aabdf12a968f27b67af36c468ea","git_blob":"66814abbd622bd37c6882facc4664dba185a5a3d"},"primary005_descriptor":{"bytes":390,"sha256":"c5ee1d6d0d42fb50f4b072981ec9292f53d1b2497028e3c509214c8b317fb678","git_blob":"e20981a5337bd3a216b20844302a6635bced28d0"},"primary006_acceptance":{"bytes":10301,"sha256":"89612a28e42c229c4c55b995ea69538ae4235379afec387b57bf173f33ccc9c0","git_blob":"74a8e72e10625b95d1e23c71872eaabae21cd77a"},"primary006_bare_default":{"bytes":7977,"sha256":"28767037cdcd99f1deb8a51927207fbd9b651ea6751057c959c277a56d0255b6","git_blob":"709218982aa2cab46d0d1d0cd40d89702e2cd365"},"primary006_authority":{"bytes":27084,"sha256":"8749eda3730737c0c5b5f2f08e5dd899ced3a0b91281e90e625098a3eeb19ff7","git_blob":"6c78f9aba4b37a6461a112e8a37eb69280025fd2"},"primary006_verified":{"bytes":33717,"sha256":"1e699d4425d0503be6a77215e23f55db8a230d000af06930de00818896b49514","git_blob":"c27cd3c8727b7f10e0a8870c9d10d5b444295085"},"primary006_descriptor":{"bytes":380,"sha256":"589937189b6c882fff0161e6de09a4b35d4115ea2a744311b4105d293da5f82a","git_blob":"e346e23b36a0b916f51614d80ec71197bd6e6a71"}};
for(const[k,p]of Object.entries(PINS))eq(pin(refs[k]),p,"Exact raw binding premise "+k);
const old=u.parse(refs.baseline_authority),core=u.parse(refs.core_delivery),basis=u.parse(refs.basis_readbacks);
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional184_controller001",BASIS="06e6697e6983b882b9b4d0309efbdb5a06979e0b";
const priorRoles=["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004"];
const roles=[...priorRoles,"primary005","primary006"],counts={direct:45,primary:99,alternate:41,finite26:65,finite22:63,finite4:50,narrow:47,primary002:69,primary004:47,primary005:44,primary006:44};
ok(old.format==="O30-H6-362-AUTHORITY-V1"&&old.bound_completed_children===true,"Accepted predecessor authority");
ok(core.prefix===P&&core.authority_bound===false&&core.port.groups===81&&core.port.replacements===111,"Final reviewed unbound core");
ok(basis.basis===BASIS&&basis.file_count===420&&basis.all_raw_SHA_checked===true&&basis.all_raw_Git_computed===true,"Exact immutable archive basis");
const own=["__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py"];
const data=["roots184.json","routing.json","review/expected_geometry.json","review/expected_interfaces.json","review/fixture_plan.json"];
const current=[...own,...data,...roles.map(r=>"dependencies/"+r+".json")].sort();
eq(Object.keys(refs.current_files).sort(),current,"Exact23 static files");
for(const name of [...own,...data])eq(pin(refs.current_files[name]),exact(core.files[name]),"Frozen static file "+name);
const dependencies={},boundaries={},providers={},staticFiles={},newAuthority={},newAcceptance={},acceptedNew={};
function merge(target,map){for(const[n,p]of Object.entries(map)){ok(n&&!n.startsWith("/")&&!n.includes("\\")&&!n.split("/").some(v=>!v||v==="."||v===".."),"Safe exact path");u.pinShape(p,16<<20);if(target[n])eq(part(target[n]),part(p),"Conflicting dependency");target[n]={...p};}return target;}
eq(Object.keys(refs.baseline_dependencies).sort(),priorRoles.slice().sort(),"Nine accepted predecessor dependencies");
for(const role of priorRoles){
 const raw=refs.baseline_dependencies[role],entry=old.providers[role];eq(part(pin(raw)),part(entry.dependency),"Exact predecessor dependency "+role);
 const expected=u.parse(raw);expected.format="O30-H6-184-COMPLETED-H7-PREMISE-V1";
 eq(u.parse(refs.current_files["dependencies/"+role+".json"]),expected,"Only dependency namespace changed "+role);
}
for(const role of roles){
 const dep=u.parse(refs.current_files["dependencies/"+role+".json"]);dependencies[role]=dep;
 ok(dep.format==="O30-H6-184-COMPLETED-H7-PREMISE-V1"&&dep.role===role&&dep.accepted_completed_source===true,"Completed dependency "+role);
 eq(Object.keys(dep).sort(),["format","role","prefix","module","accepted_completed_source","authority","receipt","default_descriptor","proof_inputs"].sort(),"Strict dependency shape");
 eq(Object.keys(dep.proof_inputs).length,counts[role],"Exact child boundary "+role);
 for(const field of ["authority","receipt","default_descriptor"])eq(dep.proof_inputs[dep[field].path],part(dep[field]),"Child metadata member");
 boundaries[role]=dep.proof_inputs;merge(staticFiles,dep.proof_inputs);
}
for(const [role,selected,supports]of [["primary005",30,12],["primary006",150,116]]){
 const accept=u.parse(refs[role+"_acceptance"]),defaultMap=u.parse(refs[role+"_bare_default"]),pa=u.parse(refs[role+"_authority"]),receipt=u.parse(refs[role+"_verified"]),descriptor=u.parse(refs[role+"_descriptor"]),pd=dependencies[role];
 newAuthority[role]=pa;newAcceptance[role]=accept;
 ok(accept.status==="ACCEPTED_COMPLETED_ORDINARY_H7_SOURCE"&&accept.sourceCompletionAccepted===true&&accept.source_job_success===true&&accept.complete_ordinary_H7===true,"Independent accepted "+role);
 for(const k of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(accept[k]===false,"Accepted local scope "+role);
 eq(defaultMap,accept.default_inputs,"Accepted bare map agrees");eq(pd.proof_inputs,defaultMap,"Bound default44");
 eq(accept.default_proof_inputs,44,"Accepted default count");eq(accept.proof_inputs,42,"Accepted proof count");
 eq(accept.selected_H7_roots,selected,"Accepted selected roots");eq(accept.selected_supports,supports,"Accepted supports");
 eq(accept.files,22,"Accepted export count");eq(accept.phases,6,"Accepted phase count");
 eq(accept.authority,part(pin(refs[role+"_authority"])),"Accepted authority");eq(accept.receipt,part(pin(refs[role+"_verified"])),"Accepted receipt");eq(accept.default_descriptor,part(pin(refs[role+"_descriptor"])),"Accepted descriptor");
 eq(part(pd.authority),accept.authority,"Dependency authority");eq(part(pd.receipt),accept.receipt,"Dependency receipt");eq(part(pd.default_descriptor),accept.default_descriptor,"Dependency descriptor");
 eq(pa.prefix,pd.prefix,"Authority prefix");
 const OUT=pd.prefix+"/runs/actions-"+accept.source.run_id+"-"+accept.source.run_attempt;
 eq(pd.receipt.path,OUT+"/verified.json","Actual original receipt path");eq(pd.default_descriptor.path,pd.prefix+"/complete.json","Actual default path");
 eq(descriptor,{format:"PRIMARY32-COUNTER-DEFAULT-V1",root:OUT,authority:accept.authority,verified:accept.receipt},"Exact completed descriptor");
 ok(receipt.format==="PRIMARY32-COUNTER-COMPLETE-V1"&&receipt.complete_source===true&&receipt.complete_declared_domain===true&&receipt.complete_ordinary_H7===true,"Completed child receipt");
 const rc={runtime_source_replies:selected,runtime_pure_handoffs:selected,selected_supports:supports,runtime_counter_callbacks:2*selected,runtime_actual_OWIN_samples:selected,native_counter_callbacks:111*selected,native_actual_OWIN_deviations:110*selected,public_batches:1,runtime_batches:1,max_reply_remaining:1};
 for(const[k,v]of Object.entries(rc))eq(receipt[k],v,"Accepted child count "+role+"/"+k);
 for(const k of ["all_native_interfaces_fresh","all_native_matchings_fresh","all_selected_supports_public_checked","all_OWIN_deviations_actual","all_runtime_forced_handoffs_replayed","all_runtime_OWIN_samples_actual","all_required_batches_complete","issued_state_mutations_rejected","fresh_explicit_and_no_argument_defaults_checked"])ok(receipt[k]===true,"Child completion flag "+role+"/"+k);
 eq(receipt.binding_sha256,accept.binding_sha256,"Accepted original binding digest");
 eq({...receipt.proof_inputs,[pd.receipt.path]:part(pd.receipt),[pd.default_descriptor.path]:part(pd.default_descriptor)},pd.proof_inputs,"Exact42+receipt+descriptor");
 acceptedNew[role]={source:accept.source,recovery:pin(refs[role+"_acceptance"]),default_map:pin(refs[role+"_bare_default"]),receipt:{path:pd.receipt.path,...pin(refs[role+"_verified"])},descriptor:{path:pd.default_descriptor.path,...pin(refs[role+"_descriptor"])},default_input_count:44};
}
eq(Object.keys(staticFiles).length,420,"Conflict-free eleven-child union");
eq(Object.keys(staticFiles).sort(),Object.keys(basis.files).sort(),"Every child premise read from exact basis");
for(const[n,p]of Object.entries(staticFiles)){eq(part(p),part(basis.files[n]),"Basis original raw identity");staticFiles[n]=basis.files[n];}
for(const name of current)staticFiles[P+"/"+name]=pin(refs.current_files[name]);
const code=Object.fromEntries(own.map(n=>[P+"/"+n,pin(refs.current_files[n])]));
for(const role of roles){
 const dep=dependencies[role],oldCode=newAuthority[role]?newAuthority[role].code:old.providers[role].code,providerCode={};
 for(const[n,p]of Object.entries(oldCode)){eq(part(p),part(dep.proof_inputs[n]),"Provider code belongs to exact default");providerCode[n]=staticFiles[n];}
 providers[role]={prefix:dep.prefix,module:dep.module,code:providerCode,dependency:{path:P+"/dependencies/"+role+".json",...pin(refs.current_files["dependencies/"+role+".json"])}};
}
const frame=u.parse(refs.current_files["review/expected_geometry.json"]).frame;
eq(frame.selected_H6_roots,184,"Exact selected root scope");
const inputCounts={static:443,initial:444,receipt:449,explicit:450,default:451};
eq(Object.keys(staticFiles).length,inputCounts.static,"443 static inputs");
const resource={internal_phase_seconds:600,managed_phase_seconds:630,managed_phases:6,overall_seconds:4800,whole_workflow_minutes:100,runtime_batches:2,roots_per_runtime_batch:160,last_runtime_batch_roots:24,complete_export_files:17,export_limits:old.resource_plan.export_limits,runtime_access_scope:"authenticated_cache_inside_bounded_batches",strict_rehash_at_every_runtime_callback:false,cached_phases:["runtime","fixtures"],strict_phases:["geometry","guards","aggregate"],child_certificates_replayed:false,rss_admission_kib:245760,RSS_admission_is_not_an_OS_memory_limit:true,sequential_verifier_family_disposal:true};
const a={format:"O30-H6-184-AUTHORITY-V1",prefix:P,basis:BASIS,frame,code,providers,files:staticFiles,absent_initializers:old.absent_initializers,
expected_geometry:{path:P+"/review/expected_geometry.json",...pin(refs.current_files["review/expected_geometry.json"])},
expected_interfaces:{path:P+"/review/expected_interfaces.json",...pin(refs.current_files["review/expected_interfaces.json"])},
expected_fixture_plan:{path:P+"/review/fixture_plan.json",...pin(refs.current_files["review/fixture_plan.json"])},
expected_child_boundary_counts:counts,expected_input_counts:inputCounts,projected_input_counts:inputCounts,
bound_completed_children:true,all_logical_inputs_present_before_execution:true,execution_status:"ready_for_fresh_literal184_gate",
existing_files:Object.keys(basis.files).sort(),new_files:current.map(n=>P+"/"+n).sort(),published_unchanged_own_paths:[],new_files_mean_new_or_revised_bytes:true,
accepted_primary002:old.accepted_primary002,accepted_primary004:old.accepted_primary004,
accepted_primary005:acceptedNew.primary005,accepted_primary006:acceptedNew.primary006,
resource_plan:resource,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
const authority=u.encoded(a),authorityPin=pin(authority),workflowEdits=[];let workflow=refs.workflow_template;
eq(pin(workflow),exact(core.files["review/workflow.template.yml"]),"Reviewed workflow template");
function replace(before,after){const n=workflow.split(before).length-1;ok(n===1,"Unique workflow binding placeholder "+before);workflow=workflow.split(before).join(after);workflowEdits.push({before,after,count:n});}
replace("__BASIS_COMMIT__",BASIS);replace("__AUTHORITY_SHA256__",authorityPin.sha256);
ok(!workflow.includes("__BASIS_COMMIT__")&&!workflow.includes("__AUTHORITY_SHA256__"),"No unbound workflow placeholders");
return{authority,authority_pin:authorityPin,workflow,workflow_pin:pin(workflow),workflow_edits:workflowEdits,
 audit:{format:"O30-H6-184-FINAL-BINDING-AUDIT-V1",basis:BASIS,eleven_completed_boundaries_exact:true,child_boundary_counts:counts,child_union:420,input_counts:inputCounts,existing_files:420,new_files:23,selected_H6_roots:184,legal_X7_interfaces:20792,runtime_batches:2,complete_exports:17,managed_phases:6,all_child_code_and_metadata_in_defaults:true,all_logical_inputs_present_before_execution:true,archive_restore_required:false,accepted005_and006_actual_originals_bound:true,sequential_verifier_family_disposal:true,original_output_endpoints_read:false,complete_controller:false,ordinary_opening_complete:false,concrete_Lean_instance:false}};
}