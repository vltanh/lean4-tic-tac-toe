function searchFamily19AugmentedMatching(u,g,pool,weighted,options){
 options=options||{};const start=options.start||0,count=options.count||2048,attempts=options.attempts||4,maxMillis=options.maxMillis||40000,seed=options.seed||17,axis=pool.axis,X=pool.frame.base_x,O=pool.o,layer=1,now=Date.now();
 u.ok(u.same(X,weighted.X8)&&u.same(O,weighted.final_O8)&&axis===weighted.axis,"Exact pool/weighted board");
 const w=weighted.layers.find(v=>v.layer===layer);u.ok(w&&w.wins.length===4320&&w.target_maximum_crossing_reservation===7,"Exact novel weighted domain");
 const bit=p=>{const c=g.C[p].filter((_,j)=>j!==axis);return 1<<(5*c[0]+c[1]);},h=p=>g.C[p][axis],pc=n=>{let k=0;for(n>>>=0;n;n&=n-1)k++;return k;};
 const lines=g.L.filter(l=>!l.some(p=>O.includes(p))&&!l.every(p=>h(p)===h(l[0]))).map(l=>l.filter(p=>!X.includes(p))),cross=[...new Set(lines.flat())].sort((a,b)=>a-b),cm=[0,0,0,0,0];
 for(const p of cross)cm[h(p)]|=bit(p);u.ok(lines.length===23&&pc(cm[1])===17&&cm[1]===w.crossing_neighbor_mask,"46 slots and17 layer1 neighbors");
 const maxima=pool.pools.map((ps,k)=>Math.max(...ps.map(r=>pc(cm[k]&~r.mask)))),domains=pool.pools.map((ps,k)=>ps.filter(r=>pc(cm[k]&~r.mask)===maxima[k]));
 const active=[0,2,3,4],counts=active.map(k=>domains[k].length),total=counts.reduce((a,b)=>a*b,1),wins=new Set(w.wins.map(v=>v.mask)),optional=cross.filter(p=>h(p)===1),slots=lines.flatMap(l=>[l,l]);
 u.ok(active.reduce((n,k)=>n+maxima[k],0)===36,"36 fixed neighbors required");
 const expected=axis===0?[22,11,67,17]:[27,11,21,17];u.ok(u.same(counts,expected),"Exact maximum-neighbor profile filter");
 const hallSamples=[];let completed=0,augmentRuns=0,impossibleCombinations=0,winningMasksTested=0,nearMasksTested=0,successfulMatchings=0,found=null,stop="count";
 function randFactory(n){let s=n>>>0;return()=>{s^=s<<13;s^=s>>>17;s^=s<<5;return s>>>0;};}
 function shuffled(a,rng){a=a.slice();for(let i=a.length-1;i>0;i--){const j=rng()%(i+1);[a[i],a[j]]=[a[j],a[i]];}return a;}
 function matching(neighbors,order){const own=new Int16Array(125);own.fill(-1);const seen=new Uint16Array(125);let stamp=0;
  function aug(i){for(const p of neighbors[i])if(seen[p]!==stamp){seen[p]=stamp;if(own[p]<0||aug(own[p])){own[p]=i;return true;}}return false;}
  for(const i of order){stamp++;if(!aug(i)){const T=Array.from({length:125},(_,p)=>p).filter(p=>seen[p]===stamp),S=[...new Set([i,...T.map(p=>own[p]).filter(v=>v>=0)])].sort((a,b)=>a-b);u.ok(T.length<S.length&&S.every(j=>neighbors[j].every(p=>T.includes(p))),"Hall witness");if(hallSamples.length<12&&!hallSamples.some(v=>u.same(v.slots,S)))hallSamples.push({slots:S,neighbors:T});return null;}}return own;
 }
 for(let ordinal=start;ordinal<Math.min(total,start+count);ordinal++){
  if(Date.now()-now>maxMillis){stop="time";break;}
  let n=(ordinal*7919+seed)%total;const masks=[0,w.all_non_crossing_mask,0,0,0],indices={};
  for(let j=active.length-1;j>=0;j--){const k=active[j],v=n%domains[k].length;n=Math.floor(n/domains[k].length);masks[k]=domains[k][v].mask;indices[k]=v;}
  const allowed=cross.filter(p=>h(p)===1||!(masks[h(p)]&bit(p)));u.ok(allowed.length===53,"Exact53 augmented right vertices");const aset=new Set(allowed);
  const baseAdj=slots.map(l=>l.filter(p=>aset.has(p)));if(baseAdj.some(a=>a.length<2)){impossibleCombinations++;completed++;continue;}
  const tried=new Set();let structurallyImpossible=false;
  for(let trial=0;trial<attempts&&!found;trial++){
   const rng=randFactory((seed+ordinal*2654435761+trial*2246822519)>>>0),adj=baseAdj.map(a=>shuffled(a,rng));
   for(let j=0;j<7;j++)adj.push(shuffled(optional,rng));
   const order=shuffled(Array.from({length:53},(_,i)=>i),rng).sort((a,b)=>adj[a].length-adj[b].length);
   augmentRuns++;const own=matching(adj,order);if(!own){structurallyImpossible=true;break;}successfulMatchings++;
   let reserved=w.all_non_crossing_mask;for(const p of optional)if(own[p]>=46)reserved|=bit(p);
   u.ok(pc(reserved&cm[1])===7&&pc(reserved)===10&&optional.every(p=>own[p]>=0),"Seven dummy owners encode one support");
   function consider(mask,kind){
    if(tried.has(mask)||!wins.has(mask))return false;tried.add(mask);winningMasksTested++;if(kind==="near")nearMasksTested++;
    const row=[O,axis,masks.map((m,k)=>k===1?mask:m)];const prep=g.prepare(row,X,pool.frame.before_o);
    if(!g.match(prep,X))return false;
    found={row,ordinal,profile_indices:indices,trial,kind,layer1_weighted_witness:w.wins.find(v=>v.mask===mask),fixed_neighbor_counts:maxima.map((n,k)=>k===1?10:n),all_local_masks_require_fresh_replay:true};return true;
   }
   if(consider(reserved,"augmented"))break;
   const inside=optional.filter(p=>reserved&bit(p)),outside=optional.filter(p=>!(reserved&bit(p)));
   for(const a of shuffled(inside,rng)){for(const b of shuffled(outside,rng)){if(consider((reserved^bit(a))|bit(b),"near"))break;}if(found)break;}
  }
  if(structurallyImpossible)impossibleCombinations++;completed++;if(found){stop="found";break;}
 }
 return{format:"FAMILY19-AUGMENTED-MATCHING-SEARCH-V1",reply:pool.reply,axis,X8:X,after_O8:O,start,completed,next:start+completed,total_fixed_combinations:total,fixed_profile_counts:counts,novel_layer1_profiles:4320,attempts_per_combination:attempts,seed,augmentRuns,successfulMatchings,impossibleCombinations,winningMasksTested,nearMasksTested,hallSamples,found,stop,all_combinations_exhausted_without_row:false,source_admission:false,ordinary_strategy_impossibility_claimed:false,original_endpoint_reads:0};
}