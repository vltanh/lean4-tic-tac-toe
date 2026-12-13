function deriveForcedH7Finite4Data(candidateRaw,authorityRaw,u){
"use strict";
function encoded(value){
 let nodes=0;function visit(v,depth){u.ok(depth<=128&&++nodes<=1000000,"Canonical JSON bound");if(v===null)return"null";if(typeof v==="string")return JSON.stringify(v);if(typeof v==="boolean")return String(v);if(typeof v==="number"){u.ok(Number.isFinite(v),"Finite number");return JSON.stringify(v);}if(Array.isArray(v))return"["+v.map(x=>visit(x,depth+1)).join(",")+"]";u.ok(u.object(v),"Canonical value");return"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+visit(v[k],depth+1)).join(",")+"}";}return visit(value,0)+"\n";
}
u.ok(encoded({"2":0,"10":0})==='{"10":0,"2":0}\n',"Lexical numeric-string keys must match Python sort_keys");
const candidate=u.parse(candidateRaw),spec=u.parse(authorityRaw),prefix=spec.prefix;
const pin=s=>u.rawMeta(u.bytes(s)),initial={},part=p=>({bytes:p.bytes,sha256:p.sha256});
for(const name of Object.keys(spec.files).sort())initial[name]=part(spec.files[name]);
initial[prefix+"/authority.json"]=pin(authorityRaw);
const same=(a,b)=>u.ok(u.same(a,b),"Expected data mismatch"),stats0=()=>({roots:0,root_child_bindings:0,finite_nodes:0,callbacks:0,terminals:0,pure_terminals:0,OWIN_terminals:0,max_remaining:0});
const combined=stats0(),entries=[],chunks=[],roots=[],nodes=[];let offset=0;
function walk(node,stats,leaves,level){
 stats.finite_nodes++;let depth=1;
 for(const xp of Object.keys(node.book).map(Number).sort((a,b)=>a-b)){
  const[q,child]=node.book[xp];stats.callbacks++;if(!level)stats.root_child_bindings++;
  const x=node.x.concat(xp).sort((a,b)=>a-b),o=node.o.concat(q).sort((a,b)=>a-b);
  if(child&&typeof child==="object"&&!Array.isArray(child)){same(child.x,x);same(child.o,o);depth=Math.max(depth,1+walk(child,stats,leaves,level+1));}
  else{stats.terminals++;if(child==="OWIN")stats.OWIN_terminals++;else stats.pure_terminals++;leaves.push(encoded([x,o,child]));}
 }return depth;
}
function nativeNode(node){
 const id=nodes.length;nodes.push(null);const edges=[];
 for(const xp of Object.keys(node.book).map(Number).sort((a,b)=>a-b)){
  const[q,child]=node.book[xp];
  if(child&&typeof child==="object"&&!Array.isArray(child))edges.push([xp,q,0,nativeNode(child)]);
  else if(child==="OWIN")edges.push([xp,q,2]);
  else edges.push([xp,q,1,child[0],...child[1]]);
 }nodes[id]={node,edges};return id;
}
same(candidate.entries.map(e=>e.index),spec.scope.literal_indices);
for(const row of candidate.entries){
 const stats=stats0(),leaves=[];stats.roots=1;stats.max_remaining=walk(row.node,stats,leaves,0);
 const raw=encoded(row),rawPin=pin(raw);u.ok(rawPin.bytes<1<<20,"Single policy bound");
 entries.push({index:row.index,reply:row.reply,remaining:stats.max_remaining,offset,...rawPin,
  statistics:stats,terminal_sha256:u.sha(u.bytes(leaves.join(""))),input:spec.candidate_input.path});
 chunks.push(raw);offset+=rawPin.bytes;
 for(const key of Object.keys(stats))combined[key]=key==="max_remaining"?Math.max(combined[key],stats[key]):combined[key]+stats[key];
 roots.push([row.index,row.reply,nativeNode(row.node)]);
}
same(combined,spec.statistics);
const policies=chunks.join(""),index={format:"FORCED-H7-FINITE-INDEX-V1",candidate_only:true,complete_source:false,scope:spec.scope,root_count:entries.length,statistics:combined,policies:pin(policies),entries};
const description={format:"FORCED-H7-FINITE-DATA-V1",candidate_only:true,complete_source:false,scope:spec.scope,proof_inputs:initial,statistics:combined,retained_input:part(spec.retained_input),origins_input:part(spec.origins_input),origin_inputs:Object.fromEntries(Object.entries(spec.origin_inputs).map(([key,pin])=>[key,part(pin)]))};
const lines=["FORCED_H7_FINITE_V1 "+roots.length+" "+nodes.length,...roots.map(r=>"R "+r.join(" "))];
for(let id=0;id<nodes.length;id++){const{node,edges}=nodes[id];lines.push("N "+[id,node.x.length,...node.x,node.o.length,...node.o,edges.length].join(" "));for(const e of edges)lines.push("E "+e.join(" "));}
const files={"source.json":encoded(description),"finite.index.json":encoded(index),"finite.policies.jsonl":policies,"source.txt":lines.join("\n")+"\n"};
return{files,pins:Object.fromEntries(Object.entries(files).map(([name,raw])=>[name,pin(raw)])),statistics:combined,phase_names:["assemble","native",...spec.scope.literal_indices.map(i=>"public-"+i),"runtime","aggregate"],source_validity_inherited:false};
}
