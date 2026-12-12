(() => {
"use strict";
const assert=(v,m)=>{if(!v)throw Error(m||"assertion");};
const B=Array.from({length:125},(_,i)=>i);
const key=x=>[...x].sort((a,b)=>a-b).join(",");
const S=x=>new Set(x), union=(a,b)=>new Set([...a,...b]);
const same=(a,b)=>a.size===b.size&&[...a].every(x=>b.has(x));
const free=(x,o)=>B.filter(p=>!x.has(p)&&!o.has(p));
const lineMap=new Map();
for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)
 for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  const v=[dx,dy,dz];if(v.find(t=>t!==0)!==1)continue;
  if(![x+4*dx,y+4*dy,z+4*dz].every(t=>t>=0&&t<5))continue;
  const e=Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz);
  lineMap.set(key(e),e);
 }
const lines=[...lineMap.values()];assert(lines.length===109);
const won=x=>lines.some(e=>e.every(p=>x.has(p)));
const holes=(x,o)=>new Set(lines.filter(e=>!e.some(p=>o.has(p))&&e.filter(p=>x.has(p)).length===4).map(e=>e.find(p=>!x.has(p))));
const XY=B.map(p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5);
const image=x=>new Set([...x].map(p=>XY[p]));
assert(lines.every(e=>lineMap.has(key(image(e)))));
const core=S([1,33,63,93]),O3=S([0,31,62]),O4=union(O3,[124]),O5=union(O4,[3]);
assert(same(image(core),core)&&same(image(O5),O5));
const frames={
 midpoint:{base:core,before:union(O5,[24]),required:246905},
 collision:{base:union(core,[24,104]),before:union(O5,[4]),required:113}
};
for(const f of Object.values(frames)){f.vars=free(f.base,f.before);f.rank=new Map(f.vars.map((p,i)=>[p,i]));f.seen=new Uint8Array(f.required);}
const choose=(n,k)=>k===1?n:k===2?n*(n-1)/2:k===3?n*(n-1)*(n-2)/6:NaN;
const route=x=>!x.has(24)?[24,"midpoint",0]:!x.has(104)?[104,"midpoint",1]:[4,"collision",0];
let starts=0,nonliteral=0,literal=0,sixths=0,winningInitial=0;
const initialFours=[],pending=new Map(),routeHist={},initialReplies={};
for(const t of free(core,O4)){
 const x5=union(core,[t]);assert(!won(x5));starts++;
 const hs=holes(x5,O4);if(hs.size)initialFours.push({x5:[...x5].sort((a,b)=>a-b),hole:[...hs][0]});
 if(t===3){literal++;assert(hs.size===1&&hs.has(123));initialReplies["123"]=(initialReplies["123"]||0)+1;continue;}
 nonliteral++;assert(!hs.size||(hs.size===1&&hs.has(3)));initialReplies["3"]=(initialReplies["3"]||0)+1;
 assert(!holes(x5,O5).size);
 for(const xp of free(x5,O5)){
  const x6=union(x5,[xp]);assert(!won(x6)&&!holes(x6,O5).size);
  const [q,frame,flip]=route(x6),o6=union(O5,[q]),cx=flip?image(x6):x6,co=flip?image(o6):o6,f=frames[frame];
  assert(same(co,f.before)&&[...f.base].every(p=>cx.has(p))&&!won(o6));
  const rk=frame+(flip?"_xy":"_identity");routeHist[rk]=(routeHist[rk]||0)+1;sixths++;
  const k=key(x6);if(pending.has(k))assert(pending.get(k).q===q&&pending.get(k).frame===frame);
  else pending.set(k,{x6,o6,q,frame,flip});
 }
}
assert(starts===117&&nonliteral===116&&literal===1&&sixths===13340&&pending.size===6670);
let children=0;
const routeDistinct={},childPhysical={};
for(const {x6,o6,q,frame,flip} of pending.values()){
 const rk=frame+(flip?"_xy":"_identity");routeDistinct[rk]=(routeDistinct[rk]||0)+1;
 const f=frames[frame];
 for(const xp of free(x6,o6)){
  const x7=union(x6,[xp]),cx=flip?image(x7):x7,co=flip?image(o6):o6;
  assert(same(co,f.before)&&[...f.base].every(p=>cx.has(p))&&!won(x7));
  const a=[...cx].filter(p=>!f.base.has(p)).sort((a,b)=>a-b);
  const index=a.reduce((n,p,j)=>n+choose(f.rank.get(p),j+1),0);
  assert(Number.isSafeInteger(index)&&index>=0&&index<f.required);f.seen[index]=1;children++;
  childPhysical[rk]=(childPhysical[rk]||0)+1;
 }
}
assert(children===753710);
const sourceCounts={};for(const [n,f]of Object.entries(frames)){const used=f.seen.reduce((a,b)=>a+b,0);assert(used===f.required);sourceCounts[n]=used;}
const third=S([1,33,63]),before2=S([31,62]);
assert(!won(third)&&!same(third,core));
let fourths=0,handled=0,fifths=0,owins=0,adoptions=0;
const multiplicities=new Map(),unresolved=[];
for(const p of free(third,O3)){
 const x4=union(third,[p]);fourths++;assert(!won(x4)&&!holes(x4,O3).size);
 if(p===124){unresolved.push({x4:[...x4].sort((a,b)=>a-b),before_o3:[...O3],no_actual_O4_selected:true});continue;}
 handled++;
 for(const t of free(x4,O4)){
  const x5=union(x4,[t]);fifths++;assert(!won(x5));
  if(!x5.has(93)){assert(won(union(O4,[93]))&&!x5.has(93));owins++;}
  else {assert([...core].every(q=>x5.has(q)));adoptions++;const k=key(x5);multiplicities.set(k,(multiplicities.get(k)||0)+1);}
 }
}
assert(fourths===119&&handled===118&&fifths===13806&&owins===13572&&adoptions===234);
assert(multiplicities.size===117&&[...multiplicities.values()].every(n=>n===2));
return {format:"MIDPOINT-EARLIER-ORDINARY-GEOMETRY-ASSESSMENT-V1",geometry_only:true,source_or_controller_completion_claimed:false,
lines:109,core_x4:[...core],before_o3:[...O3],proposed_o4:124,
fourth_adapter:{fifth_roots:starts,initial_replies:initialReplies,physical_fifth_fours:initialFours,nonliteral_distinct_x6:pending.size,
nonliteral_x6_histories:sixths,nonliteral_routes:routeHist,distinct_routes:routeDistinct,nonliteral_distinct_x6_x7_bindings:children,
nonliteral_ordered_x6_x7_bindings:children*2,source_roots_reached:sourceCounts,literal123_sixth_bindings:115,
literal123_seventh_bindings:12995,all_sixth_bindings:13455,all_ordered_seventh_bindings:1520415},
third_candidate:{x3:[...third],before_o2:[...before2],proposed_o3:0,fourth_inputs:fourths,handled_fourths:handled,
handled_fifth_histories:fifths,actual_O5_wins:owins,adopted_fifth_bindings:adoptions,distinct_fifth_targets:multiplicities.size,
each_fifth_target_multiplicity:2,unresolved_fourth:unresolved},
limitations:["Geometry and exact source inclusions only; the midpoint full receipt, literal123 and collision113 completed contracts are explicit premises.",
"A new actual ordinary adapter, own fresh composition receipt and current transitive pins are required.",
"No defense at the unresolved fourth is inferred; no complete third, second orbit, first class, empty-board or concrete Lean instance is claimed."]};
})()
