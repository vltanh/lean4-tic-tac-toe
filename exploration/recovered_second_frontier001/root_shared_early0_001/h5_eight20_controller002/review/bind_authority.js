function bindH5Eight20Lazy(u,git,r) {
"use strict";
const ok=u.ok,parse=u.parse,enc=u.encoded,P="exploration/recovered_second_frontier001/root_shared_early0_001/h5_eight20_controller002";
const OLD=P.replace("002","001"),BASIS="927eb82b7641cad14d761673f009083263624771",TREE="3daa2d83c3d4f990b62e2d5643cfeb0858280d35";
const own=["__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py"];
const roles=["o30","o30_3100","o30_362","o30_184","o30_52","o30_34","o30_20","narrow90","shared9"];
const meta=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)}),part=p=>({bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob});
const same=(a,b,label)=>ok(enc(a)===enc(b),label);
const a=parse(r.baseline_authority),proof=parse(r.basis_proof),port=parse(r.core_port),memory=parse(r.memory_basis);
ok(a.prefix===OLD&&a.format==="H5-EIGHT20-AUTHORITY-V1","failed001 source identity");
same(Object.keys(r.code).sort(),[...own].sort(),"seven new modules");
same(Object.keys(r.dependencies).sort(),[...roles].sort(),"nine dependencies");
for(const role of roles){
 const dep=parse(r.dependencies[role]);
 ok(dep.format==="H5-EIGHT20-COMPLETED-H6-PREMISE-V1","original premise format "+role);
 ok(r.code["common.py"].includes('assert dep["format"]=="'+dep.format+'"'),"parser/premise compatibility "+role);
}

ok(proof.basis===BASIS&&proof.basis_tree===TREE&&proof.file_count===815,"published195 basis");
ok(proof.new_namespace===P&&proof.new_namespace_absent===true&&proof.new_workflow_absent===true,"new002 absence");
same(proof.absent_initializers,a.absent_initializers,"initializer exclusions");
same(Object.keys(proof.checked_files).sort(),Object.keys(a.existing_files).sort(),"all815 old accepted files");
for(const [path,pin]of Object.entries(a.existing_files)){same(part(proof.checked_files[path]),part(pin),"basis file "+path);ok(proof.checked_files[path].mode==="100644","regular file "+path);}
for(const name of own){
 let value=r.baseline_code[name];
 for(const op of port.operations[name]){const count=op.count===undefined?1:op.count;ok(Number.isSafeInteger(count)&&count>0,"positive edit count");ok(value.split(op.old).length===count+1,"exact port occurrence "+name+"/"+op.label);value=value.split(op.old).join(op.replacement);}
 ok(value===r.code[name],"exact new module "+name);
 same(part(port.targets[name]),meta(r.code[name]),"port target "+name);
}
const geometry=parse(r.geometry),fixtures=parse(r.fixtures);
ok(geometry.format==="H5-EIGHT20-LAZY-GEOMETRY-V1"&&fixtures.format==="H5-EIGHT20-LAZY-FIXTURE-PLAN-V1","new data protocols");
same(geometry.frame,a.frame,"same frame geometry");same(fixtures.frame,a.frame,"same frame fixtures");
const g0=parse(r.baseline_geometry),f0=parse(r.baseline_fixtures);
geometry.format=g0.format;fixtures.format=f0.format;
same(geometry,g0,"unchanged entire geometry");same(fixtures,f0,"unchanged entire fixture plan");
const code={},dependencies={},fresh={};
for(const name of own){const path=P+"/"+name;code[path]=meta(r.code[name]);fresh[path]=code[path];}
for(const role of roles){
 const path=P+"/dependencies/"+role+".json",pin=meta(r.dependencies[role]);
 same(pin,part(a.providers[role].dependency),"same accepted dependency bytes "+role);
 dependencies[role]={path,...pin};fresh[path]=pin;
}
const gp={path:P+"/preoutput/expected_geometry.json",...meta(r.geometry)},fp={path:P+"/preoutput/fixture_plan.json",...meta(r.fixtures)};
fresh[gp.path]=part(gp);fresh[fp.path]=part(fp);ok(Object.keys(fresh).length===18,"18 own inputs");
const existing=a.existing_files;ok(Object.keys(existing).length===815,"815 accepted inputs");
ok(Object.keys(fresh).every(p=>!(p in existing)),"disjoint new namespace");
const files={...existing,...fresh};ok(Object.keys(files).length===833,"833 static inputs");
const providers={};
for(const role of roles)providers[role]={...a.providers[role],dependency:dependencies[role]};
function pins(x){if(typeof x==="string")return meta(x);return Object.fromEntries(Object.entries(x).map(([k,v])=>[k,pins(v)]));}
const binding=pins(r);
const spec={...a,format:"H5-EIGHT20-LAZY-AUTHORITY-V1",prefix:P,basis:BASIS,basis_tree:TREE,
 code,providers,files,existing_files:existing,new_files:fresh,expected_geometry:gp,expected_fixture_plan:fp,
 binding_input_pins:binding,execution_status:"pending_fresh_original_lazy_H5_gate",
 memory_repair:{strategy:"state_owned_handles_weak_role_cache",failed_source_namespace:OLD,
 failed_source_admission:false,resource_caps_unchanged:true,all_static_roles_checked:true,
 static_provider_constructors_per_Family:9,runtime_callback_provider_constructions:9,
 static_API_classes_only_in_method_snapshot:true,retained_states_keep_their_exact_provider:true,
 no_universal_constant_memory_claim_for_arbitrarily_retained_states:true,
 diagnostic_basis:meta(r.memory_basis),constructor_census:meta(r.constructor_census),
 actual_fit_requires_fresh_complete_gate:true}};
