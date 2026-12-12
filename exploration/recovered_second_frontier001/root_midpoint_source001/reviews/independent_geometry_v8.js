function midpointIndependentCensus(){
  const coords=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5];
  const lines=[];
  for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){
    const p=coords(a),q=coords(z),ds=q.map((v,j)=>v-p[j]);
    if(!ds.every(v=>v===0||v===4||v===-4))continue;
    const line=Array.from({length:5},(_,k)=>25*(p[0]+k*ds[0]/4)+5*(p[1]+k*ds[1]/4)+p[2]+k*ds[2]/4);
    lines.push(line.sort((x,y)=>x-y));
  }
  if(lines.length!==109||new Set(lines.map(JSON.stringify)).size!==109)throw Error("lines");
  const B=[1,33,63,93],O=[0,3,24,31,62,124],base=new Set(B),before=new Set(O);
  const V=Array.from({length:125},(_,p)=>p).filter(p=>!base.has(p)&&!before.has(p));
  const bm=p=>1n<<BigInt(p),bits=x=>x.reduce((a,p)=>a|bm(p),0n),baseBits=bits(B);
  const live=lines.filter(e=>!e.some(p=>before.has(p))).map(e=>({cells:e,mask:bits(e)}));
  const C=(n,k)=>k===1?n:k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
  const flags=new Uint8Array(246905),roots=[],counts=[0,0,0,0,0];
  let i=0;
  for(let c=2;c<115;c++)for(let b=1;b<c;b++)for(let a=0;a<b;a++){
    if(i!==a+C(b,2)+C(c,3))throw Error("colex");
    const x=new Set([...B,V[a],V[b],V[c]]), xb=baseBits|bm(V[a])|bm(V[b])|bm(V[c]);
    const holes=new Set();let win=false,seen=0n,fork=false;
    for(const e of live){
      let n=0;for(const p of e.cells)n+=x.has(p)?1:0;
      if(n===5){win=true;break;}
      if(n===4)for(const p of e.cells)if(!x.has(p))holes.add(p);
      if(n===3){const tail=e.mask&~xb;fork ||= !!(seen&tail);seen|=tail;}
    }
    const flag=win?1:holes.size>1?4:holes.size?2:fork?3:0;
    flags[i]=flag;counts[flag]++;
    if(flag===2)roots.push({index:i,x7:[...x].sort((x,y)=>x-y),reply:[...holes][0]});
    i++;
  }
  if(i!==246905||String(counts)!=="246849,0,56,0,0")throw Error("counts");
  return {lines:lines.sort((a,b)=>JSON.stringify(a).localeCompare(JSON.stringify(b))),counts,roots,flags:Array.from(flags)};
}
