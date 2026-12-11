"use strict";
function assert(x,m){if(!x)throw Error(m||"assertion");}
const B=Array.from({length:125},(_,i)=>i);
const lines=[];
for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz];if(!d.some(Boolean)||d.find(Boolean)!==1)continue;
 const a=[x,y,z];if(!a.every((u,j)=>u+4*d[j]>=0&&u+4*d[j]<5))continue;
 lines.push(Array.from({length:5},(_,k)=>25*(x+k*dx)+5*(y+k*dy)+z+k*dz));
}
assert(lines.length===109);
function status(x,o){
 const X=new Set(x),O=new Set(o),tails=[],holes=new Set;let maximum=0,win=false;
 for(const e of lines){if(e.some(p=>O.has(p)))continue;const n=e.filter(p=>X.has(p)).length;
  maximum=Math.max(maximum,n);if(n===5)win=true;
  if(n===4)holes.add(e.find(p=>!X.has(p)));
  if(n===3)tails.push(e.filter(p=>!X.has(p)));
 }
 let fork=false;for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++)
 if(tails[i].some(p=>tails[j].includes(p)))fork=true;
 return {win,holes:[...holes].sort((a,b)=>a-b),fork,maximum};
}
function capacity(o,axis){
 const O=new Set(o),coord=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],other=[0,1,2].filter(a=>a!==axis);
 const live=lines.filter(e=>!e.some(p=>O.has(p)));let answer=0,cross=0;
 for(const e of live)if(new Set(e.map(p=>coord(p)[axis])).size!==1)cross++;
 for(let t=0;t<5;t++){
  const rows=new Set,cols=new Set;
  for(const e of live){const c=e.map(coord);if(!c.every(p=>p[axis]===t))continue;
   if(new Set(c.map(p=>p[other[0]])).size===1)rows.add(c[0][other[0]]);
   else if(new Set(c.map(p=>p[other[1]])).size===1)cols.add(c[0][other[1]]);
  }
  const r=rows.size,c=cols.size;let bound=Math.max(3*Math.min(r,c),2*Math.max(r,c));
  if(Math.min(r,c)===3&&Math.max(r,c)===4)bound=Math.max(bound,10);
  if(!o.some(p=>coord(p)[axis]===t))bound=Math.max(bound,16);
  answer+=bound;
 }
 return answer+2*cross;
}
function run(){
 const frames=[];
 for(const ghost of [63,123]){
  const mate=ghost===63?123:63;
  const base=[0,1,4,104,ghost].sort((a,b)=>a-b),before=[3,20,33,62,93,mate].sort((a,b)=>a-b);
  const variables=B.filter(p=>!base.includes(p)&&!before.includes(p));
  assert(variables.length===114);const counts={roots:0,quiet:0,fours:0,wins:0,forks:0,multiple_holes:0},forced=[];
  let bindings=0;
  for(const p of variables){const s=status([...base,p],before);assert(!s.win&&!s.holes.length&&!s.fork);bindings+=variables.length-1;}
  for(let j=1;j<variables.length;j++)for(let i=0;i<j;i++){
   const index=i+j*(j-1)/2,x=[...base,variables[i],variables[j]].sort((a,b)=>a-b),s=status(x,before);
   counts.roots++;counts.wins+=+s.win;counts.forks+=+(!s.holes.length&&s.fork);counts.multiple_holes+=+(s.holes.length>1);
   assert(!s.win&&!s.fork&&s.holes.length<=1);
   if(s.holes.length){counts.fours++;const q=s.holes[0],o=[...before,q].sort((a,b)=>a-b);
    const child=B.filter(p=>!x.includes(p)&&!o.includes(p));assert(child.length===111);
    const stats={quiet:0,fours:0,forks:0,wins:0,multiple_holes:0,maximum:0};
    for(const p of child){const t=status([...x,p],o);stats.wins+=+t.win;stats.fours+=+(t.holes.length>0);
     stats.forks+=+(!t.holes.length&&t.fork);stats.multiple_holes+=+(t.holes.length>1);stats.quiet+=+(!t.win&&!t.holes.length&&!t.fork);stats.maximum=Math.max(stats.maximum,t.maximum);
    }
    assert(!stats.wins&&!stats.multiple_holes);
    forced.push({index,x7:x,reply7:q,o7:o,elementary_H7_bounds:[0,1,2].map(a=>capacity(o,a)),free_after_O7:111,
     H8_children:111,H8_geometry:stats});
   }else counts.quiet++;
  }
  assert(counts.roots===6441&&counts.quiet===6435&&counts.fours===6&&bindings===12882);
  assert(forced.filter(r=>Math.min(...r.elementary_H7_bounds)>111).length===1);
  assert(forced.find(r=>r.reply7===78).elementary_H7_bounds.every(n=>n>111));
  frames.push({ghost,base_x:base,before_o6:before,variables,counts,H6_roots:114,ordered_H6_H7_bindings:bindings,forced});
 }
 return {format:"LAST4-EARLY104-GEOMETRY-V1",complete_source:false,source_certificates_proved:false,lines:109,
   contract:"H6 dispatch remaining2; each H7 chooses actual O7 and a pure policy or a complete111-response pure H8 book. Virtual OWIN is not terminal.",
   frames};
}
const api={run,status,capacity,lines};if(typeof module!=="undefined")module.exports=api;return api;
