function(targets,candidate) {
 const A=(v,m)=>{if(!v)throw Error(m)}, seq=n=>Array.from({length:n},(_,i)=>i);
 const B=[0,1,120],O=[4,31,33,60,62,91],V=seq(125).filter(p=>!B.includes(p)&&!O.includes(p));
 const choose=(n,k)=>{if(n<k)return 0;let s=1;for(let j=1;j<=k;j++)s=s*(n-k+j)/j;return Math.round(s)};
 const rank=x=>x.filter(p=>!B.includes(p)).map(p=>V.indexOf(p)).reduce((s,p,j)=>s+choose(p,j+1),0);
 const lines=[];for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  const d=[dx,dy,dz];if(!d.some(Boolean)||d.find(Boolean)<0)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
   const p=[x,y,z];if(!p.every((a,j)=>a+4*d[j]>=0&&a+4*d[j]<5))continue;
   lines.push(seq(5).map(i=>25*(x+i*dx)+5*(y+i*dy)+z+i*dz));
  }
 }A(lines.length===109,"lines");
 const tactical=(x,o)=>{const xs=new Set(x),os=new Set(o),tails=[],holes=new Set();let win=false;
  for(const l of lines){if(l.every(p=>xs.has(p)))win=true;if(l.some(p=>os.has(p)))continue;
   const free=l.filter(p=>!xs.has(p));if(free.length===1)holes.add(free[0]);if(free.length===2)tails.push(free);
  }let fork=false;for(let i=0;i<tails.length;i++)for(let j=i+1;j<tails.length;j++)if(tails[i].some(p=>tails[j].includes(p)))fork=true;
  return{win,holes:[...holes].sort((a,b)=>a-b),fork};
 };
 const flat=c=>Array.isArray(c)&&c.length===2&&Number.isInteger(c[0])&&c[0]>=0&&c[0]<3&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(n=>Number.isInteger(n)&&n>=0&&n<2**25);
 let known=0,all=new Set(),missing=new Map(),partial=[],complete=[],quiet=0,siblings=0;
 const parents=[2459,2817,2903,2908,6478,6480];
 for(const t of targets.targets){
  A(rank(t.x7)===t.index,"rank");A(JSON.stringify(t.before_o6)===JSON.stringify(O),"before");const z=tactical(t.x7,O);
  A(!z.win&&z.holes.length===1&&z.holes[0]===t.reply,"forced");
  const o=[...O,t.reply].sort((a,b)=>a-b),node=candidate.entries[t.index].node;
  A(JSON.stringify(node.x)===JSON.stringify(t.x7)&&JSON.stringify(node.o)===JSON.stringify(o),"board");
  const legal=seq(125).filter(p=>!t.x7.includes(p)&&!o.includes(p));A(legal.length===111,"legal");
  (node.unknown.length?partial:complete).push(t.index);
  for(const p of legal){const x=[...t.x7,p].sort((a,b)=>a-b),key=x.join(",")+"|"+o.join(","),v=node.book[p],tac=tactical(x,o);
   A(!tac.win&&!tac.holes.length&&!tac.fork,"quiet");quiet++;all.add(key);
   if(v!==undefined){A(Array.isArray(v)&&v.length===2&&Number.isInteger(v[0])&&!x.includes(v[0])&&!o.includes(v[0])&&flat(v[1]),"old shape");known++;if(parents.includes(t.index))siblings++;}
   else{A(node.unknown.includes(p),"missing");if(!missing.has(key))missing.set(key,{x8:x,before_o7:o,bindings:[]});missing.get(key).bindings.push([t.index,p]);}
  }A(Object.keys(node.book).length+node.unknown.length===111,"partition");
 }
 A(JSON.stringify(partial)===JSON.stringify(parents),"repair parents");
 const groups=[...missing.entries()].map(([key,v])=>({key,...v}));
 A(known===14202&&quiet===14208&&all.size===13529&&groups.length===4&&groups.reduce((s,g)=>s+g.bindings.length,0)===6&&siblings===660,"counts");
 return{format:"MAIN60-BATCH0-REPAIR-INDEPENDENT-GEOMETRY-V1",lines:lines.length,parents:targets.targets.length,H8_bindings:quiet,distinct_actual_H8:all.size,preserved_payloads:known,selected_siblings:siblings,complete_seed:complete.length,partial_parents:partial,missing_boards:groups.length,missing_aliases:6,all_H8_quiet:true,groups,certificate_replay:false};
}
