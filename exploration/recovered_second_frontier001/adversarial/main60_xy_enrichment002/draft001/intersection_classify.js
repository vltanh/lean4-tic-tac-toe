(function classifyXYIntersection(censusRaw, codec) {
  "use strict";
  const fail=m=>{throw new Error(m)}, must=(v,m)=>{if(!v)fail(m)};
  const bytes=codec.utf8Bytes(censusRaw),input={
    git_blob:"661d6fe53bf399aa25434137e8b70b4258c1bb0e",
    bytes:1403620,
    sha256:"91a84d8329758ae1339c8867155d1bebf660ca5a4ef50d0ffbed928c8b322c0a"
  };
  must(bytes.length===input.bytes&&codec.sha256Bytes(bytes)===input.sha256,"Exact census input");
  const c=JSON.parse(censusRaw),B=[0,1,120],O=[4,31,33,60,62,91],base=new Set(B),before=new Set(O);
  const V=Array.from({length:125},(_,i)=>i).filter(i=>!base.has(i)&&!before.has(i));
  const rank=new Map(V.map((p,i)=>[p,i])),lineMap=new Map();
  const choose=(n,k)=>{
    if(n<k)return 0;
    let v=1;for(let j=1;j<=k;j++)v=v*(n-k+j)/j;
    must(Number.isSafeInteger(Math.round(v)),"Choose range");return Math.round(v);
  };
  const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;
  const idx=x=>{
    const e=x.filter(p=>!base.has(p)).sort((a,b)=>a-b);
    must(x.length===7&&new Set(x).size===7&&B.every(p=>x.includes(p))&&x.every(p=>!before.has(p)),"X7 domain");
    must(e.length===4&&e.every(p=>rank.has(p)),"Variable domain");
    return e.reduce((n,p,j)=>n+choose(rank.get(p),j+1),0);
  };
  const decode=n=>{
    must(Number.isInteger(n)&&n>=0&&n<7160245,"Index range");
    const original=n,x=B.slice();let maximum=115;
    for(let k=4;k>=1;k--){
      while(choose(maximum,k)>n)maximum--;
      must(maximum>=k-1,"Colex digit");
      x.push(V[maximum]);n-=choose(maximum,k);maximum--;
    }
    x.sort((a,b)=>a-b);must(n===0&&idx(x)===original,"Colex inversion");return x;
  };
  // Enumerate endpoints independently of the production domains module.
  for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
    const A=[Math.floor(a/25),Math.floor(a/5)%5,a%5],Z=[Math.floor(b/25),Math.floor(b/5)%5,b%5];
    const d=Z.map((v,k)=>(v-A[k])/4);
    if(!d.every(v=>Number.isInteger(v)&&Math.abs(v)<=1)||d.every(v=>v===0))continue;
    const line=Array.from({length:5},(_,t)=>25*(A[0]+t*d[0])+5*(A[1]+t*d[1])+A[2]+t*d[2]).sort((a,b)=>a-b);
    lineMap.set(line.join(","),line);
  }
  must(lineMap.size===109,"109 independent lines");
  const lines=[...lineMap.values()],live=lines.filter(e=>!e.some(p=>before.has(p)));
  must(lines.every(e=>lineMap.has(e.map(xy).sort((a,b)=>a-b).join(","))),"XY preserves lines");
  must([...B,...O].every(p=>xy(p)===p),"Pointwise fixed frame");
  function classify(x){
    const owned=new Set(x),tails=[],holes=[];
    for(const e of live){
      const missing=e.filter(p=>!owned.has(p));
      if(!missing.length)return {flag:1,holes:[],allowed:[]};
      if(missing.length===1)holes.push(missing[0]);
      if(missing.length===2)tails.push(missing);
    }
    const hs=[...new Set(holes)].sort((a,b)=>a-b);must(hs.length<=1,"No double-four");
    if(hs.length)return {flag:2,holes:hs,allowed:hs};
    let allowed=Array.from({length:125},(_,i)=>i).filter(p=>!owned.has(p)&&!before.has(p)),fork=false;
    for(let a=0;a<tails.length;a++)for(let b=0;b<a;b++){
      const u=tails[a],v=tails[b];
      if(u.join(",")===v.join(",")||!u.some(p=>v.includes(p)))continue;
      fork=true;allowed=allowed.filter(p=>u.includes(p)||v.includes(p));
    }
    must(!fork||allowed.length>0,"Nonempty fork-safe reply intersection");
    return {flag:fork?3:0,holes:[],allowed:fork?allowed:[]};
  }
  must(c.format==="MAIN60-XY-FRESH-CENSUS-V1"&&c.candidate_only===true&&c.complete_source===false,"Census type/scope");
  must(c.baseline_originals===35137&&c.baseline_covered===7111252&&c.baseline_retained===34942,"Original census baseline");
  must(Array.isArray(c.zeros)&&c.zeros.length===48982&&Array.isArray(c.intersection)&&c.intersection.length===7087,"Census sizes");
  const zeros=new Set(c.zeros.map(z=>z[0]));must(zeros.size===48982,"Unique old zeros");
  let previous=-1;
  for(const z of c.zeros){
    must(Array.isArray(z)&&z.length===3&&z.every(Number.isInteger),"Zero row shape");
    const [i,j,token]=z;must(i>previous&&j>=0&&j<7160245&&token>=0&&token<=34942,"Sorted zero/tokens");previous=i;
    must(idx(decode(i).map(xy))===j,"Independent XY colex");
    must((token===0)===zeros.has(j),"Donor token/zero partition");
  }
  const intersection=c.zeros.filter(z=>zeros.has(z[1])).map(z=>z[0]);
  must(JSON.stringify(intersection)===JSON.stringify(c.intersection),"Exact U intersect XY(U)");
  const counts={0:0,1:0,2:0,3:0},forks=[],holeCounts={},rows=[];
  for(const i of intersection){
    const x=decode(i),k=classify(x),j=idx(x.map(xy));
    counts[k.flag]++;rows.push([i,k.flag,k.holes,k.allowed]);
    must(zeros.has(j)&&intersection.includes(j),"Intersection symmetry");
    if(k.flag===2)holeCounts[k.holes[0]]=(holeCounts[k.holes[0]]||0)+1;
    if(k.flag===3)forks.push({index:i,x7:x,before_o6:O,mirror_index:j,admissible_initial_o7:k.allowed});
  }
  must(counts[0]===3962&&counts[1]===0&&counts[2]===3121&&counts[3]===4,"Exact tactical counts");
  return {
    format:"MAIN60-XY-INTERSECTION-INDEPENDENT-TACTICS-V1",candidate_only:true,complete_source:false,
    input_census:input,source_run:49012155102,source_job:150753762903,
    original_source_run_conclusion:"failure",original_fresh_final_reconstruction_passed:false,
    base_x:B,before_o6:O,independent_lines:109,raw_colex_states:7160245,
    exact_old_zero_count:48982,exact_intersection_count:7087,classification_by_flag:counts,
    classification_rows_sha256:codec.sha256Bytes(codec.utf8Bytes(JSON.stringify(rows)+"\n")),
    single_four_hole_counts:holeCounts,fork_roots:forks,
    original_census_authority_only:true,saved_selector_loaded:false,
    fresh_coverage_inferred:false,certificate_or_native_replay:false,
    scope:"Classifies the already authenticated old census intersection. It does not validate any newly claimed coverage or complete a source/opening."
  };
})
