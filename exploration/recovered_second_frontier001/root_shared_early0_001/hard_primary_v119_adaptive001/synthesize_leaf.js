function synthesizeAdaptiveLeaf(u,g,poolBuilder,local,literalFactory,search,hints,prior,frame,move,reply,options){
"use strict"; options=options||{};
const X=frame.x.slice().sort((a,b)=>a-b),O=frame.o.slice().sort((a,b)=>a-b);
u.ok(X.length===8&&O.length===8&&new Set([...X,...O]).size===16,"exact live H8 frame");
u.ok(!g.won(X)&&!g.won(O)&&!X.includes(move)&&!O.includes(move),"legal live X9");
const x=g.sort([...X,move]);u.ok(!g.won(x),"no prior X terminal");
u.ok(!x.includes(reply)&&!O.includes(reply),"legal O9");const o=g.sort([...O,reply]);
if(g.won(o))return{format:"ADAPTIVE-H8-LEAF-CANDIDATE-V1",candidate_only:true,X8:X,O8:O,selected_X9:move,O9:reply,ordinary_terminal:"OWIN",covered_X9:[move],source_admission:false};
const name="adaptive_X9_"+move+"_O9_"+reply,targets={frames:[{name,base_x:x,before_o:O,degree:0}]};
const pool=poolBuilder(u,g,local,targets,hints,{frame:name,reply,axis:options.axis===undefined?0:options.axis,total_node_limit:3000000,game_node_limit:250000,pool_limit:128},prior);
const a=pool.axis,project=p=>{const c=g.C[p].filter((_,k)=>k!==a);return 1<<(5*c[0]+c[1]);},pc=n=>{let z=0;for(;n;n&=n-1)z++;return z;};
const crossing=g.L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>g.C[p][a]===g.C[l[0]][a])),cm=[0,0,0,0,0];
for(const l of crossing)for(const p of l)if(!x.includes(p))cm[g.C[p][a]]|=project(p);
const maxima=pool.pools.map((p,k)=>Math.max(...p.map(v=>pc(cm[k]&~v.mask)))),slots=2*crossing.length;
const base={format:"ADAPTIVE-H8-LEAF-CANDIDATE-V1",candidate_only:true,X8:X,O8:O,selected_X9:move,O9:reply,axis:a,slots,maxima,source_admission:false,universal_controller_proved:false};
if(pool.budget_stopped||pool.pools.length!==5||maxima.reduce((a,b)=>a+b,0)<slots)return{...base,pool,search:null,covered_X9:[]};
const result=search(u,g,pool,null,{start:options.start||0,count:options.count||100000,maxMillis:20000,maxExactProfiles:options.maxExactProfiles||30000,flex:options.flex===undefined?1:options.flex,seed:17});
if(!result.found)return{...base,pool,search:result,covered_X9:[]};
const row=result.found.row,solver=literalFactory(32768,30000000,45000),games=[];
u.ok(g.match(g.prepare(row,x,O),x),"exact selected ordinary-board matching");
for(let h=0;h<5;h++){
 const edges=[...new Set(g.L.filter(l=>!l.some(p=>o.includes(p))&&l.every(p=>g.C[p][a]===h)).map(l=>l.reduce((m,p)=>m|project(p),0)&row[2][h]))].sort((a,b)=>a-b);
 u.ok(solver.solve(edges),"fresh literal nonloss "+h);games.push({layer:h,mask:row[2][h],edges,nonloss:true});
}
const prep=g.prepare(row,X,O),covered=g.B.filter(t=>!X.includes(t)&&!O.includes(t)&&!row[0].includes(t)&&g.match(prep,[...X,t])),stats=solver.stats();delete stats.millis;
return{...base,pool,search:result,row,games,fresh_literal:stats,covered_X9:covered};
}