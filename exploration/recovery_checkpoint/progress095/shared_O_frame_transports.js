function scanOFrameTransports(){
 const perm=a=>a.length?a.flatMap((x,i)=>perm(a.filter((_,j)=>j!==i)).map(b=>[x,...b])):[[]],xyz=q=>[Math.floor(q/25),Math.floor(q/5)%5,q%5],enc=a=>25*a[0]+5*a[1]+a[2],key=a=>[...a].sort((x,y)=>x-y).join(",");
 const ps=perm([0,1,2,3,4]).filter(p=>p.every((v,i)=>p[4-i]===4-v)),maps=new Map(),lines=new Set();
 for(let q=0;q<125;q++)for(const a of [-1,0,1])for(const b of [-1,0,1])for(const c of [-1,0,1]){const d=[a,b,c],p=xyz(q);if(!d.some(Boolean)||!p.every((v,i)=>v+4*d[i]>=0&&v+4*d[i]<5))continue;lines.add(key(Array.from({length:5},(_,t)=>enc(p.map((v,i)=>v+t*d[i])))));}
 for(const p of ps)for(const a of perm([0,1,2]))for(let s=0;s<8;s++){const m=Array.from({length:125},(_,q)=>enc(a.map((k,j)=>(s>>j)&1?4-p[xyz(q)[k]]:p[xyz(q)[k]])));const k=m.join(",");if(!maps.has(k))maps.set(k,{p,axes:a,flips:s,map:m});}
 if(maps.size!==192||lines.size!==109)throw Error("geometry");for(const {map:m}of maps.values())for(const l of lines)if(!lines.has(key(l.split(",").map(Number).map(q=>m[q]))))throw Error("line");
 const frames={main60:{x:[0,1,120],o:[4,31,33,60,62,91]},main24:{x:[1,91,93],o:[0,24,31,33,62,124]},main33:{x:[1,33,93],o:[0,4,31,62,63,124]}},result={};
 for(const[sn,s]of Object.entries(frames))for(const[tn,t]of Object.entries(frames)){
  const hist={},matches=[];
  for(const m of maps.values()){const o=s.o.map(q=>m.map[q]),x=s.x.map(q=>m.map[q]),overlap=o.filter(q=>t.o.includes(q)).length;hist[overlap]=(hist[overlap]||0)+1;
   if(overlap>=5){const union=[...new Set([...o,...t.o])].sort((a,b)=>a-b),requiredX=[...new Set([...x,...t.x])].sort((a,b)=>a-b);matches.push({p:m.p,axes:m.axes,flips:m.flips,O6_overlap:overlap,source_BASE_image:x.sort((a,b)=>a-b),target_BASE:t.x,source_O6_image:o.sort((a,b)=>a-b),actual_O7_if_exchange:o.filter(q=>!t.o.includes(q)),source_added_O7_image_if_exchange:t.o.filter(q=>!o.includes(q)),source_BASE_union_target:requiredX,BASE_union_compatible_with_final_O:requiredX.every(q=>!union.includes(q))});}}
  result[sn+"->"+tn]={overlap_histogram:hist,exact_O6_matches:matches.filter(m=>m.O6_overlap===6),one_O_exchange_matches:matches.filter(m=>m.O6_overlap===5)};
 }
 return{format:"SHARED-FRAME-O-ONLY-TRANSPORT-SCREEN-V1",motions:192,lines:109,frames,result,allocation_proposals_only:true,no_actual_certificate_or_coverage_replay:true,no_source_or_opening_claim:true};
}
