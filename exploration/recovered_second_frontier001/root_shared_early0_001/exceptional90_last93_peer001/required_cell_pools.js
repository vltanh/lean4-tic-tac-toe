function freshRequiredCellPlanePools(u,g,local,targets,hints,config,prior){
"use strict";
const pc=n=>{let k=0;for(;n;n&=n-1)k++;return k;};
const frame=targets.frames.find(f=>f.name===config.frame);u.ok(frame&&[0,1,2].includes(config.axis),"config frame/axis");
const q=config.reply,axis=config.axis;u.ok(!frame.base_x.includes(q)&&!frame.before_o.includes(q),"legal reply");
const o=g.sort([...frame.before_o,q]);u.ok(!g.won(o),"no shortcut ordinary terminal");
const state=prior||{nodes:0,games:0,true_games:0,false_games:0,unknown_games:0,cache_hits:0,cache:[]};
u.ok(config.total_node_limit<=10000000&&config.game_node_limit<=250000&&config.game_node_limit>=1&&config.pool_limit<=1024,"bounds");
const cache=new Map(state.cache),variants=[],seen=new Set();
for(let i=0;i<hints.plane_masks.length;i++)for(let t=0;t<8;t++){
 let m=0;const base=hints.plane_masks[i].mask;
 for(let p=0;p<25;p++)if(base&(1<<p)){let r=p/5|0,c=p%5;if(t&4)[r,c]=[c,r];if(t&1)r=4-r;if(t&2)c=4-c;m|=1<<(5*r+c);}
 if(!seen.has(m)){seen.add(m);variants.push({mask:m,hint:i,symmetry:t});}
}
u.ok(variants.length<=16384,"mask hints");variants.sort((a,b)=>pc(a.mask)-pc(b.mask)||a.mask-b.mask);
const forbidden=[0,0,0,0,0],edges=Array.from({length:5},()=>[]),live=[0,0,0,0,0];
function projection(p){const c=g.C[p],d=c.filter((_,k)=>k!==axis);return[c[axis],1<<(5*d[0]+d[1])];}
for(const p of [...frame.base_x,...o]){const[h,b]=projection(p);forbidden[h]|=b;}
for(const line of g.L){if(line.some(p=>o.includes(p)))continue;const h=g.C[line[0]][axis];if(!line.every(p=>g.C[p][axis]===h))continue;let e=0;for(const p of line)e|=projection(p)[1];edges[h].push(e);live[h]|=e;}
const before={nodes:state.nodes,games:state.games,cache_hits:state.cache_hits},pools=[],planes=[];
let stopped=false;
u.ok(Array.isArray(config.required_masks)&&config.required_masks.length===5&&Array.isArray(config.maximum_size_by_plane)&&config.maximum_size_by_plane.length===5,"required-cell bounds");
for(let h=0;h<5;h++){
 u.ok(!(config.required_masks[h]&forbidden[h]),"required support disjoint occupied");
 const masks=new Map();for(const v of variants){const m=(v.mask&~forbidden[h]&live[h])|config.required_masks[h];if(!masks.has(m))masks.set(m,{...v,mask:m});}
 const ordered=[...masks.values()].sort((a,b)=>pc(a.mask)-pc(b.mask)||a.mask-b.mask),wins=[],stats={plane:h,masks:ordered.length,considered:0,true:0,false:0,unknown:0,dominated:0};
 for(const v of ordered){
  if(pc(v.mask)>config.maximum_size_by_plane[h])break;
  if(wins.some(w=>(w.mask&v.mask)===w.mask)){stats.dominated++;continue;}
  const es=[...new Set(edges[h].map(e=>e&v.mask))].sort((a,b)=>a-b),key=es.join(",");
  let answer;
  if(cache.has(key)){answer=cache.get(key);state.cache_hits++;}
  else{
   const remaining=config.total_node_limit-state.nodes;if(remaining<=0){stopped=true;break;}
   const limit=Math.min(config.game_node_limit,remaining);
   const r=local(es,{nodes:limit-1,memo:250000,millis:1000000000});
   u.ok(r.nodes<=limit,"local node limit");state.nodes+=r.nodes;state.games++;
   answer=r.result;cache.set(key,answer);
   if(answer===true)state.true_games++;else if(answer===false)state.false_games++;else{u.ok(answer==="UNKNOWN","result");state.unknown_games++;}
  }
  stats.considered++;if(answer===true){stats.true++;wins.push(v);}else if(answer===false)stats.false++;else stats.unknown++;
  if(wins.length>=config.pool_limit)break;
 }
 pools.push(wins);planes.push(stats);if(stopped)break;
}
state.cache=[...cache.entries()];
return{format:"EXCEPTIONAL-REQUIRED-CELL-PLANE-POOL-V1",candidate_only:true,source_validity_inherited:false,config,frame:{name:frame.name,base_x:frame.base_x,before_o:frame.before_o,degree:frame.degree},reply:q,axis,o,variant_hint_count:variants.length,pools,planes,budget_stopped:stopped,delta:{nodes:state.nodes-before.nodes,games:state.games-before.games,cache_hits:state.cache_hits-before.cache_hits},state};
}

