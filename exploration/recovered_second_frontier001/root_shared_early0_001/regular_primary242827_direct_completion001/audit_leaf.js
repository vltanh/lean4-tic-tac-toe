function auditAdaptiveLeaf(u,g,literalFactory,frame,selected,row){
"use strict";const X=g.sort(frame.x),O=g.sort(frame.o),x=g.sort([...X,selected]);
u.ok(X.length===8&&O.length===8&&new Set([...X,...O]).size===16,"H8 frame");
u.ok(!g.won(X)&&!g.won(O)&&!X.includes(selected)&&!O.includes(selected)&&!g.won(x),"live selected X9");
const prep=g.prepare(row,x,O);u.ok(prep&&g.match(prep,x),"exact selected row matching");
const q=row[0].find(p=>!O.includes(p));u.ok(Number.isInteger(q)&&!x.includes(q),"legal O9");
const solver=literalFactory(32768,30000000,45000),a=row[1],project=p=>{const c=g.C[p].filter((_,k)=>k!==a);return 1<<(5*c[0]+c[1]);},games=[];
for(let h=0;h<5;h++){const edges=[...new Set(g.L.filter(l=>!l.some(p=>row[0].includes(p))&&l.every(p=>g.C[p][a]===h)).map(l=>l.reduce((m,p)=>m|project(p),0)&row[2][h]))].sort((a,b)=>a-b);
u.ok(solver.solve(edges),"fresh literal nonloss");games.push({layer:h,mask:row[2][h],edges,nonloss:true});}
const initial=g.prepare(row,X,O),legal=g.B.filter(t=>!X.includes(t)&&!O.includes(t)),covered=legal.filter(t=>!row[0].includes(t)&&g.match(initial,[...X,t]));u.ok(legal.length===109&&covered.includes(selected),"coverage includes selected");const stats=solver.stats();delete stats.millis;
return{format:"REGULAR242827-ADAPTIVE-LEAF-CANDIDATE-V1",candidate_only:true,X8:X,O8:O,selected_X9:selected,O9:q,row,games,matching:true,fresh_literal:stats,covered_X9:covered,universal_X9_controller_proved:false,source_admission:false,original_endpoints_read:0};
}
