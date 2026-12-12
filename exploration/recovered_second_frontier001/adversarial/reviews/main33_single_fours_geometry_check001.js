(function independentMain33(sha) {
const need=(p,m)=>{if(!p)throw Error(m);},ALL=Array.from({length:125},(_,i)=>i),B=[1,33,93],O=[0,4,31,62,63,124],bs=new Set(B),os=new Set(O);
const key=a=>[...a].sort((a,b)=>a-b).join(","),choose=(n,k)=>{if(n<k)return 0;let a=1;for(let j=1;j<=k;j++)a=a*(n-j+1)/j;return Math.round(a);};
const chooseFrom=(a,k,fn)=>{function step(i,buf){if(buf.length===k){fn(buf);return;}for(let j=i;j<=a.length-k+buf.length;j++)step(j+1,buf.concat(a[j]));}if(k>=0)step(0,[]);};
const bykey=new Map();
for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 if(!(dx||dy||dz))continue;
 const end=[x+4*dx,y+4*dy,z+4*dz];if(end.some(t=>t<0||t>=5))continue;
 const l=Array.from({length:5},(_,k)=>25*(x+k*dx)+5*(y+k*dy)+z+k*dz).sort((a,b)=>a-b);
 bykey.set(key(l),l);
}
const L=[...bykey.values()],vars=ALL.filter(p=>!bs.has(p)&&!os.has(p)),pos=new Map(vars.map((p,i)=>[p,i]));
need(L.length===109&&vars.length===116,"geometry");
const rank=x=>[...x].filter(p=>!bs.has(p)).sort((a,b)=>a-b).reduce((a,p,j)=>a+choose(pos.get(p),j+1),0);
const total=choose(116,4),live=L.filter(l=>!l.some(p=>os.has(p)));
const won=x=>L.some(l=>l.every(p=>x.has(p)));
const holes=(x,o)=>new Set(L.filter(l=>!l.some(p=>o.has(p))&&l.filter(p=>x.has(p)).length===4).map(l=>l.find(p=>!x.has(p))));
const roots=new Map(),wins=new Set();
for(const l of live){
 const seed=new Set([...B,...l]);
 chooseFrom(vars.filter(p=>!seed.has(p)),7-seed.size,ex=>wins.add(rank(new Set([...seed,...ex]))));
 for(const q of l)if(!bs.has(q)){
  const s=new Set([...B,...l.filter(p=>p!==q)]);
  chooseFrom(vars.filter(p=>!s.has(p)&&p!==q),7-s.size,ex=>{
   const x=new Set([...s,...ex]);if(won(x))return;const hs=holes(x,os);need(hs.size===1&&hs.has(q),"root four");
   const row={index:rank(x),x7:[...x].sort((a,b)=>a-b),reply:q};roots.set(row.index,row);
  });
 }
}
const flags=new Uint8Array(total);for(const i of wins)flags[i]=1;for(const i of roots.keys())flags[i]=2;
const forks=new Map();
for(let i=0;i<live.length;i++)for(let j=0;j<i;j++){
 const a=live[i],b=live[j],meet=a.filter(p=>b.includes(p));if(meet.length!==1||bs.has(meet[0]))continue;
 const c=meet[0],na=3-a.filter(p=>bs.has(p)).length,nb=3-b.filter(p=>bs.has(p)).length;if(na+nb>4)continue;
 chooseFrom(a.filter(p=>!bs.has(p)&&p!==c),na,xa=>chooseFrom(b.filter(p=>!bs.has(p)&&p!==c),nb,xb=>{
  const s=new Set([...B,...xa,...xb]);chooseFrom(vars.filter(p=>!s.has(p)&&p!==c),7-s.size,ex=>{
   const x=new Set([...s,...ex]),idx=rank(x);if(flags[idx])return;flags[idx]=3;forks.set(idx,[...x].sort((a,b)=>a-b));
  });
 }));
}
const counts=[0,0,0,0];for(const f of flags)counts[f]++;
const distinct=new Set(),forced=[],groups=new Map();let quiet=0,forcedN=0,parentsForced=0,other=0,empty=0;
for(const row of [...roots.values()].sort((a,b)=>a.index-b.index)){
 const x=new Set(row.x7),o=new Set([...O,row.reply]),free=ALL.filter(p=>!x.has(p)&&!o.has(p));
 const prepared=L.filter(l=>!l.some(p=>o.has(p))).map(l=>({l,n:l.filter(p=>x.has(p)).length}));
 need(free.length===111&&prepared.every(a=>a.n<4),"post block");let had=false;
 for(const xp of free){
  const xx=new Set([...x,xp]),hs=new Set(),tails=[];let win=false;
  for(const {l,n} of prepared){const hit=l.includes(xp),nn=n+Number(hit);if(nn===5)win=true;else if(nn===4)hs.add(l.find(p=>!xx.has(p)));else if(nn===3)tails.push(l.filter(p=>!xx.has(p)));}
  const constraints=[];for(let a=0;a<tails.length;a++)for(let b=0;b<a;b++)if(tails[a].some(p=>tails[b].includes(p)))constraints.push(new Set([...tails[a],...tails[b]]));
  const candidates=hs.size?[...hs]:ALL.filter(p=>!xx.has(p)&&!o.has(p));
  if(!candidates.some(p=>constraints.every(c=>c.has(p))))empty++;
  if(win||hs.size>1||constraints.length)other++;
  if(hs.size===1){forcedN++;had=true;const reply=[...hs][0];const f={index:row.index,xp,x8:[...xx].sort((a,b)=>a-b),before_o7:[...o].sort((a,b)=>a-b),reply};forced.push(f);
   const oo=[...o,reply].sort((a,b)=>a-b),k=key(xx)+"|"+key(oo);
   if(!groups.has(k))groups.set(k,{x8:f.x8,o8:oo,bindings:[]});groups.get(k).bindings.push([row.index,xp,reply]);
  }else if(!win&&!constraints.length)quiet++;
  distinct.add(key(xx)+"|"+key(o));
 }if(had)parentsForced++;
}
let h9=0;const h9distinct=new Set(),before8=new Set();
for(const f of forced){
 before8.add(key(f.x8)+"|"+key(f.before_o7));const oo=new Set([...f.before_o7,f.reply]);
 for(const xp of ALL)if(!f.x8.includes(xp)&&!oo.has(xp)){
  const x=new Set([...f.x8,xp]),hs=holes(x,oo),tails=L.filter(l=>!l.some(p=>oo.has(p))&&l.filter(p=>x.has(p)).length===3).map(l=>l.filter(p=>!x.has(p)));
  need(!won(x)&&!hs.size&&!tails.some((a,i)=>tails.slice(0,i).some(b=>a.some(p=>b.includes(p)))),"H9 not quiet");
  h9++;h9distinct.add(key(x)+"|"+key(oo));
 }
}
return {lines:L,counts,flag_hash:sha(flags),wins:[...wins].sort((a,b)=>a-b),roots:[...roots.values()].sort((a,b)=>a.index-b.index),forks:[...forks].sort((a,b)=>a[0]-b[0]).map(([index,x7])=>({index,x7})),stats:{parents:roots.size,H8_bindings:roots.size*111,distinct_actual_H8:distinct.size,quiet,single_four:forcedN,parents_with_forced_child:parentsForced,other,empty},forced,forced_boards:before8.size,post_groups:[...groups.values()],h9_bindings:h9,h9_distinct:h9distinct.size};
})
