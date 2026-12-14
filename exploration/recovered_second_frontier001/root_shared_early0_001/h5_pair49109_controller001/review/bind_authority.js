function bindH5Pair49109(u,git,r) {
"use strict";
const ok=u.ok,parse=u.parse,enc=u.encoded;
const P="exploration/recovered_second_frontier001/root_shared_early0_001/h5_pair49109_controller001";
const TEMPLATE="exploration/recovered_second_frontier001/root_shared_early0_001/h5_eight20_controller002";
const BASIS="3a22f03de65d48f0d085c2e3b97b51eaba2f268e",TREE="5bd4f73d5156c80297a5f9a16645a93f9217dfc1";
const own=["__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py"];
const roles=["o30","o30_3100","o30_184","o30_4","narrow90"];
const counts={o30:337,o30_3100:391,o30_184:451,o30_4:578,narrow90:37};
const meta=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)});
const part=p=>({bytes:p.bytes,sha256:p.sha256}),full=p=>({...part(p),git_blob:p.git_blob});
const same=(a,b,label)=>ok(enc(a)===enc(b),label);
const a=parse(r.template_authority),proof=parse(r.basis_proof),port=parse(r.core_port),accepted=parse(r.accepted_inputs);
const h64=parse(r.h64_premise),geometry=parse(r.geometry),fixtures=parse(r.fixtures),census=parse(r.constructor_census);
ok(a.prefix===TEMPLATE&&a.format==="H5-EIGHT20-LAZY-AUTHORITY-V1","reviewed code template identity");
ok(accepted.basis===BASIS&&accepted.union_count===713,"accepted routing premise");
same(Object.keys(r.template_code).sort(),[...own].sort(),"seven template modules");
same(Object.keys(r.code).sort(),[...own].sort(),"seven new modules");
same(Object.keys(r.dependencies).sort(),[...roles].sort(),"five dependency descriptors");
same(Object.keys(accepted.providers).sort(),[...roles].sort(),"five accepted providers");
ok(proof.basis===BASIS&&proof.basis_tree===TREE&&proof.file_count===713,"published193 basis");
ok(proof.new_namespace===P&&proof.new_namespace_absent===true&&proof.new_workflow_absent===true,"new namespace/workflow absence");
same(proof.absent_initializers,a.absent_initializers,"initializer exclusions");
same(Object.keys(proof.checked_files).sort(),Object.keys(accepted.proof_inputs).sort(),"all713 accepted paths");
const existing={},boundaryUnion={},providerCode={},deps={};
for(const [path,pin]of Object.entries(proof.checked_files)){
 ok(pin.mode==="100644"&&/^[0-9a-f]{40}$/.test(pin.git_blob),"regular Git leaf "+path);
 same(part(pin),accepted.proof_inputs[path],"accepted raw premise "+path);existing[path]=full(pin);
}
for(const role of roles){
 const p=accepted.providers[role],dep=parse(r.dependencies[role]),ca=parse(r.provider_authorities[role]),cr=parse(r.provider_receipts[role]);
 same(meta(r.provider_authorities[role]),full(p.authority),"accepted authority "+role);
 same(meta(r.provider_receipts[role]),full(p.receipt),"accepted receipt "+role);
 ok(ca.prefix===p.prefix,"provider prefix "+role);
 ok(cr[role==="narrow90"?"complete_local_H6_controller":"complete_source"]===true,"accepted completion "+role);
 same(Object.keys(dep).sort(),["format","role","prefix","module","accepted_completed_source","authority","default_descriptor","receipt","proof_inputs"].sort(),"premise schema "+role);
 ok(dep.format==="H5-EIGHT20-COMPLETED-H6-PREMISE-V1"&&dep.role===role&&dep.prefix===p.prefix&&dep.module==="source"&&dep.accepted_completed_source===true,"premise identity "+role);
 ok(r.code["common.py"].includes('assert dep["format"]=="'+dep.format+'"'),"parser/premise tag "+role);
 const boundary={...cr.proof_inputs,[p.receipt.path]:part(p.receipt)};
 for(const field of ["authority","receipt"]){
  ok(dep[field].path===p[field].path,"premise path "+role+"/"+field);
  same(part(dep[field]),part(p[field]),"premise raw pin "+role+"/"+field);
  if(dep[field].git_blob)ok(dep[field].git_blob===p[field].git_blob,"premise Git pin "+role+"/"+field);
 }
 if(role==="narrow90"){ok(dep.default_descriptor===null&&p.default_descriptor===null,"narrow default");}
 else{
  const dp=p.default_descriptor,descriptor=parse(r.provider_defaults[role]);
  same(meta(r.provider_defaults[role]),full(dp),"accepted default "+role);
  ok(dep.default_descriptor.path===dp.path,"default path "+role);
  same(part(dep.default_descriptor),part(dp),"default metadata "+role);
  same(descriptor.authority,part(p.authority),"default authority "+role);
  same(descriptor.verified,part(p.receipt),"default receipt "+role);
  ok(descriptor.root+"/verified.json"===p.receipt.path,"default root "+role);
  boundary[dp.path]=part(dp);
 }
 same(dep.proof_inputs,boundary,"exact accepted boundary "+role);
 ok(Object.keys(boundary).length===counts[role]&&counts[role]===p.default_count,"accepted boundary count "+role);
 for(const [path,pin]of Object.entries(boundary)){
  same(part(existing[path]||{}),pin,"basis includes accepted boundary "+role+"/"+path);
  if(boundaryUnion[path])same(boundaryUnion[path],pin,"shared accepted path "+path);boundaryUnion[path]=pin;
 }
 providerCode[role]={};
 for(const path of Object.keys(ca.code)){ok(path.startsWith(p.prefix+"/")&&existing[path],"accepted own code "+role);same(part(ca.code[path]),part(existing[path]),"accepted code pin "+role);providerCode[role][path]=existing[path];}
 ok(Object.keys(providerCode[role]).length===(role==="narrow90"?5:7),"provider code census "+role);
 if(role!=="o30_4")ok(r.dependencies[role]===r.template_dependencies[role],"unchanged inherited descriptor "+role);
 deps[role]={path:P+"/dependencies/"+role+".json",...meta(r.dependencies[role])};
}
same(boundaryUnion,accepted.proof_inputs,"five-boundary exact union");
ok(h64.sourceCompletionAccepted===true&&h64.accepted_fixed_O6_30_H6.after===6308&&h64.accepted_H5_at_basis===25,"accepted H64 provenance");
same(h64.roots,[27198,131295,173202,176033],"four H64 roots");
same(full(h64.internal),full(accepted.providers.o30_4.receipt),"H64 accepted internal receipt");
for(const name of own){
 let value=r.template_code[name];
 for(const op of port.operations[name]){ok(Number.isSafeInteger(op.count)&&op.count>0&&typeof op.old==="string"&&op.old,"exact edit shape");ok(value.split(op.old).length===op.count+1,"core occurrence "+name+"/"+op.label);value=value.split(op.old).join(op.replacement);}
 ok(value===r.code[name],"exact core port "+name);
 same(full(port.targets[name]),meta(value),"core target "+name);
}
const frame={base_x:[0,1,60,120],before_o4:[4,31,33,62],selected_X5:[49,109],selected_O5:91,selected_H5_roots:2,legal_X6_interfaces:230,local_H5_only:true,rank_semantics:"actual_free_cells",max_start_remaining:115};
ok(geometry.format==="H5-PAIR49109-GEOMETRY-V1"&&fixtures.format==="H5-PAIR49109-FIXTURE-PLAN-V1","fresh data protocols");
same(geometry.frame,frame,"fresh geometry frame");same(fixtures.frame,frame,"fresh fixture frame");
ok(geometry.X6_interfaces===230&&geometry.geometric_X7_interfaces===25990&&geometry.distinct_H6_children===229,"fresh geometry totals");
ok(fixtures.rows.length===282&&fixtures.ordinary_fixture_count===282&&fixtures.fixture_batches.length===16&&fixtures.all_first_X6_fullplay_count===230,"fullplay coverage");
ok(new Set(fixtures.rows.filter(p=>p.scenario==="ordinary").map(p=>p.H5_move+"/"+p.X6_move)).size===230,"every first branch has fullplay");
ok(census.format==="H5-PAIR49109-CONSTRUCTOR-CENSUS-V1"&&census.geometry===10&&census.runtime===15&&census.aggregate===30&&census.guards===36,"constructor census");
const code={},fresh={},providers={};
for(const name of own){const path=P+"/"+name;code[path]=meta(r.code[name]);fresh[path]=code[path];}
for(const role of roles){fresh[deps[role].path]=full(deps[role]);providers[role]={prefix:accepted.providers[role].prefix,module:"source",code:providerCode[role],dependency:deps[role]};}
const gp={path:P+"/preoutput/expected_geometry.json",...meta(r.geometry)},fp={path:P+"/preoutput/fixture_plan.json",...meta(r.fixtures)};
fresh[gp.path]=full(gp);fresh[fp.path]=full(fp);
ok(Object.keys(fresh).length===14&&Object.keys(existing).length===713&&Object.keys(fresh).every(p=>!(p in existing)),"713 plus14 disjoint inputs");
const files={...existing,...fresh};ok(Object.keys(files).length===727,"727 static inputs");
const phases=["geometry","runtime",...fixtures.fixture_batches.map((b,i)=>{ok(b.number===i&&b.phase==="fixtures"+String(i).padStart(3,"0"),"fixture phase order");return b.phase;}),"guards","aggregate"];
const resource={...a.resource_plan,phases,fixture_batches:16,ordinary_fixture_count:282,expected_text_exports:45,
 internal_seconds:Object.fromEntries(phases.map(p=>[p,a.resource_plan.internal_seconds[p]])),
 parent_watchdogs:Object.fromEntries(phases.map(p=>[p,a.resource_plan.parent_watchdogs[p]]))};
