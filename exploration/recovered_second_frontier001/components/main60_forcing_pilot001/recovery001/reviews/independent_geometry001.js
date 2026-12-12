(function(record){
"use strict";
const A=(v,m)=>{if(!v)throw Error(m)},S=v=>[...v].sort((a,b)=>a-b),U=(a,b)=>S(new Set([...a,...b])),E=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const BOARD=Array.from({length:125},(_,i)=>i),B=[0,1,120],O=[4,31,33,60,62,91],lines=[];
const inside=p=>p.every(v=>v>=0&&v<5),free=(x,o)=>BOARD.filter(p=>!x.includes(p)&&!o.includes(p));
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz];if(!d.some(Boolean)||d.find(v=>v!==0)<0)continue;
 for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
  const p=[x,y,z];if(inside(p.map((v,j)=>v-d[j]))||!inside(p.map((v,j)=>v+4*d[j])))continue;
  lines.push(S(Array.from({length:5},(_,k)=>25*(x+k*dx)+5*(y+k*dy)+z+k*dz)));
 }
}
A(lines.length===109&&new Set(lines.map(l=>l.join(","))).size===109,"109 maximal lines");
const vars=free(B,O),ord=new Map(vars.map((p,i)=>[p,i]));
const C=(n,k)=>{let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return Math.round(v)};
const rank=x=>x.filter(p=>!B.includes(p)).reduce((s,p,j)=>s+C(ord.get(p),j+1),0);
const decode=i=>{let r=i,n=115,e=[];for(let k=4;k;k--){while(C(n,k)>r)n--;A(n>=k-1,"colex");e.push(vars[n]);r-=C(n,k);n--;}const x=U(B,e);A(r===0&&rank(x)===i,"roundtrip");return x;};
const win=x=>lines.some(l=>l.every(p=>x.includes(p)));
const holes=(x,o)=>S(new Set(lines.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p)))));
const quiet=(x,o)=>{if(win(x)||holes(x,o).length)return false;const tails=lines.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===3).map(l=>l.filter(p=>!x.includes(p)));for(let i=0;i<tails.length;i++)for(let j=i+1;j<tails.length;j++)if(!E(tails[i],tails[j])&&tails[i].some(p=>tails[j].includes(p)))return false;return true;};
const choose=(a,k,cb,start=0,out=[])=>{if(k===0){cb(out);return;}for(let i=start;i<=a.length-k;i++)choose(a,k-1,cb,i+1,[...out,a[i]]);};
const fours=new Map(),wins=new Set();
for(const l of lines){if(l.some(p=>O.includes(p)))continue;let b=U(B,l),n=7-b.length;if(n>=0)choose(free(b,O),n,e=>wins.add(rank(U(b,e))));
 for(const h of l){if(B.includes(h))continue;b=U(B,l.filter(p=>p!==h));n=7-b.length;if(n<0)continue;
  choose(free(b,O).filter(p=>p!==h),n,e=>{const x=U(b,e);if(win(x))return;A(E(holes(x,O),[h]),"unique hole");const i=rank(x);if(fours.has(i))A(fours.get(i).q===h,"same hole");fours.set(i,{x,q:h});});
 }
}
A(fours.size===5223&&wins.size===11,"full census");
const key=(x,o)=>x.join(",")+"|"+o.join(","),tactical=new Map(),parents=new Set(),globalPost=new Map();
for(const[i,t]of fours){const o=U(O,[t.q]);for(const l of lines){if(l.some(p=>o.includes(p))||l.filter(p=>t.x.includes(p)).length!==3)continue;for(const a of l.filter(p=>!t.x.includes(p))){const x=U(t.x,[a]),hs=holes(x,o);A(!win(x)&&hs.length===1,"forced H8");const k=key(x,o);if(!tactical.has(k))tactical.set(k,new Set());tactical.get(k).add(i+","+a);parents.add(i);const oo=U(o,hs);globalPost.set(key(x,oo),{x,o:oo});}}}
A(tactical.size===108&&parents.size===108&&[...tactical.values()].every(s=>s.size===2)&&globalPost.size===54,"global tactics");
const globalH9=new Set();for(const p of globalPost.values())for(const a of free(p.x,p.o)){const x=U(p.x,[a]);A(quiet(x,p.o),"quiet global H9");globalH9.add(key(x,p.o));}A(globalH9.size===5886,"global H9");
const ids=record.selected_indices;A(ids.length===128&&E(ids,S(new Set(ids))),"selected128");
const h8=new Map(),post=new Map();for(const i of ids){const t=fours.get(i);A(t&&E(t.x,decode(i)),"actual selected root");const o=U(O,[t.q]);for(const a of free(t.x,o)){const x=U(t.x,[a]),k=key(x,o);if(!h8.has(k))h8.set(k,{x,o,n:0});h8.get(k).n++;}}
let qb=0,fb=0;for(const[k,r]of h8){A(!win(r.x),"H8 nonwin");const hs=holes(r.x,r.o);A(hs.length<=1,"H8 at most one hole");if(!hs.length){A(quiet(r.x,r.o),"quiet H8");qb+=r.n;}else{fb+=r.n;const oo=U(r.o,hs),pk=key(r.x,oo);if(!post.has(pk))post.set(pk,{x:r.x,o:oo,origins:0,bindings:0});const p=post.get(pk);p.origins++;p.bindings+=r.n;}}
const h9=new Map();for(const p of post.values())for(const a of free(p.x,p.o)){const x=U(p.x,[a]),k=key(x,p.o);A(quiet(x,p.o)&&!h9.has(k),"unique quiet H9");h9.set(k,p.bindings);}
const geometry={lines:109,four_parents:5223,win_roots:11,tactical_parents:108,parents:128,H8_bindings:14208,distinct_H8:h8.size,quiet_H8_bindings:qb,forced_H8_bindings:fb,distinct_forced_H8:[...post.values()].reduce((s,p)=>s+p.origins,0),post_O8_states:post.size,potential_H9_bindings:[...h9.values()].reduce((a,b)=>a+b,0),distinct_potential_H9:h9.size,all_H9_quiet:true};
A(E(geometry,record.independent_geometry),"reported geometry");
return {format:"MAIN60-PILOT-INDEPENDENT-GEOMETRY-REVIEW-V2",verdict:"PASS",input_result:"db0bf2347d739b509052f9bb5ed990f5c77d1b0f",line_generation:"13 positive-first directions and maximal length-five starts",global_forced_H8_bindings:216,global_forced_H8_boards:108,global_post_O8_states:54,global_quiet_H9_boards:5886,selected:geometry,native_or_certificate_replay:false};
})
