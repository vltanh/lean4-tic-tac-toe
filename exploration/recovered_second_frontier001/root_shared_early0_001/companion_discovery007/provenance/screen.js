function screenAlternate30ForcedRoots(roots,pools,stage){
"use strict";
const B=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],O6=[4,30,31,33,62,91],lines=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],y=[Math.floor(b/25),Math.floor(b/5)%5,b%5],ds=y.map((p,i)=>(p-x[i])/4);if(ds.some(p=>!Number.isInteger(p)||Math.abs(p)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*ds[0])+5*(x[1]+k*ds[1])+x[2]+k*ds[2]));}
if(lines.length!==109)throw Error("geometry");
const owner=new Int16Array(125),seen=new Uint32Array(125);let stamp=0,matchings=0;
function augmentMatch(slots,xp){owner.fill(-1);function aug(i){for(const p of slots[i])if(p!==xp&&seen[p]!==stamp){seen[p]=stamp;if(owner[p]<0||aug(owner[p])){owner[p]=i;return true;}}return false;}for(let i=0;i<slots.length;i++){stamp++;if(!aug(i))return false;}const count=new Uint8Array(slots.length);for(let p=0;p<125;p++)if(owner[p]>=0){if(p===xp||!slots[owner[p]].includes(p))throw Error("edge");count[owner[p]]++;}if(count.some(n=>n!==1))throw Error("matching witness");matchings++;return true;}
function crop(row,extra){const out=[row[0].concat(extra).sort((a,b)=>a-b),row[1],row[2].slice()],xyz=[Math.floor(extra/25),Math.floor(extra/5)%5,extra%5],ij=xyz.filter((_,a)=>a!==row[1]);out[2][xyz[row[1]]]&=~(1<<(5*ij[0]+ij[1]));return out;}
const results=[],rowsByRoot={};
for(const t of roots){const x=base.concat(t.extra).sort((a,b)=>a-b),o=O6.concat(t.forced_reply).sort((a,b)=>a-b),variables=B.filter(p=>!x.includes(p)&&!o.includes(p)),rows=[],seenRows=new Set();
function add(row,origin){const k=JSON.stringify(row);if(seenRows.has(k))return;const q=row[0].filter(p=>!o.includes(p));if(row[0].length!==8||q.length!==1||!o.every(p=>row[0].includes(p))||x.includes(q[0]))return;
const axis=row[1],masks=row[2],layer=[],excluded=new Uint8Array(125);for(let p=0;p<125;p++){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],ij=xyz.filter((_,a)=>a!==axis);layer[p]=xyz[axis];excluded[p]=row[0].includes(p)||!!(masks[layer[p]]&(1<<(5*ij[0]+ij[1])));}if(x.some(p=>excluded[p]))return;
const slots=lines.filter(e=>!e.some(p=>row[0].includes(p))&&!e.every(p=>layer[p]===layer[e[0]])).map(e=>e.filter(p=>!excluded[p]&&!x.includes(p))).sort((a,b)=>a.length-b.length).flatMap(e=>[e,e]);if(slots.some(e=>e.length<2))return;seenRows.add(k);rows.push({row,origin,reply:q[0],excluded,slots});}
for(const name of ["counter32","counter34"])for(let i=0;i<pools[name].length;i++)add(pools[name][i],{kind:"exact_final_O",pool:name,row:i+1});
if(stage==="extra_O")for(let i=0;i<pools.h7.length;i++){const r=pools.h7[i],q=r[0].find(p=>!O6.includes(p));if(q!==t.forced_reply)add(crop(r,t.forced_reply),{kind:"one_extra_O",pool:"h7",row:i+1,added_O:t.forced_reply});else for(const z of [20,100,24,104,32,34])if(!r[0].includes(z)&&!x.includes(z))add(crop(r,z),{kind:"one_extra_O",pool:"h7",row:i+1,added_O:z});}
const picks=[],unknown=[],used=new Set();
for(let i=0;i<variables.length;i++){const xp=variables[i];let token=0;for(let n=0;n<rows.length;n++){const row=rows[n];if(row.excluded[xp])continue;if(augmentMatch(row.slots,xp)){token=n+1;break;}}if(token){picks.push([xp,token]);used.add(token);}else unknown.push(xp);}
results.push({H7_index:t.index,x7:x,O7_reply:t.forced_reply,o7:o,H8_variables:variables,proposal_rows:rows.length,covered:picks.length,unknown,selected:picks,used_rows:[...used].sort((a,b)=>a-b)});
rowsByRoot[t.index]=rows.map(r=>({row:r.row,origin:r.origin,reply:r.reply}));
}
return {stage,roots:results,rowsByRoot,total_children:results.length*111,covered:results.reduce((n,r)=>n+r.covered,0),unknown:results.reduce((n,r)=>n+r.unknown.length,0),complete_roots:results.filter(r=>!r.unknown.length).map(r=>r.H7_index),selected_matching_witnesses_checked:matchings,public_local_games_replayed:false};
}