ok(phases.length===20&&resource.aggregate_RSS_admission_kib===245760&&resource.overall_seconds===7200,"unchanged resource caps");
for(const p of phases)ok(resource.internal_seconds[p]===(["runtime","guards"].includes(p)?1200:600)&&resource.parent_watchdogs[p]===resource.internal_seconds[p]+30,"phase resource "+p);
function pins(x){if(typeof x==="string")return meta(x);ok(x&&typeof x==="object","binding raw input");return Object.fromEntries(Object.entries(x).map(([k,v])=>[k,pins(v)]));}
const spec={format:"H5-PAIR49109-AUTHORITY-V1",prefix:P,basis:BASIS,basis_tree:TREE,
 frame,code,providers,files,existing_files:existing,new_files:fresh,absent_initializers:proof.absent_initializers,
 expected_geometry:gp,expected_fixture_plan:fp,expected_child_boundary_counts:counts,
 expected_input_counts:{static:727,initial:728,receipt:747,explicit:748,default:749},
 accepted_H5_at_basis:25,additional_H5_pending_acceptance:2,conditional_H5_on_frozen_basis:27,accepted_H6_at_basis:6308,
 accepted_H64:{record:meta(r.h64_premise),source:h64.source,internal_receipt:h64.internal,recovery:h64.recovery,default_inputs:h64.bare_default},
 all_logical_inputs_present_before_execution:true,bound_completed_children:true,
 execution_status:"pending_fresh_original_pair49109_H5_gate",whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 provider_lifetime:{strategy:"state_owned_handles_weak_role_cache",resource_caps_unchanged:true,all_static_roles_checked:true,
  static_provider_constructors_per_Family:5,runtime_callback_provider_constructions:5,static_API_classes_only_in_method_snapshot:true,
  retained_states_keep_their_exact_provider:true,no_universal_constant_memory_claim_for_arbitrarily_retained_states:true,
  constructor_census:meta(r.constructor_census),actual_fit_requires_fresh_complete_gate:true},
 code_template:{prefix:TEMPLATE,production_freeze:meta(r.template_freeze),used_only_as_reviewed_code_template:true,unaccepted_runtime_outputs_imported:false},
 resource_plan:resource,binding_input_pins:pins(r)};
