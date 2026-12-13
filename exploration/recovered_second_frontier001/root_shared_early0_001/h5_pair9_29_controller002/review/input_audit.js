function auditH5Pair9_29Inputs(u,git,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),part=p=>({bytes:p.bytes,sha256:p.sha256}),pin=raw=>({git_blob:git.gitBlob(u.bytes(raw)),...u.rawMeta(u.bytes(raw))});
const a=u.parse(refs.authority),P=a.prefix,files=refs.files,dep={},boundaries={};
eq(a.format,"H5-PAIR9-29-AUTHORITY-V1","Authority format");ok(a.bound_completed_children===true,"Completed children");
eq(a.basis,"a81d39790d7168f8ed770f0796c49692ac70cfe0","Exact staged171 archive basis");
eq(a.frame,{base_x:[0,1,60,120],before_o4:[4,31,33,62],selected_X5:[9,29],selected_O5:91,selected_H5_roots:2,legal_X6_interfaces:230,local_H5_only:true},"Literal H5 roots");
for(const key of["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[key]===false,"Local claim "+key);
const merge=(...maps)=>{const out={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(out[n])eq(out[n],part(p),"Pin conflict");out[n]=part(p);}return out;};
const dimensions={o30:[2552,288376,3,337],o30_3100:[3100,350300,3,391],o30_362:[362,40906,3,402],narrow90:[114,12882,2,37]};
eq(Object.keys(a.providers).sort(),Object.keys(dimensions).sort(),"Four exact roles");
for(const role of Object.keys(dimensions)){
 const item=a.providers[role],raw=files[item.dependency.path];eq(part(pin(raw)),part(item.dependency),"Dependency raw "+role);
 const d=u.parse(raw);dep[role]=d;const report=u.parse(refs.child_receipts[role]);
 eq(part(pin(refs.child_receipts[role])),part(d.receipt),"Original receipt "+role);
 eq(part(pin(refs.child_authorities[role])),part(d.authority),"Original authority "+role);
 ok(d.format==="H5-PAIR9-29-COMPLETED-H6-PREMISE-V1"&&d.role===role&&d.accepted_completed_source===true,"Exact premise "+role);
 ok(report.complete_local_H6_controller===true&&report.child_certificates_replayed===false,"Original completed H6");
 for(const key of["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(report[key]===false,"Child local claim");
 eq([report.runtime_H6_starts,report.runtime_X7_interfaces,report.max_start_remaining],dimensions[role].slice(0,3),"Child scope "+role);
 let boundary=merge(report.proof_inputs,{[d.receipt.path]:d.receipt});
 if(role!=="narrow90"){
  const rawDescriptor=refs.child_descriptors[role],descriptor=u.parse(rawDescriptor);
  eq(part(pin(rawDescriptor)),part(d.default_descriptor),"Default original "+role);
  eq(descriptor.format,"O30-H6-"+dimensions[role][0]+"-DEFAULT-V1","Descriptor format");
  eq(descriptor.authority,part(d.authority),"Descriptor authority");eq(descriptor.verified,part(d.receipt),"Descriptor receipt");
  eq(d.receipt.path,descriptor.root+"/verified.json","Original output root");
  boundary=merge(boundary,{[d.default_descriptor.path]:d.default_descriptor});
 }else eq(d.default_descriptor,null,"Narrow global receipt default");
 eq(boundary,merge(d.proof_inputs),"Exact child default "+role);ok(Object.keys(boundary).length===dimensions[role][3],"Child input count");
 for(const[n,p]of Object.entries(item.code)){eq(boundary[n],part(p),"Code in completed child");eq(a.files[n],p,"Rich workflow code pin");}
 boundaries[role]=boundary;
}
eq(u.parse(refs.accepted3100).default_inputs,boundaries.o30_3100,"Independent accepted391 boundary");
const accepted362=u.parse(refs.accepted362);
ok(accepted362.status==="ACCEPT_COMPLETE_PRODUCER_H6362_CONTROLLER"&&accepted362.complete_source===true&&accepted362.sourceCompletionAccepted===true,"Independently accepted362 premise");
eq(accepted362.default_inputs,boundaries.o30_362,"Independent accepted402 boundary");
eq(u.parse(refs.default362),boundaries.o30_362,"Separately preserved bare402 boundary");
const union=merge(...Object.values(boundaries));ok(Object.keys(union).length===506,"Exact child union506");eq(merge(a.existing_files),union,"Exact existing union");
const own=["__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py"];
eq(Object.keys(a.code).sort(),own.map(n=>P+"/"+n).sort(),"Seven code files");
const required=new Set([...Object.keys(a.code),...Object.keys(union),...Object.values(a.providers).map(p=>p.dependency.path),a.expected_geometry.path,a.expected_fixture_plan.path]);
eq(Object.keys(a.files).sort(),[...required].sort(),"Exact static roster");ok(required.size===519&&Object.keys(a.new_files).length===13,"519 static split");
for(const[n,p]of Object.entries(a.new_files)){eq(pin(files[n]),p,"New bytes "+n);eq(a.files[n],p,"New authority file");}
const reads=u.parse(refs.basis_readbacks);eq(reads.basis,a.basis,"Read basis");
eq(Object.keys(reads.files).sort(),Object.keys(union).sort(),"506 basis paths");
for(const[n,p]of Object.entries(a.existing_files)){eq(part(reads.files[n]),part(p),"Basis raw "+n);eq(reads.files[n].git_blob,p.git_blob,"Basis Git "+n);}
const dataRefs=refs.geometry_inputs;
for(const[role,key,count]of[["o30","roots2552",2552],["o30_3100","roots3100",3100],["o30_362","roots362",362]]){
 const rootPath=count===2552?"exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis001/h6_blockers001/roots2552.json":a.providers[role].prefix+"/roots"+count+".json",routePath=a.providers[role].prefix+"/routing.json";
 eq(part(pin(dataRefs[key])),union[rootPath],"Accepted root roster");eq(part(pin(dataRefs["routing"+count])),union[routePath],"Accepted routing table");
}
const derived=eval("("+refs.geometry_derive+")")(u,dataRefs);
eq(u.encoded(derived.geometry),files[a.expected_geometry.path],"Fresh geometry exact");eq(u.encoded(derived.fixtures),files[a.expected_fixture_plan.path],"Fresh fixture plan exact");
const literal=files[P+"/domains.py"].match(/O30_3100_INDICES=frozenset\(\(([^)]*)\)\)/);ok(literal,"Literal third-role indices");
eq(literal[1].split(",").filter(Boolean).map(Number),derived.additional_H6_indices,"Exact135 third-role routing indices");
const fourth=files[P+"/domains.py"].match(/O30_362_INDICES=frozenset\(\(([^)]*)\)\)/);ok(fourth,"Literal fourth-role indices");
eq(fourth[1].split(",").filter(Boolean).map(Number),derived.added362_H6_indices,"Exact8 fourth-role routing indices");
const ledger=u.parse(refs.port),changes={};
for(const[name,item]of Object.entries(ledger.files)){
 let raw=refs.baseline[name];eq(pin(raw),item.old,"Baseline pin "+name);
 for(const e of item.edits){eq(raw.split(e.before).length-1,e.count,"Literal port "+name);raw=raw.split(e.before).join(e.after);}
 const path=name==="workflow"?".github/workflows/h5_pair9_29_controller002.yml":P+"/"+name;
 eq(raw,files[path],"Exact port output "+name);eq(pin(raw),item.new,"New port pin "+name);
 changes[name]={groups:item.edits.length,replacements:item.edits.reduce((n,e)=>n+e.count,0)};
}
eq([Object.values(changes).reduce((n,v)=>n+v.groups,0),Object.values(changes).reduce((n,v)=>n+v.replacements,0)],[7,22],"Exact bounded port");
eq(a.expected_child_boundary_counts,{o30:337,o30_3100:391,o30_362:402,narrow90:37},"Child counts");
eq(a.expected_input_counts,{static:519,initial:520,receipt:524,explicit:525,default:526},"Closure");
eq(files[P+"/common.py"],refs.baseline["common.py"],"RSS cap and source contracts unchanged");
eq(files[P+"/source.py"],refs.baseline["source.py"],"Ordinary policy byte-identical");
ok(files[P+"/verify.py"].includes('assert all(ref() is None for ref in children),"Closed provider retained"'),"Weak child lifetime guard");
ok(files[P+"/verify.py"].includes('release_closed_family(family)\n    completed=source.Family(out)'),"Verifier closed before explicit constructor");
eq(files[P+"/verify.py"].split("release_closed_family(completed)").length-1,2,"Both completed families disposed");
const initial=merge(a.files,{[P+"/authority.json"]:pin(refs.authority)});ok(Object.keys(initial).length===520,"Initial count");
eq(a.resource_plan.ordinary_fixture_count,44,"Fixture count");eq(a.resource_plan.phases,["geometry","runtime","fixtures","guards","aggregate"],"Five phases");
eq(a.resource_plan.expected_text_exports,15,"Bounded15 exports");ok(a.resource_plan.verifier_public_cache_used===false,"Strict authentication");
const workflow=files[".github/workflows/h5_pair9_29_controller002.yml"];
ok(workflow.includes("AUTHORITY_SHA256: "+pin(refs.authority).sha256)&&workflow.includes('assert spec["basis"]=="'+a.basis+'"'),"Literal launch authority");
eq(workflow.split('--output "$SOURCE_OUTPUT" 2>&1\n').length-1,2,"Ordered run/export streams");
for(const n of own)ok(!files[P+"/"+n].includes("H5-PAIR37-57"),"No stale production namespace "+n);
return{format:"H5-PAIR9-29-INPUT-AUDIT-V1",all_exact:true,basis:a.basis,existing_basis_files:506,existing_basis_bytes:Object.values(a.existing_files).reduce((n,p)=>n+p.bytes,0),
 new_static_files:13,static_inputs:519,initial_inputs:520,receipt_inputs:524,explicit_inputs:525,default_inputs:526,H5_starts:2,actual_first_interface_obligation:230,
 independently_recomputed_geometric_X7_interfaces:25990,role_handoffs:derived.geometry.child_roles,next_roles:derived.geometry.next_roles,ordinary_fixture_plan:44,
 forced_counter_fixture_prefixes:18,actual_OWIN_fixture_prefixes:18,mutation_probes:32,first_sha256:derived.geometry.first_interface_sha256,second_sha256:derived.geometry.second_interface_sha256,
 exact_port:changes,source_completion_claimed:false,native_or_Python_execution:false,original_endpoint_access:false,ref_changes:false};
}