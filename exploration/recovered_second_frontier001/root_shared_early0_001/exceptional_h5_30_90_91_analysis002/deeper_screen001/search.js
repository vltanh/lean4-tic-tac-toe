function searchExceptionalAdaptivePools(u,g,targets,pool,options,prior){
"use strict";
const frame=targets.frames.find(f=>f.name===pool.frame.name),axis=pool.axis,o=pool.o,q=pool.reply,pc=n=>{let k=0;for(;n;n&=n-1)k++;return k;};
u.ok(frame&&!pool.budget_stopped&&pool.pools.length===5&&pool.pools.every(p=>p.length),"complete plane pools");
u.ok(options.maximum_matching_calls<=2000000&&options.trials_per_target<=1024&&options.repairs_per_trial<=32,"search caps");
const state=prior||{matching_calls:0,tuple_attempts:0,rows:[],gains:{},configuration_results:[]},rowKeys=new Map(state.rows.map((r,i)=>[r.frame+":"+JSON.stringify(r.row),i]));
let seed=options.seed>>>0;function rng(n){seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return(seed>>>0)%n;}
const projection=p=>{const c=g.C[p],d=c.filter((_,k)=>k!==axis);return[c[axis],1<<(5*d[0]+d[1])];};
const lines=g.L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>g.C[p][axis]===g.C[l[0]][axis]));
const actualXCount=frame.base_x.length+frame.degree;u.ok(frame.before_o.length+1===actualXCount&&o.length===actualXCount,"actual equal-mark frame");
const allowance=125-2*actualXCount-2*lines.length,original={matches:state.matching_calls,attempts:state.tuple_attempts,rows:state.rows.length,gains:Object.keys(state.gains).length};
let stopped=false;const tested=[];
function check(masks,x){
 if(state.matching_calls>=options.maximum_matching_calls){stopped=true;return null;}state.matching_calls++;
 const xs=new Set(x),slots=lines.flatMap(l=>[l,l]),available=slots.map(l=>l.filter(p=>{const[h,b]=projection(p);return!xs.has(p)&&!(masks[h]&b);}));
 const owner=new Int16Array(125);owner.fill(-1);const visitedP=new Int16Array(125);let stamp=0,visitedS=new Set();
 function aug(i){visitedS.add(i);for(const p of available[i])if(visitedP[p]!==stamp){visitedP[p]=stamp;if(owner[p]<0||aug(owner[p])){owner[p]=i;return true;}}return false;}
 for(let i=0;i<slots.length;i++){
  stamp++;visitedS=new Set();
  if(available[i].length<2){visitedS.add(i);}
  else if(aug(i))continue;
  const critical=[0,0,0,0,0];for(const s of visitedS)for(const p of slots[s])if(!xs.has(p)){const[h,b]=projection(p);critical[h]|=b;}
  return{ok:false,critical};
 }
 const count=new Uint8Array(slots.length);for(const p of g.B)if(owner[p]>=0){u.ok(!xs.has(p)&&available[owner[p]].includes(p),"matching witness");count[owner[p]]++;}
 u.ok(count.every(n=>n===1),"complete matching");return{ok:true};
}
function admit(masks,choices,target){
 const row=[o,axis,masks],prep=g.prepare(row,frame.base_x,frame.before_o);u.ok(prep,"prepared positive");
 if(state.matching_calls>=options.maximum_matching_calls){stopped=true;return false;}state.matching_calls++;u.ok(g.match(prep,target.x),"independent positive crossing");
 const key=frame.name+":"+JSON.stringify(row);let token=rowKeys.get(key);
 if(token===undefined){token=state.rows.length;rowKeys.set(key,token);state.rows.push({frame:frame.name,row,origin:{reply:q,axis,plane_pool:choices.map((i,h)=>({plane:h,index:i,mask:pool.pools[h][i].mask,hint:pool.pools[h][i].hint,symmetry:pool.pools[h][i].symmetry}))}});}
 const witnessKey=frame.name+":"+target.index;state.gains[witnessKey]={frame:frame.name,index:target.index,x:target.x,token};
 for(const other of frame.targets){
  const k=frame.name+":"+other.index;if(state.gains[k])continue;if(state.matching_calls>=options.maximum_matching_calls){stopped=true;break;}state.matching_calls++;
  if(g.match(prep,other.x))state.gains[k]={frame:frame.name,index:other.index,x:other.x,token};
 }
 return true;
}
for(const target of frame.targets){
 const targetKey=frame.name+":"+target.index;if(state.gains[targetKey]||target.x.includes(q))continue;
 const blocked=[0,0,0,0,0];for(const p of target.x){const[h,b]=projection(p);blocked[h]|=b;}
 const available=pool.pools.map((p,h)=>p.map((v,i)=>i).filter(i=>!(p[i].mask&blocked[h]))),entry={index:target.index,available:available.map(a=>a.length),attempts:0,matched:false};
 if(available.some(a=>!a.length)){tested.push(entry);continue;}
 const seen=new Set();
 for(let trial=0;trial<options.trials_per_target&&!entry.matched&&!stopped;trial++){
  let choices=available.map((a,h)=>a[trial===0?0:rng(Math.min(a.length,options.choice_prefix||a.length))]);
  for(let repair=0;repair<options.repairs_per_trial&&!stopped;repair++){
   const masks=choices.map((i,h)=>pool.pools[h][i].mask),key=masks.join(",");if(seen.has(key))break;seen.add(key);state.tuple_attempts++;entry.attempts++;
   const size=masks.reduce((s,m)=>s+pc(m),0);let r;
   if(size>allowance)r={ok:false,critical:[33554431,33554431,33554431,33554431,33554431]};
   else r=check(masks,target.x);
   if(r===null)break;if(r.ok){entry.matched=admit(masks,choices,target);break;}
   const moves=[];for(let h=0;h<5;h++)for(const i of available[h])if(i!==choices[h]){
    const m=pool.pools[h][i].mask,delta=pc(m&r.critical[h])-pc(masks[h]&r.critical[h]),sizeDelta=pc(m)-pc(masks[h]);
    if(size+sizeDelta<=allowance||size>allowance&&sizeDelta<0)moves.push({h,i,score:32*delta+sizeDelta});
   }
   if(!moves.length)break;moves.sort((a,b)=>a.score-b.score||a.h-b.h||a.i-b.i);
   const best=moves[0].score,ties=moves.filter(m=>m.score<=best+(repair%3===2?2:0));const move=ties[rng(ties.length)];choices[move.h]=move.i;
  }
 }
 tested.push(entry);if(stopped)break;
}
const result={config:{frame:frame.name,reply:q,axis,allowance,options},tested,budget_stopped:stopped,delta:{matching_calls:state.matching_calls-original.matches,tuple_attempts:state.tuple_attempts-original.attempts,rows:state.rows.length-original.rows,gains:Object.keys(state.gains).length-original.gains}};
state.configuration_results.push(result);
return{format:"EXCEPTIONAL-ADAPTIVE-HALL-SCREEN-V1",candidate_only:true,source_validity_inherited:false,native_or_public_execution:false,result,state};
}
