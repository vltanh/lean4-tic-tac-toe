(function screenPilotProjection(cat,quietIndices){
"use strict";
const assert=(v,s)=>{if(!v)throw Error(s)},B=[0,1,120],D=[4,31,33,60,62,91];
const sort=a=>a.slice().sort((a,b)=>a-b),same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const vars=Array.from({length:125},(_,i)=>i).filter(p=>!B.includes(p)&&!D.includes(p)),order=new Map(vars.map((p,i)=>[p,i]));
function C(n,k){if(n<k)return 0;let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return Math.round(v);}
function rank(x){const ex=x.filter(p=>!B.includes(p));assert(x.length===7&&ex.length===4&&B.every(p=>x.includes(p)),"rank shape");return ex.reduce((s,p,j)=>s+C(order.get(p),j+1),0);}
const quiet=new Set(quietIndices),terminals=new Map();let occurrences=0;
const flat=c=>Array.isArray(c)&&c.length===2;
function walk(node,x,o,parent,arrivals){
 if(flat(node)){occurrences++;const k=JSON.stringify([x,o,node]);if(!terminals.has(k))terminals.set(k,{x,o,certificate:node,root:parent,arrivals});return;}
 assert(same(node.x,x)&&same(node.o,o)&&node.unknown.length===0,"complete exact source");
 for(const xp of Object.keys(node.book).map(Number).sort((a,b)=>a-b)){const [q,next]=node.book[String(xp)];walk(next,sort([...x,xp]),sort([...o,q]),parent,[...arrivals,xp]);}
}
for(const id of cat.target_indices){const e=cat.entries[String(id)];walk(e.node,e.node.x,e.node.o,id,[]);}
assert(occurrences===26304,"source cold terminal count");
const proposals=new Map(),bindings=new Map(),hits=new Set();let targetOccurrences=0,subsets=0;
function subsets4(a,fn,at=0,chosen=[]){if(chosen.length===4){fn(chosen);return;}for(let i=at;i<=a.length-(4-chosen.length);i++)subsets4(a,fn,i+1,[...chosen,a[i]]);}
for(const s of terminals.values()){
 const extras=s.x.filter(p=>!B.includes(p));assert(s.x.length===8||s.x.length===9,"source depth");
 const replies=s.o.filter(p=>!D.includes(p));assert(replies.length===s.o.length-6,"fixed O6 preserved");
 subsets4(extras,small=>{subsets++;const x=sort([...B,...small]),index=rank(x);if(!quiet.has(index))return;targetOccurrences++;hits.add(index);
 for(const q of replies){
  assert(!x.includes(q)&&!D.includes(q),"legal projected reply");
  const row=[sort([...D,q]),s.certificate[0],s.certificate[1]],key=JSON.stringify(row);
  if(!proposals.has(key))proposals.set(key,{row,example:{root:s.root,arrivals:s.arrivals,x:s.x,o:s.o,removed_x:s.x.filter(p=>!x.includes(p)),removed_o:s.o.filter(p=>!row[0].includes(p)),target:index}});
  if(!bindings.has(key))bindings.set(key,new Set());bindings.get(key).add(index);
 }
 });
}
const rows=[...proposals.entries()].map(([k,p])=>({...p,targets:[...bindings.get(k)].sort((a,b)=>a-b)})).sort((a,b)=>b.targets.length-a.targets.length||(JSON.stringify(a.row)<JSON.stringify(b.row)?-1:JSON.stringify(a.row)>JSON.stringify(b.row)?1:0));
return {format:"MAIN60-PILOT-TO-H7-PROJECTION-SCREEN-V1",candidate_only:true,complete_source:false,
base_x:B,before_o6:D,source_target_roots:128,source_terminal_occurrences:occurrences,distinct_terminal_boards_and_certificates:terminals.size,
examined_H7_X_subsets:subsets,quiet_target_occurrences:targetOccurrences,quiet_targets:hits.size,quiet_indices:[...hits].sort((a,b)=>a-b),
allocation_rows:rows.length,allocation_target_bindings:rows.reduce((s,r)=>s+r.targets.length,0),
four_special_targets:[2369,2373,1088383,1088405].filter(i=>hits.has(i)),rows,
actual_certificate_checks:false,native_propagation:false,new_coverage_claim:false,
interpretation:"Projection erases one or two X marks and all but one nonbaseline O mark. Each row is only a proposal and must pass the public checker on every claimed actual H7 target."};
})