const authority=enc(spec),authorityPin=meta(authority);let workflow=r.template_workflow;const edits=[];
function replace(old,replacement,label,count=1){ok(workflow.split(old).length===count+1,"workflow occurrence "+label);workflow=workflow.split(old).join(replacement);edits.push({label,old,replacement,count});}
replace("h5_eight20_controller002","h5_pair49109_controller001","isolated namespace",workflow.split("h5_eight20_controller002").length-1);
replace("h5-eight20-controller002","h5-pair49109-controller001","concurrency");
replace("H5-EIGHT20-LAZY-AUTHORITY-V1","H5-PAIR49109-AUTHORITY-V1","authority protocol");
replace("927eb82b7641cad14d761673f009083263624771",BASIS,"accepted basis");
replace(meta(r.template_authority).sha256,authorityPin.sha256,"authority hash");
replace("name: Complete eight-H5 continuations with state-owned providers","name: Complete ordinary H5 continuations for cells49 and109","workflow title");
replace("nine completed H6 children","five completed H6 children","child roster title");
replace('spec["memory_repair"]','spec["provider_lifetime"]',"lifetime metadata",2);
replace('{"o30","o30_3100","o30_362","o30_184","o30_52","o30_34","o30_20","narrow90","shared9"}','{"o30","o30_3100","o30_184","o30_4","narrow90"}',"five declared providers");
replace('spec["frame"]["selected_X5"]==[14,19,54,69,74,79,89,114] and spec["frame"]["selected_H5_roots"]==8','spec["frame"]["selected_X5"]==[49,109] and spec["frame"]["selected_H5_roots"]==2',"two exact roots");
replace('spec["frame"]["legal_X6_interfaces"]==920','spec["frame"]["legal_X6_interfaces"]==230',"first interface census");
replace("h5-eight20-lazy002-compile-","h5-pair49109-compile-","private compiler workspace");
replace('"H5_roots":8','"H5_roots":2',"reported roots");
replace('"legal_X6_interfaces":920','"legal_X6_interfaces":230',"reported first interfaces");
replace("Run all920 first H5 replies and392 ordinary full-play continuations","Run all230 first H5 replies and282 ordinary full-play continuations","fixture phase title");
replace("name: h5-eight20-lazy002-","name: h5-pair49109-","artifact namespace");
return {authority,workflow,workflow_port:{format:"H5-PAIR49109-WORKFLOW-PORT-V1",baseline:meta(r.template_workflow),target:meta(workflow),operations:edits},
 audit:{format:"H5-PAIR49109-BINDING-AUDIT-V1",status:"PASS_PREOUTPUT_BINDING",basis:BASIS,basis_tree:TREE,
 authority:authorityPin,workflow:meta(workflow),accepted_child_inputs:713,static_inputs:727,initial_inputs:728,
 receipt_inputs:747,explicit_inputs:748,default_inputs:749,H5_roots:2,first_callbacks:230,second_callbacks:25990,
 ordinary_fixtures:282,fixture_batches:16,phases:20,success_exports:45,declared_provider_roles:roles,
 core_port_exact:true,dependency_tags_compatible:true,all_accepted_provider_boundaries_reconstructed:true,
 inherited_four_descriptors_byte_identical:true,resource_caps_unchanged:true,all_first_branches_have_fullplays:true,
 actual_runtime_fit_established:false,source_admission:false,original_output_endpoints_read:0}};
}