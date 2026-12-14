function exceptional3PeerReference(u,rows,index,localFactory,opts){
 "use strict";opts=opts||{};
 const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=a=>[...a].sort((a,b)=>a-b),B=Array.from({length:125},(_,i)=>i),coords=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),L=[];
 const bases=[[0,1,30,60,91,120],[0,1,32,60,91,120],[0,1,34,60,91,120]],o5=[[4,31,33,62,90],[4,30,31,33,62],[4,30,31,33,62]],before=o5.map(a=>sort([...a,20]));
 for(const dx of [-1,0,1])for(const dy of [-1,0,1])for(const dz of [-1,0,1]){
  const step=[dx,dy,dz];if(step.find(v=>v)!==1)continue;
  for(let a=0;a<5;a++)for(let b=0;b<5;b++)for(let c=0;c<5;c++){
   const origin=[a,b,c];if(origin.some((v,i)=>v+4*step[i]<0||v+4*step[i]>=5))continue;
   L.push(Array.from({length:5},(_,k)=>25*(a+k*dx)+5*(b+k*dy)+c+k*dz));
  }
 }
 ok(L.length===109&&new Set(L.map(l=>sort(l).join(","))).size===109,"Peer 109 distinct lines");
 const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));},free=(x,o)=>{const s=new Set([...x,...o]);return B.filter(p=>!s.has(p));},add=(a,p)=>sort([...a,p]),vars=bases.map((x,f)=>free(x,before[f]));
 const local=localFactory(32768,opts.maxNodes||80000000,opts.maxMillis||45000),cache=new Map();
 let matches=0,certChecks=0,publicCalls=0,virtualAfterOWIN=0;
 function components(o,axis,masks){
  ok(Number.isInteger(axis)&&axis>=0&&axis<3&&masks.length===5&&masks.every(v=>Number.isInteger(v)&&v>=0&&v<(1<<25)),"Peer flat shape");
  const key=[axis,masks.join(","),o.join(",")].join("|");
  if(cache.has(key)){const v=cache.get(key);cache.delete(key);cache.set(key,v);return v;}
  const os=new Set(o),support=new Set(),localEdges=[[],[],[],[],[]],cross=[];
  const position=p=>{const c=coords[p],ij=c.filter((_,j)=>j!==axis);return[c[axis],1<<(5*ij[0]+ij[1])];};
  for(const p of B){const[z,bit]=position(p);if(masks[z]&bit)support.add(p);}
  for(const line of L){
   if(line.some(p=>os.has(p)))continue;
   const z=coords[line[0]][axis];
   if(line.every(p=>coords[p][axis]===z)){let edge=0;for(const p of line)edge|=position(p)[1];localEdges[z].push(masks[z]&edge);}
   else cross.push(line);
  }
  const v={support,localEdges,cross,position};
  if(cache.size>=512)cache.delete(cache.keys().next().value);cache.set(key,v);return v;
 }
 function matching(cross,spare){
  matches++;const ss=new Set(spare),slots=cross.flatMap(l=>{const a=sort(l.filter(p=>ss.has(p)));return[a,a];}),owner=new Int16Array(125);owner.fill(-1);
  if(slots.some(s=>s.length<2))return null;
  function augment(i,seen){for(const p of slots[i])if(!seen[p]){seen[p]=1;if(owner[p]<0||augment(owner[p],seen)){owner[p]=i;return true;}}return false;}
  const order=slots.map((_,i)=>i).sort((a,b)=>slots[a].length-slots[b].length||a-b);
  for(const i of order)if(!augment(i,new Uint8Array(125)))return null;
  const ends=Array(slots.length).fill(null);for(const p of B)if(owner[p]>=0)ends[owner[p]]=p;
  ok(ends.every(p=>p!==null)&&new Set(ends).size===ends.length,"Peer matching witness injection");
  const pairs=[];for(let i=0;i<ends.length;i+=2){ok(slots[i].includes(ends[i])&&slots[i+1].includes(ends[i+1]),"Peer matching witnesses lie on crossing");pairs.push([ends[i],ends[i+1]]);}
  return pairs;
 }
 function checkCert(x,o,cert){
  certChecks++;const[axis,masks]=cert,c=components(o,axis,masks),occupied=new Set([...x,...o]);
  ok(![...c.support].some(p=>occupied.has(p)),"Peer actual occupied local support");
  if(!c.planarProved){for(const e of c.localEdges)ok(local.solve(e),"Peer literal planar game");c.planarProved=true;}
  const pairs=matching(c.cross,free(x,o).filter(p=>!c.support.has(p)));ok(pairs!==null,"Peer actual crossing matching");return{...c,pairs};
 }
 function pure(x,o,cert){return{kind:"pure",x:sort(x),o:sort(o),certificate:[cert[0],cert[1].slice()]};}
 function virtualStep(v,xp){
  ok(v.kind==="pure"&&Number.isInteger(xp)&&free(v.x,v.o).includes(xp)&&v.x.length===v.o.length&&!won(v.x),"Peer legal virtual input");
  const xx=add(v.x,xp);ok(!won(xx),"Peer X wins before O/public access");publicCalls++;
  const c=checkCert(v.x,v.o,v.certificate),empty=free(xx,v.o);
  if(!empty.length){ok(xx.length===63&&v.o.length===62,"Peer exact full draw");return[null,{kind:"DRAW",x:xx,o:v.o.slice()}];}
  const [z,xb]=c.position(xp),edges=c.localEdges[z];let active=0;for(const e of edges)active|=e;
  let q=null;
  if(c.support.has(xp)&&(active&xb)){
   const short=edges.map(e=>e&~xb);let choices=0;for(const e of short)choices|=e;
   for(let v=choices;v;v&=v-1){const y=v&-v;if(local.solve(short.filter(e=>!(e&y)))){q=B.find(p=>c.support.has(p)&&c.position(p)[0]===z&&c.position(p)[1]===y);break;}}
   ok(q!==null&&q!==undefined,"Peer certified local answer");
  }else{
   for(const[a,b]of c.pairs){if(xp===a){q=b;break;}if(xp===b){q=a;break;}}
   if(q===null){const outside=empty.filter(p=>!c.support.has(p));q=(outside.length?outside:empty)[0];}
  }
  ok(empty.includes(q),"Peer legal O response");const cert=[v.certificate[0],v.certificate[1].slice()];
  for(const p of[xp,q]){const[z,bit]=c.position(p);cert[1][z]&=~bit;}
  const oo=add(v.o,q);checkCert(xx,oo,cert);
  if(won(v.o))virtualAfterOWIN++;
  return[q,pure(xx,oo,cert)];
 }
 function ordinary(v){const term=won(v.o);ok(!won(v.x),"Peer ordinary safe X");if(term)ok(v.x.length===v.o.length,"Peer O win occurs at equal turn");return{kind:term?"OWIN":v.kind==="DRAW"?"DRAW":"single",x:v.x,o:v.o,remaining:term||v.kind==="DRAW"?0:free(v.x,v.o).length,policy:v};}
 function start(f){ok(f>=0&&f<3&&free(bases[f],before[f]).length===113&&!won(bases[f])&&!won(before[f]),"Peer literal start");return{kind:"start",x:bases[f],o:before[f],remaining:113,policy:f};}
 function leaf(f,i){const b=index.bindings[f*113+i],r=rows[b.token-1],xx=add(bases[f],vars[f][i]);ok(r[0]===f&&b.frame===f&&b.index===i&&b.cell===vars[f][i],"Peer binding literal address");ok(!won(xx)&&free(xx,before[f]).includes(b.reply),"Peer initial X-before-O and legal reply");eq(r[1][0],add(before[f],b.reply),"Peer exact O7");publicCalls++;const v=pure(xx,r[1][0],r[1].slice(1));checkCert(v.x,v.o,v.certificate);return[b.reply,v];}
 function ordinaryStep(s,xp){
  ok(["start","single"].includes(s.kind),"Peer terminal stopped");
  ok(s.remaining===free(s.x,s.o).length&&s.remaining>0&&Number.isInteger(xp)&&free(s.x,s.o).includes(xp),"Peer ordinary input rank/legal");
  const xx=add(s.x,xp);ok(!won(xx),"Peer X wins before O/public access");
  const [q,v]=s.kind==="start"?leaf(s.policy,vars[s.policy].indexOf(xp)):virtualStep(s.policy,xp),next=ordinary(v);
  eq(next.x,xx,"Peer actual X update");eq(next.o,q===null?s.o:add(s.o,q),"Peer actual O update");
  ok(next.remaining<s.remaining,"Peer actual rank strictly decreases");
  if(next.kind==="single")ok(next.remaining===s.remaining-2,"Peer rank decreases by two");
  if(q===null)ok(next.kind==="DRAW"&&s.remaining===1,"Peer pass only at last free cell");
  return[q,next];
 }
 function inputGeometry(){
  eq(rows.map(r=>r[0]),[...Array(35).fill(0),...Array(37).fill(1),...Array(40).fill(2)],"Peer exact row partition");
  for(let f=0;f<3;f++){ok(!won(bases[f])&&!won(o5[f])&&!won(before[f])&&vars[f].length===113,"Peer prefixes");}
  const groups=new Map(),prepared=rows.map(([f,row],r)=>{
   eq(row[0],sort(new Set(row[0])),"Peer O unique/sorted");ok(row[0].length===7&&before[f].every(p=>row[0].includes(p))&&!row[0].some(p=>bases[f].includes(p))&&!won(row[0]),"Peer literal O7");
   const c=components(row[0],row[1],row[2]);ok(![...c.support].some(p=>[...bases[f],...row[0]].includes(p)),"Peer row base disjoint");
   for(let z=0;z<5;z++){const e=[...new Set(c.localEdges[z])].sort((a,b)=>a-b),key=e.join(",");if(!groups.has(key))groups.set(key,{edges:e,origins:[]});groups.get(key).origins.push([r+1,f,z]);}
   return c;
  });
  const selection=[],witness=Array(112).fill(null),used=new Set();let examined=0;
  for(let f=0;f<3;f++)for(let i=0;i<113;i++){
   const p=vars[f][i],x=add(bases[f],p);ok(!won(x),"Peer all X7 nonwinning");let token=0,q=null;
   for(let r=0;r<rows.length;r++)if(rows[r][0]===f){
    examined++;const row=rows[r][1],c=prepared[r];if(row[0].includes(p)||c.support.has(p))continue;
    if(!matching(c.cross,free(x,row[0]).filter(v=>!c.support.has(v))))continue;
    if(witness[r]===null)witness[r]={token:r+1,frame:f,index:i,cell:p};
    if(!token){token=r+1;q=row[0].find(v=>!before[f].includes(v));}
   }
   ok(token>0,"Peer each literal X7 has support");used.add(token);selection.push({frame:f,index:i,cell:p,token,reply:q});
  }
  eq(selection,index.bindings,"Peer independent selected bindings");
  eq(witness,index.row_witnesses,"Peer independent row witnesses");
  ok(examined===12656&&used.size===112&&witness.every(Boolean),"Peer complete matrix");
  return{lines:L,groups:[...groups.values()].sort((a,b)=>a.edges.join(",")<b.edges.join(",")?-1:1),bindings:selection,witnesses:witness,examined,used:used.size};
 }
 function pureFixtures(from,to){
  const plays=[],steps=[];
  for(let token=from;token<=to;token++){
   const w=index.row_witnesses[token-1],[f,row]=rows[token-1],x=add(bases[f],w.cell),o=row[0];
   let v=pure(x,o,row.slice(1));checkCert(x,o,v.certificate);let s=ordinary(v),count=0,real=0,after=0;
   while(v.kind!=="DRAW"){
    const e=free(v.x,v.o),xp=token%2?e[e.length-1]:e[0],old=v;let q;
    if(s.kind==="single"){let n;[q,n]=ordinaryStep(s,xp);s=n;v=s.policy;real++;}
    else{ok(s.kind==="OWIN"&&won(s.o),"Peer pure fixture continued after actual O win");[q,v]=virtualStep(v,xp);after++;}
    ok(!won(v.x)&&v.x.length===old.x.length+1,"Peer pure safe update");steps.push([token,count,xp,q,v.kind]);count++;ok(count<=56,"Peer full pure bound");
   }
   ok(count===56&&real+after===56&&["DRAW","OWIN"].includes(s.kind),"Peer full pure fixture");
   if(s.kind==="DRAW")ok(free(s.x,s.o).length===0&&!won(s.o),"Peer ordinary full draw");
   plays.push({token,frame:f,index:w.index,cell:w.cell,virtual_steps:count,virtual_result:"DRAW",ordinary_result:s.kind,ordinary_steps:real,virtual_steps_after_actual_terminal:after});
  }
  return{plays,steps};
 }
 function ordinaryFixtures(from,to){
  const plays=[],steps=[];
  for(let k=from;k<to;k++){
   const f=k/113|0,i=k%113,first=vars[f][i];let s=start(f),move=first,count=0;
   while(!["OWIN","DRAW"].includes(s.kind)){
    const[q,n]=ordinaryStep(s,move);s=n;steps.push([f,first,count,move,q,s.kind,s.remaining]);count++;ok(count<=57,"Peer ordinary bound");
    if(!["OWIN","DRAW"].includes(s.kind)){const e=free(s.x,s.o);move=(f+i)%2?e[e.length-1]:e[0];}
   }
   ok(s.remaining===0&&!won(s.x)&&((s.kind==="OWIN"&&won(s.o))||(s.kind==="DRAW"&&!won(s.o)&&!free(s.x,s.o).length)),"Peer terminal truthful");
   plays.push({frame:f,initial_X7:first,ordinary_steps:count,result:s.kind,final_x:s.x,final_o:s.o});
  }
  return{plays,steps};
 }
 return{inputGeometry,pureFixtures,ordinaryFixtures,checkCert,virtualStep,ordinaryStep,start,leaf,pure,ordinary,won,free,local,stats:()=>({matches,certChecks,publicCalls,virtualAfterOWIN,local:local.stats()})};
}
