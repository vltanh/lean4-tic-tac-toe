function repairHardRowsByOneSwap(u,g,literalFactory,target,seedRows,state,options){
 const begin=Date.now(),maxMillis=options.maxMillis||25000,bytes=u.b64decode(target.target_mask.base64),f=target.frame,vars=f.variables,all=[];u.checked(bytes,target.target_mask,1<<20);
 let rank=0;for(let k=2;k<vars.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++,rank++)if(bytes[rank>>3]&(1<<(rank&7)))all.push({index:rank,x:g.sort([...f.base_x,vars[i],vars[j],vars[k]]),variables:[vars[i],vars[j],vars[k]]});
 const covered=new Set(state.covered),initialCovered=options.initialCovered||[113716,115292,115927,116662,116984],targets=all.filter(b=>b.variables.includes(20)&&b.variables.includes(100)&&!initialCovered.includes(b.index));
 const solver=literalFactory(65536,30000000,maxMillis),novel=[],seen=new Set(),tested=[],positiveLocal=new Map();let checks=0,localRows=0,maskTries=0,unknown=0,completed=0,stopped="count";
 const bit=(p,a)=>{const c=g.C[p].filter((_,k)=>k!==a);return 1<<(5*c[0]+c[1]);};
 const planeEdges=(row,k)=>{const[o,a,m]=row;return[...new Set(g.L.filter(l=>!l.some(p=>o.includes(p))&&l.every(p=>g.C[p][a]===k)).map(l=>l.reduce((z,p)=>z|bit(p,a),0)&m[k]))].sort((a,b)=>a-b);};
 function consider(row,targetBoard){
  maskTries++;const key=JSON.stringify(row);if(seen.has(key))return false;seen.add(key);
  const prep=g.prepare(row,targetBoard.x,f.before_o);checks++;if(!g.match(prep,targetBoard.x))return false;
  let edges;try{edges=row[2].map((_,k)=>planeEdges(row,k));for(const e of edges)if(!solver.solve(e))return false;}catch(error){if(String(error).includes("budget")){unknown++;stopped="literal_budget";return "STOP";}throw error;}
  localRows++;positiveLocal.set(key,edges);
  const rows=[row,g.transform(row)],preps=rows.map(r=>g.prepare(r,f.base_x,f.before_o)),hits=all.filter(b=>preps.some(p=>g.match(p,b.x))).map(b=>b.index),added=hits.filter(i=>!covered.has(i));
  if(!added.length)return false;for(const i of added)covered.add(i);
  novel.push({target:targetBoard.index,rows,local_edges:edges,covered_indices:hits,new_indices:added,actual_X:targetBoard.x});return true;
 }
 for(const b of targets.slice(state.targetOffset||0,(state.targetOffset||0)+(options.maxTargets||32))){
  if(Date.now()-begin>maxMillis){stopped="time";break;}if(covered.has(b.index)){completed++;continue;}let found=false;
  for(const seed of seedRows){
   if(seed[0].some(p=>b.x.includes(p)))continue;const a=seed[1],occupied=seed[2].map((m,k)=>b.x.filter(p=>g.C[p][a]===k&&(m&bit(p,a)))),bad=occupied.flat();
   if(bad.length>1)continue;
   const layers=bad.length?[g.C[bad[0]][a]]:[0,1,2,3,4];
   for(const k of layers){
    const remove=bad.length?bad:g.B.filter(p=>g.C[p][a]===k&&(seed[2][k]&bit(p,a)));
    const add=g.B.filter(p=>g.C[p][a]===k&&!seed[0].includes(p)&&!b.x.includes(p)&&!(seed[2][k]&bit(p,a)));
    for(const x of remove){
     for(const y of [null,...add]){
      if(Date.now()-begin>maxMillis){stopped="time";found="STOP";break;}
      const masks=seed[2].slice();masks[k]=(masks[k]&~bit(x,a))|(y===null?0:bit(y,a));const answer=consider([seed[0],a,masks],b);
      if(answer){found=answer;break;}
     }if(found)break;
    }if(found)break;
   }if(found)break;
  }
  if(found==="STOP")break;tested.push({index:b.index,found:found===true});completed++;
 }
 const stats=solver.stats();delete stats.millis;
 return{format:"HARD-PRIMARY-ONE-SWAP-REPAIR-SEARCH-V1",candidate_only:true,initial_candidate_coverage:state.covered,covered:[...covered].sort((a,b)=>a-b),novel,targets:targets.length,targetOffset:state.targetOffset||0,completed,nextTargetOffset:(state.targetOffset||0)+completed,tested,mask_trials:maskTries,matching_checks:checks,fresh_local_winning_rows:localRows,unknown,stop:stopped,literal_stats:stats,accepted_primary_positions:60225,source_admission:false,original_endpoint_reads:0};
}
