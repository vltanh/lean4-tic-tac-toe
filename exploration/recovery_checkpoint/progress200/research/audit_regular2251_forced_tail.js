function auditRegular2251ForcedTail(u,g,literalFactory,frame,selected,row){
"use strict";const X8=[0,1,20,24,27,34,60,120],O9=[2,4,30,31,32,33,62,91,92],X=g.sort(frame.x),O=g.sort(frame.o),x=g.sort([...X,selected]),move=X.find(p=>!X8.includes(p));
u.ok(X.length===9&&O.length===9&&new Set([...X,...O]).size===18&&X8.every(p=>X.includes(p))&&u.same(O,O9),"Exact actual after-O9 frame");
u.ok(selected===122&&Number.isInteger(move)&&!X8.includes(move)&&!O9.includes(move)&&!g.won(X)&&!g.won(O)&&!g.won(x),"Exact forced X10 and live timing");
const prep=g.prepare(row,x,O);u.ok(prep&&g.match(prep,x),"Exact selected tail matching");
const q=row[0].find(p=>!O.includes(p));u.ok(Number.isInteger(q)&&!x.includes(q)&&!O.includes(q)&&!g.won(row[0]),"Legal live O10");
const solver=literalFactory(32768,30000000,45000),a=row[1],project=p=>{const c=g.C[p].filter((_,k)=>k!==a);return 1<<(5*c[0]+c[1]);},games=[];
for(let h=0;h<5;h++){const edges=[...new Set(g.L.filter(l=>!l.some(p=>row[0].includes(p))&&l.every(p=>g.C[p][a]===h)).map(l=>l.reduce((m,p)=>m|project(p),0)&row[2][h]))].sort((a,b)=>a-b);u.ok(solver.solve(edges),"Fresh literal tail nonloss");games.push({layer:h,mask:row[2][h],edges,nonloss:true});}
const base=g.sort([...X8,122]),legal=g.B.filter(t=>!base.includes(t)&&!O9.includes(t)),covered=legal.filter(t=>{const xx=g.sort([...base,t]);return !g.won(xx)&&g.match(g.prepare(row,xx,O9),xx);});
u.ok(legal.length===107&&covered.includes(move),"Exact107 shared tail domain");const stats=solver.stats();delete stats.millis;
return{format:"REGULAR2251-FORCED-TAIL-PURE-CANDIDATE-V1",candidate_only:true,H7:2251,H8:2251,actual_selected_X9:move,actual_X10:122,before_O10:O9,actual_X10_board:x,O10:q,row,games,matching:true,fresh_literal:stats,covered_X9:covered,coverage_is_only_the_shared_forced_tails:true,endpoint_fallbacks_still_separate:true,universal_controller_proved:false,source_admission:false,original_endpoints_read:0};
}