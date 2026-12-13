function screenPrimaryHallSwapBatch(u,refs,plans,state,options){
"use strict";const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),cfg={start:0,count:64,max_millis:20000,max_local_nodes:200000,max_local_memo:50000,local_millis:500,...options};
ok(cfg.count<=128&&cfg.max_millis<=30000,"Bounded batch");const pool=u.parse(refs.pool),G=eval("("+refs.geometry+")")([]),M=eval("("+refs.matching+")")(G.lines),local=eval("("+refs.local+")");
eq(pool.frame.base_x,[0,1,34,60,120],"Frame base");eq(pool.frame.before_o,[4,30,31,32,33,62,91],"Frame O7");
const V=pool.frame.variables,B=G.B,coords=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),planeEdge=Array.from({length:3},()=>Array.from({length:5},()=>[]));
for(let axis=0;axis<3;axis++)for(const line of G.lines)if(line.every(p=>coords[p][axis]===coords[line[0]][axis])){let mask=0;for(const p of line){const ij=coords[p].filter((_,k)=>k!==axis);mask|=1<<(5*ij[0]+ij[1]);}planeEdge[axis][coords[line[0]][axis]].push({line,mask});}
const choose2=n=>n*(n-1)/2,choose3=n=>n*(n-1)*(n-2)/6;
function board(index){let k=2;while(k+1<V.length&&choose3(k+1)<=index)k++;let left=index-choose3(k),j=1;while(j+1<k&&choose2(j+1)<=left)j++;const i=left-choose2(j);ok(i>=0&&i<j&&j<k&&k<V.length,"Exact colex");const variable=[V[i],V[j],V[k]];ok(!(variable.includes(20)&&variable.includes(100)),"Deeper-route family excluded");return [...pool.frame.base_x,...variable].sort((a,b)=>a-b);}
const cache=new Map(state?.local_games||[]),seen=new Set((state?.proposals||[]).map(p=>JSON.stringify(p.row))),proposals=state?.proposals?.slice()||[],checks=state?.checks?.slice()||[];
let generated=0,matched=0,positive=0,unknown=0,nodes=0,complete=cfg.start,stopped=false;const started=Date.now();
for(let pi=cfg.start;pi<Math.min(plans.length,cfg.start+cfg.count);pi++){
 if(Date.now()-started>cfg.max_millis){stopped=true;break;}
 const plan=plans[pi],original=pool.supports[plan.original_row],axis=original[1],c=coords[plan.removed_cell],ij=c.filter((_,k)=>k!==axis),bit=1<<(5*ij[0]+ij[1]),layer=c[axis];
 ok(original[2][layer]&bit,"Remove an actual H cell");const witnesses=plan.witness_indices.map(index=>[index,board(index)]);ok(witnesses.length>0&&witnesses.length<=64,"Witness plan bound");
 for(const add of [-1,...B.filter(p=>coords[p][axis]===layer&&!pool.frame.base_x.includes(p)&&!original[0].includes(p))]){
  if(add>=0){const ij2=coords[add].filter((_,k)=>k!==axis);if(original[2][layer]&(1<<(5*ij2[0]+ij2[1])))continue;}
  const row=[original[0].slice(),axis,original[2].slice()];row[2][layer]&=~bit;if(add>=0){const ij2=coords[add].filter((_,k)=>k!==axis);row[2][layer]|=1<<(5*ij2[0]+ij2[1]);}
  const key=JSON.stringify(row);if(seen.has(key))continue;generated++;
  const prepared=M.prepare(row),hits=witnesses.filter(([index,x])=>M.match(prepared,x)).map(([index])=>index);if(!hits.length)continue;matched++;seen.add(key);
  const result=[],keys=[];
  for(let z=0;z<5;z++){const edges=planeEdge[axis][z].filter(e=>!e.line.some(p=>row[0].includes(p))).map(e=>e.mask&row[2][z]).sort((a,b)=>a-b),key=edges.join(",");keys.push(key);let r=cache.get(key);if(!r){const q=local(edges,{nodes:cfg.max_local_nodes,memo:cfg.max_local_memo,millis:cfg.local_millis});r={result:q.result,nodes:q.nodes,memo:q.memo,pairing:q.pairing};cache.set(key,r);nodes+=q.nodes;}result.push(r.result);if(r.result!==true)break;}
  const status=result.every(r=>r===true)&&result.length===5?true:result.includes("UNKNOWN")?"UNKNOWN":false;
  checks.push({plan:pi,added_cell:add<0?null:add,witness_indices:hits,result:status,plane_keys:keys});if(status==="UNKNOWN")unknown++;
  if(status===true){positive++;proposals.push({row,origin:{original_row:plan.original_row,removed_cell:plan.removed_cell,...(add<0?{}:{added_cell:add})},witness_indices:hits,plan:pi});}
 }
 complete=pi+1;
}
return{proposals,checks,local_games:[...cache],next_plan:complete,summary:{start:cfg.start,planned:Math.min(cfg.count,plans.length-cfg.start),completed:complete-cfg.start,stopped_by_time:stopped,generated,matched,local_positive:positive,local_UNKNOWN:unknown,local_nodes:nodes,matching_queries:M.attempts(),elapsed_millis:Date.now()-started}};
}