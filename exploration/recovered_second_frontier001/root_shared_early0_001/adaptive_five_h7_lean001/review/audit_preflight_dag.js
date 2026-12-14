function auditAdaptiveFivePreflightDAG(u,dag,initial){
"use strict";const ok=(x,s)=>{if(!x)throw Error(s)},bits=x=>Array.from({length:25},(_,i)=>i).filter(i=>x>>>i&1),size=f=>f.length?32-Math.clz32(Math.max(...f)):0,rows=new Map(dag.rows.map(x=>[x.family.join(","),x]));
ok(rows.size===dag.rows.length&&rows.size===5762,"unique complete DAG");let checked=0,replies=0;
function partsCheck(f,parts,occupied,blocked){
 const n=size(f),all=parts.flatMap(x=>x.layout);ok(all.length===new Set(all).size&&all.every(x=>Number.isInteger(x)&&x>=0&&x<n&&!occupied.includes(x)&&!blocked.includes(x)),"disjoint embedded domains");
 for(const part of parts){ok(part.layout.length===size(part.family),"exact child domain");if(part.proof==="pair")ok(part.family.join(",")==="3"&&part.layout.length===2,"pair proof");else{const child=rows.get(part.family.join(","));ok(child&&size(child.family)<n,"existing strict smaller child");}}
 for(const target of f){if(blocked.some(p=>target>>>p&1))continue;ok(parts.some(part=>part.family.some(edge=>bits(edge).every(j=>target>>>part.layout[j]&1))),"covers every unblocked target");}
}
for(const row of dag.rows){const f=row.family,e=row.entry,n=size(f);ok(f.every(x=>Number.isInteger(x)&&x>0&&bits(x).length>=2),"local target safety");
 if(!Array.isArray(e)){partsCheck(f,e.pairs.map(layout=>({layout,family:[3],proof:"pair"})),[],[]);}
 else if(e.length===0){ok(f.length===0,"empty proof");}
 else if(typeof e[0]==="number"){const[p,q,child,layout]=e;ok(p!==q,"pair distinct");const parts=[{layout:[p,q],family:[3],proof:"pair"}];if(child.length)parts.push({layout,family:child});partsCheck(f,parts,[],[]);}
 else{ok(e.length===n&&e.every((r,i)=>r[0]===i),"all local X replies");for(const[p,q,child,layout]of e){ok(Number.isInteger(q)&&q>=0&&q<n&&p!==q,"legal O local reply");partsCheck(f,child.length?[{layout,family:child}]:[],[p],[q]);replies++;}}
 checked++;
}
for(const f of initial)ok(rows.has(f.join(",")),"all initial families");
return{format:"ADAPTIVE-FIVE-PREFLIGHT-DAG-AUDIT-V1",status:"PASS_ALL_LOCAL_CERTIFICATE_RECORDS",proof_nodes:checked,initial_families:initial.length,local_reply_bindings:replies,all_target_coverage_and_disjointness_checked:true,all_child_references_strictly_smaller:true,unconditional_single_X_safety_checked:true,graph_isomorphism_merging:false,exact_pynauty_generation_claimed:false,Lean_kernel_compilation:false,source_admission:false};
}