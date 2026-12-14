function deriveAdaptiveFiniteModel(u,g,literalFactory,pyEncode,inputBooks){
"use strict";
const B=Array.from({length:125},(_,i)=>i),sort=a=>a.slice().sort((x,y)=>x-y),eq=(a,b,m)=>u.ok(u.same(a,b),m),digest=x=>u.sha(u.bytes(pyEncode(x)));
const C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]),xy=p=>25*C[p][1]+5*C[p][0]+C[p][2],BASE=[0,1,60,120],BEFORE=[4,30,31,33,62,91];
const variables=B.filter(p=>!BASE.includes(p)&&!BEFORE.includes(p)),rank=new Map(variables.map((p,i)=>[p,i]));
const choose2=n=>n*(n-1)/2,choose3=n=>n*(n-1)*(n-2)/6;
function index(x){const e=sort(x.filter(p=>!BASE.includes(p)).map(p=>rank.get(p)));u.ok(e.length===3&&e.every(Number.isSafeInteger),"Literal H7 index");return e[0]+choose2(e[1])+choose3(e[2]);}
const lines=[];
for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){
 const d=[a,b,c];if(d.find(v=>v!==0)!==1)continue;
 for(const p of B){if(C[p].some((v,k)=>v+4*d[k]<0||v+4*d[k]>4))continue;
 lines.push(Array.from({length:5},(_,j)=>{const z=C[p].map((v,k)=>v+j*d[k]);return encodeCell(z);}));}
}
function encodeCell(c){return 25*c[0]+5*c[1]+c[2];}
eq(lines.map(l=>sort(l).join(",")).sort(),g.L.map(l=>sort(l).join(",")).sort(),"Independent geometry");
u.ok(lines.length===109,"109 geometric lines");
const won=x=>lines.some(l=>l.every(p=>x.includes(p))),holes=(x,o)=>lines.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p)));
function cells(x,n,m){u.ok(Array.isArray(x)&&x.length===n&&x.every(p=>Number.isSafeInteger(p)&&p>=0&&p<125)&&new Set(x).size===n,m);eq(x,sort(x),m+" sorted");}
function project(p,a){const cc=C[p].filter((_,i)=>i!==a);return 1<<(5*cc[0]+cc[1]);}
function transformRow(r,motion){
 const a=motion==="identity"?r[1]:[1,0,2][r[1]],m=[0,0,0,0,0],move=motion==="identity"?p=>p:xy;
 for(const p of B)if(r[2][C[p][r[1]]]&project(p,r[1])){const q=move(p);m[C[q][a]]|=project(q,a);}
 return[sort(r[0].map(move)),a,m];
}
function prepare(r,x,o){
 u.ok(Array.isArray(r)&&r.length===3,"Flat row tuple");cells(r[0],9,"Nine O marks");
 const [oo,a,m]=r;u.ok(Number.isSafeInteger(a)&&a>=0&&a<3&&Array.isArray(m)&&m.length===5&&m.every(z=>Number.isSafeInteger(z)&&z>=0&&z<(1<<25)),"Flat masks");
 u.ok(o.every(p=>oo.includes(p)),"O extension");const qs=oo.filter(p=>!o.includes(p));u.ok(qs.length===1,"One O9");const q=qs[0];
 const reserve=B.filter(p=>m[C[p][a]]&project(p,a));
 u.ok(!x.some(p=>oo.includes(p))&&!reserve.some(p=>x.includes(p)||oo.includes(p))&&!won(oo),"Live disjoint row");
 const crossing=lines.filter(l=>!l.some(p=>oo.includes(p))&&!l.every(p=>C[p][a]===C[l[0]][a])).map(line=>({line:sort(line),free:line.filter(p=>!x.includes(p)&&!oo.includes(p)&&!reserve.includes(p))}));
 const games=Array.from({length:5},(_,h)=>[...new Set(lines.filter(l=>!l.some(p=>oo.includes(p))&&l.every(p=>C[p][a]===h)).map(l=>l.reduce((z,p)=>z|project(p,a),0)&m[h]))].sort((a,b)=>a-b));
 return{q,oo,reserve,crossing,games};
}
function match(prep){
 const slots=prep.crossing.flatMap(x=>[x.free,x.free]),owner=new Map(),answer=Array(slots.length).fill(-1);
 function aug(i,seen){for(const p of slots[i])if(!seen.has(p)){seen.add(p);if(!owner.has(p)||aug(owner.get(p),seen)){owner.set(p,i);answer[i]=p;return true;}}return false;}
 for(const i of slots.map((_,i)=>i).sort((a,b)=>slots[a].length-slots[b].length||a-b))if(!aug(i,new Set()))return null;
 u.ok(new Set(answer).size===answer.length&&answer.every((p,i)=>slots[i].includes(p)),"Injective actual crossing witness");
 return prep.crossing.map((c,i)=>({line:c.line,pair:[answer[2*i],answer[2*i+1]]}));
}
const games=new Map(),allEntries=[],rootRoutes=[],rowsByBook={},matchingRecords=[],historyRecords=[],counterRecords=[];
const solver=literalFactory(65536,100000000,45000);
for(const input of inputBooks){
 const book=input.book,label=input.key;
 u.ok(typeof label==="string"&&/^[a-z0-9_]+$/.test(label)&&!Object.hasOwn(rowsByBook,label),"Unique book key");
 u.ok(book.format==="INDEPENDENT-COMPLETE-ADAPTIVE-H7-BOOK-CANDIDATE-V1"&&book.candidate_only===true&&book.source_admission===false,"Candidate book framing");
 cells(book.frame.x,8,"Canonical X8");cells(book.frame.o,8,"Canonical O8");
 u.ok(!book.frame.x.some(p=>book.frame.o.includes(p))&&!won(book.frame.x)&&!won(book.frame.o),"Canonical live frame");
 u.ok(Array.isArray(book.rows)&&book.rows.length>0&&Array.isArray(book.cases),"Library and selectors");
 const legal=B.filter(p=>!book.frame.x.includes(p)&&!book.frame.o.includes(p));
 eq(book.cases.map(c=>c.X9),legal,"Exact canonical109 selector domain");
 u.ok(legal.length===109,"109 legal X9");
 const used=[...new Set(book.cases.map(c=>c.row))].sort((a,b)=>a-b);
 eq(used,sort(book.selected_row_indices),"Every declared selected row used");
 for(let r=0;r<book.rows.length;r++){
  const prep=prepare(book.rows[r],book.frame.x,book.frame.o);
  for(const edges of prep.games){const key=edges.join(",");if(!games.has(key)){u.ok(solver.solve(edges),"Fresh literal local nonloss");games.set(key,{edges,nonloss:true});}}
 }
 rowsByBook[label]={library_rows:book.rows.length,selected_rows:used.length,used_row_indices:used};
 const motions=input.motions??["identity","XY"];
 for(const motion of motions){
  u.ok(["identity","XY"].includes(motion),"Exact motion");const move=motion==="identity"?p=>p:xy;
  const x8=sort(book.frame.x.map(move)),o8=sort(book.frame.o.map(move)),x7=x8.filter(p=>p!==34),o7=sort([...BEFORE,32]),q8=o8.filter(p=>!o7.includes(p));
  u.ok(x7.length===7&&q8.length===1&&[24,104].includes(q8[0])&&x8.includes(34),"Exact forced H8 frame");
  eq(o8,sort([...o7,q8[0]]),"O8 frame");u.ok(!won(x7)&&!won(BEFORE)&&holes(x7,BEFORE).length===0&&!won(o7),"Unthreatened live H7 and exact O7=32");
  const rootIndex=index(x7);u.ok(!allEntries.some(e=>e.index===rootIndex),"Duplicate literal root");
  const extras=x7.filter(p=>!BASE.includes(p));
  for(const a of extras)for(const b of extras)if(a!==b){
   const c=extras.find(p=>p!==a&&p!==b),x5=sort([...BASE,a]),x6=sort([...x5,b]),o4=[4,31,33,62],o5=[...o4,91];
   u.ok(!won(x5)&&!won(x6)&&!won(x7)&&!won(o4)&&!won(o5)&&!won(BEFORE),"Every earlier actual prefix nonterminal");
   u.ok(!x5.some(p=>o5.includes(p))&&!x6.some(p=>BEFORE.includes(p))&&!x7.some(p=>BEFORE.includes(p)),"Earlier move legality");
   historyRecords.push([rootIndex,a,b,c]);
  }
  const nested={x:x8,o:o8,book:{},unknown:[]},transformedCases=book.cases.map(c=>({X9:move(c.X9),row:c.row,O9:move(c.O9)})).sort((a,b)=>a.X9-b.X9);
  eq(transformedCases.map(c=>c.X9),B.filter(p=>!x8.includes(p)&&!o8.includes(p)),"Exact transformed selector domain");
  for(const c of transformedCases){
   u.ok(Number.isSafeInteger(c.row)&&c.row>=0&&c.row<book.rows.length,"Selector row index");const rr=transformRow(book.rows[c.row],motion),xx=sort([...x8,c.X9]),prep=prepare(rr,xx,o8);
   u.ok(!won(xx)&&prep.q===c.O9&&!xx.includes(c.O9),"Actual X9 then O9 timing");
   const pairs=match(prep);u.ok(pairs!==null,"Fresh actual matching");u.ok(Boolean(g.match(g.prepare(rr,xx,o8),xx)),"Established matching agrees");
   for(const edges of prep.games){const key=edges.join(",");if(!games.has(key)){u.ok(solver.solve(edges),"Fresh transformed literal game");games.set(key,{edges,nonloss:true});}}
   nested.book[String(c.X9)]=[c.O9,rr.slice(1)];matchingRecords.push([rootIndex,c.X9,c.row,c.O9,pairs]);
  }
  const root={x:x7,o:o7,book:{},unknown:[]};
  for(const xp of B.filter(p=>!x7.includes(p)&&!o7.includes(p))){
   const xx=[...x7,xp];u.ok(!won(xx),"X8 before O8");
   if(xp===34){u.ok(!won(o8),"Forced continuation is live");root.book[String(xp)]=[q8[0],nested];counterRecords.push([rootIndex,xp,q8[0],"finite",1]);}
   else{u.ok(!xx.includes(34)&&won([...o7,34]),"Actual off-hole OWIN");root.book[String(xp)]=[34,"OWIN"];counterRecords.push([rootIndex,xp,34,"OWIN",0]);}
  }
  allEntries.push({index:rootIndex,reply:32,node:root});rootRoutes.push({H7_index:rootIndex,book:label,motion,O8:q8[0]});
 }
}
allEntries.sort((a,b)=>a.index-b.index);rootRoutes.sort((a,b)=>a.H7_index-b.H7_index);
const unique=new Map(),callback=[],terminal=[],rootStats=[];
function visit(index,node,remaining,path=[]){
 let count={finite_nodes:1,callbacks:0,pure_terminals:0,OWIN_terminals:0};
 for(const xp of Object.keys(node.book).map(Number).sort((a,b)=>a-b)){
  const[q,child]=node.book[String(xp)],pp=[...path,xp],x=sort([...node.x,xp]),o=sort([...node.o,q]),kind=typeof child==="object"&&!Array.isArray(child)?"finite":child==="OWIN"?"OWIN":"pure",rank=kind==="finite"?remaining-1:0;
  callback.push([index,pp,q,kind,rank]);count.callbacks++;
  if(kind==="finite"){const c=visit(index,child,rank,pp);for(const k of Object.keys(count))count[k]+=c[k];}
  else{count[kind==="pure"?"pure_terminals":"OWIN_terminals"]++;terminal.push([index,pp,x,o,child]);if(kind==="pure"){const key=pyEncode([o,...child]);if(!unique.has(key))unique.set(key,{source_index:index,finite_path:pp,x,o,certificate:child});}}
 }
 return count;
}
for(const row of allEntries){const s=visit(row.index,row.node,2);eq(s,{finite_nodes:2,callbacks:220,pure_terminals:109,OWIN_terminals:110},"Per-root exact finite census");rootStats.push({index:row.index,...s});}
const n=allEntries.length,statistics={roots:n,root_child_bindings:111*n,finite_nodes:2*n,callbacks:220*n,terminals:219*n,pure_terminals:109*n,OWIN_terminals:110*n,max_remaining:2};
const stat=solver.stats();delete stat.millis;
return{format:"ADAPTIVE-H7-INDEPENDENT-FINITE-MODEL-V1",candidate_only:true,source_admission:false,base_x:BASE,before_o6:BEFORE,literal_indices:allEntries.map(e=>e.index),root_routes:rootRoutes,entries:allEntries,statistics,root_statistics:rootStats,book_rows:rowsByBook,unique_flat_rows:unique.size,ordinary_fixtures:[...unique.values()],library_local_games:[...games.values()],library_local_game_count:games.size,fresh_literal:stat,earlier_histories:historyRecords,earlier_history_sha256:digest(historyRecords),counter_timing_checks:counterRecords.length,counter_timing_sha256:digest(counterRecords),fresh_matching_checks:matchingRecords.length,matching_sha256:digest(matchingRecords),finite_callbacks:callback,finite_callback_sha256:u.sha(u.bytes(callback.map(pyEncode).join(""))),finite_terminals:terminal,finite_terminal_sha256:u.sha(u.bytes(terminal.map(pyEncode).join(""))),source_execution_claimed:false,original_endpoints_read:0};
}