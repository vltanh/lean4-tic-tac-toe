function force30H8Counter32CapacityCensus(table) {
 const BASE=[0,1,34,60,90,120], BEFORE=[4,30,31,32,33,62,91], coords=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5], lines=[];
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
  const ca=coords(a),cb=coords(b),d=cb.map((v,i)=>(v-ca[i])/4);
  if(d.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;
  lines.push(Array.from({length:5},(_,k)=>25*(ca[0]+k*d[0])+5*(ca[1]+k*d[1])+ca[2]+k*d[2]));
 }
 if(lines.length!==109||table.length!==4096)throw Error("fixed geometry");
 const targets=[];
 for(let r=0;r<5;r++)targets.push(Array.from({length:5},(_,c)=>1<<(5*r+c)).reduce((a,b)=>a|b,0));
 for(let c=0;c<5;c++)targets.push(Array.from({length:5},(_,r)=>1<<(5*r+c)).reduce((a,b)=>a|b,0));
 targets.push(Array.from({length:5},(_,i)=>1<<(6*i)).reduce((a,b)=>a|b,0),Array.from({length:5},(_,i)=>1<<(4+4*i)).reduce((a,b)=>a|b,0));
 function disjoint(live){let best=0;function visit(i,used,n){if(n+live.length-i<=best)return;if(i===live.length){best=n;return;}visit(i+1,used,n);if(!(used&live[i]))visit(i+1,used|live[i],n+1);}visit(0,0,0);return best;}
 const out=[];
 for(let q=0;q<125;q++){
  if(BASE.includes(q)||BEFORE.includes(q))continue;
  const o=[...BEFORE,q],axes=[];
  for(let axis=0;axis<3;axis++){
   const other=[0,1,2].filter(i=>i!==axis),blocked=[0,0,0,0,0];
   for(const p of o){const c=coords(p),r=c[other[0]],s=c[other[1]];blocked[c[axis]]|=(1<<r)|(1<<(5+s))|(r===s?1<<10:0)|(r+s===4?1<<11:0);}
   const template=blocked.map(b=>table[b]),disjointBounds=blocked.map(b=>2*disjoint(targets.filter((_,i)=>!(b&(1<<i))))),local=template.map((v,i)=>Math.max(v,disjointBounds[i]));
   const crossing=lines.filter(e=>!e.some(p=>o.includes(p))&&new Set(e.map(p=>coords(p)[axis])).size>1).length;
   const total=local.reduce((a,b)=>a+b,0)+2*crossing;
   axes.push({axis,blocked,template_bounds:template,disjoint_bounds:disjointBounds,local_bounds:local,crossing,total});
  }
  out.push({reply:q,axes,allowed_axes:axes.filter(a=>a.total<=109).map(a=>a.axis),min_total:Math.min(...axes.map(a=>a.total))});
 }
 if(out.length!==112)throw Error("replies");
 return {format:"FORCE30-H8-COUNTER-CAPACITY-CENSUS-V1",candidate_only:true,complete_source:false,base_x:BASE,before_o8:BEFORE,raw_x8:6216,available_free_cells:109,winning_lines:109,replies:out,allowed_reply_count:out.filter(r=>r.allowed_axes.length).length,excluded_reply_count:out.filter(r=>!r.allowed_axes.length).length,ranking:out.filter(r=>r.allowed_axes.length).sort((a,b)=>a.min_total-b.min_total||a.reply-b.reply).map(r=>({reply:r.reply,minimum:r.min_total,totals:r.axes.map(a=>a.total),axes:r.allowed_axes})),semantics:"Bounds apply to flat five-plane support and disjoint crossing-pair certificates only. A passing bound is not a certificate, and an excluded reply does not exclude finite/adaptive ordinary defender strategies."};
}

function force30H8Counter34CapacityCensus(table) {
 const BASE=[0,1,32,60,90,120], BEFORE=[4,30,31,33,34,62,91], coords=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5], lines=[];
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
  const ca=coords(a),cb=coords(b),d=cb.map((v,i)=>(v-ca[i])/4);
  if(d.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;
  lines.push(Array.from({length:5},(_,k)=>25*(ca[0]+k*d[0])+5*(ca[1]+k*d[1])+ca[2]+k*d[2]));
 }
 if(lines.length!==109||table.length!==4096)throw Error("fixed geometry");
 const targets=[];
 for(let r=0;r<5;r++)targets.push(Array.from({length:5},(_,c)=>1<<(5*r+c)).reduce((a,b)=>a|b,0));
 for(let c=0;c<5;c++)targets.push(Array.from({length:5},(_,r)=>1<<(5*r+c)).reduce((a,b)=>a|b,0));
 targets.push(Array.from({length:5},(_,i)=>1<<(6*i)).reduce((a,b)=>a|b,0),Array.from({length:5},(_,i)=>1<<(4+4*i)).reduce((a,b)=>a|b,0));
 function disjoint(live){let best=0;function visit(i,used,n){if(n+live.length-i<=best)return;if(i===live.length){best=n;return;}visit(i+1,used,n);if(!(used&live[i]))visit(i+1,used|live[i],n+1);}visit(0,0,0);return best;}
 const out=[];
 for(let q=0;q<125;q++){
  if(BASE.includes(q)||BEFORE.includes(q))continue;
  const o=[...BEFORE,q],axes=[];
  for(let axis=0;axis<3;axis++){
   const other=[0,1,2].filter(i=>i!==axis),blocked=[0,0,0,0,0];
   for(const p of o){const c=coords(p),r=c[other[0]],s=c[other[1]];blocked[c[axis]]|=(1<<r)|(1<<(5+s))|(r===s?1<<10:0)|(r+s===4?1<<11:0);}
   const template=blocked.map(b=>table[b]),disjointBounds=blocked.map(b=>2*disjoint(targets.filter((_,i)=>!(b&(1<<i))))),local=template.map((v,i)=>Math.max(v,disjointBounds[i]));
   const crossing=lines.filter(e=>!e.some(p=>o.includes(p))&&new Set(e.map(p=>coords(p)[axis])).size>1).length;
   const total=local.reduce((a,b)=>a+b,0)+2*crossing;
   axes.push({axis,blocked,template_bounds:template,disjoint_bounds:disjointBounds,local_bounds:local,crossing,total});
  }
  out.push({reply:q,axes,allowed_axes:axes.filter(a=>a.total<=109).map(a=>a.axis),min_total:Math.min(...axes.map(a=>a.total))});
 }
 if(out.length!==112)throw Error("replies");
 return {format:"FORCE30-H8-COUNTER-CAPACITY-CENSUS-V1",candidate_only:true,complete_source:false,base_x:BASE,before_o8:BEFORE,raw_x8:6216,available_free_cells:109,winning_lines:109,replies:out,allowed_reply_count:out.filter(r=>r.allowed_axes.length).length,excluded_reply_count:out.filter(r=>!r.allowed_axes.length).length,ranking:out.filter(r=>r.allowed_axes.length).sort((a,b)=>a.min_total-b.min_total||a.reply-b.reply).map(r=>({reply:r.reply,minimum:r.min_total,totals:r.axes.map(a=>a.total),axes:r.allowed_axes})),semantics:"Bounds apply to flat five-plane support and disjoint crossing-pair certificates only. A passing bound is not a certificate, and an excluded reply does not exclude finite/adaptive ordinary defender strategies."};
}
