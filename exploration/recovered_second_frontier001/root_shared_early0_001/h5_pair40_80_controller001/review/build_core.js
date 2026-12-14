function buildH54080Core(u,git,baseline,data){
"use strict";const files={},ledger={format:"H5-PAIR40-80-EXACT-CORE-PORT-V1",baseline_producer:"70b77eb674e046275da7242d9a3cbc379494be8d",files:{}},pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
for(const name of ["__init__.py","domains.py","common.py","source.py"]){
let s=baseline[name];u.ok(typeof s==="string","Baseline core "+name);const edits=[];
function edit(from,to,optional=false){const count=s.split(from).length-1;if(optional&&!count)return;u.ok(count>0,"Missing core delta "+name+" "+from);s=s.split(from).join(to);edits.push({from,to,count});}
edit("QUAD39-47-59-107","PAIR40-80",true);edit("quad39_47_59_107","pair40_80",true);
edit('("o30","o30_3100","o30_362","o30_184")','("o30","o30_3100","o30_362","o30_184","o30_52")',true);
if(name==="__init__.py")s=s;
if(name==="domains.py"){
edit('"""Literal H5 quad39/47/59/107; the additional184 H6 premise remains unbound."""','"""Literal H5 pair40/80; the additional52 H6 premise remains unbound."""');
edit("SELECTED=(39,47,59,107)","SELECTED=(40,80)");
edit('ROLES=("o30","o30_3100","o30_362","o30_184","narrow90")','ROLES=("o30","o30_3100","o30_362","o30_184","o30_52","narrow90")');
edit('ROLE_COUNTS={"o30":138,"o30_3100":286,"o30_362":22,"o30_184":10,"narrow90":4}','ROLE_COUNTS={"o30":48,"o30_3100":138,"o30_362":28,"o30_184":4,"o30_52":10,"narrow90":2}');
for(const [role,label]of [["o30_3100","O30_3100_INDICES"],["o30_362","O30_362_INDICES"],["o30_184","O30_184_INDICES"]]){const old=s.split("\n").find(l=>l.startsWith(label+"="));edit(old,label+"=frozenset(("+data.indices[role].join(",")+",))");}
edit('assert len(O30_3100_INDICES)==282 and len(O30_362_INDICES)==21 and len(O30_184_INDICES)==10\nassert not O30_3100_INDICES&O30_362_INDICES\nassert not O30_184_INDICES&(O30_3100_INDICES|O30_362_INDICES)',
'O30_52_INDICES=frozenset(('+data.indices.o30_52.join(",")+',))\nassert tuple(map(len,(O30_3100_INDICES,O30_362_INDICES,O30_184_INDICES,O30_52_INDICES)))==(138,27,4,10)\nassert all(not a&z for a,z in combinations((O30_3100_INDICES,O30_362_INDICES,O30_184_INDICES,O30_52_INDICES),2))');
edit('role="narrow90" if 30 in x else "o30_184"','role="narrow90" if 30 in x else "o30_52" if index in O30_52_INDICES else "o30_184"');
edit('"selected_H5_roots":4,"legal_X6_interfaces":460','"selected_H5_roots":2,"legal_X6_interfaces":230');
}
if(name==="common.py"){
edit('"""Five-child H5 quad composition with accepted ordinary dependencies.\n\nThe binding audit fixes every child default and the complete parent input\nunion. Fresh parent execution is required before this source is complete.\n"""','"""Six-child H5 pair40/80 composition, unbound pending accepted H6 source52.\n\nThe literal scope and inherited APIs are fixed. All three None guards must\nbe bound to accepted defaults and an exact union before any construction.\n"""');
edit('BOUNDARY_COUNTS={"o30":337,"o30_3100":391,"o30_362":402,"o30_184":451,"narrow90":37}','BOUNDARY_COUNTS={"o30":337,"o30_3100":391,"o30_362":402,"o30_184":451,"o30_52":None,"narrow90":37}');
edit("EXPECTED_STATIC_COUNT=599","EXPECTED_STATIC_COUNT=None");edit("EXPECTED_INITIAL_COUNT=600","EXPECTED_INITIAL_COUNT=None");
edit('MAX_REMAINING={"o30":3,"o30_3100":3,"o30_362":3,"o30_184":3,"narrow90":2}','MAX_REMAINING={"o30":3,"o30_3100":3,"o30_362":3,"o30_184":3,"o30_52":3,"narrow90":2}');
edit('          "narrow90":PREFIX_BASE+"narrow90_h6_adapter001"}','          "o30_52":PREFIX_BASE+"alternate30_h6_additional52_controller001",\n          "narrow90":PREFIX_BASE+"narrow90_h6_adapter001"}');
edit('OUTPUTS=("geometry.json","runtime.json","fixtures39.json","fixtures47.json","fixtures59.json","fixtures107.json","guards.json")','OUTPUTS=("geometry.json","runtime.json","fixtures000.json","fixtures001.json","fixtures002.json","fixtures003.json","guards.json")');
edit('"fresh_explicit_and_default_constructors_checked")','"fresh_explicit_and_default_constructors_checked","all_nested_finite_prefixes_checked")');
edit('"o30_184":(184,20792)}[role]','"o30_184":(184,20792),"o30_52":(52,5876)}[role]');
edit('"o30_184":"O30-H6-184-DEFAULT-V1"}[role]','"o30_184":"O30-H6-184-DEFAULT-V1","o30_52":"O30-H6-52-DEFAULT-V1"}[role]');
edit('assert value["ordinary_fixture_count"]==112;return value','assert value["ordinary_fixture_count"]==92 and len(value["fixture_batches"])==4;return value');
}
if(name==="source.py"){
edit('report["runtime_H5_starts"]==4 and report["runtime_X6_interfaces"]==460','report["runtime_H5_starts"]==2 and report["runtime_X6_interfaces"]==230');
edit('report["ordinary_fixture_count"]==112','report["ordinary_fixture_count"]==92');
}
files[name]=s;ledger.files[name]={baseline:pin(baseline[name]),current:pin(s),edits,groups:edits.length,replacements:edits.reduce((n,e)=>n+e.count,0)};
}
ledger.groups=Object.values(ledger.files).reduce((n,f)=>n+f.groups,0);ledger.replacements=Object.values(ledger.files).reduce((n,f)=>n+f.replacements,0);
return{files,ledger};
}