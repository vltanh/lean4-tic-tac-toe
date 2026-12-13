function auditForced52Seeds(seed, noncounter, pools, screen) {
"use strict";
const same=(a,b)=>JSON.stringify(a)===JSON.stringify(b), assert=(v,m)=>{if(!v)throw Error(m);};
const roots=noncounter.unknown_targets.filter(r=>r.kind==="actual_four");
assert(roots.length===52 && seed.entries.length===52,"root count");
const replay=screen(roots,pools,"extra_O"), B=Array.from({length:125},(_,i)=>i), lines=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const u=[Math.floor(a/25),Math.floor(a/5)%5,a%5],v=[Math.floor(b/25),Math.floor(b/5)%5,b%5];
 const ds=v.map((p,i)=>(p-u[i])/4);
 if(ds.some(p=>!Number.isInteger(p)||Math.abs(p)>1))continue;
 lines.push(Array.from({length:5},(_,k)=>25*(u[0]+k*ds[0])+5*(u[1]+k*ds[1])+u[2]+k*ds[2]));
}
assert(lines.length===109,"lines");
let children=0,rows=0;const records=[];
for(let k=0;k<52;k++){
 const r=replay.roots[k], e=seed.entries[k], originals=replay.rowsByRoot[r.H7_index];
 assert(e.H7_index===r.H7_index && e.forced_O7===r.O7_reply,"root");
 const frame={name:"alternate30_forced_h8_"+r.H7_index,base_x:r.x7,before_o:r.o7,degree:1,variables:r.H8_variables,raw:111};
 assert(same(e.frame,frame),"frame");
 const used=r.used_rows, supports=used.map(i=>originals[i-1].row), origins=used.map(i=>originals[i-1].origin);
 const selected=new Map(r.selected), remap=new Map(used.map((v,i)=>[v,i+1]));
 const selector=r.H8_variables.map(x=>selected.has(x)?remap.get(selected.get(x)):0);
 assert(same(e.supports,supports)&&same(e.origins,origins),"retained source values");
 assert(same(e.proposal_selector,selector)&&same(e.unknown_X8_cells,r.unknown),"candidate selection");
 assert(e.proposal_coverage===r.covered,"coverage");
 const x=new Set(r.x7),o=new Set(r.o7);
 assert(x.size===7&&o.size===7&&!r.x7.some(p=>o.has(p)),"board");
 assert(same(B.filter(p=>!x.has(p)&&!o.has(p)),r.H8_variables),"variables");
 for(const xp of r.H8_variables){
  const xx=new Set([...x,xp]);
  assert(!lines.some(l=>l.every(p=>xx.has(p))),"X8 win");
  assert(!lines.some(l=>!l.some(p=>o.has(p))&&l.filter(p=>xx.has(p)).length>=4),"X8 four");
  const tails=lines.filter(l=>!l.some(p=>o.has(p))&&l.filter(p=>xx.has(p)).length===3).map(l=>l.filter(p=>!xx.has(p)));
  assert(!tails.some((a,i)=>tails.slice(0,i).some(b=>!same(a,b)&&a.some(p=>b.includes(p)))),"X8 fork");
  children++;
 }
 rows+=supports.length;
 records.push({H7_index:r.H7_index,forced_O7:r.O7_reply,seeds:supports.length,candidate_covered:r.covered,candidate_unknown:r.unknown.length});
}
assert(children===5772&&rows===650&&replay.covered===3030&&replay.unknown===2742,"totals");
return {format:"ALTERNATE30-FORCED52-SEED-AUDIT-V1",status:"PASS_CANDIDATE_GEOMETRY_AND_LITERAL_PROVENANCE",candidate_only:true,complete_source:false,
 winning_lines:109,frames:52,quiet_H8_children:children,retained_proposals:rows,candidate_covered:3030,candidate_unknown:2742,complete_candidate_roots:0,
 actual_selected_matching_witnesses_checked:replay.selected_matching_witnesses_checked,public_local_games_replayed:false,records};
}
