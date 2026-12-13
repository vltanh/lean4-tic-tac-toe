function deriveDiscovery011Seeds(raw,scripts,u,git){
"use strict";const checks={prior_seed:{git_blob:"e9577598dab213ef122173ec828da16cc9631645",bytes:210101,sha256:"f78897b392aded5e4678d12da1113081a828962018667bf595cdeda447393ca7"},index:{git_blob:"bf7c6270360c99eb34be0558571d9b485bf3a0ca",bytes:16253,sha256:"559ea67e1f234da430cece3baaa7aec7276cc93ed6111316d684952136d893a9"},receipt:{git_blob:"04fc567d11405fbfa5065b1697fd265cd2441cf1",bytes:6534,sha256:"e3a6a31642bbd0a2d092f01177cd9ffe1902b8356e1debe85c781aef7abdcd9f"},binding:{git_blob:"33a3d81a64100c60700f41340b1c27ab5a86d11d",bytes:347,sha256:"38946eddc63abec2dc66cc64e6c4ce82720f71aafbef177b025633075aca4ba4"}};
for(const[k,p]of Object.entries(checks)){const b=u.bytes(raw[k]);u.checked(b,p,1024*1024);u.ok(git.gitBlob(b)===p.git_blob,"Input Git identity");}
const seed=u.parse(raw.prior_seed),index=u.parse(raw.index),receipt=u.parse(raw.receipt),binding=u.parse(raw.binding);
const eq=(a,b,m)=>u.ok(u.same(a,b),m);
u.ok(index.candidate_only===true&&index.complete_source===false&&index.classification==="DIAGNOSTICS_ONLY","Input candidate classification");
u.ok(receipt.status==="RECOVERED_DIAGNOSTICS_ONLY"&&receipt.complete_source===false&&!receipt.all_managed_processes_normal,"Diagnostic provenance");
eq(index.observed_source,receipt.observed_source,"Observed source");
eq(receipt.source_binding,u.rawMeta(u.bytes(raw.binding)),"Binding byte pin");eq(index.root_receipt,checks.receipt,"Receipt provenance pin");
for(const k of["run_id","job_id","head_sha","run_attempt","workflow_path"])u.ok(index.observed_source[k]===binding[k],"Frozen source binding");
eq(Object.keys(raw.candidates).sort(),Object.keys(index.files).sort(),"All52 original candidate files");
const candidates=[];let inputRows=0;
for(const e of seed.entries){
 const path=binding.output+"/forced_"+e.H7_index+"/candidates.json",p=index.files[path],b=u.bytes(raw.candidates[path]);
 u.checked(b,p,16384);u.ok(git.gitBlob(b)===p.git_blob,"Original member Git identity");
 const c=u.parse(raw.candidates[path]);u.ok(c.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&c.candidate_only===true&&c.complete_source===false&&c.saved_selectors_used===false,"Original candidate scope");
 eq(c.frame,e.frame,"Original frame");eq(c.inputs,index.source.inputs,"Original inputs");
 u.ok(c.H7_index===e.H7_index&&c.forced_O7===e.forced_O7&&c.supports.length<=111,"Original parent");
 for(const row of c.supports){u.ok(Array.isArray(row)&&row.length===3&&row[0].length===8&&[0,1,2].includes(row[1])&&row[2].length===5&&row[2].every(h=>Number.isInteger(h)&&h>=0&&h<33554432),"Original row shape");eq(row[0],[...new Set(row[0])].sort((a,b)=>a-b),"O8 sorted set");u.ok(e.frame.before_o.every(q=>row[0].includes(q)),"O7 subset");}
 inputRows+=c.supports.length;candidates.push({...c,source:"diagnostic010"});
}
u.ok(candidates.length===52&&inputRows===1046,"Original row census");
const union=eval("("+scripts.union+")")(seed,[...seed.entries.map(e=>({...e,source:"prior_seed"})),...candidates],scripts.geometry,scripts.matching);
const inputs={prior_seed:checks.prior_seed,diagnostic010_candidate_index:checks.index,diagnostic010_receipt:checks.receipt,diagnostic010_source_binding:checks.binding,diagnostic010_classification:"RECOVERED_DIAGNOSTICS_ONLY",saved_validity_or_coverage_adopted:false};
const next=eval("("+scripts.repack+")")(seed,union,inputs);
u.ok(union.rows.length===1682&&union.total_covered===5264&&union.total_unknown===508&&next.entries.reduce((n,e)=>n+e.supports.length,0)===1450&&Math.max(...next.entries.map(e=>e.supports.length))===39,"Fresh union census");
return{seeds:next,report:{format:"COMPANION-DISCOVERY011-FRESH-INPUT-DERIVATION-V1",candidate_only:true,complete_source:false,diagnostic_original_rows:inputRows,prior_seed_rows:1054,original_classification:receipt.status,distinct_union_rows:1682,packed_seed_rows:1450,max_frame_rows:39,matching_candidates:5264,unknown_children:508,complete_candidate_indices:next.complete_roots,all_5772_actual_matchings_rebuilt:true,matching_attempts:union.matching_attempts,source_validity_inherited:false,public_python_executed:false,ordinary_opening_complete:false,concrete_Lean_instance:false}};
}