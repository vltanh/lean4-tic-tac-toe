function deriveForcedH7FiniteObligations(candidateRaw,u){
"use strict";const C=u.parse(candidateRaw),ids=[317,494,703,847,897,902,30480,39040,39465,51129,55798,73563,104270,108053,122453,123718,126593,127881,127903,139473,140853,167063,169605,198066,203837,240463],B=Array.from({length:125},(_,i)=>i),BASE=[0,1,60,120],O=[4,30,31,33,62,91],V=B.filter(p=>!BASE.includes(p)&&!O.includes(p));
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),hash=s=>u.sha(u.bytes(s)),sort=a=>a.slice().sort((a,b)=>a-b),ints=(a,n)=>ok(Array.isArray(a)&&a.length===n&&a.every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(i===0||a[i-1]<p)),"Canonical board");
const L=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=[a/25|0,(a/5|0)%5,a%5],y=[b/25|0,(b/5|0)%5,b%5],s=y.map((v,j)=>(v-x[j])/4);if(s.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(x[0]+k*s[0])+5*(x[1]+k*s[1])+x[2]+k*s[2]));}
ok(L.length===109&&new Set(L.map(e=>e.join(","))).size===109,"Independent line geometry");
const won=x=>L.some(e=>e.every(p=>x.includes(p))),hole=(x,o)=>sort(Array.from(new Set(L.filter(e=>!e.some(p=>o.includes(p))&&e.filter(p=>x.includes(p)).length===4).map(e=>e.find(p=>!x.includes(p))))));
const tools=(function forcedCounterLiftTools(lines){
"use strict";
function crop(row,p){const [old,a,ms]=row,c=[p/25|0,(p/5|0)%5,p%5],ij=c.filter((_,k)=>k!==a),m=ms.slice();m[c[a]]&=~(1<<(5*ij[0]+ij[1]));return[[...old,p].sort((a,b)=>a-b),a,m];}
function prepare(row){const[o,a,m]=row,layer=[],excluded=new Uint8Array(125);for(let p=0;p<125;p++){const c=[p/25|0,(p/5|0)%5,p%5],ij=c.filter((_,k)=>k!==a);layer[p]=c[a];excluded[p]=+(o.includes(p)||!!(m[c[a]]&(1<<(5*ij[0]+ij[1]))));}const slots=lines.filter(e=>!e.some(p=>o.includes(p))&&!e.every(p=>layer[p]===layer[e[0]])).map(e=>e.filter(p=>!excluded[p])).sort((a,b)=>a.length-b.length).flatMap(e=>[e,e]);return {row,excluded,slots};}
const owner=new Int16Array(125),mark=new Uint8Array(125),seen=new Uint32Array(125);let stamp=0,attempts=0;
function match(row,x){attempts++;if(x.some(p=>row.excluded[p]))return false;mark.fill(0);for(const p of x)mark[p]=1;owner.fill(-1);const slots=row.slots;for(let i=0;i<slots.length;i+=2){let n=0;for(const p of slots[i])if(!mark[p])n++;if(n<2)return false;}
function aug(i){for(const p of slots[i])if(!mark[p]&&seen[p]!==stamp){seen[p]=stamp;if(owner[p]<0||aug(owner[p])){owner[p]=i;return true;}}return false;}
for(let i=0;i<slots.length;i++){stamp++;if(!aug(i))return false;}
const counts=new Uint8Array(slots.length);for(let p=0;p<125;p++)if(owner[p]>=0){const i=owner[p];if(mark[p]||!slots[i].includes(p))throw Error("edge");counts[i]++;}if(counts.some(n=>n!==1))throw Error("witness");return true;}
return{crop,prepare,match,attempts:()=>attempts};})(L),cache=new Map(),fixtures=new Map(),publics={},nativeRoots=[],callback=[],terminal=[];
const empty=()=>({roots:0,root_child_bindings:0,finite_nodes:0,callbacks:0,terminals:0,pure_terminals:0,OWIN_terminals:0,max_remaining:0}),total=empty();
eq(C.entries.map(e=>e.index),ids,"Literal root roster");
function pure(x,o,cert){
 ok(Array.isArray(cert)&&cert.length===2&&Number.isInteger(cert[0])&&cert[0]>=0&&cert[0]<3&&Array.isArray(cert[1])&&cert[1].length===5&&cert[1].every(m=>Number.isInteger(m)&&m>=0&&m<33554432),"Flat shape");
 const key=u.encoded([o,...cert]);let prepared=cache.get(key);
 if(!prepared){for(const p of o){const c=[p/25|0,(p/5|0)%5,p%5],ij=c.filter((_,a)=>a!==cert[0]);ok(!(cert[1][c[cert[0]]]&(1<<(5*ij[0]+ij[1]))),"H excludes O");}prepared=tools.prepare([o,...cert]);cache.set(key,prepared);}
 ok(tools.match(prepared,x),"Fresh actual crossing matching");return key;
}
for(const row of C.entries){
 const index=row.index,x=row.node.x;ints(x,7);ok(BASE.every(p=>x.includes(p))&&!x.some(p=>O.includes(p))&&!won(x)&&!won(O),"Actual H7 root");
 const r=sort(x.filter(p=>!BASE.includes(p)).map(p=>V.indexOf(p)));ok(r[0]>=0&&r[0]<r[1]&&r[1]<r[2],"Root ranks");
 ok(r[0]+r[1]*(r[1]-1)/2+r[2]*(r[2]-1)*(r[2]-2)/6===index,"Actual colex binding");
 eq(hole(x,O),[row.reply],"Unique forced root reply");const oo=sort(O.concat(row.reply));eq(row.node.o,oo,"Root O7");
 const s=empty();s.roots=1;const per=[],simple=[],localRows=new Set(),remaining=[703,122453].includes(index)?2:1;
 function walk(node,xx,oo,rem,path,level){
  ints(xx,7+level);ints(oo,7+level);ok(!xx.some(p=>oo.includes(p))&&!won(xx)&&!won(oo)&&level<2&&rem>0,"Live finite node");
  eq(Object.keys(node).sort(),["book","o","unknown","x"],"Exact node keys");eq(node.x,xx,"Node X");eq(node.o,oo,"Node O");eq(node.unknown,[],"No unknown");
  const legal=B.filter(p=>!xx.includes(p)&&!oo.includes(p));eq(Object.keys(node.book).sort(),legal.map(String).sort(),"Exact legal children");
  s.finite_nodes++;let depth=1;
  for(const xp of legal){
   const pair=node.book[xp];ok(Array.isArray(pair)&&pair.length===2,"Response pair");const[q,child]=pair,y=sort(xx.concat(xp));
   ok(!won(y)&&Number.isInteger(q)&&q>=0&&q<125&&!y.includes(q)&&!oo.includes(q),"Actual move timing");const z=sort(oo.concat(q)),next=path.concat(xp),finite=child&&typeof child==="object"&&!Array.isArray(child);
   const kind=finite?"finite":child==="OWIN"?"OWIN":"pure",left=finite?rem-1:0;
   callback.push(u.encoded([index,next,q,kind,left]));s.callbacks++;if(!level)s.root_child_bindings++;
   if(finite){ok(!won(z),"Finite node after OWIN");depth=Math.max(depth,1+walk(child,y,z,left,next,level+1));}
   else{
    if(child==="OWIN"){ok(won(z),"Actual OWIN");s.OWIN_terminals++;}
    else{ok(!won(z),"Ordinary pure start");const key=pure(y,z,child);localRows.add(key);if(!fixtures.has(key))fixtures.set(key,{source_index:index,finite_path:next,initial_X_marks:y.length});s.pure_terminals++;}
    s.terminals++;const line=u.encoded([index,next,y,z,child]);per.push(line);terminal.push(line);simple.push(u.encoded([y,z,child]));
   }
  }return depth;
 }
 s.max_remaining=walk(row.node,x,oo,remaining,[],0);ok(s.max_remaining===remaining,"Exact finite depth");
 publics[index]={statistics:s,terminal_sha256:hash(simple.join("")),actual_leaf_sha256:hash(per.join("")),unique_flat_rows:localRows.size};
 nativeRoots.push({index,finite_nodes:s.finite_nodes,callbacks:s.callbacks,pure_terminals:s.pure_terminals,OWIN_terminals:s.OWIN_terminals,max_remaining:s.max_remaining});
 for(const key of Object.keys(total))total[key]=key==="max_remaining"?Math.max(total[key],s[key]):total[key]+s[key];
}
eq(total,{roots:26,root_child_bindings:2886,finite_nodes:28,callbacks:3104,terminals:3102,pure_terminals:2886,OWIN_terminals:216,max_remaining:2},"Exact finite census");ok(cache.size===757&&fixtures.size===757&&tools.attempts()===2886,"Pure rows and crossings");
return{statistics:total,publics,native_roots:nativeRoots,callback_sha256:hash(callback.join("")),terminal_sha256:hash(terminal.join("")),fixtures:Array.from(fixtures.values()),fresh_actual_crossing_checks:2886,unique_flat_rows:757,public_local_games_replayed:false};
}
