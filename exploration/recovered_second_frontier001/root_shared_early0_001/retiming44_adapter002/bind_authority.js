function bindRetiming44Authority(u,git,refs){
"use strict";
const {ok,same,parse,encoded,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m),part=p=>({bytes:p.bytes,sha256:p.sha256}),pin=raw=>({...rawMeta(bytes(raw)),git_blob:git.gitBlob(bytes(raw))});
eq(part(pin(refs.template)),{"bytes":269259,"sha256":"a6f655f94628a4319fb08ed979b7ab5dfd614d0723031b519506788159493363"},"Frozen authority template");
const a=parse(refs.template),P=a.prefix,F=a.providers.finite22.prefix;
ok(a.format==="RETIMING44-ORDINARY-H6-AUTHORITY-V2"&&a.bound_completed_children===false&&a.pending_role==="finite22","Unbound template");
ok(typeof refs.basis==="string"&&/^[0-9a-f]{40}$/.test(refs.basis),"Immutable accepted-output basis");
eq(part(pin(refs.finite22_acceptance)),{bytes:15084,sha256:"6e52ffcf108d11dbcb9e67d03377c0a57c91598573750f8a0a69984999774066"},"Actual accepted22 root receipt");
eq(part(pin(refs.finite22_default)),{bytes:12498,sha256:"811e70a3a299af1b62165500bfb985c5c0b73d93428c7bc98288b7b309a9d355"},"Actual accepted63 map");
eq(part(pin(refs.workflow)),{"bytes":7554,"sha256":"e3f02a34155faf725210779c5c9965ca7bfea8ebf20db828aca846e8bff49f7e"},"Frozen workflow template");
const accept=parse(refs.finite22_acceptance),defaults=parse(refs.finite22_default);
ok(accept.status==="ACCEPT_COMPLETE_PRODUCER_FORCED_H7_SOURCE"&&accept.sourceCompletionAccepted===true&&accept.source_job_success===true,"Completed child acceptance");
eq(accept.source,{run_id:49111088073,job_id:151070781510,run_attempt:1,head_sha:"8fecebefa5ced54f622c5401d68302464b585197",workflow_path:".github/workflows/forced_h7_finite_source002.yml"},"Exact child source");
eq(accept.default_inputs,defaults,"Exact accepted default map");ok(Object.keys(defaults).length===63,"63 child inputs");
const roles=["main60","direct","finite26","finite22"],counts={main60:843,direct:45,finite26:65,finite22:63},boundaries={};
for(const role of roles){
 const raw=refs.dependencies[role],d=parse(raw),name=P+"/dependencies/"+role+".json",p={path:name,...pin(raw)};
 ok(d.format==="RETIMING44-COMPLETED-H7-PREMISE-V2"&&d.role===role&&d.accepted_completed_source===true,"Completed dependency");
 ok(d.prefix===a.providers[role].prefix&&d.module===a.providers[role].module,"Exact provider entry");
 if(role==="finite22"){
  eq(part(p),{bytes:13527,sha256:"6e3d256e008693acf1b850a37a1f8b47e3beb7dc1bb1a98a5359f92395bcefc8"},"Actual finite22 dependency");
  eq(d.proof_inputs,defaults,"Exact child default boundary");
  a.providers[role].dependency=p;a.files[name]=p;
 }else{
  eq(part(p),part(a.providers[role].dependency),"Prior frozen dependency pin");eq(part(p),part(a.files[name]),"Prior dependency is an initial input");
 }
 const map={};for(const[path,v]of Object.entries(d.proof_inputs)){ok(path&&!path.startsWith("/")&&!path.includes("\\")&&!path.split("/").some(p=>!p||p==="."||p===".."),"Safe child path");u.pinShape(v,512*1024*1024);map[path]=part(v);}
 ok(Object.keys(map).length===counts[role],"Exact child boundary count");
 for(const[path,pin0]of Object.entries(a.providers[role].code))eq(map[path],part(pin0),"Child code in accepted boundary");
 for(const field of ["authority","receipt","default_descriptor"])eq(map[d[field].path],part(d[field]),"Child metadata in accepted boundary");
 boundaries[role]=map;
}
const acceptancePath=F+"/recovery001/independent_recovery.json",acceptancePin=pin(refs.finite22_acceptance);a.files[acceptancePath]=acceptancePin;
a.basis=refs.basis;a.bound_completed_children=true;delete a.pending_role;
a.execution_status="ready_for_fresh_local_44_gate";
a.accepted_finite22={path:acceptancePath,...acceptancePin,source:accept.source,default_input_count:63};
const publishedOwn=new Set(["__init__.py","domains.py","common.py","source.py","verify.py","expected_geometry.json"].map(n=>P+"/"+n));
const names=Object.keys(a.files).sort(),existing=n=>!n.startsWith(P+"/")||publishedOwn.has(n);
a.existing_files=names.filter(existing);a.new_files=names.filter(n=>!existing(n));
ok(names.length===355&&a.existing_files.length===349&&a.new_files.length===6,"Pre-restore input roster");
const merge=(...maps)=>{const out={};for(const map of maps)for(const[path,p]of Object.entries(map)){if(out[path])eq(out[path],part(p),"Consistent exact union");out[path]=part(p);}return out;};
const childUnion=merge(...roles.map(role=>boundaries[role]));ok(Object.keys(childUnion).length===963,"Four-child union");
const initialNames=new Set([...names,P+"/authority.json",...Object.keys(childUnion)]);
ok(initialNames.size===1271,"Exact runtime union size");
a.expected_input_counts={pre_restore_files:355,initial:1271,receipt:1273,explicit:1274,default:1275};
const authorityRaw=encoded(a),authorityPin=pin(authorityRaw),initial=merge(a.files,{[P+"/authority.json"]:authorityPin},childUnion);
ok(Object.keys(initial).length===1271,"Exact materialized runtime union");
let workflow=refs.workflow;
ok(workflow.split("__AUTHORITY_SHA256__").length===2&&workflow.split("__BASIS_COMMIT__").length===2,"Exactly two workflow substitutions");
workflow=workflow.replace("__AUTHORITY_SHA256__",authorityPin.sha256).replace("__BASIS_COMMIT__",refs.basis);
return {authority:authorityRaw,authority_pin:authorityPin,workflow,workflow_pin:pin(workflow),initial_inputs:initial,
 audit:{format:"RETIMING44-FINAL-BINDING-AUDIT-V2",basis:refs.basis,accepted_finite22:part(acceptancePin),
 child_counts:counts,child_union:963,pre_restore_files:355,existing_files:349,new_files:6,initial_inputs:1271,
 receipt_inputs:1273,explicit_inputs:1274,default_inputs:1275,all_child_code_and_metadata_in_defaults:true,
 two_workflow_literals_only:true,complete_local_H6_controller:false,ordinary_opening_complete:false,concrete_Lean_instance:false}};
}
