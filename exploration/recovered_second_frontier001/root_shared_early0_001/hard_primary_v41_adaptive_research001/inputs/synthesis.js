function synthesizeExpandedAdaptiveLeaf(u,g,poolBuilder,local,audit,literalFactory,search,hints,prior,frame,move,reply,expanded,options){
"use strict"; options=options||{};const X=g.sort(frame.x),O=g.sort(frame.o),x=g.sort([...X,move]),axis=options.axis===undefined?0:options.axis,flex=options.flex===undefined?1:options.flex;
u.ok(X.length===8&&O.length===8&&new Set([...X,...O]).size===16&&!g.won(X)&&!g.won(O)&&!X.includes(move)&&!O.includes(move)&&!g.won(x),"live selected board");
u.ok(!x.includes(reply)&&!O.includes(reply),"legal reply");const o=g.sort([...O,reply]);u.ok(!g.won(o),"nonterminal decomposition leaf");
const name="adaptive_X9_"+move+"_O9_"+reply,targets={frames:[{name,base_x:x,before_o:O,degree:0}]},pool=poolBuilder(u,g,local,targets,hints,{frame:name,reply,axis,total_node_limit:3000000,game_node_limit:250000,pool_limit:128},prior);
const project=p=>{const c=g.C[p].filter((_,k)=>k!==axis);return 1<<(5*c[0]+c[1]);},pc=n=>{let c=0;for(;n;n&=n-1)c++;return c;},forbidden=[...x,...o].filter(p=>g.C[p][axis]===flex).reduce((m,p)=>m|project(p),0);
const override=expanded.filter(v=>!(v.mask&forbidden)),cross=g.L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>g.C[p][axis]===g.C[l[0]][axis])),cm=[0,0,0,0,0];for(const l of cross)for(const p of l)if(!x.includes(p))cm[g.C[p][axis]]|=project(p);
const pools=pool.pools.map((p,k)=>k===flex?override:p),maxima=pools.map((p,k)=>p.length?Math.max(...p.map(v=>pc(cm[k]&~v.mask))):-Infinity),slots=2*cross.length;
const base={format:"EXPANDED-ADAPTIVE-H8-LEAF-CANDIDATE-V1",candidate_only:true,X8:X,O8:O,selected_X9:move,O9:reply,axis,flex,slots,maxima,expanded_profiles:override.length,source_admission:false,universal_controller_proved:false};
let result=null,leaf=null;if(!pool.budget_stopped&&maxima.reduce((a,b)=>a+b,0)>=slots){result=search(u,g,pool,override,{start:options.start||0,count:options.count||200000,maxMillis:20000,maxExactProfiles:options.maxExactProfiles||150000,flex,seed:17});if(result.found)leaf=audit(u,g,literalFactory,frame,move,result.found.row);}
pool.state.cache_entries=pool.state.cache.length;delete pool.state.cache;pool.state.cache_omitted=true;pool.state.baseline_git="4d1b5bf4f39fa6e9aa1f65c83889229f6fce5a48";pool.state.cached_answers_are_not_proof_premises=true;
return{...base,pool,search:result,leaf,covered_X9:leaf?leaf.covered_X9:[]};
}