function buildH54080Launcher(u,git,baseline){
"use strict";const files={},ledger={format:"H5-PAIR40-80-EXACT-LAUNCHER-PORT-V1",files:{}},pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
for(const name of ["driver.py","delivery.py","review/workflow.template.yml"]){let s=baseline[name];const edits=[];function edit(from,to,optional=false){const count=s.split(from).length-1;if(optional&&!count)return;u.ok(count>0,"Missing launcher delta "+name+" "+from);s=s.split(from).join(to);edits.push({from,to,count});}
for(const [a,z]of [["QUAD39_47_59_107","PAIR40_80"],["QUAD39-47-59-107","PAIR40-80"],["quad39_47_59_107","pair40_80"],["quad39-47-59-107","pair40-80"],["quad39/47/59/107","pair40/80"]])edit(a,z,true);
if(name==="driver.py"){
edit('"""Four-root H5 composition gate and bounded stopped-output export."""','"""Two-root H5 composition gate and bounded stopped-output export."""');
edit('"selected_H5_roots":4','"selected_H5_roots":2');edit('"legal_X6_interfaces":460','"legal_X6_interfaces":230');
}
if(name==="delivery.py"){
edit('"""Bounded permanent output parts for the four literal H5 continuations."""','"""Bounded permanent output parts for H5 pair40/80 with four fixture batches."""');
edit('("geometry","runtime","fixtures39","fixtures47","fixtures59","fixtures107","guards","aggregate")','("geometry","runtime","fixtures000","fixtures001","fixtures002","fixtures003","guards","aggregate")');
edit('"runtime_H5_starts":4,"runtime_X6_interfaces":460,"geometric_X7_interfaces":51980','"runtime_H5_starts":2,"runtime_X6_interfaces":230,"geometric_X7_interfaces":25990');
edit('"ordinary_fixture_count":112,"mutation_rejection_count":40','"ordinary_fixture_count":92,"mutation_rejection_count":64');
edit('"opaque_H6_payloads":460,"outside_start_rejections":113,"fixture_batches":4','"opaque_H6_payloads":230,"outside_start_rejections":115,"fixture_batches":4,\n            "nested_finite_fixture_count":12,"nested_finite_route_instances":4');
edit('{"direct":41068,"primary":8728,"primary002":1456,"primary004":60,"primary006":12,"alternate":204,"narrow90":452}','{"direct":21468,"primary":3224,"primary002":940,"primary004":84,"primary006":8,"primary007":16,"alternate":20,"finite4":4,"narrow90":226}');
edit('assert receipt["fixture_batch_H5_moves"]==list(b.d.SELECTED)','assert receipt["fixture_batch_H5_moves"]==[40,40,80,80]\n        assert receipt["nested_finite_H7_indices"]==[122063,124058]\n        assert len(receipt["finite_fixture_transcript_sha256"])==64');
}
if(name==="review/workflow.template.yml"){
edit("cells39,47,59 and107","cells40 and80");
edit("__QUAD_AUTHORITY_SHA256__","__PAIR4080_AUTHORITY_SHA256__");edit("__QUAD_BASIS__","__PAIR4080_BASIS__");
edit("five completed H6 children","six completed H6 children");
edit('{"o30","o30_3100","o30_362","o30_184","narrow90"}','{"o30","o30_3100","o30_362","o30_184","o30_52","narrow90"}');
edit('spec["frame"]["selected_X5"]==[39,47,59,107] and spec["frame"]["selected_H5_roots"]==4','spec["frame"]["selected_X5"]==[40,80] and spec["frame"]["selected_H5_roots"]==2');
edit('spec["frame"]["legal_X6_interfaces"]==460','spec["frame"]["legal_X6_interfaces"]==230');
edit('"H5_roots":4','"H5_roots":2');edit('"legal_X6_interfaces":460','"legal_X6_interfaces":230');
edit("Run all460 first H5 replies and112 ordinary full-play continuations","Run all230 first H5 replies and92 ordinary full-play continuations");
}
files[name]=s;ledger.files[name]={baseline:pin(baseline[name]),current:pin(s),edits,groups:edits.length,replacements:edits.reduce((n,e)=>n+e.count,0)};}
ledger.groups=Object.values(ledger.files).reduce((n,f)=>n+f.groups,0);ledger.replacements=Object.values(ledger.files).reduce((n,f)=>n+f.replacements,0);
return{files,ledger};
}