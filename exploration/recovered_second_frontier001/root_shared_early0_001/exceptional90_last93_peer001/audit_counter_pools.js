function auditLast93CounterPools(u,g,plan,pools){
"use strict";
const pc=n=>{let k=0;for(;n;n&=n-1)k++;return k;},out=[];
u.ok(plan.actual_X7.length===7&&plan.actual_O6.length===6&&!g.won(plan.actual_X7)&&!g.won(plan.actual_O6),"actual pre-counter timing");
for(let i=0;i<plan.configurations.length;i++){
 const c=plan.configurations[i],f=plan.frames.find(f=>f.name===c.frame),p=pools[i];
 u.ok(p.frame.name===f.name&&p.axis===c.axis&&p.reply===c.reply&&p.pools.length===5&&!p.budget_stopped,"pool configuration");
 const before=g.sort([...plan.actual_O6,f.counter_O7]),x=f.base_x,o=p.o;
 u.ok(u.same(before,f.before_o)&&u.same(x,g.sort([...plan.actual_X7,f.forced_X8]))&&!g.won(before)&&!g.won(x)&&!g.won(o),"forced prefix timing");
 const legal=g.B.filter(q=>!plan.actual_X7.includes(q)&&!before.includes(q));
 let terminalAlternatives=0;
 for(const q of legal){
  const xx=g.sort([...plan.actual_X7,q]);u.ok(!g.won(xx),"X-before-O cannot already win");
  if(q===f.forced_X8){u.ok(!xx.includes(c.reply)&&!before.includes(c.reply),"legal O8");continue;}
  u.ok(!xx.includes(f.forced_X8)&&g.won([...before,f.forced_X8]),"nonforced immediate actual O win");terminalAlternatives++;
 }
 const crossing=g.L.filter(l=>!l.some(q=>o.includes(q))&&!l.every(q=>g.C[q][c.axis]===g.C[l[0]][c.axis]));
 const allowance=125-2*x.length-2*crossing.length,cells=new Set(crossing.flat()),occupied=new Set([...x,...o]),required=[0,0,0,0,0];
 for(const q of g.B)if(!occupied.has(q)&&!cells.has(q)){const cc=g.C[q],d=cc.filter((_,k)=>k!==c.axis);required[cc[c.axis]]|=1<<(5*d[0]+d[1]);}
 const minima=p.pools.map(a=>Math.min(...a.map(v=>pc(v.mask)))),total=minima.reduce((a,b)=>a+b,0);
 const eligible=p.pools.map((a,h)=>a.map((v,j)=>({v,j})).filter(({v})=>pc(v.mask)===minima[h]&&(v.mask&required[h])===required[h]).map(({j})=>j));
 const reason=total>allowance?"minimum_support_exceeds_capacity":total===allowance&&eligible.some(a=>!a.length)?"tight_capacity_requires_missing_mask":null;
 u.ok(reason!==null,"exact finite-pool exclusion");
 out.push({config:i,frame:f.name,O7:f.counter_O7,forced_X8:f.forced_X8,O8:c.reply,legal_X8:legal.length,immediate_OWIN_alternatives:terminalAlternatives,crossing_lines:crossing.length,allowance,minima,minimum_support:total,required,eligible_minimum_masks:eligible.map(a=>a.length),finite_pool_no_matching_tuple:true,reason});
}
return{format:"EXCEPTIONAL90-LAST93-COUNTER-POOL-EXACT-AUDIT-V1",candidate_only:true,complete_source:false,ordinary_source_accepted:false,original_endpoint_reads:0,refs_changed:false,scope:"Only the four supplied finite plane pools; no global nonexistence claim",configurations:out};
}
