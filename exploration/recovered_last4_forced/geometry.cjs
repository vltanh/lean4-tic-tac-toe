'use strict';
function forcedGeometry() {
 const board=Array.from({length:125},(_,i)=>i),coord=p=>[p/25|0,(p/5|0)%5,p%5],lines=[];
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const u=coord(a),v=coord(b),dd=v.map((x,i)=>x-u[i]);if(dd.every(x=>x===-4||x===0||x===4))lines.push(Array.from({length:5},(_,t)=>u.map((x,i)=>x+t*dd[i]/4).reduce((s,x)=>5*s+x,0)));}
 if(lines.length!==109)throw Error("109 lines");
 const comb2=n=>n*(n-1)/2,comb3=n=>n*(n-1)*(n-2)/6;
 function status(x,o){x=new Set(x);o=new Set(o);const holes=new Set(),tails=[];let win=false;
  for(const e of lines){if(e.some(p=>o.has(p)))continue;const mine=e.filter(p=>x.has(p)).length;if(mine===5)win=true;if(mine===4)holes.add(e.find(p=>!x.has(p)));if(mine===3)tails.push(e.filter(p=>!x.has(p)));}
  const fork=tails.some((a,i)=>tails.slice(0,i).some(b=>a.join(",")!==b.join(",")&&a.some(p=>b.includes(p))));
  return {win,holes:[...holes].sort((a,b)=>a-b),fork};
 }
 const frames=[];
 for(const ghost of [41,83]){
  const mate=ghost===41?83:41,base=[0,1,4,ghost].sort((a,b)=>a-b),before=[3,20,33,62,104,mate].sort((a,b)=>a-b),vars=board.filter(p=>!base.includes(p)&&!before.includes(p)),parents=new Map();
  if(vars.length!==115)throw Error("115 variables");
  for(const e of lines){if(e.some(p=>before.includes(p)))continue;const fixed=e.filter(p=>base.includes(p));if(fixed.length>1)throw Error("live base incidence");
   if(fixed.length!==1)continue;const free=e.filter(p=>!base.includes(p));
   for(const hole of free){const extra=free.filter(p=>p!==hole),ranks=extra.map(p=>vars.indexOf(p)).sort((a,b)=>a-b),index=ranks[0]+comb2(ranks[1])+comb3(ranks[2]),x=[...base,...extra].sort((a,b)=>a-b),s=status(x,before);
    if(s.win||s.holes.length!==1||s.holes[0]!==hole)throw Error("exact forced parent");
    if(parents.has(index)&&parents.get(index).hole!==hole)throw Error("duplicate forced hole");
    parents.set(index,{index,hole,x7:x,o7:[...before,hole].sort((a,b)=>a-b)});
   }
  }
  if(parents.size!==56)throw Error("56 forced parents");
  let h8Fours=0,h8Forks=0;
  const rows=[...parents.values()].sort((a,b)=>a.index-b.index);
  for(const r of rows){const child=board.filter(p=>!r.x7.includes(p)&&!r.o7.includes(p));if(child.length!==111)throw Error("111 children");r.child_fours=[];r.child_forks=[];
   for(const p of child){const s=status([...r.x7,p],r.o7);if(s.win||s.holes.length>1)throw Error("unsafe H8");if(s.holes.length){r.child_fours.push([p,s.holes[0]]);h8Fours++;}if(s.fork){r.child_forks.push(p);h8Forks++;}}
   r.children=111;
  }
  frames.push({ghost,base,before_o6:before,variables:115,raw_h7:246905,forced_h7:56,required_h8:6216,h8_single_fours:h8Fours,h8_forks:h8Forks,groups:new Set(rows.map(r=>r.hole)).size,parents:rows});
 }
 return {format:"LAST4-FORCED-RECOVERY-GEOMETRY-V1",line_count:109,frames,total_parents:112,total_h8:12432,total_groups:frames.reduce((s,f)=>s+f.groups,0)};
}
if(typeof module!=="undefined"){module.exports={forcedGeometry};if(require.main===module)process.stdout.write(JSON.stringify(forcedGeometry(),null,2)+"\n");}
