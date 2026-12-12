(function finiteSubsetScreen(data) {
"use strict";
const assert=(x,m)=>{if(!x)throw Error(m)},same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const B=[0,1,120],D=[4,31,33,60,62,91],all=Array.from({length:125},(_,i)=>i);
const sort=x=>x.slice().sort((a,b)=>a-b),plus=(a,p)=>sort([...a,p]);
function choose(n,k){if(n<k)return 0;let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return Math.round(v);}
const vars=all.filter(p=>!B.includes(p)&&!D.includes(p));
function decode(i){let n=i,m=115,ex=[];for(let k=4;k>=1;k--){while(choose(m,k)>n)m--;assert(m>=k-1,"unrank");ex.push(vars[m]);n-=choose(m,k);m--;}assert(n===0,"rank remainder");return sort([...B,...ex]);}
const coords=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],cell=v=>25*v[0]+5*v[1]+v[2],lines=[];
for(let p=0;p<125;p++)for(let q=p+1;q<125;q++){
 const a=coords(p),b=coords(q),d=b.map((v,j)=>(v-a[j])/4);
 if(d.every(v=>Number.isInteger(v)&&Math.abs(v)<=1))lines.push(Array.from({length:5},(_,j)=>cell(a.map((v,k)=>v+j*d[k]))));
}
assert(lines.length===109,"109 lines");
function classify(x,o){
 let win=false;const hs=new Set(),tails=[];
 for(const l of lines){if(l.some(p=>o.includes(p)))continue;const empty=l.filter(p=>!x.includes(p));
 if(empty.length===0)win=true;else if(empty.length===1)hs.add(empty[0]);else if(empty.length===2)tails.push(empty);}
 if(win)return 1;if(hs.size){assert(hs.size===1,"multiple threats");return 2;}
 for(let j=0;j<tails.length;j++)for(let k=0;k<j;k++)if(!same(tails[j],tails[k])&&tails[j].some(p=>tails[k].includes(p)))return 3;
 return 0;
}
const zero=data.remaining.indices;assert(Array.isArray(zero)&&zero.length===7087&&same(zero,sort([...new Set(zero)])),"exact sorted remaining");
const groups={quiet:[],four:[],fork:[]},kind=new Map();
for(const i of zero){const k=classify(decode(i),D);assert(k!==1,"winning excluded");kind.set(i,k);groups[k===0?"quiet":k===2?"four":"fork"].push(i);}
assert(groups.quiet.length===3962&&groups.four.length===3121&&groups.fork.length===4,"remaining partition");
for(const r of [data.legacy,data.forks]){assert(r.complete_exact_subset===true&&r.unknown.length===0&&same(r.base_x,B)&&same(r.before_o6,D),"exact historical subset frame");}
assert(data.pilot.status==="PASS"&&data.pilot.complete_indices.length===128&&data.pilot.unknown_indices.length===0,"accepted pilot");
const lists={legacy45:data.legacy.root_indices,pilot128:data.pilot.complete_indices,fork10:data.forks.root_indices};
const overlaps={},union=new Set();
for(const[name,ids]of Object.entries(lists)){
 assert(same(ids,sort([...new Set(ids)])),"sorted exact subset");overlaps[name]=ids.filter(i=>kind.has(i));
 for(const i of overlaps[name]){assert(!union.has(i),"disjoint finite subsets");union.add(i);assert(kind.get(i)===(name==="fork10"?3:2),"exact classification");}
}
assert(overlaps.legacy45.length===31&&overlaps.pilot128.length===127&&overlaps.fork10.length===4,"finite intersections");
assert(same(overlaps.fork10,groups.fork),"all remaining forks indexed");
const books=data.fork_candidate;assert(books.complete_candidate===true&&same(books.base_x,B)&&same(books.before_o6,D),"fork source");
const forkBindings=[];
for(const i of overlaps.fork10){
 const e=books.entries[String(i)],x=decode(i),o=plus(D,e.reply),node=e.node;
 assert(!x.includes(e.reply)&&!D.includes(e.reply)&&same(node.x,x)&&same(node.o,o)&&node.unknown.length===0,"actual fork root");
 const legal=all.filter(p=>!x.includes(p)&&!o.includes(p));assert(legal.length===111&&same(sort(Object.keys(node.book).map(Number)),legal),"complete fork children");
 for(const xp of legal){const z=node.book[String(xp)],xx=plus(x,xp);assert(Array.isArray(z)&&z.length===2&&!xx.includes(z[0])&&!o.includes(z[0]),"legal fork child reply");
 const cert=z[1];assert(Array.isArray(cert)&&cert.length===2&&Number.isInteger(cert[0])&&cert[0]>=0&&cert[0]<3&&cert[1].length===5&&cert[1].every(m=>Number.isInteger(m)&&m>=0&&m<33554432),"flat child");
 assert(classify(xx,o)===0,"quiet actual fork child");}
 forkBindings.push({index:i,x7:x,reply:e.reply,children:111});
}
const remainder={quiet:groups.quiet,four:groups.four.filter(i=>!union.has(i)),fork:groups.fork.filter(i=>!union.has(i))};
assert(remainder.four.length===2963&&remainder.fork.length===0,"residual finite scope");
return {format:"MAIN60-ACCEPTED-FINITE-SUBSET-INDEX-SCREEN-V1",candidate_only:true,complete_source:false,
direct_pool_required:7160234,direct_pool_covered:7153147,direct_pool_remaining:7087,
independent_lines:109,direct_remaining_counts:{quiet:3962,four:3121,fork:4},
finite_current_intersections:overlaps,finite_disjoint_current_roots:union.size,
fork_actual_bindings:forkBindings,
remaining_outside_named_finite_subsets:{count:6925,quiet:3962,four:2963,fork:0},
remaining_indices:remainder,
interpretation:"Exact current-index and geometry screen of previously cold-checked finite policies. It neither changes the direct pool selector nor performs the required full-source composition.",
native_or_certificate_replay:false,whole_main60_complete:false};
})