function auditParent92LocalProposals(u,geometry,localCode,bindingText){
"use strict";
const g=eval("("+geometry+")")({}),solve=eval("("+localCode+")"),r=u.parse(bindingText),cache=new Map();let games=0,nodes=0,slices=0;
u.ok(r.format==="EARLIER-PARENT92-EARLY104-COLD-BINDINGS-V1"&&r.rows.length===104&&r.mirrored.rows.length===104,"Exact canonical and mirrored proposals");
for(const [label,rows]of[["canonical",r.rows],["mirrored",r.mirrored.rows]])for(const[f,row]of rows){
 const[o,a,m]=row,other=[0,1,2].filter(k=>k!==a),edges=Array.from({length:5},()=>[]);
 for(const line of g.lines){if(line.some(p=>o.includes(p)))continue;const c=line.map(p=>[p/25|0,(p/5|0)%5,p%5]);if(c.some(v=>v[a]!==c[0][a]))continue;let e=0;for(const v of c)e|=1<<(5*v[other[0]]+v[other[1]]);edges[c[0][a]].push(e&m[c[0][a]]);}
 for(const es of edges){slices++;const key=es.slice().sort((a,b)=>a-b).join(",");if(!cache.has(key)){u.ok(games<1040&&nodes<5000000,"Bounded fresh recurrence");const result=solve(es,{nodes:100000,memo:50000,millis:10000});games++;nodes+=result.nodes;u.ok(result.result===true,"Fresh local game "+label);cache.set(key,true);}}
}
u.ok(slices===1040,"All208 row proposals and five slices");
return{format:"EARLIER-PARENT92-FRESH-LOCAL-PROPOSAL-AUDIT-V1",candidate_only:true,complete_source:false,bindings:u.rawMeta(u.bytes(bindingText)),canonical_rows:104,mirrored_rows:104,local_slice_checks:slices,distinct_local_games:games,local_nodes:nodes,failures:0,unknowns:0,source_validity_adopted:false,native_or_public_execution:false,source_outputs_read:false};
}