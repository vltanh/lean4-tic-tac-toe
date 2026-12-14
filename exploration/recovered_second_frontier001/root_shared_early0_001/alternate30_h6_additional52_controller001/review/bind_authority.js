function bindH652Authority(u,git,refs,contextPin){
"use strict";
const FIXED={"baseline_authority":{"git_blob":"f70195cddd3c2387f314423f71a24492701074c6","bytes":219248,"sha256":"68b63cb5e295f2577239a405434db8e7f0e78ee61d0d19080b4f49f79e6054db"},"core_delivery":{"git_blob":"ecb10734813a59291601dadeee5c4492222bded8","bytes":11345,"sha256":"d3ad9390fc415b1b6d609c6b94e6c8349829b42fd8be3ecc246004db25cdf8b4"},"workflow_template":{"git_blob":"6f060c6269b6c3819a962e306ea737421f02e236","bytes":8561,"sha256":"ef8a741d0e96f47bb39ebe9f50c6446b88d02a78edc8e8fd02ad2b73c2df5e67"},"source007_authority":{"git_blob":"e84c4bd37b04d85b6d432e7958a5f9c5f1f3a3da","bytes":26610,"sha256":"842e74b7c8acc46c4f371a1f046ef3410f5e9cd06443ef1138ecab1a53fba5b1"},"source007_expected_data":{"git_blob":"766a89ad16b82718c982b4e3ffea5ee390bc36bc","bytes":11180,"sha256":"c629d01326bb467ce36b69e890cf3fb5ed434f7190c3d728df66687a1b1d8568"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),part=p=>({bytes:p.bytes,sha256:p.sha256}),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),parse=u.parse;
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional52_controller001",S="exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source007";
const priorRoles=["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006"],roles=[...priorRoles,"primary007"],counts={direct:45,primary:99,alternate:41,finite26:65,finite22:63,finite4:50,narrow:47,primary002:69,primary004:47,primary005:44,primary006:44,primary007:44};
const required=["binding_context","stage_basis","basis_readbacks","baseline_authority","baseline_dependencies","core_delivery","current_files","workflow_template","source007_authority","source007_expected_data","source007_source_binding","source007_recovery","source007_bare_default","source007_verified","source007_descriptor","source007_archive"];
eq(Object.keys(refs).sort(),required.sort(),"Exact binding refs");
ok(contextPin&&typeof contextPin.git_blob==="string","External immutable context pin required");
eq(pin(refs.binding_context),contextPin,"Exact external binding context");
const ctx=parse(refs.binding_context);
ok(ctx.format==="O30-H6-52-BINDING-CONTEXT-V1"&&["requirements","bind"].includes(ctx.mode),"Explicit binding mode");
eq(Object.keys(ctx).sort(),["format","mode","dynamic_input_pins"].sort(),"Context keys");
const dynamic=["stage_basis","source007_source_binding","source007_recovery","source007_bare_default","source007_verified","source007_descriptor","source007_archive",...(ctx.mode==="bind"?["basis_readbacks"]:[])];
eq(Object.keys(ctx.dynamic_input_pins).sort(),dynamic.sort(),"All actual binding premises externally pinned");
for(const k of dynamic)eq(pin(refs[k]),ctx.dynamic_input_pins[k],"Exact actual premise "+k);
for(const[k,p]of Object.entries(FIXED))eq(pin(refs[k]),p,"Frozen producer premise "+k);
const stage=parse(refs.stage_basis);
eq(Object.keys(stage).sort(),["format","head_sha","tree_sha","source007_archive","all_original_gzip_staged_readbacks_exact"].sort(),"Immutable stage shape");
ok(stage.format==="O30-H6-52-IMMUTABLE-STAGE-V1"&&/^[0-9a-f]{40}$/.test(stage.head_sha)&&/^[0-9a-f]{40}$/.test(stage.tree_sha),"Actual immutable commit and tree");
ok(stage.all_original_gzip_staged_readbacks_exact===true,"Root's exact staged gzip preservation required");
eq(stage.source007_archive,pin(refs.source007_archive),"Accepted archive on this stage");
const old=parse(refs.baseline_authority),core=parse(refs.core_delivery),sourceAuthority=parse(refs.source007_authority),expected=parse(refs.source007_expected_data);
ok(old.format==="O30-H6-184-AUTHORITY-V1"&&old.bound_completed_children===true,"Accepted184 boundary");
ok(core.format==="O30-H6-52-UNBOUND-PRODUCER-DELIVERY-V1"&&core.prefix===P&&core.child_union_and_authority_bound===false,"Reviewed unbound52 core");
eq(core.exact_port,{files:8,groups:82,replacements:132},"Frozen core port");
const own=["__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py"],data=["roots52.json","routing.json","review/expected_geometry.json","review/expected_interfaces.json","review/fixture_plan.json"];
eq(Object.keys(refs.current_files).sort(),[...own,...data].sort(),"Twelve exact own/data files");
for(const k of [...own,...data])eq(pin(refs.current_files[k]),{git_blob:core.files[k].git_blob,...part(core.files[k])},"Frozen static file "+k);
eq(pin(refs.workflow_template),{git_blob:core.files["review/workflow.template.yml"].git_blob,...part(core.files["review/workflow.template.yml"])},"Frozen ordered-stream template");
eq(Object.keys(refs.baseline_dependencies).sort(),priorRoles.slice().sort(),"Eleven exact accepted predecessor dependencies");
const depObjects={},dependencyTexts={},boundaries={},union={};
function merge(target,map){for(const[n,p]of Object.entries(map)){ok(n&&!n.startsWith("/")&&!n.includes("\\")&&!n.split("/").some(v=>!v||v==="."||v===".."),"Safe exact path");u.pinShape(p,16<<20);if(target[n])eq(part(target[n]),part(p),"Conflicting child path");target[n]={...p};}return target;}
for(const role of priorRoles){const raw=refs.baseline_dependencies[role],pd=old.providers[role];eq(part(pin(raw)),part(pd.dependency),"Exact accepted dependency "+role);const d=parse(raw);ok(d.format==="O30-H6-184-COMPLETED-H7-PREMISE-V1"&&d.accepted_completed_source===true&&d.role===role,"Accepted prior role");ok(Object.keys(d.proof_inputs).length===counts[role],"Exact prior boundary count");for(const field of ["authority","receipt","default_descriptor"])eq(d.proof_inputs[d[field].path],part(d[field]),"Prior metadata member");merge(union,d.proof_inputs);d.format="O30-H6-52-COMPLETED-H7-PREMISE-V1";depObjects[role]=d;dependencyTexts["dependencies/"+role+".json"]=u.encoded(d);boundaries[role]=d.proof_inputs;}
ok(Object.keys(union).length===420,"Exact unchanged eleven-child union");
const accept=parse(refs.source007_recovery),defaultMap=parse(refs.source007_bare_default),receipt=parse(refs.source007_verified),descriptor=parse(refs.source007_descriptor),binding=parse(refs.source007_source_binding),archive=parse(refs.source007_archive);
ok(accept.format==="PRIMARY32-COUNTER-INDEPENDENT-RECOVERY-V1"&&accept.status==="ACCEPTED_COMPLETED_ORDINARY_H7_SOURCE"&&accept.sourceCompletionAccepted===true&&accept.source_job_success===true&&accept.complete_ordinary_H7===true,"Fresh Source007 accepted recovery required");
for(const k of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(accept[k]===false,"Local Source007 scope "+k);
eq(binding.source,accept.source,"Exact original source IDs");
ok(binding.source_outputs_read===false,"Frozen pre-output numeric binding");
eq(part(binding.authority),part(pin(refs.source007_authority)),"Bound source authority");
eq(part(pin(refs.source007_source_binding)),accept.source_binding,"Accepted external source binding");
for(const k of ["run_id","job_id","run_attempt"])ok(Number.isSafeInteger(accept.source[k])&&accept.source[k]>0,"Actual positive source ID");
ok(/^[0-9a-f]{40}$/.test(accept.source.head_sha)&&accept.source.workflow_path===".github/workflows/primary32_counter_h7_source007.yml","Exact Source007 workflow/head");
const OUT=S+"/runs/actions-"+accept.source.run_id+"-"+accept.source.run_attempt;
eq(binding.output,OUT,"Actual original output path");
eq(sourceAuthority.prefix,S,"Exact frozen Source007 namespace");eq(sourceAuthority.selected_positions,36,"Frozen Source007 scope");
eq(accept.authority,part(pin(refs.source007_authority)),"Accepted authority");eq(accept.expected_data,part(pin(refs.source007_expected_data)),"Accepted deterministic data");
eq(accept.receipt,part(pin(refs.source007_verified)),"Accepted original verified bytes");eq(accept.default_descriptor,part(pin(refs.source007_descriptor)),"Accepted original descriptor bytes");
eq(defaultMap,accept.default_inputs,"Exact accepted bare default map");ok(Object.keys(defaultMap).length===44&&accept.default_proof_inputs===44&&accept.proof_inputs===42,"Exact44 default boundary");
for(const[k,v]of Object.entries({selected_H7_roots:36,selected_supports:28,raw_candidate_rows:28,public_support_fixtures:28,files:22,phases:6,native_counter_callbacks:3996,native_actual_OWIN_deviations:3960,runtime_counter_callbacks:72,runtime_actual_OWIN_samples:36,runtime_pure_handoffs:36}))eq(accept[k],v,"Accepted scope "+k);
eq(accept.binding_sha256,expected.binding_sha256,"Frozen pre-output binding transcript");
eq(descriptor,{format:"PRIMARY32-COUNTER-DEFAULT-V1",root:OUT,authority:accept.authority,verified:accept.receipt},"Actual default descriptor");
ok(receipt.format==="PRIMARY32-COUNTER-COMPLETE-V1"&&receipt.complete_source===true&&receipt.complete_declared_domain===true&&receipt.complete_ordinary_H7===true,"Complete original Source007 receipt");
for(const k of ["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(receipt[k]===false,"Original local scope");
const rc={runtime_source_replies:36,runtime_pure_handoffs:36,selected_supports:28,runtime_counter_callbacks:72,runtime_actual_OWIN_samples:36,native_counter_callbacks:3996,native_actual_OWIN_deviations:3960,public_batches:1,runtime_batches:1,max_reply_remaining:1};
for(const[k,v]of Object.entries(rc))eq(receipt[k],v,"Original source count "+k);
for(const k of ["all_native_interfaces_fresh","all_native_matchings_fresh","all_selected_supports_public_checked","all_OWIN_deviations_actual","all_runtime_forced_handoffs_replayed","all_runtime_OWIN_samples_actual","all_required_batches_complete","issued_state_mutations_rejected","fresh_explicit_and_no_argument_defaults_checked"])ok(receipt[k]===true,"Source completion flag "+k);
eq(receipt.scope,expected.scope,"Exact frozen36-position domain");eq(receipt.binding_sha256,expected.binding_sha256,"Original binding transcript");
const authorityPath=S+"/authority.json",verifiedPath=OUT+"/verified.json",descriptorPath=S+"/complete.json";
eq(defaultMap[authorityPath],part(pin(refs.source007_authority)),"Authority belongs to44");
eq(defaultMap[verifiedPath],part(pin(refs.source007_verified)),"Verified belongs to44");
eq(defaultMap[descriptorPath],part(pin(refs.source007_descriptor)),"Descriptor belongs to44");
eq({...receipt.proof_inputs,[verifiedPath]:part(pin(refs.source007_verified)),[descriptorPath]:part(pin(refs.source007_descriptor))},defaultMap,"Exact42+verified+descriptor");
for(const[n,p]of Object.entries(expected.initial_proof_inputs))eq(defaultMap[n],part(p),"Frozen initial source premise");
for(const[n,p]of Object.entries(expected.data))eq(defaultMap[OUT+"/"+n],part(p),"Exact admitted deterministic data");
ok(archive.source_completion_accepted===true&&archive.original_file_count===22&&archive.original_log_retrievals===1&&archive.all_text_readbacks_exact===true,"Explicit accepted original archive required");
eq(archive.source,accept.source,"Archive exact source IDs");
ok(Array.isArray(archive.files),"Archive exact file roster");const ar={};
for(const p of archive.files){ok(typeof p.path==="string"&&!Object.hasOwn(ar,p.path),"Unique archive path");u.pinShape(p,32<<20);ok(/^[0-9a-f]{40}$/.test(p.git_blob),"Archived Git identity");ar[p.path]=p;}
const originalNames=["source.json","index.json","policies.jsonl","source.txt","selection.json","assembly.json","native.json","public-000.json","runtime-000.json","guards.json","verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json","assemble.log","native.log","public-000.log","runtime-000.log","guards.log","aggregate.log"];
const originalPaths=[...originalNames.map(n=>OUT+"/"+n),descriptorPath];ok(originalPaths.length===22,"Expected22 raw originals");
let total=0;for(const n of originalPaths){ok(ar[n],"Original archived member "+n);total+=ar[n].bytes;}
eq(total,accept.verified_raw_file_bytes,"All original raw bytes accounted");
for(const[n,p]of Object.entries(defaultMap))if(n.startsWith(OUT+"/")||n===descriptorPath)eq(part(ar[n]),part(p),"Original default member preserved");
eq(pin(refs.source007_verified),{git_blob:ar[verifiedPath].git_blob,...part(ar[verifiedPath])},"Original receipt Git bytes");eq(pin(refs.source007_descriptor),{git_blob:ar[descriptorPath].git_blob,...part(ar[descriptorPath])},"Original descriptor Git bytes");
ok(archive.files.some(p=>p.git_blob===pin(refs.source007_recovery).git_blob&&u.same(part(p),part(pin(refs.source007_recovery)))),"Independent recovery archived");
ok(archive.files.some(p=>p.path.endsWith("/original_manifest.json")&&u.same(part(p),accept.manifest)),"Original manifest archived");
const dep={format:"O30-H6-52-COMPLETED-H7-PREMISE-V1",role:"primary007",prefix:S,module:"source",accepted_completed_source:true,authority:{path:authorityPath,...part(pin(refs.source007_authority))},receipt:{path:verifiedPath,...part(pin(refs.source007_verified))},default_descriptor:{path:descriptorPath,...part(pin(refs.source007_descriptor))},proof_inputs:defaultMap};
depObjects.primary007=dep;dependencyTexts["dependencies/primary007.json"]=u.encoded(dep);boundaries.primary007=defaultMap;merge(union,defaultMap);ok(Object.keys(union).length===444,"Exact conflict-free12-child union");
const requirements={format:"O30-H6-52-BINDING-REQUIREMENTS-V1",basis:stage.head_sha,basis_tree:stage.tree_sha,child_boundary_counts:counts,child_union:444,files:union,required_scope:{H6_roots:52,X7_interfaces:5876},accepted_source007:accept.source,authority_bound:false,source_completion_claimed:false};
if(ctx.mode==="requirements"){ok(refs.basis_readbacks===null,"Requirements mode has no fabricated readbacks");return{requirements,dependencies:dependencyTexts,authority:null,workflow:null};}
const basis=parse(refs.basis_readbacks);ok(basis.format==="O30-H6-52-BASIS-READBACKS-V1"&&basis.basis===stage.head_sha&&basis.basis_tree===stage.tree_sha&&basis.file_count===444&&basis.all_raw_SHA_checked===true&&basis.all_raw_Git_computed===true,"Exact actual stage readbacks");
eq(Object.keys(basis.files).sort(),Object.keys(union).sort(),"All444 paths present on exact basis");
const staticFiles={};for(const[n,p]of Object.entries(union)){eq(part(p),part(basis.files[n]),"Actual basis identity "+n);ok(/^[0-9a-f]{40}$/.test(basis.files[n].git_blob),"Basis Git identity");staticFiles[n]=basis.files[n];}
const current={...refs.current_files,...dependencyTexts};ok(Object.keys(current).length===24,"Exact24 wrapper additions");
for(const[n,raw]of Object.entries(current))staticFiles[P+"/"+n]=pin(raw);
const code=Object.fromEntries(own.map(n=>[P+"/"+n,pin(current[n])])),providers={};
for(const role of roles){const d=depObjects[role],sourceCode=role==="primary007"?sourceAuthority.code:old.providers[role].code,pcode={};for(const[n,p]of Object.entries(sourceCode)){eq(part(p),part(d.proof_inputs[n]),"Exact provider-code membership");pcode[n]=staticFiles[n];}providers[role]={prefix:d.prefix,module:d.module,code:pcode,dependency:{path:P+"/dependencies/"+role+".json",...pin(dependencyTexts["dependencies/"+role+".json"])}};}
const frame=parse(current["review/expected_geometry.json"]).frame;ok(frame.selected_H6_roots===52,"Literal52 frame");const inputCounts={static:468,initial:469,receipt:473,explicit:474,default:475};eq(Object.keys(staticFiles).length,468,"Exact468 static closure");
const resource={...old.resource_plan,managed_phases:5,runtime_batches:1,last_runtime_batch_roots:52,complete_export_files:15,sequential_verifier_family_disposal:true};
const accepted007={source:accept.source,source_binding:pin(refs.source007_source_binding),recovery:pin(refs.source007_recovery),archive:pin(refs.source007_archive),default_map:pin(refs.source007_bare_default),receipt:{path:verifiedPath,...pin(refs.source007_verified)},descriptor:{path:descriptorPath,...pin(refs.source007_descriptor)},default_input_count:44,immutable_stage:pin(refs.stage_basis)};
const a={format:"O30-H6-52-AUTHORITY-V1",prefix:P,basis:stage.head_sha,basis_tree:stage.tree_sha,frame,code,providers,files:staticFiles,absent_initializers:old.absent_initializers,
expected_geometry:{path:P+"/review/expected_geometry.json",...pin(current["review/expected_geometry.json"])},expected_interfaces:{path:P+"/review/expected_interfaces.json",...pin(current["review/expected_interfaces.json"])},expected_fixture_plan:{path:P+"/review/fixture_plan.json",...pin(current["review/fixture_plan.json"])},
expected_child_boundary_counts:counts,expected_input_counts:inputCounts,projected_input_counts:inputCounts,bound_completed_children:true,all_logical_inputs_present_before_execution:true,execution_status:"ready_for_fresh_literal52_gate",existing_files:Object.keys(basis.files).sort(),new_files:Object.keys(current).map(n=>P+"/"+n).sort(),published_unchanged_own_paths:[],new_files_mean_new_or_revised_bytes:true,
accepted_primary002:old.accepted_primary002,accepted_primary004:old.accepted_primary004,accepted_primary005:old.accepted_primary005,accepted_primary006:old.accepted_primary006,accepted_primary007:accepted007,binding_context:contextPin,resource_plan:resource,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
const authority=u.encoded(a),ap=pin(authority),workflowEdits=[];let workflow=refs.workflow_template;
for(const[before,after]of [["__BASIS_COMMIT__",stage.head_sha],["__AUTHORITY_SHA256__",ap.sha256]]){ok(workflow.split(before).length===2,"Unique final workflow binding");workflow=workflow.replace(before,after);workflowEdits.push({before,after,count:1});}
ok(!/__BASIS_COMMIT__|__AUTHORITY_SHA256__/.test(workflow),"No promoted placeholder");
return{authority,authority_pin:ap,workflow,workflow_pin:pin(workflow),workflow_edits:workflowEdits,dependencies:dependencyTexts,requirements,audit:{format:"O30-H6-52-FINAL-BINDING-AUDIT-V1",basis:stage.head_sha,basis_tree:stage.tree_sha,twelve_completed_boundaries_exact:true,child_boundary_counts:counts,child_union:444,input_counts:inputCounts,existing_files:444,new_files:24,H6_roots:52,X7_interfaces:5876,runtime_batches:1,managed_phases:5,complete_exports:15,accepted_Source007_actual_originals_bound:true,accepted_archive_and_external_binding_checked:true,sequential_verifier_family_disposal:true,original_output_endpoints_read:false,complete_controller:false,ordinary_opening_complete:false,concrete_Lean_instance:false}};
}