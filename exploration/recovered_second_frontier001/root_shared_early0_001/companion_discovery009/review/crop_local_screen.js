function crop008ForPrimaryH8(pool,geometry){
"use strict";
const B=[0,1,34,60,120],O=[4,30,31,32,33,62,91],MAX_NODES=100000,MAX_CACHE=100000;
if(pool.supports.length!==1651)throw Error("Exact008 input");
const memo=new Map(),rows=[],seen=new Set(),origins=[],failed=[],unknown=[];let calls=0,hits=0,clears=0,maxRow=0;
class Budget extends Error{}
const stats={nodes:0};
function win(edges){
 if(++stats.nodes>MAX_NODES)throw new Budget("Per-row local recurrence bound");
 calls++;const key=edges.join(",");if(memo.has(key)){hits++;return memo.get(key);}
 let result;
 if(!edges.length)result=true;
 else if(edges.some(e=>(e&(e-1))===0))result=false;
 else{
  let active=0;for(const e of edges)active|=e;result=true;
  for(let rest=active;rest;){
   const x=rest&-rest;rest^=x;const short=edges.map(e=>e&~x),threats=[...new Set(short.filter(e=>(e&(e-1))===0))];
   if(threats.length>1){result=false;break;}
   let replies=threats.length?threats[0]:active&~x,answer=false;
   for(;replies;){const y=replies&-replies;replies^=y;const next=[...new Set(short.filter(e=>!(e&y)))].sort((a,b)=>a-b);if(win(next)){answer=true;break;}}
   if(!answer){result=false;break;}
  }
 }
 if(memo.size<MAX_CACHE)memo.set(key,result);
 return result;
}
for(let ordinal=0;ordinal<pool.supports.length;ordinal++){
 if(memo.size>=MAX_CACHE){memo.clear();clears++;}
 stats.nodes=0;
 const old=pool.supports[ordinal],o=[...new Set([...old[0],32])].sort((a,b)=>a-b),axis=old[1],masks=old[2].slice();
 if(o.length!==8||!O.every(v=>o.includes(v))||o.some(v=>B.includes(v)))throw Error("Retarget O");
 for(const p of [...B,...o]){const xyz=[p/25|0,(p/5|0)%5,p%5],ij=xyz.filter((_,a)=>a!==axis);masks[xyz[axis]]&=~(1<<(5*ij[0]+ij[1]));}
 const planar=Array.from({length:5},()=>[]);
 for(const line of geometry.lines){
  if(line.some(p=>o.includes(p)))continue;
  const coords=line.map(p=>[p/25|0,(p/5|0)%5,p%5]),layer=coords[0][axis];
  if(!coords.every(c=>c[axis]===layer))continue;
  let edge=0;for(const c of coords){const ij=c.filter((_,a)=>a!==axis);edge|=1<<(5*ij[0]+ij[1]);}
  planar[layer].push(edge&masks[layer]);
 }
 let valid=false;
 try{valid=planar.every(es=>win([...new Set(es)].sort((a,b)=>a-b)));}
 catch(e){if(!(e instanceof Budget))throw e;unknown.push(ordinal);}
 maxRow=Math.max(maxRow,stats.nodes);
 if(valid){
  const row=[o,axis,masks],key=JSON.stringify(row);
  if(!seen.has(key)){seen.add(key);rows.push(row);origins.push(ordinal);}
 }else if(!unknown.includes(ordinal))failed.push(ordinal);
}
return {format:"ALTERNATE30-CROPPED008-H8-PROPOSAL-SCREEN-V1",candidate_only:true,complete_source:false,
 frame:{name:"alternate30_counter32_h8",base_x:B,before_o:O,degree:3,raw:234136},
 supports:rows,source_ordinals:origins,locally_rejected_source_ordinals:failed,local_budget_unknown_source_ordinals:unknown,
 original_rows:1651,unique_retained_rows:rows.length,max_nodes_per_row:MAX_NODES,max_cache_entries:MAX_CACHE,
 recurrence_calls:calls,cache_hits:hits,cache_clears:clears,max_observed_row_nodes:maxRow,
 local_recurrence_matches_frozen_four_round_defender:true,actual_matching_checked:false,
 fresh_native_public_admission_still_required:true};
}