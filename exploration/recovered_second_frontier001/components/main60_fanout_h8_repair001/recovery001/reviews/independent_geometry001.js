function checkH8RepairRecoveryGeometry(seedText, targetsText, oldText, newText, deltaText) {
 "use strict";
 const ok=(p,m)=>{if(!p)throw Error(m);}, same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
 const seed=JSON.parse(seedText), tasks=JSON.parse(targetsText).targets, delta=JSON.parse(deltaText);
 let rewritten=oldText;
 for(const e of delta.edits){ok(rewritten.split(e.old).length===2,"Unique replacement");rewritten=rewritten.replace(e.old,e.new);}
 ok(delta.edits.length===3&&rewritten===newText,"Exact three-edit consumer reproduction");
 const board=Array.from({length:125},(_,i)=>i),base=[0,1,120],before=[4,31,33,60,62,91],vars=board.filter(p=>!base.includes(p)&&!before.includes(p));
 const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],cell=p=>25*p[0]+5*p[1]+p[2],inside=p=>p.every(v=>v>=0&&v<5);
 const lines=[],seen=new Set();
 for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  const d=[dx,dy,dz];if(d.find(v=>v!==0)!==1)continue;
  for(const start of board){const p=xyz(start),end=p.map((v,j)=>v+4*d[j]);if(!inside(end))continue;
   const line=Array.from({length:5},(_,k)=>cell(p.map((v,j)=>v+k*d[j]))).sort((a,b)=>a-b),key=line.join(",");
   ok(!seen.has(key),"Distinct independently generated line");seen.add(key);lines.push(line);
  }
 }
 ok(lines.length===109,"109 lines");
 const c=(n,k)=>{if(n<k)return 0;let r=1;for(let i=1;i<=k;i++)r=r*(n-i+1)/i;return Math.round(r);};
 const rank=x=>x.filter(p=>!base.includes(p)).reduce((r,p,k)=>r+c(vars.indexOf(p),k+1),0);
 const tactics=(x,o)=>{const X=new Set(x),O=new Set(o),holes=new Set(),tails=[];let win=false;
  for(const l of lines){if(l.every(p=>X.has(p)))win=true;if(l.some(p=>O.has(p)))continue;const z=l.filter(p=>!X.has(p));if(z.length===1)holes.add(z[0]);if(z.length===2)tails.push(z);}
  let fork=false;for(let a=0;a<tails.length;a++)for(let b=a+1;b<tails.length;b++)if(tails[a].some(p=>tails[b].includes(p)))fork=true;
  return {win,holes:[...holes].sort((a,b)=>a-b),fork};
 };
 let bindings=0,known=0,selectedKnown=0;const all=new Set(),groups={},partial=[],complete=[];
 for(const t of tasks){
  const {index:i,x7:x,reply:q}=t;ok(rank(x)===i&&same(t.before_o6,before),"Actual colex parent");
  const tact=tactics(x,before);ok(!tact.win&&same(tact.holes,[q]),"Unique forced initial reply");
  const o=[...before,q].sort((a,b)=>a-b),entry=seed.entries[String(i)],n=entry.node;
  ok(entry.reply===q&&same(n.x,x)&&same(n.o,o),"Seed actual node");
  const legal=board.filter(p=>!x.includes(p)&&!o.includes(p));ok(legal.length===111,"All111 children");
  const keys=Object.keys(n.book);ok(keys.every(k=>String(Number(k))===k),"Canonical keys");
  ok(same([...keys.map(Number),...n.unknown].sort((a,b)=>a-b),legal),"Exact disjoint child partition");
  (n.unknown.length?partial:complete).push(i);
  for(const xp of legal){
   const xx=[...x,xp].sort((a,b)=>a-b),key=xx.join(",")+"|"+o.join(","),tt=tactics(xx,o);
   ok(!tt.win&&tt.holes.length===0&&!tt.fork,"Every actual H8 is quiet");
   all.add(key);bindings++;
   if(Object.hasOwn(n.book,String(xp))){known++;if(n.unknown.length)selectedKnown++;}
   else {const g=groups[key]||(groups[key]={key,x8:xx,before_o7:o,bindings:[]});g.bindings.push([i,xp]);}
  }
 }
 const unknown=Object.values(groups).sort((a,b)=>a.bindings[0][0]-b.bindings[0][0]||a.bindings[0][1]-b.bindings[0][1]);
 ok(tasks.length===128&&bindings===14208&&all.size===13529&&known===14202&&selectedKnown===660,"Whole independent census");
 ok(same(partial,[2459,2817,2903,2908,6478,6480])&&complete.length===122&&unknown.length===4&&unknown.reduce((s,g)=>s+g.bindings.length,0)===6,"Exact partial subset");
 return {format:"MAIN60-H8-REPAIR-RECOVERY-INDEPENDENT-GEOMETRY-V1",status:"PASS",lines:109,parents:128,bindings,distinct_actual_H8:all.size,all_H8_quiet:true,old_known_bindings:known,old_complete_parents:complete.length,selected_partial_parents:partial,selected_old_siblings:selectedKnown,unknown_bindings:6,unknown_boards:4,targets:unknown,exact_consumer_replacements:3,native_or_certificate_replay:false};
}