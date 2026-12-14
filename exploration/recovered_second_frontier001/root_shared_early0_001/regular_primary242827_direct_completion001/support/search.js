function searchSurplusFlexiblePlane(u,g,pool,override,options){
 const started=Date.now(),X=pool.frame.base_x,O=pool.o,a=pool.axis,flex=options.flex===undefined?1:options.flex,pc=n=>{let c=0;for(;n;n&=n-1)c++;return c;},bit=p=>{const c=g.C[p].filter((_,k)=>k!==a);return 1<<(5*c[0]+c[1]);},layer=p=>g.C[p][a];
 const lines=g.L.filter(l=>!l.some(p=>O.includes(p))&&!l.every(p=>layer(p)===layer(l[0]))).map(l=>l.filter(p=>!X.includes(p))),slots=lines.flatMap(l=>[l,l]),cross=[...new Set(lines.flat())],cm=[0,0,0,0,0];for(const p of cross)cm[layer(p)]|=bit(p);
 const pools=pool.pools.map((p,k)=>k===flex&&override?override:p),maxima=pools.map((p,k)=>Math.max(...p.map(v=>pc(cm[k]&~v.mask)))),domains=pools.map((p,k)=>p.filter(v=>pc(cm[k]&~v.mask)===maxima[k]));
 u.ok(maxima.reduce((a,b)=>a+b,0)>=slots.length,"Sufficient total candidate neighbor capacity");const active=[0,1,2,3,4].filter(k=>k!==flex),counts=active.map(k=>domains[k].length),total=counts.reduce((a,b)=>a*b,1),N=cross.filter(p=>layer(p)===flex),need=maxima[flex],dummy=N.length-need;
 u.ok(dummy>=0,"Flexible plane dummy count");let stride=7919;const gcd=(a,b)=>b?gcd(b,a%b):a;while(gcd(stride,total)!==1)stride+=2;
 let completed=0,structurallyImpossible=0,structurallyPossible=0,exactProfiles=0,found=null,stop="count";const hallSamples=[];
 function match(adj,capture){const own=new Int16Array(125);own.fill(-1);const seen=new Uint16Array(125);let stamp=0;function aug(i){for(const p of adj[i])if(seen[p]!==stamp){seen[p]=stamp;if(own[p]<0||aug(own[p])){own[p]=i;return true;}}return false;}const order=adj.map((_,i)=>i).sort((a,b)=>adj[a].length-adj[b].length);for(const i of order){stamp++;if(!aug(i)){if(capture&&hallSamples.length<10){const neighbors=Array.from({length:125},(_,p)=>p).filter(p=>seen[p]===stamp),left=[...new Set([i,...neighbors.map(p=>own[p]).filter(i=>i>=0)])].sort((a,b)=>a-b);u.ok(neighbors.length<left.length&&left.every(i=>adj[i].every(p=>neighbors.includes(p))),"Exact Hall cut");hallSamples.push({left,neighbors});}return null;}}return own;}
 const start=options.start||0;
 for(let ordinal=start;ordinal<Math.min(total,start+(options.count||8192));ordinal++){
  if(Date.now()-started>(options.maxMillis||25000)){stop="time";break;}
  let n=(ordinal*stride+(options.seed||17))%total;const masks=[0,0,0,0,0],indices={};
  for(let j=active.length-1;j>=0;j--){const k=active[j],index=n%domains[k].length;n=Math.floor(n/domains[k].length);masks[k]=domains[k][index].mask;indices[k]=index;}
  const adj=slots.map(l=>l.filter(p=>layer(p)===flex||!(masks[layer(p)]&bit(p))));if(adj.some(l=>l.length<2)){structurallyImpossible++;completed++;continue;}
  const augmented=[...adj,...Array.from({length:dummy},()=>N)],own=match(augmented,true);
  if(!own){structurallyImpossible++;completed++;continue;}structurallyPossible++;
  let preferred=0;for(const p of N)if(own[p]>=slots.length)preferred|=bit(p);
  const choices=domains[flex].map((v,i)=>({v,i,distance:pc((v.mask&cm[flex])^preferred)})).sort((a,b)=>a.distance-b.distance||a.i-b.i);
  for(const z of choices){
   if(exactProfiles>=(options.maxExactProfiles||500000)||Date.now()-started>(options.maxMillis||25000)){stop="profile_budget";break;}
   exactProfiles++;const restricted=adj.map(l=>l.filter(p=>layer(p)!==flex||!(z.v.mask&bit(p))));if(restricted.some(l=>l.length<2)||!match(restricted,false))continue;
   masks[flex]=z.v.mask;const row=[O,a,masks.slice()];u.ok(g.match(g.prepare(row,X,pool.frame.before_o),X),"Independent found matching");
   found={row,ordinal,indices:{...indices,[flex]:z.i},flex_distance:z.distance,local_masks_require_fresh_replay:true};break;
  }
  if(stop==="profile_budget")break;completed++;if(found){stop="found";break;}
 }
 return{format:"ONE-FLEXIBLE-PLANE-EXACT-PROFILE-SEARCH-V1",candidate_only:true,X8:X,O8:O,axis:a,flex,start,next:start+completed,total_fixed_combinations:total,counts,maxima,flex_profiles:domains[flex].length,flex_neighbors:N.length,dummy_slots:dummy,stride,completed,structurallyImpossible,structurallyPossible,exactProfiles,hallSamples,found,stop,source_admission:false,ordinary_strategy_impossibility_claimed:false,original_endpoint_reads:0};
}
