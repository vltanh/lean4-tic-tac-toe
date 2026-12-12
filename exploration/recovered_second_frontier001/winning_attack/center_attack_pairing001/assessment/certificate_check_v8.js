(function checkSampledPairings(archive,sha256,utf8){
 "use strict";
 const ok=(v,m)=>{if(!v)throw Error(m);};
 const board=125,lines=[];
 for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){
  const d=[a,b,c];if(d.find(v=>v!==0)!==1)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
   const start=[x,y,z];if(start.some((p,j)=>p+4*d[j]<0||p+4*d[j]>4))continue;
   lines.push(Array.from({length:5},(_,k)=>25*(x+k*a)+5*(y+k*b)+z+k*c));
  }
 }
 lines.sort((x,y)=>{for(let i=0;i<5;i++)if(x[i]!==y[i])return x[i]-y[i];return 0;});
 ok(lines.length===109&&new Set(lines.map(JSON.stringify)).size===109,"lines");
 ok(archive.format==="CENTER-X-PAIRING-V8-CERTIFICATES-V1","archive format");
 let checked=0,pairs=0;const boards=new Set(),hist={};
 for(const[id,w]of Object.entries(archive.certificates)){
  ok(sha256(utf8(JSON.stringify(w)))===id,"witness hash");
  ok(Object.keys(w).sort().join(",")==="o,pairs,x","witness fields");
  const x=new Set(w.x),o=new Set(w.o);
  ok(x.size===w.x.length&&o.size===w.o.length&&x.size===o.size,"counts");
  ok([...x,...o].every(p=>Number.isInteger(p)&&p>=0&&p<board),"cells");
  ok([...x].every(p=>!o.has(p)),"disjoint");
  ok(lines.every(l=>!l.every(p=>x.has(p))&&!l.every(p=>o.has(p))),"ordinary terminal");
  const live=new Set(lines.map((l,i)=>i).filter(i=>lines[i].every(p=>!o.has(p))));
  ok(Array.isArray(w.pairs)&&w.pairs.length===live.size,"line cover");
  const used=new Set(),seen=new Set();
  for(const item of w.pairs){
   ok(Object.keys(item).sort().join(",")==="line,pair","pair fields");
   ok(Number.isInteger(item.line)&&live.has(item.line)&&!seen.has(item.line),"line id");
   ok(Array.isArray(item.pair)&&item.pair.length===2&&item.pair[0]<item.pair[1],"pair");
   for(const p of item.pair){ok(Number.isInteger(p)&&lines[item.line].includes(p)&&!x.has(p)&&!o.has(p)&&!used.has(p),"free distinct pair");used.add(p);}
   seen.add(item.line);
  }
  ok(seen.size===live.size,"all live lines");
  boards.add(JSON.stringify([w.x,w.o]));checked++;pairs+=w.pairs.length;hist[x.size]=(hist[x.size]||0)+1;
 }
 return{format:"CENTER-X-PAIRING-V8-ARCHIVE-CHECK-V1",checked_certificates:checked,distinct_boards:boards.size,checked_pairs:pairs,by_x_count:hist,all_ordinary_actual_boards:true,all_pairs_free_disjoint_and_covering:true,opening_value_claimed:false,python_or_lean_execution:false};
})