const authority=enc(spec),authorityPin=meta(authority);let workflow=r.baseline_workflow;const edits=[];
function replace(old,replacement,label,count=1){ok(workflow.split(old).length===count+1,"workflow "+label);workflow=workflow.split(old).join(replacement);edits.push({label,old,replacement,count});}
replace("h5_eight20_controller001","h5_eight20_controller002","isolated namespace",workflow.split("h5_eight20_controller001").length-1);
replace("h5-eight20-controller001","h5-eight20-controller002","concurrency");
replace("H5-EIGHT20-AUTHORITY-V1","H5-EIGHT20-LAZY-AUTHORITY-V1","authority protocol");
replace("52134801c5489c50465baa23a358adedf9f5581e",BASIS,"basis");
replace(meta(r.baseline_authority).sha256,authorityPin.sha256,"authority hash");
replace('name: Complete ordinary O5=91 continuations for H5 cells14,19,54,69,74,79,89,114',
        'name: Complete eight-H5 continuations with state-owned providers',"workflow title");
replace("h5-eight20-compile-","h5-eight20-lazy002-compile-","private compiler workspace");
replace("name: h5-eight20-controller-","name: h5-eight20-lazy002-","artifact namespace");
replace('          assert spec["bound_completed_children"] is True and spec["whole_H5_router_complete"] is False',
        '          assert spec["bound_completed_children"] is True and spec["whole_H5_router_complete"] is False\n'+
        '          assert spec["memory_repair"]["strategy"]=="state_owned_handles_weak_role_cache"\n'+
        '          assert spec["memory_repair"]["resource_caps_unchanged"] is True',"repair identity");
return {authority,workflow,workflow_port:{format:"H5-EIGHT20-LAZY-WORKFLOW-PORT-V1",baseline:meta(r.baseline_workflow),target:meta(workflow),operations:edits},
 audit:{format:"H5-EIGHT20-LAZY-BINDING-AUDIT-V1",status:"PASS_PREOUTPUT_BINDING",basis:BASIS,basis_tree:TREE,
 authority:authorityPin,workflow:meta(workflow),accepted_child_inputs:815,static_inputs:833,initial_inputs:834,
 receipt_inputs:859,explicit_inputs:860,default_inputs:861,unchanged_H5_roots:8,unchanged_first_callbacks:920,
 unchanged_second_callbacks:103960,unchanged_ordinary_fixtures:392,unchanged_fixture_batches:22,
 declared_provider_roles:roles,core_port_exact:true,data_protocol_only:true,resource_plan_unchanged:true,
 actual_runtime_fit_established:false,source_admission:false,original_output_endpoints_read:0}};
}