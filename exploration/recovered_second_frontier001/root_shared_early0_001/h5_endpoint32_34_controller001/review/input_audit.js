function auditH5EndpointInputs(u,git,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),part=p=>({bytes:p.bytes,sha256:p.sha256}),pin=raw=>({git_blob:git.gitBlob(u.bytes(raw)),...u.rawMeta(u.bytes(raw))});
const a=u.parse(refs.authority),P=a.prefix,files=refs.files,dep={},boundaries={};
ok(a.format==="H5-ENDPOINT32-34-AUTHORITY-V1"&&a.bound_completed_children===true,"Bound literal authority");
eq(a.basis,"3f494cf43d537b4936b33868d2b672115a3592f9","Exact166 basis");
eq(a.frame,{base_x:[0,1,60,120],before_o4:[4,31,33,62],selected_X5:[32,34],selected_O5:91,selected_H5_roots:2,legal_X6_interfaces:230,local_H5_only:true},"Two literal H5 roots");
for(const k of["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[k]===false,"Local scope");
const merge=(...maps)=>{const out={};for(const m of maps)for(const[n,p]of Object.entries(m)){if(out[n])eq(out[n],part(p),"Pin conflict");out[n]=part(p);}return out;};
for(const role of["o30","narrow90"]){
 const item=a.providers[role],raw=files[item.dependency.path];eq(part(pin(raw)),part(item.dependency),"Dependency raw");
 dep[role]=u.parse(raw);const d=dep[role],receipt=u.parse(refs.child_receipts[role]);eq(part(pin(refs.child_receipts[role])),part(d.receipt),"Exact child receipt");
 ok(d.format==="H5-ENDPOINT32-34-COMPLETED-H6-PREMISE-V1"&&d.role===role&&d.accepted_completed_source===true,"Completed premise");
 ok(receipt.complete_local_H6_controller===true&&receipt.child_certificates_replayed===false,"Completed original H6");
 for(const k of["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(receipt[k]===false,"Child local scope");
 let boundary=merge(receipt.proof_inputs,{[d.receipt.path]:d.receipt});
 if(role==="o30"){
  const descriptor=u.parse(refs.o30_descriptor);eq(part(pin(refs.o30_descriptor)),part(d.default_descriptor),"Exact337 descriptor");
  eq(descriptor.authority,part(d.authority),"O30 authority");eq(descriptor.verified,part(d.receipt),"O30 receipt");
  eq(d.receipt.path,descriptor.root+"/verified.json","O30 root");
  boundary=merge(boundary,{[d.default_descriptor.path]:d.default_descriptor});
  eq([receipt.runtime_H6_starts,receipt.runtime_X7_interfaces,receipt.max_start_remaining],[2552,288376,3],"Accepted O30 dimensions");
 }else{
  eq(d.default_descriptor,null,"Narrow receipt is its default boundary");
  eq([receipt.runtime_H6_starts,receipt.runtime_X7_interfaces,receipt.max_start_remaining],[114,12882,2],"Accepted narrow dimensions");
 }
 eq(boundary,merge(d.proof_inputs),"Exact accepted default reconstruction");ok(Object.keys(boundary).length===(role==="o30"?337:37),"Boundary count");
 for(const[n,p]of Object.entries(item.code)){eq(boundary[n],part(p),"Provider code belongs to boundary");eq(a.files[n],p,"Rich workflow code identity");}
 boundaries[role]=boundary;
}
const union=merge(...Object.values(boundaries));ok(Object.keys(union).length===354,"Exact child union354");eq(merge(a.existing_files),union,"Existing files are exactly accepted union");
eq(Object.keys(a.code).sort(),["__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py"].map(n=>P+"/"+n).sort(),"Seven own code files");
const required=new Set([...Object.keys(a.code),...Object.keys(union),...Object.values(a.providers).map(x=>x.dependency.path),a.expected_geometry.path,a.expected_fixture_plan.path]);
eq(Object.keys(a.files).sort(),[...required].sort(),"Exact365 static roster");ok(required.size===365&&Object.keys(a.new_files).length===11,"Static split");
for(const[n,p]of Object.entries(a.new_files)){eq(pin(files[n]),p,"Exact staged bytes "+n);eq(a.files[n],p,"New file in authority");}
const reads=u.parse(refs.basis_readbacks);eq(Object.keys(reads.files).sort(),Object.keys(a.existing_files).sort(),"354 exact basis file reads");eq(reads.basis,a.basis,"Read basis");
for(const[n,p]of Object.entries(a.existing_files)){eq(part(reads.files[n]),part(p),"Basis bytes "+n);if(p.git_blob)eq(reads.files[n].git_blob,p.git_blob,"Basis Git "+n);}
const expected=eval("("+refs.geometry_derive+")")(u,{roots2552:refs.roots2552,routing2552:refs.routing2552});
eq(u.encoded(expected.geometry),files[a.expected_geometry.path],"Independent full geometry bytes");eq(u.encoded(expected.fixtures),files[a.expected_fixture_plan.path],"Independent fixture plan bytes");
const ledger=u.parse(refs.infra_ledger),changes={};
for(const name of["driver","delivery","workflow"]){
 const old=refs.baseline[name];eq(pin(old),ledger.baseline[name].path?Object.fromEntries(Object.entries(ledger.baseline[name]).filter(([k])=>k!=="path")):ledger.baseline[name],"Pinned baseline "+name);
 let text=old;for(const e of ledger.edits[name]){eq(text.split(e.before).length-1,e.count,"Exact edit "+name);text=text.split(e.before).join(e.after);}
 const path=name==="workflow"?".github/workflows/h5_endpoint32_34_controller001.yml":P+"/"+name+".py";
 eq(text,files[path],"Exact infrastructure derivation "+name);eq(pin(text),ledger.final[name],"Final infrastructure pin "+name);
 changes[name]={groups:ledger.edits[name].length,replacements:ledger.edits[name].reduce((n,e)=>n+e.count,0)};
}
const initial=merge(a.files,{[P+"/authority.json"]:pin(refs.authority)});
eq(a.expected_input_counts,{static:365,initial:366,receipt:370,explicit:371,default:372},"All closure sizes");
ok(Object.keys(initial).length===366,"Initial exact closure");
const workflow=files[".github/workflows/h5_endpoint32_34_controller001.yml"];
ok(workflow.includes("AUTHORITY_SHA256: "+pin(refs.authority).sha256)&&workflow.includes('assert spec["basis"]=="'+a.basis+'"'),"Literal workflow binding");
ok(!workflow.includes('expected_interfaces.json')&&!workflow.includes("/routing.json"),"Only actual new runtime data triggers");
return{format:"H5-ENDPOINT32-34-INPUT-AUDIT-V1",all_exact:true,existing_basis_files:354,existing_basis_bytes:Object.values(a.existing_files).reduce((n,p)=>n+p.bytes,0),
 new_static_files:11,static_inputs:365,initial_inputs:366,receipt_inputs:370,explicit_inputs:371,default_inputs:372,
 H5_starts:2,actual_first_interface_obligation:230,independently_recomputed_geometric_X7_interfaces:25990,role_handoffs:{o30:228,narrow90:2},
 ordinary_fixture_plan:4,geometric_first_sha256:expected.geometry.first_interface_sha256,geometric_second_sha256:expected.geometry.second_interface_sha256,
 infrastructure_port:changes,source_completion_claimed:false,native_or_Python_execution:false,original_endpoint_access:false,ref_changes:false};
}