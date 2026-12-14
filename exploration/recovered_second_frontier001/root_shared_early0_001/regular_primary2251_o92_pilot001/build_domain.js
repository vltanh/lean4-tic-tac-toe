function buildRegularPilotDomain(u,g,poolBuilder,local,hints,prior,frame,move,reply,axis,flex){
const name="regular2251_X9_"+move+"_O9_"+reply,x=g.sort([...frame.x,move]),target={frames:[{name,base_x:x,before_o:frame.o,degree:0}]},pool=poolBuilder(u,g,local,target,hints,{frame:name,reply,axis,total_node_limit:3000000,game_node_limit:250000,pool_limit:128},prior);
const project=p=>{const c=g.C[p].filter((_,k)=>k!==axis);return 1<<(5*c[0]+c[1]);},pc=n=>{let k=0;for(;n;n&=n-1)k++;return k;},cross=g.L.filter(l=>!l.some(p=>pool.o.includes(p))&&!l.every(p=>g.C[p][axis]===g.C[l[0]][axis])),cm=[0,0,0,0,0];for(const l of cross)for(const p of l)if(!x.includes(p))cm[g.C[p][axis]]|=project(p);
const maxima=pool.pools.map((p,k)=>p.length?Math.max(...p.map(v=>pc(cm[k]&~v.mask))):null);pool.state.cache_entries=pool.state.cache.length;delete pool.state.cache;pool.state.cache_omitted=true;pool.state.cached_answers_are_not_proof_premises=true;
return{format:"REGULAR2251-FRESH-SUPPLIED-PLANE-DOMAIN-V1",candidate_only:true,frame,move,reply,axis,flex,slots:2*cross.length,maxima,pool,layers:[{layer:flex,wins:pool.pools[flex]}],positive_requires_fresh_literal_replay:true,source_admission:false};
}
