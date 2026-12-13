function mapRetimingThreeBooks(u,text){
"use strict";const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),PIN={bytes:177719,sha256:"646a31aca4f7d0fd1f95845a7a61836da8915a7403e07f0d37d92b54af836771"};
u.checked(u.bytes(text),PIN,256*1024);const source=u.parse(text),xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5,sort=a=>a.slice().sort((a,b)=>a-b),B=[0,1,60,120],O=[4,30,31,33,62,91],V=source.frame.variables,r=new Map(V.map((p,i)=>[p,i])),c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6;
eq(sort(B.map(xy)),B,"Fixed X invariant");eq(sort(O.map(xy)),O,"Fixed O invariant");
const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],L=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const x=xyz(a),y=xyz(z),d=y.map((v,j)=>v-x[j]);if(d.some(v=>v%4))continue;const step=d.map(v=>v/4);if(step.some(v=>Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2]));}
const keys=new Set(L.map(l=>l.join(",")));ok(keys.size===109,"Independent lines");for(const l of L)ok(keys.has(sort(l.map(xy)).join(",")),"All109 winning lines preserved");
const idx=x=>{const a=sort(x.filter(p=>!B.includes(p)).map(p=>r.get(p)));return a[0]+c2(a[1])+c3(a[2]);};
function flat(v){ok(Array.isArray(v)&&v.length===2&&Number.isInteger(v[0])&&v[0]>=0&&v[0]<3&&v[1].length===5,"Flat policy");const axis=v[0],m=v[1];if(axis<2)return[1-axis,m.slice()];return[2,m.map(h=>{let t=0;for(let a=0;a<5;a++)for(let b=0;b<5;b++)if(h&(1<<(5*a+b)))t|=1<<(5*b+a);return t;})];}
function node(n){
 eq(Object.keys(n).sort(),["book","o","unknown","x"],"Node shape");eq(n.unknown,[],"Complete literal node");
 const book={};for(const[p,v]of Object.entries(n.book)){ok(/^(0|[1-9][0-9]*)$/.test(p)&&Array.isArray(v)&&v.length===2,"Callback shape");const tail=Array.isArray(v[1])?flat(v[1]):v[1]==="OWIN"?"OWIN":node(v[1]);book[String(xy(Number(p)))]=[xy(v[0]),tail];}
 return{x:sort(n.x.map(xy)),o:sort(n.o.map(xy)),book,unknown:[]};
}
function entry(e){const n=node(e.node);return{index:idx(n.x),reply:xy(e.reply),node:n};}
const pairs=[[123718,748],[139473,1369],[140853,1438]],entries=[];
for(const[a,b]of pairs){const original=source.entries.find(e=>e.index===a);ok(original,"Original candidate exists");const mapped=entry(original);ok(mapped.index===b,"Exact root map");eq(entry(mapped),original,"Whole literal book involution");entries.push(mapped);}
entries.sort((a,b)=>a.index-b.index);let leaves=0;for(const e of entries){eq(Object.keys(e.node.book).map(Number).sort((a,b)=>a-b),Array.from({length:125},(_,i)=>i).filter(p=>!e.node.x.includes(p)&&!e.node.o.includes(p)),"Full111 callback domain");for(const v of Object.values(e.node.book)){ok(Array.isArray(v[1]),"Three books have only flat leaves");leaves++;}}
ok(leaves===333,"333 flat leaves");
return{format:"ALTERNATE30-FORCED-FINITE-CANDIDATES-V1",candidate_only:true,complete_source:false,frame:source.frame,target_indices:entries.map(e=>e.index),entries,unknown:[],saved_selectors_used:false,source_provenance:{source_candidate:PIN,pairs,coordinate_motion:"(x,y,z) -> (y,x,z)",all109_lines_preserved:true,whole_literal_book_involution_checked:true,flat_leaves:333},fresh_local_games:false,fresh_public_runtime:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}
