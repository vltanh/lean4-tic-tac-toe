function deriveMain60H6RecoveryGeometry(u) {
 const B=[0,1,120],O5=[4,31,33,62,91],O6=[4,31,33,60,62,91],BOARD=Array.from({length:125},(_,i)=>i);
 const wins=[2623,3377,6479,2266403,2376494,2845283,2973187,3380219,5337058,5546245,7160244];
 const variables=BOARD.filter(p=>!B.includes(p)&&!O5.includes(p)),childVariables=BOARD.filter(p=>!B.includes(p)&&!O6.includes(p));
 const comb=(n,k)=>{if(n<k)return 0;let v=1;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;return v;};
 const rank=new Map(variables.map((p,i)=>[p,i])),crank=new Map(childVariables.map((p,i)=>[p,i]));
 const index=extra=>extra.map(p=>rank.get(p)).sort((a,b)=>a-b).reduce((v,p,i)=>v+comb(p,i+1),0);
 const childIndex=extra=>extra.map(p=>crank.get(p)).sort((a,b)=>a-b).reduce((v,p,i)=>v+comb(p,i+1),0);
 function decode(value){let left=value,limit=116;const ranks=[];for(let k=4;k>0;k--){let r=limit-1;while(comb(r,k)>left)r--;u.ok(r>=k-1,"colex rank");ranks.push(r);left-=comb(r,k);limit=r;}u.ok(left===0,"colex remainder");return ranks.map(r=>childVariables[r]).sort((a,b)=>a-b);}
 const excluded=new Map(),multiplicity=new Uint8Array(7160245).fill(4);
 for(const win of wins){const extra=decode(win);u.ok(childIndex(extra)===win,"child colex");
  for(const removed of extra){const parent=extra.filter(p=>p!==removed),key=parent.join(",");u.ok(!excluded.has(key),"unique excluded parent");
   const record={index:index(parent),extra:parent,winning_child:win,missing_X7:removed};excluded.set(key,record);
   for(const xp of BOARD){if(B.includes(xp)||parent.includes(xp)||O6.includes(xp))continue;
    const target=childIndex([...parent,xp]);u.ok(multiplicity[target]>0,"positive predecessor count");multiplicity[target]--;
   }
  }
 }
 u.ok(excluded.size===44,"44 retiming parents");
 const flags=new Uint8Array(260130).fill(1),admission=[],flagCounts=[0,0,0,0];
 const winH6=index([30,60,90]);let ordinal=0;
 for(let k=2;k<117;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
  u.ok(ordinal===i+comb(j,2)+comb(k,3),"H6 colex");
  const extra=[variables[i],variables[j],variables[k]];
  if(extra.includes(60))flags[ordinal]=2;
  if(ordinal===winH6)flags[ordinal]=0;
  if(excluded.has(extra.join(",")))flags[ordinal]=3;
  flagCounts[flags[ordinal]]++;
  if(flags[ordinal]===1)admission.push(u.encoded([ordinal,[...B,...extra].sort((a,b)=>a-b),60]));
  ordinal++;
 }
 const summarize=bytes=>{const counts=Array(Math.max(...new Set(bytes))+1).fill(0),zero_indices=[],three_indices=[];let sum=0;for(let i=0;i<bytes.length;i++){const v=bytes[i];counts[v]++;sum+=v;if(v===0)zero_indices.push(i);if(v===3)three_indices.push(i);}return{...u.rawMeta(bytes),counts,sum,zero_indices,three_indices};};
 const a=summarize(flags),b=summarize(multiplicity);
 u.ok(u.same(a.counts,[1,253416,6669,44]),"flags census");u.ok(u.same(b.counts,[11,0,0,4928,7155306]),"multiplicity census");
 u.ok(u.same(b.zero_indices,wins)&&b.sum===28636008,"excluded child identities/interfaces");
 u.ok(admission.length===253416,"admission transcripts");
 return{format:"MAIN60-H6-INDEPENDENT-RECEIPT-GEOMETRY-V1",source_domains:"d533dfc353c36f135df249b38419b23ce16f59d4",python_or_native_replayed:false,
 flags:a,multiplicity:b,admission_sha256:u.sha(u.bytes(admission.join(""))),retiming_parents:[...excluded.values()].sort((a,b)=>a.index-b.index),
 scope:"Structural byte/summary derivation for the frozen producer receipts; no local-game or certificate replay."};
}
