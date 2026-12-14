function deriveHardFiveAdaptivePreparedData(u,pyEncode,model,candidatePath){
"use strict";
const B=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],before=[4,30,31,33,62,91],variables=B.filter(p=>!base.includes(p)&&!before.includes(p));
const frame={name:"alternate30_h7",base_x:base,before_o:before,degree:3,variables,raw:246905};
const scope={frame,literal_indices:model.literal_indices,positions:model.literal_indices.length,local_H7_only:true,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
const chunks=[],indexEntries=[],roots=[],nodes=[];let offset=0;
function add(node){
 const id=nodes.length;nodes.push(null);const edges=[];
 for(const xp of Object.keys(node.book).map(Number).sort((a,b)=>a-b)){
  const[q,child]=node.book[String(xp)];
  if(typeof child==="object"&&!Array.isArray(child))edges.push([xp,q,0,add(child)]);
  else if(child==="OWIN")edges.push([xp,q,2]);
  else edges.push([xp,q,1,child[0],...child[1]]);
 }
 nodes[id]={node,edges};return id;
}
for(const row of model.entries){
 const leaves=[];
 function walk(node){for(const xp of Object.keys(node.book).map(Number).sort((a,b)=>a-b)){
  const[q,child]=node.book[String(xp)],xx=[...node.x,xp].sort((a,b)=>a-b),oo=[...node.o,q].sort((a,b)=>a-b);
  if(typeof child==="object"&&!Array.isArray(child))walk(child);else leaves.push([xx,oo,child]);
 }}
 walk(row.node);
 const raw=pyEncode(row),part=u.rawMeta(u.bytes(raw)),stats={roots:1,root_child_bindings:111,finite_nodes:2,callbacks:220,terminals:219,pure_terminals:109,OWIN_terminals:110,max_remaining:2};
 indexEntries.push({index:row.index,reply:32,remaining:2,offset,...part,statistics:stats,terminal_sha256:u.sha(u.bytes(leaves.map(pyEncode).join(""))),input:candidatePath});
 chunks.push(raw);offset+=part.bytes;roots.push([row.index,32,add(row.node)]);
}
const policyRaw=chunks.join(""),parts=["ADAPTIVE_H7_FINITE_V1 "+roots.length+" "+nodes.length];
for(const r of roots)parts.push("R "+r.join(" "));
nodes.forEach(({node,edges},id)=>{parts.push("N "+[id,node.x.length,...node.x,node.o.length,...node.o,edges.length].join(" "));for(const e of edges)parts.push("E "+e.join(" "));});
const index={format:"ADAPTIVE-H7-FINITE-INDEX-V1",candidate_only:true,complete_source:false,scope,root_count:indexEntries.length,statistics:model.statistics,policies:u.rawMeta(u.bytes(policyRaw)),entries:indexEntries};
return{format:"ADAPTIVE-HARD-FIVE-H7-PREPARED-REFERENCE-V1",candidate_only:true,scope,statistics:model.statistics,policies_raw:policyRaw,index_raw:pyEncode(index),normalized_raw:parts.join("\n")+"\n",fixture_witnesses:model.ordinary_fixtures,source_execution_claimed:false};
}