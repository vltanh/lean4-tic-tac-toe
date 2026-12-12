// Independent finite-domain review; eval(source) returns census(seed).
(function census(seed) {
"use strict";
const fail=(x,m)=>{if(!x)throw Error(m);},B=[1,91,93],O=[0,24,31,33,62,124],board=Array.from({length:125},(_,i)=>i),vars=board.filter(p=>!B.includes(p)&&!O.includes(p));
const arr=x=>[...x].sort((a,b)=>a-b),eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b),key=(x,o)=>arr(x).join(",")+"|"+arr(o).join(",");
const C=(n,k)=>{let v=1;if(n<k)return 0;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;return Math.round(v);};
function index(x){return arr(x).filter(p=>!B.includes(p)).reduce((s,p,i)=>s+C(vars.indexOf(p),i+1),0);}
const lines=[],seen=new Set();
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz];if(d.every(v=>!v)||d.find(v=>v)!==1)continue;
 for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
  const end=[x+4*dx,y+4*dy,z+4*dz];if(end.some(v=>v<0||v>4))continue;
  const a=Array.from({length:5},(_,i)=>25*(x+i*dx)+5*(y+i*dy)+z+i*dz).sort((a,b)=>a-b),k=a.join(",");
  fail(!seen.has(k),"duplicate line");seen.add(k);lines.push(a);
 }
}
fail(lines.length===109,"109 lines");
function tactics(x,o){
 let win=false;const holes=new Set(),tails=[];
 for(const a of lines){if(a.some(p=>o.has(p)))continue;const absent=a.filter(p=>!x.has(p));if(!absent.length)win=true;else if(absent.length===1)holes.add(absent[0]);else if(absent.length===2)tails.push(absent);}
 const forks=[];
 for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++)if(tails[i].some(p=>tails[j].includes(p)))forks.push(new Set([...tails[i],...tails[j]]));
 let safe=new Set(holes.size?holes:board.filter(p=>!x.has(p)&&!o.has(p)));
 for(const f of forks)safe=new Set([...safe].filter(p=>f.has(p)));
 return {win,holes,safe,forks};
}
fail(seed.target_indices.length===33&&new Set(seed.target_indices).size===33,"33 parents");
let known=0,missing=0;const pre=new Set(),post=new Map(),parents=[];
for(const i of seed.target_indices){
 const e=seed.entries[String(i)],n=e.node,x=new Set(n.x),o=new Set(n.o),t=tactics(x,new Set(O));
 fail(x.size===7&&o.size===7&&B.every(p=>x.has(p))&&O.every(p=>o.has(p))&&!arr(x).some(p=>o.has(p)),"parent board");
 fail(index(x)===i&&!t.win&&t.holes.size===1&&t.holes.has(e.reply)&&eq(arr(o),arr(new Set([...O,e.reply]))),"root rank/reply");
 const legal=board.filter(p=>!x.has(p)&&!o.has(p)),books=Object.keys(n.book).map(Number),unknown=n.unknown;
 fail(legal.length===111&&eq(legal,arr(new Set([...books,...unknown])))&&books.length+unknown.length===111,"exact child partition");
 fail(new Set(unknown).size===unknown.length&&unknown.length>0,"unknown roots");
 for(const p of books){const [q,c]=n.book[String(p)],xx=new Set([...x,p]),t=tactics(xx,o);fail(Number.isInteger(q)&&t.safe.has(q)&&!xx.has(q)&&!o.has(q),"known reply");
  fail(Array.isArray(c)&&c.length===2&&Number.isInteger(c[0])&&c[0]>=0&&c[0]<3&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(v=>Number.isInteger(v)&&v>=0&&v<2**25),"preserved flat shape");known++;}
 for(const p of unknown){
  const xx=new Set([...x,p]),t=tactics(xx,o);fail(!t.win&&t.holes.size===1&&t.safe.size===1,"forced missing board");const q=[...t.holes][0];fail(t.safe.has(q),"forced safe reply");
  const oo=new Set([...o,q]);fail(!tactics(oo,xx).win,"no O terminal shortcut");const pk=key(xx,oo);
  if(!post.has(pk))post.set(pk,{x:arr(xx),o:arr(oo),aliases:[]});
  post.get(pk).aliases.push([i,p,q]);pre.add(key(xx,o));missing++;
 }
 parents.push({index:i,known:books.length,missing:unknown.length});
}
fail(known===3612&&missing===51&&pre.size===27&&post.size===15,"exact residual counts");
const grafts=new Set(Object.keys(seed.flat_donors));fail(grafts.size===3&&[...grafts].every(k=>post.has(k)),"three grafts");
const childKeys=new Set();let physical=0,graftAliases=0,finiteAliases=0,quiet=0;
for(const [pk,p] of post){const x=new Set(p.x),o=new Set(p.o),legal=board.filter(q=>!x.has(q)&&!o.has(q));fail(legal.length===109,"H9 count");
 if(grafts.has(pk))graftAliases+=p.aliases.length;else finiteAliases+=p.aliases.length;
 for(const xp of legal){const xx=new Set([...x,xp]),t=tactics(xx,o);fail(!t.win&&!t.holes.size&&!t.forks.length&&t.safe.size>0,"quiet H9");quiet++;
  if(!grafts.has(pk)){const k=key(xx,o);fail(!childKeys.has(k),"unique actual H9");childKeys.add(k);physical+=p.aliases.length;}}
}
fail(graftAliases===3&&finiteAliases===48&&childKeys.size===1308,"shared aliases");
return {format:"MAIN24-H9-INDEPENDENT-DOMAIN-REVIEW-V1",lines:109,parents:33,known_payloads:known,missing_bindings:missing,distinct_pre_O8:pre.size,distinct_post_O8:post.size,flat_graft_poststates:3,flat_graft_aliases:graftAliases,finite_poststates:12,finite_aliases:finiteAliases,H9_distinct_required:childKeys.size,H9_ordered_required:physical,all_15_poststates_quiet_H9_checks:quiet,full_completion_terminal_occurrences:known+graftAliases+physical,full_completion_callbacks:33*111+physical,parents_detail:parents,poststates:[...post].map(([k,p])=>({key:k,aliases:p.aliases,mode:grafts.has(k)?"flat":"finite"})).sort((a,b)=>a.key.localeCompare(b.key)),certificate_replay:false};
})
