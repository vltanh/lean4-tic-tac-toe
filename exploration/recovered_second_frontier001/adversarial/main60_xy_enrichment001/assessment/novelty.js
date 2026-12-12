(function analyzeXY(records){
  const must=(x,m)=>{if(!x)throw Error(m)},board=Array.from({length:125},(_,i)=>i),BASE=[0,1,120],BEFORE=[4,31,33,60,62,91];
  const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5,sort=a=>a.slice().sort((x,y)=>x-y),key=x=>JSON.stringify(x);
  const orient=(p,a)=>{const c=[Math.floor(p/25),Math.floor(p/5)%5,p%5],order=[0,1,2].filter(i=>i!==a).concat([a]);return order.reduce((n,i,j)=>n+c[i]*[25,5,1][j],0);};
  const transpose=m=>{let r=0;for(let i=0;i<25;i++)if((m>>>i)&1)r+=(1<<(5*(i%5)+Math.floor(i/5)));return r;};
  const mirror=row=>[sort(row[0].map(xy)),[1,0,2][row[1]],row[1]===2?row[2].map(transpose):row[2].slice()];
  must([...BASE,...BEFORE].every(p=>xy(p)===p)&&board.every(p=>xy(xy(p))===p),"pointwise frame and involution");
  const lines=new Map();
  for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
    const ds=[dx,dy,dz];if(!ds.some(Boolean)||ds.find(x=>x)!==1)continue;
    for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
      if([x+4*dx,y+4*dy,z+4*dz].some(q=>q<0||q>4))continue;
      const l=sort(Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz));lines.set(l.join(","),l);
    }
  }
  must(lines.size===109&&[...lines.values()].every(l=>lines.has(sort(l.map(xy)).join(","))),"109 line symmetry");
  for(let a=0;a<3;a++)for(const p of board){
    const old=orient(p,a),next=orient(xy(p),[1,0,2][a]);
    const layer=old%5,bit=Math.floor(old/5),newbit=a===2?5*(bit%5)+Math.floor(bit/5):bit;
    must(next%5===layer&&Math.floor(next/5)===newbit,"375 planar slots");
  }
  const variables=board.filter(p=>![...BASE,...BEFORE].includes(p)),ranks=new Map(variables.map((p,i)=>[p,i]));
  function choose(n,k){if(n<k)return 0;let z=1;for(let i=1;i<=k;i++)z=z*(n-k+i)/i;return z;}
  function index(x){return sort(x.filter(p=>!BASE.includes(p))).reduce((s,p,i)=>s+choose(ranks.get(p),i+1),0);}
  const original=new Set(),originalAxes=[0,0,0],transformed=[],witnesses=[],forcedSource=0;
  let forced=0;
  for(const record of records){
    const row=record.row,x=record.x;must(Array.isArray(row)&&row.length===3&&Array.isArray(row[0])&&row[0].length===7&&key(sort([...new Set(row[0])]))===key(row[0]),"row O shape");
    must(Number.isInteger(row[1])&&row[1]>=0&&row[1]<3&&Array.isArray(row[2])&&row[2].length===5&&row[2].every(m=>Number.isInteger(m)&&m>=0&&m<33554432),"certificate shape");
    must(BEFORE.every(p=>row[0].includes(p))&&row[0].every(p=>Number.isInteger(p)&&p>=0&&p<125&&!BASE.includes(p)),"row actual O");
    must(Array.isArray(x)&&x.length===7&&key(sort([...new Set(x)]))===key(x)&&BASE.every(p=>x.includes(p))&&!x.some(p=>row[0].includes(p))&&index(x)===record.witness,"exact colex witness");
    const live=[...lines.values()].filter(l=>!l.some(p=>BEFORE.includes(p))),holes=new Set();
    for(const l of live){const n=l.filter(p=>x.includes(p)).length;must(n!==5,"nonwinning witness");if(n===4)holes.add(l.find(p=>!x.includes(p)));}
    must(holes.size<=1,"single actual hole");const q=row[0].find(p=>!BEFORE.includes(p));must(!holes.size||holes.has(q),"actual mandatory reply");if(holes.size)forced++;
    const certLocal=board.filter(p=>((row[2][orient(p,row[1])%5]>>>Math.floor(orient(p,row[1])/5))&1)!==0);
    must(!certLocal.some(p=>x.includes(p)||row[0].includes(p)),"reserved occupancy");
    const m=mirror(row),xx=sort(x.map(xy));must(index(xx)>=0&&index(xx)<7160245&&key(mirror(m))===key(row),"row involution");
    const newLocal=board.filter(p=>((m[2][orient(p,m[1])%5]>>>Math.floor(orient(p,m[1])/5))&1)!==0);
    must(key(sort(certLocal.map(xy)))===key(newLocal),"exact reserved support transport");
    const k=key(row);must(!original.has(k),"distinct original");original.add(k);originalAxes[row[1]]++;
    transformed.push(m);witnesses.push({i:record.witness,xy_i:index(xx),axis:row[1],xy_axis:m[1],q,xy_q:xy(q)});
  }
  const images=new Set(transformed.map(key));must(images.size===records.length,"image injectivity");
  let already=0,self=0,novel=0;const novelAxes=[0,0,0],pairs={},examples=[];
  for(let i=0;i<records.length;i++){
    const r=records[i].row,m=transformed[i],k=key(m),isOld=original.has(k);
    if(isOld)already++;else{novel++;novelAxes[m[1]]++;if(examples.length<5)examples.push({source:r,transformed:m,witness:witnesses[i]});}
    if(key(r)===k)self++;
    const pair=[witnesses[i].q,witnesses[i].xy_q].join("->");pairs[pair]=(pairs[pair]||0)+1;
  }
  return {format:"MAIN60-XY-ORIGINAL-NOVELTY-V1",candidate_only:true,complete_source:false,native_or_public_certificate_replay:false,coverage_gain_measured:false,
    source_records:records.length,distinct_originals:original.size,forced_witnesses:forced,lines:109,all_frame_cells_pointwise_fixed:true,
    all375_oriented_slots_checked:true,axis_map:[1,0,2],mask_rule:"axes0/1 retain all five masks; axis2 transposes each 5x5 mask; plane numbers unchanged",
    original_axis_counts:originalAxes,mirror_axis_counts:[originalAxes[1],originalAxes[0],originalAxes[2]],
    existing_mirror_rows:already,self_mirror_rows:self,distinct_novel_mirror_rows:novel,novel_axis_counts:novelAxes,union_distinct_rows:original.size+novel,
    reply_images:pairs,examples,proposal_only:true};
})
