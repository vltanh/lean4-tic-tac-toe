function deriveHard24LeanGeometry(bindingsRaw,u){
"use strict";
const d=u.parse(bindingsRaw);u.ok(u.same(u.rawMeta(u.bytes(bindingsRaw)),{bytes:47395,sha256:"a4c773d2157cc637c987942e05eb7087f39be2ff7f5ff284ac316453e30e893d"}),"Exact330 binding input");
const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],lines=[],seen=new Set();
for(let a=0;a<125;a++)for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const v=[dx,dy,dz];if(!v.some(x=>x))continue;const c=xyz(a),e=[];
 for(let k=0;k<5;k++){const p=c.map((z,i)=>z+k*v[i]);if(p.some(z=>z<0||z>4))break;e.push(25*p[0]+5*p[1]+p[2]);}
 if(e.length!==5)continue;e.sort((x,y)=>x-y);const key=e.join(",");if(!seen.has(key)){seen.add(key);lines.push(e);}
}
u.ok(lines.length===109&&d.bindings.length===330&&d.rows.length===105,"Geometry/input census");
const bases=[[0,1,20,60,100,120],[0,1,20,32,60,90,100,120],[0,1,20,34,60,90,100,120]];
const before=[[4,24,31,33,62,91],[4,24,30,31,33,34,62,91],[4,24,30,31,32,33,62,91]];
const counts=[0,0,0],used=new Set();let crossing=0,components=0;
for(const b of d.bindings){const[frame,row]=d.rows[b.token-1],o=new Set(row[0]),axis=row[1],x=new Set([...bases[b.frame],b.cell]);
 u.ok(frame===b.frame&&!x.has(b.reply)&&!before[frame].includes(b.reply),"Selected actual reply");
 u.ok(u.same([...o].sort((a,b)=>a-b),[...before[frame],b.reply].sort((a,b)=>a-b)),"Exact final O");
 u.ok(![...x].some(p=>o.has(p))&&!lines.some(e=>e.every(p=>x.has(p))),"Actual nonwinning disjoint X");
 const planes=new Set();for(const e of lines)if(!e.some(p=>o.has(p))){const z=new Set(e.map(p=>xyz(p)[axis]));if(z.size===1)planes.add([...z][0]);else crossing++;}
 components+=planes.size;counts[frame]++;used.add(b.token);
}
u.ok(u.same(counts,[112,109,109])&&crossing===7279&&components===1650&&used.size===96,"Exact selected component census");
return{format:"HARD131268-EARLY24-LEAN-PREOUTPUT-GEOMETRY-V1",source_bindings:{git_blob:"3bf3df548da65e274d2fd8245214fea8aea050d1",...u.rawMeta(u.bytes(bindingsRaw))},
 lines:109,pure_leaf_bindings:330,direct_H7_bindings:112,virtual_book_children:[109,109],used_supports:96,crossing_pairs:crossing,component_uses:crossing+components,
 local_proof_values_not_adopted:true,Lean_executed:false};
}