function exceptional5PeerOrdinary(u,rows,index,pureReferenceFactory,literalFactory,opts){
"use strict";
const p=pureReferenceFactory(u,rows,index,literalFactory,opts),sort=a=>a.slice().sort((a,b)=>a-b),add=(a,q)=>sort([...a,q]),x5=[0,1,60,91,120],rootCells=[9,40,57],bases=rootCells.map(a=>add(x5,a)),o6=[4,20,30,31,33,62],defs=[[0,37,3],[0,118,4],[1,93,5]];
for(const[root,first]of defs)bases.push(add(bases[root],first));
const before=bases.map((_,f)=>f<3?o6:add(o6,32)),vars=bases.map((x,f)=>p.free(x,before[f])),bindings=new Map(index.bindings.map(b=>[b.frame+":"+b.cell,b]));
function start(root){u.ok(Number.isInteger(root)&&root>=0&&root<3&&!p.won(bases[root])&&!p.won(o6)&&vars[root].length===113,"Actual literal root");return{kind:"start",x:bases[root].slice(),o:o6.slice(),remaining:113};}
function adopt(f,xp,x,o){
 const b=bindings.get(f+":"+xp);u.ok(!!b,"Selected binding exists");const r=rows[b.token-1];
 u.ok(r[0]===f&&b.cell===xp&&b.index===vars[f].indexOf(xp),"Literal selected address");
 u.ok(p.free(x,o).includes(b.reply)&&u.same(r[1][0],add(o,b.reply)),"Legal exact O reply");
 const v=p.pure(x,r[1][0],r[1].slice(1));p.checkCert(v.x,v.o,v.certificate);return[b.reply,p.ordinary(v)];
}
function step(root,s,xp){
 u.ok(["start","pending","single"].includes(s.kind)&&s.remaining===p.free(s.x,s.o).length&&s.remaining>0,"Issued live rank");
 u.ok(Number.isInteger(xp)&&p.free(s.x,s.o).includes(xp)&&!p.won(s.x)&&!p.won(s.o),"Legal actual step");
 const xx=add(s.x,xp);u.ok(!p.won(xx),"X wins before any O response");let q,next;
 if(s.kind==="start"){
  u.ok(u.same(s.x,bases[root])&&u.same(s.o,o6),"Exact initial state");const c=defs.find(([r,a])=>r===root&&a===xp);
  if(c){q=32;next={kind:"pending",frame:c[2],x:xx,o:add(s.o,q),remaining:111};u.ok(!p.won(next.o),"Pending prefix nonterminal");}
  else[q,next]=adopt(root,xp,xx,s.o);
 }else if(s.kind==="pending"){
  const c=defs.find(([r,,f])=>r===root&&f===s.frame);u.ok(c&&u.same(s.x,bases[c[2]])&&u.same(s.o,before[c[2]])&&s.remaining===111,"Exact actual counter state");
  if(xp===34)[q,next]=adopt(c[2],xp,xx,s.o);
  else{q=34;const oo=add(s.o,q);u.ok(p.free(xx,s.o).includes(q)&&p.won(oo),"Actual terminal O win");next={kind:"OWIN",x:xx,o:oo,remaining:0};}
 }else[q,next]=p.ordinaryStep(s,xp);
 u.ok(u.same(next.x,xx)&&u.same(next.o,q===null?s.o:add(s.o,q)),"Actual update");u.ok(next.remaining<s.remaining,"Strict actual rank");
 if(["single","pending"].includes(next.kind))u.ok(next.remaining===s.remaining-2,"Live rank delta");
 else u.ok(next.remaining===0&&!p.won(next.x)&&(next.kind==="OWIN"?p.won(next.o):next.kind==="DRAW"&&!p.won(next.o)&&!p.free(next.x,next.o).length),"Truthful actual terminal");
 if(q===null)u.ok(next.kind==="DRAW"&&s.remaining===1,"Full-board pass only");return[q,next];
}
const fixtures=[],ranges=[];
for(let root=0;root<3;root++){const from=fixtures.length;for(let i=0;i<vars[root].length;i++){const first=vars[root][i];if(!defs.some(([r,a])=>r===root&&a===first))fixtures.push({root,first,second:null,parity:i%2});}for(const[r,first,f]of defs)if(r===root)for(let i=0;i<vars[f].length;i++)fixtures.push({root,first,second:vars[f][i],parity:i%2});ranges.push({root,from,to:fixtures.length});}
u.ok(fixtures.length===669&&u.same(ranges,[{root:0,from:0,to:333},{root:1,from:333,to:556},{root:2,from:556,to:669}]),"Complete independent fixture domain");
function run(from,to){
 const plays=[],steps=[];
 for(let ordinal=from;ordinal<to;ordinal++){const f=fixtures[ordinal];u.ok(f,"Fixture bounds");let s=start(f.root),move=f.first,count=0;
  while(!["OWIN","DRAW"].includes(s.kind)){
   const[q,next]=step(f.root,s,move);s=next;steps.push([f.root,f.first,f.second,count,move,q,s.kind,s.remaining]);count++;u.ok(count<=57,"Actual root finite bound");
   if(!["OWIN","DRAW"].includes(s.kind)){if(count===1&&f.second!==null)move=f.second;else{const e=p.free(s.x,s.o);move=f.parity?e[e.length-1]:e[0];}}
  }
  plays.push({frame:f.root,initial_X7:f.first,initial_X8:f.second,ordinary_steps:count,result:s.kind,final_x:s.x,final_o:s.o});
 }
 return{plays,steps};
}
function interfaces(){
 const initial=[],counter=[];
 for(let root=0;root<3;root++)for(const xp of vars[root]){const[q,s]=step(root,start(root),xp),b=bindings.get(root+":"+xp);initial.push([root,xp,q,s.kind,s.remaining,s.kind==="pending"?0:b.token]);}
 for(const[root,first,f]of defs){const[,pending]=step(root,start(root),first);for(const xp of vars[f]){const[q,s]=step(root,pending,xp);counter.push([root,first,xp,q,s.kind,s.remaining,xp===34?bindings.get(f+":"+xp).token:0]);}}
 return{initial,counter};
}
return{run,step,start,fixtures,ranges,interfaces,stats:p.stats};
}
