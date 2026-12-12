function independentlyCensusH9(seedText){
 "use strict";
 const seed=JSON.parse(seedText),assert=(q,m)=>{if(!q)throw Error(m);},B=[1,91,93],O=[0,24,31,33,62,124];
 const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],id=a=>25*a[0]+5*a[1]+a[2],sort=a=>[...a].sort((x,y)=>x-y);
 const board=Array.from({length:125},(_,i)=>i),lines=[];
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
  const aa=xyz(a),bb=xyz(b),dd=bb.map((v,k)=>v-aa[k]);
  if(dd.every(d=>d===0||d===4||d===-4))lines.push(Array.from({length:5},(_,t)=>id(aa.map((v,k)=>v+t*dd[k]/4))));
 }
 assert(lines.length===109,"endpoint line census");
 const tac=(x,o)=>{const xx=new Set(x),oo=new Set(o),h=new Set(),tails=[];let win=false;
  for(const l of lines){if(l.some(p=>oo.has(p)))continue;const free=l.filter(p=>!xx.has(p));if(!free.length)win=true;else if(free.length===1)h.add(free[0]);else if(free.length===2)tails.push(free);}
  const forks=[];for(let i=0;i<tails.length;i++)for(let j=i+1;j<tails.length;j++)if(tails[i].some(p=>tails[j].includes(p)))forks.push(new Set([...tails[i],...tails[j]]));
  return{win,holes:sort(h),forks};
 };
 const free=(x,o)=>board.filter(p=>!x.includes(p)&&!o.includes(p)),add=(x,p)=>sort([...x,p]),key=(x,o)=>x.join(",")+"|"+o.join(",");
 const safe=(x,o,q)=>{const t=tac(x,o);assert(!t.win&&t.holes.length<=1&&free(x,o).includes(q)&&(!t.holes.length||t.holes[0]===q)&&t.forks.every(f=>f.has(q)),"safe actual reply");};
 const vars=free(B,O),choose=(n,k)=>{if(n<k)return 0;let v=1;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;return v;};
 const rank=x=>x.filter(p=>!B.includes(p)).map(p=>vars.indexOf(p)).reduce((v,p,k)=>v+choose(p,k+1),0);
 let known=0,missing=0;const pre=new Set(),posts=new Map(),children=new Set();
 for(const i of seed.target_indices){
  const e=seed.entries[i],n=e.node,t=tac(n.x,O);assert(rank(n.x)===i&&n.x.length===7&&n.o.length===7,"colex actual root");
  assert(!t.win&&t.holes.length===1&&t.holes[0]===e.reply,"single-four root");
  assert(n.x.filter(p=>[90,92,94].includes(p)).length!==2,"required carrier class");
  assert(JSON.stringify(n.o)===JSON.stringify(add(O,e.reply)),"O7 exact");
  const moves=free(n.x,n.o);assert(moves.length===111&&JSON.stringify(sort([...Object.keys(n.book).map(Number),...n.unknown]))===JSON.stringify(moves),"all111 partition");
  for(const [p,z]of Object.entries(n.book)){assert(Array.isArray(z)&&Array.isArray(z[1])&&z[1].length===2,"old flat");safe(add(n.x,Number(p)),n.o,z[0]);known++;}
  for(const p of n.unknown){const x=add(n.x,p),tt=tac(x,n.o);assert(!tt.win&&tt.holes.length===1,"forced H8");
   const q=tt.holes[0];safe(x,n.o,q);const o=add(n.o,q),k=key(x,o);
   pre.add(key(x,n.o));missing++;if(!posts.has(k))posts.set(k,{x,o,aliases:0});posts.get(k).aliases++;
  }
 }
 const grafts=Object.keys(seed.flat_donors);assert(grafts.length===3,"grafts");
 let finiteAliases=0,flatAliases=0,quiet9=0;
 for(const[k,p]of posts){
  if(grafts.includes(k)){flatAliases+=p.aliases;assert(p.aliases===1,"one graft alias");continue;}
  finiteAliases+=p.aliases;
  const moves=free(p.x,p.o);assert(moves.length===109,"all109");
  for(const q of moves){const x=add(p.x,q),t=tac(x,p.o),ck=key(x,p.o);assert(!children.has(ck),"distinct physical H9");children.add(ck);
   assert(!t.win&&!t.holes.length&&!t.forks.length,"quiet H9");quiet9++;}
 }
 assert(seed.target_indices.length===33&&known===3612&&missing===51&&pre.size===27&&posts.size===15&&quiet9===1308,"exact counts");
 assert(finiteAliases===48&&flatAliases===3,"exact aliases");
 return{format:"MAIN24-H9-INDEPENDENT-RECOVERY-CENSUS-V1",lines:109,parents:33,old_flat_payloads:known,missing_bindings:missing,
  pre_O8_boards:pre.size,post_O8_boards:posts.size,flat_grafts:3,finite_posts:12,finite_aliases:finiteAliases,
  unique_quiet_H9_children:children.size,full_terminal_occurrences:known+flatAliases+finiteAliases*109,
  full_callbacks:33*111+finiteAliases*109,full_finite_nodes:33+finiteAliases,
  no_certificate_native_or_source_replay:true};
}