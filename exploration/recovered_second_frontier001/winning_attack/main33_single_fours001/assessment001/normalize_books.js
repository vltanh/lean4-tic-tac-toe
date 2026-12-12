(function normalizeMain33OldBooks(tables) {
"use strict";
const assert=(p,m)=>{if(!p)throw Error(m||"assert");},ALL=Array.from({length:125},(_,p)=>p);
const BASE=[1,33,93],BEFORE=[0,4,31,62,63,124],B=new Set(BASE),D=new Set(BEFORE),V=ALL.filter(p=>!B.has(p)&&!D.has(p)),rank=new Map(V.map((p,i)=>[p,i]));
const sorted=a=>[...a].sort((a,b)=>a-b),key=a=>sorted(a).join(",");
const choose=(n,k)=>{if(n<k)return 0;let z=1;for(let i=1;i<=k;i++)z=z*(n-i+1)/i;return Math.round(z);};
const index=x=>x.filter(p=>!B.has(p)).reduce((n,p,i)=>n+choose(rank.get(p),i+1),0);
const validCells=a=>Array.isArray(a)&&a.every(p=>Number.isInteger(p)&&p>=0&&p<125)&&key(a)===a.join(",")&&new Set(a).size===a.length;
const lm=new Map();
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],y=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=x.map((v,i)=>y[i]-v);
 if(!d.every(v=>v%4===0&&v>=-4&&v<=4))continue;
 const l=Array.from({length:5},(_,i)=>25*(x[0]+i*d[0]/4)+5*(x[1]+i*d[1]/4)+x[2]+i*d[2]/4);lm.set(key(l),sorted(l));
}
const L=[...lm.values()];assert(L.length===109);
const holes=(x,o)=>sorted(new Set(L.filter(l=>!l.some(q=>o.includes(q))&&l.filter(q=>x.includes(q)).length===4).map(l=>l.find(q=>!x.includes(q)))));
const won=x=>L.some(l=>l.every(q=>x.includes(q)));
const flat=c=>Array.isArray(c)&&c.length===2&&Number.isInteger(c[0])&&c[0]>=0&&c[0]<3&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(m=>Number.isInteger(m)&&m>=0&&m<2**25);
const out={format:"MAIN33-SAME-BOARD-FOUR-BOOK-PROPOSALS-V1",candidate_only:true,complete_source:false,fresh_public_checks_performed:false,
 exact_current_zero_membership_checked:false,frame:{base_x:BASE,before_o6:BEFORE,degree:4},entries:{}};
const inventory=[],outside=[],counts={};
for(const b of [30,123,121]){
 const input=tables[String(b)],entries=b===121?input:input.entries;assert(entries&&typeof entries==="object");
 let n=0,terminals=0;
 for(const [old,entry]of Object.entries(entries)){
  assert(/^(0|[1-9][0-9]*)$/.test(old));
  const node=b===121?entry.certificate:entry.node,q=entry.reply;
  assert(node&&Object.keys(node).sort().join(",")==="book,o,unknown,x");
  const x=node.x,o=node.o;assert(validCells(x)&&validCells(o)&&x.length===7&&o.length===7&&!x.some(p=>o.includes(p)));
  assert(BASE.every(p=>x.includes(p))&&x.includes(b)&&!x.some(p=>D.has(p))&&!won(x));
  assert(Number.isInteger(q)&&!x.includes(q)&&!D.has(q)&&key([...BEFORE,q])===o.join(","));
  assert(Array.isArray(node.unknown)&&node.unknown.length===0);
  if(b===121){assert(entry.index===Number(old)&&key(entry.x)===key(x)&&key(entry.o)===key(BEFORE)&&entry.unknown.length===0);}
  const hs=holes(x,BEFORE),i=index(x);
  if(!hs.length){outside.push({index:i,source_fixed_mark:b,source_index:Number(old),reply:q});continue;}
  assert(hs.join(",")===String(q),"nonmandatory O7");
  const free=ALL.filter(p=>!x.includes(p)&&!o.includes(p));
  assert(free.length===111&&Object.keys(node.book).map(Number).sort((a,b)=>a-b).join(",")===free.join(","));
  for(const xp of free){
   const child=node.book[String(xp)];assert(Array.isArray(child)&&child.length===2);
   const [r,cert]=child;assert(Number.isInteger(r)&&r>=0&&r<125&&!x.includes(r)&&!o.includes(r)&&r!==xp&&flat(cert));
   const xx=sorted([...x,xp]);assert(!won(xx)&&holes(xx,o).length===0,"unexpected current four in old complete book");
   terminals++;
  }
  assert(!Object.prototype.hasOwnProperty.call(out.entries,String(i)));
  // Every original x/o/book/unknown value is preserved. Only the outer colex key
  // and provenance are new. Candidate status requires future actual replay.
  out.entries[String(i)]={reply:q,node,origin:{source_fixed_mark:b,source_index:Number(old)}};
  inventory.push({index:i,source_fixed_mark:b,source_index:Number(old),reply:q,H8_leaves:111});n++;
 }
 counts[String(b)]={books:n,H8_leaves:terminals};
}
assert(counts["30"].books===27&&counts["123"].books===29&&counts["121"].books===32);
assert(inventory.length===88&&inventory.reduce((n,t)=>n+t.H8_leaves,0)===9768);
assert(outside.length===1&&outside[0].index===6986414&&outside[0].source_fixed_mark===123);
return {candidate:out,inventory:{format:"MAIN33-SAME-BOARD-OLD-BOOK-INVENTORY-V1",candidate_only:true,complete_source:false,
 counts,books:88,H8_leaves:9768,entries:inventory.sort((a,b)=>a.index-b.index),outside_four_pilot:outside,
 structural_board_and_finite_domain_checks:true,fresh_public_local_games:false,current_3342_zero_membership:false}};
})