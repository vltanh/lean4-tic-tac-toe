function exceptionalFourthPeerOrdinary(u,rows,index,pureReferenceFactory,literalFactory,opts){
"use strict";
const p=pureReferenceFactory(u,rows,index,literalFactory,opts),sort=a=>a.slice().sort((a,b)=>a-b),add=(a,q)=>sort([...a,q]),x6=[0,1,60,90,91,120],o6=[4,20,30,31,33,62],x7=add(x6,93),o7=add(o6,32),vars=[p.free(x6,o6),p.free(x7,o7)],bindings=new Map(index.bindings.map(b=>[b.frame+":"+b.cell,b]));
function start(){u.ok(!p.won(x6)&&!p.won(o6)&&vars[0].length===113,"actual root");return{kind:"start",x:x6.slice(),o:o6.slice(),remaining:113};}
function adopt(f,xp,x,o){
 const b=bindings.get(f+":"+xp),r=rows[b.token-1];u.ok(b&&r[0]===f&&b.cell===xp&&b.index===vars[f].indexOf(xp),"literal selected address");
 u.ok(p.free(x,o).includes(b.reply)&&u.same(r[1][0],add(o,b.reply)),"legal exact O reply");
 const v=p.pure(x,r[1][0],r[1].slice(1));p.checkCert(v.x,v.o,v.certificate);return[b.reply,p.ordinary(v)];
}
function step(s,xp){
 u.ok(["start","pending","single"].includes(s.kind)&&s.remaining===p.free(s.x,s.o).length&&s.remaining>0,"issued live rank");
 u.ok(Number.isInteger(xp)&&p.free(s.x,s.o).includes(xp)&&!p.won(s.x)&&!p.won(s.o),"legal actual step");
 const xx=add(s.x,xp);u.ok(!p.won(xx),"X wins before any O response");
 let q,next;
 if(s.kind==="start"){
  u.ok(u.same(s.x,x6)&&u.same(s.o,o6),"exact initial state");
  if(xp===93){q=32;next={kind:"pending",x:xx,o:add(s.o,q),remaining:111};u.ok(!p.won(next.o),"pending prefix nonterminal");}
  else[q,next]=adopt(0,xp,xx,s.o);
 }else if(s.kind==="pending"){
  u.ok(u.same(s.x,x7)&&u.same(s.o,o7)&&s.remaining===111,"exact actual counter state");
  if(xp===34)[q,next]=adopt(1,xp,xx,s.o);
  else{q=34;const oo=add(s.o,q);u.ok(p.free(xx,s.o).includes(q)&&p.won(oo),"actual terminal O win");next={kind:"OWIN",x:xx,o:oo,remaining:0};}
 }else[q,next]=p.ordinaryStep(s,xp);
 u.ok(u.same(next.x,xx)&&u.same(next.o,q===null?s.o:add(s.o,q)),"actual update");
 u.ok(next.remaining<s.remaining,"strict actual rank");
 if(["single","pending"].includes(next.kind))u.ok(next.remaining===s.remaining-2,"live rank delta");
 else u.ok(next.remaining===0&&(!p.won(next.x))&&(next.kind==="OWIN"?p.won(next.o):next.kind==="DRAW"&&!p.won(next.o)&&!p.free(next.x,next.o).length),"truthful actual terminal");
 if(q===null)u.ok(next.kind==="DRAW"&&s.remaining===1,"full-board pass only");
 return[q,next];
}
const fixtures=[...vars[0].map((first,i)=>({first,second:null,parity:i%2})).filter(f=>f.first!==93),...vars[1].map((second,i)=>({first:93,second,parity:i%2}))];
u.ok(fixtures.length===223,"complete independent fixture domain");
function run(from,to){
 const plays=[],steps=[];
 for(let ordinal=from;ordinal<to;ordinal++){
  const f=fixtures[ordinal];u.ok(f,"fixture bounds");let s=start(),move=f.first,count=0;
  while(!["OWIN","DRAW"].includes(s.kind)){
   const[q,next]=step(s,move);s=next;steps.push([0,f.first,f.second,count,move,q,s.kind,s.remaining]);count++;u.ok(count<=57,"actual root finite bound");
   if(!["OWIN","DRAW"].includes(s.kind)){if(count===1&&f.second!==null)move=f.second;else{const e=p.free(s.x,s.o);move=f.parity?e[e.length-1]:e[0];}}
  }
  plays.push({frame:0,initial_X7:f.first,initial_X8:f.second,ordinary_steps:count,result:s.kind,final_x:s.x,final_o:s.o});
 }
 return{plays,steps};
}
return{run,step,start,fixtures,stats:p.stats};
}
