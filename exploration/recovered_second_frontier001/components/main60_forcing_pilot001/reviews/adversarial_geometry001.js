// Independent finite geometry for the unbound main60 pilot. No source replay.
(function check(){
const board=Array.from({length:125},(_,i)=>i),base=[0,1,120],before=[4,31,33,60,62,91],sort=a=>[...a].sort((a,b)=>a-b),must=(x,m)=>{if(!x)throw Error(m);};
const vars=board.filter(p=>!base.includes(p)&&!before.includes(p)),rank=new Map(vars.map((p,i)=>[p,i]));
function comb(n,k){if(n<k)return 0;let z=1;for(let j=1;j<=k;j++)z=z*(n-k+j)/j;return z;}
const index=x=>sort(x.filter(p=>!base.includes(p))).reduce((s,p,i)=>s+comb(rank.get(p),i+1),0);
const lines=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],y=[Math.floor(b/25),Math.floor(b/5)%5,b%5],delta=x.map((p,j)=>y[j]-p);if(delta.some(d=>d%4))continue;const step=delta.map(d=>d/4);if(step.some(d=>Math.abs(d)>1))continue;lines.push(Array.from({length:5},(_,t)=>25*(x[0]+t*step[0])+5*(x[1]+t*step[1])+x[2]+t*step[2]));}
must(lines.length===109,"lines");
function kind(x,o){const tails=[],holes=[];for(const e of lines){if(e.some(p=>o.includes(p)))continue;const t=e.filter(p=>!x.includes(p));if(!t.length)return[1,[]];if(t.length===1)holes.push(t[0]);if(t.length===2)tails.push(t);}const hs=[...new Set(holes)];if(hs.length)return[hs.length>1?4:2,hs];for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++)if(tails[i].join(",")!==tails[j].join(",")&&tails[i].some(p=>tails[j].includes(p)))return[3,[]];return[0,[]];}
const live=lines.filter(e=>!e.some(p=>before.includes(p))),fours=new Map(),wins=new Set();
for(const e of live){const x=sort(new Set([...base,...e]));if(x.length===7)wins.add(index(x));for(const h of e.filter(p=>!base.includes(p))){const a=sort(new Set([...base,...e.filter(p=>p!==h)])),n=7-a.length;if(n<0)continue;must(n<=1,"four degree");for(const add of n?board.filter(p=>!a.includes(p)&&!before.includes(p)&&p!==h).map(p=>[p]):[[]]){const z=sort(a.concat(add)),c=kind(z,before);if(c[0]===1)continue;must(c[0]===2&&c[1][0]===h,"four hole");fours.set(index(z),{x:z,h});}}}
must(fours.size===5223&&wins.size===11,"root census");
const groups=new Map();for(const [i,t] of fours){const o=sort(before.concat(t.h));for(const e of lines){if(e.some(p=>o.includes(p)))continue;const tail=e.filter(p=>!t.x.includes(p));if(tail.length!==2)continue;for(const xp of tail){const x=sort(t.x.concat(xp)),c=kind(x,o);must(c[0]===2&&c[1].length===1,"forced next child");const key=x.join(",")+"|"+o.join(",");if(!groups.has(key))groups.set(key,{x,o,q:c[1][0],bindings:[]});const g=groups.get(key);must(g.q===c[1][0],"forced consistency");if(!g.bindings.some(b=>b[0]===i&&b[1]===xp))g.bindings.push([i,xp]);}}}
must(groups.size===108&&[...groups.values()].every(g=>g.bindings.length===2),"108/216 groups");
const posts=new Map(),parents=new Set();for(const g of groups.values()){const o=sort(g.o.concat(g.q)),key=g.x.join(",")+"|"+o.join(",");if(!posts.has(key))posts.set(key,{x:g.x,o,orders:0,bindings:0});const p=posts.get(key);p.orders++;p.bindings+=g.bindings.length;g.bindings.forEach(b=>parents.add(b[0]));}
must(posts.size===54&&parents.size===108&&[...posts.values()].every(p=>p.orders===2&&p.bindings===4),"54 unordered post-O8 boards");
const children=new Set();for(const p of posts.values()){const legal=board.filter(q=>!p.x.includes(q)&&!p.o.includes(q));must(legal.length===109,"109 H9 children");for(const xp of legal){const x=sort(p.x.concat(xp));must(kind(x,p.o)[0]===0,"all H9 quiet");const key=x.join(",")+"|"+p.o.join(",");must(!children.has(key),"distinct H9");children.add(key);}}
must(children.size===5886,"full H9 count");
return{format:"MAIN60-PILOT-INDEPENDENT-GEOMETRY-REVIEW-V1",lines:109,raw_H7:7160245,X_wins:11,four_parents:5223,parents_owning30:[...fours.values()].filter(t=>t.x.includes(30)).length,H8_four_bindings:216,distinct_H8_fours:108,tactical_parents:108,post_O8_boards:54,distinct_H9_children:5886,H9_per_post:109,all_H9_quiet:true,current_XY_zero_subset_not_selected:true,native_or_certificate_replay:false};
})
