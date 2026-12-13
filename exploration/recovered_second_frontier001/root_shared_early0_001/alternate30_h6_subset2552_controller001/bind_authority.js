function bindH62552Authority(u,git,refs){
"use strict";
const {ok,same,parse,encoded,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m),part=p=>({bytes:p.bytes,sha256:p.sha256});
const pin=raw=>({...rawMeta(bytes(raw)),git_blob:git.gitBlob(bytes(raw))});
const TEMPLATE={"bytes":105458,"sha256":"3a4e3e641537c45c6ef01f13acd5f667a0d2549b0912f05b933a9d05e2bf919c"},WORKFLOW={"bytes":8339,"sha256":"964705e126a78d2fdb95455143c425a707b9eb44ff6b18437e49d31a92777f20"};
eq(part(pin(refs.template)),TEMPLATE,"Frozen unbound authority template");
eq(part(pin(refs.workflow)),WORKFLOW,"Frozen workflow template");
const a=parse(refs.template),P=a.prefix,premise=a.primary_premise,F=premise.prefix;
ok(a.format==="O30-H6-2552-AUTHORITY-V1"&&a.bound_completed_children===false&&a.pending_role==="primary","Only primary pending");
ok(typeof refs.basis==="string"&&/^[0-9a-f]{40}$/.test(refs.basis),"Immutable accepted-output basis");
eq(part(pin(refs.primary_expected_data)),part(premise.expected_data),"Frozen independent primary data audit");
const expected=parse(refs.primary_expected_data);
ok(expected.actual_selected_matchings_rechecked===53262&&expected.local_games_checked===false,"Data audit scope");
const accept=parse(refs.primary_acceptance),defaults=parse(refs.primary_default),receipt=parse(refs.primary_verified),descriptor=parse(refs.primary_descriptor);
ok(accept.format==="PRIMARY32-COUNTER-INDEPENDENT-RECOVERY-V1"&&accept.status==="ACCEPTED_COMPLETED_ORDINARY_H7_SOURCE","Accepted primary recovery");
ok(accept.source_job_success===true&&accept.sourceCompletionAccepted===true&&accept.complete_ordinary_H7===true,"Completed original primary source");
eq(accept.source,premise.source,"Exact original primary source");
eq(accept.authority,part(premise.authority),"Original primary authority");
eq(accept.expected_data,part(premise.expected_data),"Original pre-output audit");
for(const key of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(accept[key]===false,"Local child scope");
const expectedCounts={selected_H7_roots:53262,raw_H7_roots:246905,selected_supports:3761,raw_candidate_rows:3800,native_counter_callbacks:5912082,native_actual_OWIN_deviations:5858820,runtime_pure_handoffs:53262,runtime_actual_OWIN_samples:53262,runtime_counter_callbacks:106524,public_support_fixtures:3761,phases:61,files:132,proof_inputs:97,default_proof_inputs:99};
for(const [k,v]of Object.entries(expectedCounts))eq(accept[k],v,"Accepted primary count "+k);
eq(accept.default_inputs,defaults,"Exact root-accepted99 map");
const OUT=F+"/runs/actions-"+premise.source.run_id+"-"+premise.source.run_attempt;
const receiptPin=pin(refs.primary_verified),descriptorPin=pin(refs.primary_descriptor);
eq(part(receiptPin),accept.receipt,"Accepted original verified bytes");
eq(part(descriptorPin),accept.default_descriptor,"Accepted original descriptor bytes");
eq(descriptor,{format:"PRIMARY32-COUNTER-DEFAULT-V1",root:OUT,authority:part(premise.authority),verified:part(receiptPin)},"Exact child descriptor");
ok(receipt.format==="PRIMARY32-COUNTER-COMPLETE-V1"&&receipt.complete_source===true&&receipt.complete_declared_domain===true&&receipt.complete_ordinary_H7===true,"Completed primary receipt");
eq(receipt.scope,expected.scope,"Exact selected child frame and masks");
eq(receipt.max_reply_remaining,1,"Child maximum");
for(const key of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(receipt[key]===false,"Child receipt local scope");
for(const [k,v]of Object.entries({runtime_source_replies:53262,runtime_pure_handoffs:53262,selected_supports:3761,runtime_counter_callbacks:106524,runtime_actual_OWIN_samples:53262,native_counter_callbacks:5912082,native_actual_OWIN_deviations:5858820,public_batches:30,runtime_batches:27}))eq(receipt[k],v,"Child receipt count "+k);
for(const k of ["all_native_interfaces_fresh","all_native_matchings_fresh","all_selected_supports_public_checked","all_OWIN_deviations_actual","all_runtime_forced_handoffs_replayed","all_runtime_OWIN_samples_actual","all_required_batches_complete","issued_state_mutations_rejected","fresh_explicit_and_no_argument_defaults_checked"])ok(receipt[k]===true,"Child completion "+k);
function safe(path){ok(typeof path==="string"&&path&&!path.startsWith("/")&&!path.includes("\\")&&!path.split("/").some(p=>!p||p==="."||p===".."),"Safe exact input path");}
function clean(map){ok(u.object(map),"Pin map");const out={};for(const [path,p]of Object.entries(map)){safe(path);u.pinShape(p,512*1024*1024);out[path]=part(p);}return out;}
function merge(...maps){const out={};for(const map of maps)for(const [path,p]of Object.entries(map)){safe(path);u.pinShape(p,512*1024*1024);if(out[path])eq(part(out[path]),part(p),"Consistent union "+path);if(!out[path]||p.git_blob)out[path]={...part(p),...(p.git_blob?{git_blob:p.git_blob}:{})};}return out;}
const primaryInputs=clean(receipt.proof_inputs);
eq(Object.keys(primaryInputs).sort(),premise.expected_receipt_paths,"Exact97 original receipt paths");
for(const [path,p]of Object.entries(premise.static_files))eq(primaryInputs[path],part(p),"Every primary static input");
eq(primaryInputs[premise.authority.path],part(premise.authority),"Primary authority in receipt");
for(const [name,p]of Object.entries(premise.preoutput_data))eq(primaryInputs[OUT+"/"+name],part(p),"Deterministic original data pin");
const expectedDefault=clean(merge(primaryInputs,{[OUT+"/verified.json"]:receiptPin,[F+"/complete.json"]:descriptorPin}));
eq(defaults,expectedDefault,"Exact97+verified+descriptor boundary");
ok(Object.keys(defaults).length===99,"99 child boundary");
const dependency={format:"O30-H6-2552-COMPLETED-H7-PREMISE-V1",role:"primary",prefix:F,module:"source",accepted_completed_source:true,
 authority:{path:premise.authority.path,...part(premise.authority)},default_descriptor:{path:F+"/complete.json",...part(descriptorPin)},receipt:{path:OUT+"/verified.json",...part(receiptPin)},proof_inputs:defaults};
const dependencyRaw=encoded(dependency),dependencyPin={path:P+"/dependencies/primary.json",...pin(dependencyRaw)};
a.providers.primary.dependency=dependencyPin;
const roles=["direct","primary","alternate","finite26","finite22","finite4","narrow"];
eq(Object.keys(refs.dependencies).sort(),roles.filter(r=>r!=="primary").sort(),"Exact six prior dependencies");
const boundaries={},dependencyPins={};
for(const role of roles){
 const raw=role==="primary"?dependencyRaw:refs.dependencies[role],dep=parse(raw),entry=a.providers[role],dp={path:P+"/dependencies/"+role+".json",...pin(raw)};
 eq(part(dp),part(entry.dependency),"Frozen completed dependency "+role);
 ok(dep.format==="O30-H6-2552-COMPLETED-H7-PREMISE-V1"&&dep.role===role&&dep.prefix===entry.prefix&&dep.module===entry.module&&dep.accepted_completed_source===true,"Dependency contract "+role);
 const pins=clean(dep.proof_inputs);ok(Object.keys(pins).length===a.expected_child_boundary_counts[role],"Boundary count "+role);
 for(const [path,p]of Object.entries(entry.code))eq(pins[path],part(p),"Child code in boundary "+role);
 for(const field of ["authority","receipt","default_descriptor"])eq(pins[dep[field].path],part(dep[field]),"Child metadata in boundary "+role);
 boundaries[role]=pins;dependencyPins[dp.path]=dp;
}
a.files=merge(a.files,...roles.map(role=>boundaries[role]),dependencyPins);
const required=new Set([...Object.keys(a.code),...Object.keys(dependencyPins),P+"/routing.json",
 "exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis001/h6_blockers001/roots2552.json",
 a.expected_geometry.path,a.expected_interfaces.path,a.expected_fixture_plan.path,...roles.flatMap(role=>Object.keys(boundaries[role]))]);
eq(Object.keys(a.files).sort(),[...required].sort(),"No missing or extraneous static inputs");
const counts={static:required.size,initial:required.size+1,receipt:required.size+20,explicit:required.size+21,default:required.size+22};
eq(counts,a.projected_input_counts,"Exact315/316/335/336/337 closure");
a.basis=refs.basis;a.bound_completed_children=true;a.all_logical_inputs_present_before_execution=true;delete a.pending_role;
a.execution_status="ready_for_fresh_literal2552_gate";a.expected_input_counts=counts;
a.accepted_primary={recovery:pin(refs.primary_acceptance),default_map:pin(refs.primary_default),source:accept.source,receipt:{path:OUT+"/verified.json",...receiptPin},descriptor:{path:F+"/complete.json",...descriptorPin},default_input_count:99};
const published=new Set(a.published_unchanged_own_paths);
a.existing_files=Object.keys(a.files).filter(n=>!n.startsWith(P+"/")||published.has(n)).sort();
a.new_files=Object.keys(a.files).filter(n=>n.startsWith(P+"/")&&!published.has(n)).sort();
ok(a.new_files.length===7&&a.existing_files.length===308,"Exact basis/current partition");
const authorityRaw=encoded(a),authorityPin=pin(authorityRaw);
const initialInputs=clean(merge(a.files,{[P+"/authority.json"]:authorityPin}));
ok(Object.keys(initialInputs).length===316,"Exact initial proof union");
let workflow=refs.workflow;
ok(workflow.split("__AUTHORITY_SHA256__").length===2&&workflow.split("__BASIS_COMMIT__").length===2,"Two final workflow literals");
workflow=workflow.replace("__AUTHORITY_SHA256__",authorityPin.sha256).replace("__BASIS_COMMIT__",refs.basis);
const childUnion=clean(merge(...Object.values(boundaries)));
return {authority:authorityRaw,authority_pin:authorityPin,workflow,workflow_pin:pin(workflow),primary_dependency:dependencyRaw,primary_dependency_pin:dependencyPin,initial_inputs:initialInputs,
 audit:{format:"O30-H6-2552-FINAL-BINDING-AUDIT-V1",basis:refs.basis,accepted_primary_source:accept.source,child_boundary_counts:a.expected_child_boundary_counts,child_union:Object.keys(childUnion).length,input_counts:counts,existing_files:a.existing_files.length,new_or_revised_files:a.new_files.length,
 all_seven_completed_child_boundaries_exact:true,all_child_code_and_metadata_in_defaults:true,all_logical_inputs_required_before_execution:true,archive_download_or_restore_required:false,two_workflow_literals_only:true,selected_H6_roots:2552,legal_X7_interfaces:288376,complete_local_H6_controller:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false}};
}