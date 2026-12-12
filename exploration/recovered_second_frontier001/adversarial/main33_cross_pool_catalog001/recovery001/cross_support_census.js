(function censusMain33Transport(rows,remaining,intersection,xy,motions,codec){
 const need=(v,m)=>{if(!v)throw Error(m);},B=[0,1,120],O=[4,31,33,60,62,91],sourceO=[0,4,31,62,63,124],I=new Set(intersection);
 const coords=Array.from({length:125},(_,p)=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]);
 const mask=ps=>{const w=new Uint32Array(4);for(const p of ps)w[p>>>5]|=(1<<(p&31));return w;};
 const bw=mask(B),targets=remaining.map(index=>{const cl=xy.classification(index);return{index,kind:cl.kind,x:xy.decodeIndex(index),allowed:cl.allowed,holes:cl.holes};}),targetsW=targets.map(t=>mask(t.x)),lines=new Set();
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const A=coords[a],Z=coords[b],ds=Z.map((x,k)=>(x-A[k])/4);if(!ds.every(x=>Number.isInteger(x)&&Math.abs(x)<=1))continue;const l=Array.from({length:5},(_,k)=>25*(A[0]+k*ds[0])+5*(A[1]+k*ds[1])+A[2]+k*ds[2]).sort((a,b)=>a-b);lines.add(l.join(","));}
 need(lines.size===109&&rows.length===26020&&remaining.length===9085,"Input scope");
 const domains=Array.from({length:3},(_,axis)=>Array.from({length:5},(_,plane)=>Array.from({length:25},(_,bit)=>{const q=[],others=[0,1,2].filter(k=>k!==axis);q[axis]=plane;q[others[0]]=Math.floor(bit/5);q[others[1]]=bit%5;return 25*q[0]+5*q[1]+q[2];})));
 const hits=targets.map(()=>[]),results=[],useful=[];
 for(let mi=0;mi<motions.length;mi++){
  const m=motions[mi],mapping=coords.map(v=>{const z=m.axes.map(k=>m.p[v[k]]);for(let k=0;k<3;k++)if(m.flips&(1<<k))z[k]=4-z[k];return 25*z[0]+5*z[1]+z[2];});
  need(new Set(mapping).size===125,"Motion bijection");for(const l of lines)need(lines.has(l.split(",").map(Number).map(p=>mapping[p]).sort((a,b)=>a-b).join(",")),"Motion lines");
  const imageO=sourceO.map(p=>mapping[p]).sort((a,b)=>a-b);need(imageO.filter(p=>O.includes(p)).length>=5,"O frame overlap");
  let sameFinal=0,baseCompatible=0,usefulRows=0,pairHits=0;
  for(let ri=0;ri<rows.length;ri++){
   const row=rows[ri],oo=row[0].map(p=>mapping[p]).sort((a,b)=>a-b);if(!O.every(p=>oo.includes(p)))continue;
   const extras=oo.filter(p=>!O.includes(p));need(extras.length===1,"Final O7");sameFinal++;
   const q=extras[0],w=mask(oo);
   for(let plane=0;plane<5;plane++)for(let bit=0;bit<25;bit++)if(row[2][plane]&(1<<bit)){const p=mapping[domains[row[1]][plane][bit]];w[p>>>5]|=1<<(p&31);}
   if((w[0]&bw[0])||(w[1]&bw[1])||(w[2]&bw[2])||(w[3]&bw[3]))continue;baseCompatible++;
   let count=0;
   for(let ti=0;ti<targets.length;ti++){
    const t=targets[ti],tw=targetsW[ti];if((w[0]&tw[0])||(w[1]&tw[1])||(w[2]&tw[2])||(w[3]&tw[3]))continue;
    if(t.kind===2&&!t.holes.includes(q))continue;if(t.kind===3&&!t.allowed.includes(q))continue;
    need(t.kind===0||t.kind===2||t.kind===3,"Required zero classification");count++;if(hits[ti].length<4)hits[ti].push([mi,ri,q]);
   }
   if(count){usefulRows++;pairHits+=count;useful.push([mi,ri,q,count]);}
  }
  results.push({motion:mi,description:m,rows:26020,correct_final_O7:sameFinal,target_fixed_X_compatible:baseCompatible,useful_rows:usefulRows,position_row_pairs:pairHits});
 }
 const groups={current:{total:0,quiet:0,four:0,fork:0},intersection:{total:0,quiet:0,four:0,fork:0}},unmatched={current:[],intersection:[]},bindings=[];
 for(let ti=0;ti<targets.length;ti++){const t=targets[ti],type={0:"quiet",2:"four",3:"fork"}[t.kind];if(hits[ti].length){groups.current.total++;groups.current[type]++;if(I.has(t.index)){groups.intersection.total++;groups.intersection[type]++;}bindings.push([t.index,t.kind,hits[ti]]);}else{unmatched.current.push(t.index);if(I.has(t.index))unmatched.intersection.push(t.index);}}
 return{format:"MAIN33-TO-MAIN60-SUPPORT-AVOIDANCE-CENSUS-V1",candidate_only:true,complete_source:false,source_rows:26020,current_targets:9085,intersection_targets:7087,independent_lines:109,motions:results,potential_matches:groups,unmatched,bindings,useful_donors:useful,bindings_sha256:codec.sha256Bytes(codec.utf8Bytes(JSON.stringify(bindings)+"\n")),actual_certificate_or_native_check:false,new_coverage_claim:false,scope:"Only final O-set equality, allocation-support avoidance and immediate legal defensive-reply conditions are checked. Every proposed target still requires the unchanged actual certificate checker and fresh native reconstruction."};
})
