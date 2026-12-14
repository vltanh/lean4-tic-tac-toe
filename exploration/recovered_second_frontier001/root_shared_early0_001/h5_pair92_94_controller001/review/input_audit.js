function auditH5Pair9294Inputs(u,git,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),part=p=>({bytes:p.bytes,sha256:p.sha256});
const pin=raw=>({git_blob:git.gitBlob(u.bytes(raw)),...u.rawMeta(u.bytes(raw))});
const a=u.parse(refs.authority),P=a.prefix,files=refs.files,dep={},boundaries={};
eq(a.format,"H5-PAIR92-94-AUTHORITY-V1","Authority format");ok(a.bound_completed_children===true,"Completed children");
eq(a.basis,"d8eba27d1ade521d42e7c3c700f29db2eb403e62","Exact accepted-parent stage");
eq(a.frame,{base_x:[0,1,60,120],before_o4:[4,31,33,62],selected_X5:[92,94],selected_O5:91,selected_H5_roots:2,legal_X6_interfaces:230,local_H5_only:true,rank_semantics:"actual_free_cells",max_start_remaining:115},"Literal H5 roots and rank");
for(const k of["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[k]===false,"Local claim "+k);
const merge=(...maps)=>{const out={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(out[n])eq(out[n],part(p),"Pin conflict");out[n]=part(p);}return out;};
const counts={o30:337,o30_3100:391,narrow90:37,early92:43,early94:43};
eq(Object.keys(a.providers).sort(),Object.keys(counts).sort(),"Five exact roles");
let originalBindings=0;
for(const role of Object.keys(counts)){
 const item=a.providers[role],raw=files[item.dependency.path];eq(part(pin(raw)),part(item.dependency),"Dependency raw "+role);
 const d=u.parse(raw);dep[role]=d;const report=u.parse(refs.child_receipts[role]),childA=u.parse(refs.child_authorities[role]);
 eq(part(pin(refs.child_receipts[role])),part(d.receipt),"Original receipt "+role);
 eq(part(pin(refs.child_authorities[role])),part(d.authority),"Original authority "+role);
 eq(item.code,childA.code,"Original provider code roster "+role);
 ok(d.format==="H5-PAIR92-94-COMPLETED-H6-PREMISE-V1"&&d.role===role&&d.accepted_completed_source===true,"Exact premise "+role);
 ok(report.complete_local_H6_controller===true,"Original completed H6");
 for(const key of["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(report[key]===false,"Child local claim");
 const early=role==="early92"||role==="early94";
 if(early){
  const v=role==="early92"?92:94,rows=v===92?104:111,idx=v===92?100272:107497,mirror=v===92?133391:133562;
  eq(report.format,"EARLIER-PARENT"+v+"-EARLY104-COMPLETE-V1","Early format");
  eq([report.runtime_H6_starts,report.runtime_H7_interfaces,report.runtime_initial_counter_interfaces,report.max_start_remaining],[2,226,222,113],"Early ordinary scope");
  eq([report.canonical_H6_starts,report.canonical_H7_interfaces,report.canonical_initial_counter_interfaces],[1,113,111],"Canonical scope");
  eq([report.pure_bindings,report.mirrored_pure_bindings,report.selected_supports,report.mirrored_actual_certificate_checks],[330,330,rows,330+rows],"Early exact supports");
  eq(report.rank_semantics,"actual_free_cells","Early rank");
  eq([report.scope.H6_index,report.scope.XY_companion.H6_index,report.scope.reply_O6,report.scope.XY_companion.reply_O6],[idx,mirror,104,24],"Canonical and XY");
  eq(report.scope.x6,[0,1,20,60,v,120].sort((x,y)=>x-y),"Canonical X6");eq(report.scope.before_o5,[4,31,33,62,91],"Before O6");
  ok(report.complete_source===true&&report.candidate_validity_inherited===false&&report.saved_candidate_selector_used===false,"Fresh early admission");
  for(const k of["all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh","actual_free_cell_rank_checked","opaque_descendant_identity_preserved","issued_state_mutations_rejected","XY_projection_checked","mirrored_native_matchings_fresh","mirrored_certificates_fresh","mirrored_initial_interfaces_replayed","mirrored_ordinary_fullplays_checked","mirrored_issued_state_guards_checked"])ok(report[k]===true,"Accepted early check "+k);
  eq(report.runtime_access_scope,"authenticated_cache_inside_bounded_phases","Early cache honesty");ok(report.strict_rehash_at_every_runtime_callback===false,"No strict child overclaim");
  const indexRaw=refs.early_indices[role],index=u.parse(indexRaw),indexPath=d.receipt.path.replace(/verified\.json$/,"index.json");
  eq(part(pin(indexRaw)),d.proof_inputs[indexPath],"Accepted index input");
  const metadata=u.parse(refs.geometry_inputs[v===92?"parent92_bindings":"parent94_bindings"]);
  eq(index.bindings,metadata.bindings,"Actual accepted330 fixture bindings");
  ok(index.bindings.length===330,"330 bindings");originalBindings+=index.bindings.length;
 }else{
  ok(report.child_certificates_replayed===false,"Accepted composition boundary");
  const scope=role==="o30"?[2552,288376,3]:role==="o30_3100"?[3100,350300,3]:[114,12882,2];
  eq([report.runtime_H6_starts,report.runtime_X7_interfaces,report.max_start_remaining],scope,"Old scope");
 }
 let boundary=merge(report.proof_inputs,{[d.receipt.path]:d.receipt});
 if(role!=="narrow90"){
  const rawDescriptor=refs.child_descriptors[role],descriptor=u.parse(rawDescriptor);
  eq(part(pin(rawDescriptor)),part(d.default_descriptor),"Default original "+role);
  const format=early?"EARLIER-PARENT"+(role==="early92"?92:94)+"-EARLY104-DEFAULT-V1":"O30-H6-"+(role==="o30"?2552:3100)+"-DEFAULT-V1";
  eq(descriptor.format,format,"Descriptor format");eq(descriptor.authority,part(d.authority),"Descriptor authority");eq(descriptor.verified,part(d.receipt),"Descriptor receipt");
  eq(d.receipt.path,descriptor.root+"/verified.json","Original output root");boundary=merge(boundary,{[d.default_descriptor.path]:d.default_descriptor});
 }else eq(d.default_descriptor,null,"Narrow global default");
 eq(boundary,merge(d.proof_inputs),"Exact child default "+role);ok(Object.keys(boundary).length===counts[role],"Child input count");
 if(early){
  const accepted=u.parse(refs.accepted_early[role]);ok(accepted.complete_local_H6_controller===true&&accepted.complete_source===true,"Independent accepted early receipt");
  eq(accepted.default_inputs,boundary,"Independent accepted43");eq(u.parse(refs.bare_defaults[role]),boundary,"Bare accepted43");
 }
 for(const[n,p]of Object.entries(item.code)){eq(boundary[n],part(p),"Code in child");eq(a.files[n],p,"Rich workflow pin");}
 boundaries[role]=boundary;
}
const union=merge(...Object.values(boundaries));ok(Object.keys(union).length===494,"Exact child union494");eq(merge(a.existing_files),union,"Existing union");
const own=["__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py"];
eq(Object.keys(a.code).sort(),own.map(n=>P+"/"+n).sort(),"Seven own code");
const required=new Set([...Object.keys(a.code),...Object.keys(union),...Object.values(a.providers).map(x=>x.dependency.path),a.expected_geometry.path,a.expected_fixture_plan.path]);
eq(Object.keys(a.files).sort(),[...required].sort(),"Static roster");ok(required.size===508&&Object.keys(a.new_files).length===14,"508 split");
for(const[n,p]of Object.entries(a.new_files)){eq(pin(files[n]),p,"New bytes "+n);eq(a.files[n],p,"Authority new file");}
const reads=u.parse(refs.basis_readbacks);eq(reads.basis,a.basis,"Basis readback");
eq(Object.keys(reads.files).sort(),Object.keys(union).sort(),"494 basis paths");
for(const[n,p]of Object.entries(a.existing_files)){eq(part(reads.files[n]),part(p),"Basis raw");eq(reads.files[n].git_blob,p.git_blob,"Basis Git");}
eq(reads.total_bytes,29150994,"Readback bytes");ok(reads.all_raw_and_git_exact===true,"Readback completed");
for(const[role,key,n]of[["o30","roots2552",2552],["o30_3100","roots3100",3100]]){
 const root=n===2552?"exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis001/h6_blockers001/roots2552.json":a.providers[role].prefix+"/roots3100.json";
 eq(part(pin(refs.geometry_inputs[key])),union[root],"Accepted roots");eq(part(pin(refs.geometry_inputs["routing"+n])),union[a.providers[role].prefix+"/routing.json"],"Accepted routing");
}
const derived=eval("("+refs.geometry_derive+")")(u,refs.geometry_inputs);
eq(u.encoded(derived.geometry),files[a.expected_geometry.path],"Fresh geometry exact");eq(u.encoded(derived.fixtures),files[a.expected_fixture_plan.path],"Fresh fixture exact");
const literal=files[P+"/domains.py"].match(/O30_3100_INDICES=frozenset\(\(([^)]*)\)\)/);ok(literal,"Routing literal");
eq(literal[1].split(",").filter(Boolean).map(Number),derived.additional_H6_indices,"43 literal3100 indices");
const gate=u.parse(refs.gate_port),change={};
for(const name of["__init__.py","domains.py","source.py"])eq(files[P+"/"+name],refs.core_baseline[name],"Reviewed core unchanged");
let common=refs.core_baseline["common.py"];eq(pin(common),gate.common.baseline,"Core common baseline");
for(const e of gate.common.edits){eq(common.split(e.before).length-1,e.count,"Common literal");common=common.split(e.before).join(e.after);}
eq(common,files[P+"/common.py"],"Only accepted002 prefixes");
let verify=refs.baseline_gate;eq(pin(verify),gate.gate.baseline,"Gate baseline");
for(const e of gate.gate.edits){eq(verify.split(e.old).length-1,e.count,"Gate literal "+e.label);verify=verify.split(e.old).join(e.new);}
eq(verify,files[P+"/verify.py"],"Exact reviewed gate port");eq([gate.common.edits.length,gate.gate.edits.length],[2,9],"2+9 scoped groups");
const launcher=u.parse(refs.launcher_port);
for(const[name,item]of Object.entries(launcher.files)){
 const baselineName=item.baseline_path||name;let raw=refs.launcher_baseline[baselineName];eq(pin(raw),item.baseline,"Launcher baseline");
 for(const e of item.edits){eq(raw.split(e.from).length-1,e.count,"Launcher literal");raw=raw.split(e.from).join(e.to);}
 const path=name.startsWith(".github/")?name:P+"/"+name;eq(raw,files[path],"Exact launcher output");eq(pin(raw),item.output,"Launcher output pin");
 change[name]={groups:item.edits.length,replacements:item.edits.reduce((s,e)=>s+e.count,0)};
}
eq(a.expected_child_boundary_counts,counts,"Five boundaries");eq(a.expected_input_counts,{static:508,initial:509,receipt:513,explicit:514,default:515},"Closure");
eq(Object.keys(merge(a.files,{[P+"/authority.json"]:pin(refs.authority)})).length,509,"Initial inputs");
eq(a.resource_plan.phases,["geometry","runtime","fixtures","guards","aggregate"],"Phases");eq(a.resource_plan.expected_text_exports,15,"Exports");
eq(a.resource_plan.internal_seconds,{geometry:300,runtime:600,fixtures:1200,guards:600,aggregate:300},"Internal bounds");
eq(a.resource_plan.parent_watchdogs,{geometry:330,runtime:630,fixtures:1230,guards:630,aggregate:330},"Parent bounds");
eq(a.resource_plan.overall_seconds,3600,"Overall");eq(a.resource_plan.aggregate_RSS_admission_kib,245760,"RSS retained");
ok(a.resource_plan.verifier_public_cache_used===false,"Strict parent lookup");
const w=files[".github/workflows/h5_pair92_94_controller001.yml"];
ok(w.includes("AUTHORITY_SHA256: "+pin(refs.authority).sha256)&&w.includes('assert spec["basis"]=="'+a.basis+'"'),"Workflow exact authority");
for(const mode of["run","export"])ok(w.split("\n").some(x=>x.includes('driver.py" '+mode+" ")&&x.endsWith(" 2>&1")),"Ordered stream "+mode);
for(const name of own)ok(!files[P+"/"+name].includes("H5-PAIR37-57"),"No stale executable namespace");
return{format:"H5-PAIR92-94-INPUT-AUDIT-V1",all_exact:true,basis:a.basis,existing_basis_files:494,existing_basis_bytes:29150994,new_static_files:14,static_inputs:508,initial_inputs:509,receipt_inputs:513,explicit_inputs:514,default_inputs:515,child_boundaries:counts,actual_accepted_early_bindings:originalBindings,H5_starts:2,actual_first_interface_obligation:230,independently_recomputed_geometric_X7_interfaces:25990,role_handoffs:derived.geometry.child_roles,next_roles:derived.geometry.next_roles,rank_semantics:"actual_free_cells",max_start_remaining:115,child_ranks_separate:true,ordinary_fixture_plan:44,fixture_scenarios:derived.fixtures.scenario_counts,early_prefixes:24,fixed_ordinary_OWIN_prefixes:11,mutation_probes:86,first_sha256:derived.geometry.first_interface_sha256,second_sha256:derived.geometry.second_interface_sha256,gate_port:{common_groups:2,gate_groups:9},launcher_port:change,sequential_real_default_constructors_checked_by_fresh_gate:true,source_completion_claimed:false,native_or_Python_execution:false,original_endpoint_access:false,ref_changes:false};
}