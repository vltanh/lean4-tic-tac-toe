function h591FreshPairMatrixChunk(u,provenance,lo,hi,local,prior){
"use strict";
const ok=u.ok,sort=a=>[...a].sort((a,b)=>a-b),base=[0,1,60,91,120],before=[4,20,30,31,33,62],B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),L=[];
for(const dx of[-1,0,1])for(const dy of[-1,0,1])for(const dz of[-1,0,1]){const d=[dx,dy,dz];if(d.find(v=>v)!==1)continue;for(let a=0;a<5;a++)for(let b=0;b<5;b++)for(let c=0;c<5;c++){if([a,b,c].some((v,k)=>v+4*d[k]<0||v+4*d[k]>=5))continue;L.push(Array.from({length:5},(_,k)=>25*(a+k*dx)+5*(b+k*dy)+c+k*dz));}}
ok(L.length===109&&new Set(L.map(l=>sort(l).join(","))).size===109,"Independent109 lines");
const variables=B.filter(p=>!base.includes(p)&&!before.includes(p));ok(variables.length===114,"114 O6=20 cells");
const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));};
ok(!won(base)&&!won(before),"Base ordinary timing");
const pairs=[];for(let j=1;j<variables.length;j++)for(let i=0;i<j;i++){const x=sort([...base,variables[i],variables[j]]);ok(!won(x),"X7 before any O7");pairs.push([variables[i],variables[j]]);}
ok(pairs.length===6441,"6441 colex pairs");ok(lo>=1&&hi<=103&&lo<=hi&&provenance.length===103,"Chunk range");
const state=prior||{games:[],nodes:0},cache=new Map(state.games.map(r=>[r.key,r])),newGames=[],out=[];let actualMatches=0,attempts=0;
for(let index=lo-1;index<hi;index++){
 const info=provenance[index],row=info.row,[o,axis,masks]=row;ok(info.token===index+1&&o.length===7&&new Set(o).size===7&&before.every(p=>o.includes(p)),"Row scope");
 const replies=o.filter(p=>!before.includes(p));ok(replies.length===1&&[0,1,2].includes(axis)&&masks.length===5,"Row reply and axis");ok(!won(o),"O7 remains ordinary nonterminal");
 const support=new Uint8Array(125),omark=new Uint8Array(125),baseMark=new Uint8Array(125),projection=p=>{const c=C[p],ij=c.filter((_,k)=>k!==axis);return[c[axis],1<<(5*ij[0]+ij[1])];};
 o.forEach(p=>omark[p]=1);base.forEach(p=>baseMark[p]=1);for(const p of B){const[h,b]=projection(p);if(masks[h]&b)support[p]=1;}ok(B.every(p=>!support[p]||(!omark[p]&&!baseMark[p])),"Support disjoint fixed board");
 const localKeys=[],cross=[];for(let h=0;h<5;h++){
  const edges=[...new Set(L.filter(l=>!l.some(p=>omark[p])&&l.every(p=>C[p][axis]===h)).map(l=>l.reduce((s,p)=>s|projection(p)[1],0)&masks[h]))].sort((a,b)=>a-b),key=edges.join(",");localKeys.push(key);
  if(!cache.has(key)){const r=local(edges,{nodes:1000000,memo:250000,millis:1000000000});ok(r.result===true,"Fresh local defender win for token"+info.token+" plane"+h);const game={key,edges,result:r.result,nodes:r.nodes,memo:r.memo,pairing:r.pairing};cache.set(key,game);state.games.push(game);state.nodes+=r.nodes;newGames.push(game);}
 }
 for(const l of L)if(!l.some(p=>omark[p])&&!l.every(p=>C[p][axis]===C[l[0]][axis]))cross.push(l.filter(p=>!support[p]&&!baseMark[p]));
 const slots=cross.flatMap(l=>[l,l]),allowed=B.map(p=>!omark[p]&&!baseMark[p]&&!support[p]);
 function perfect(a,b){
  attempts++;if(slots.some(s=>s.filter(p=>p!==a&&p!==b).length<2))return false;
  const owner=new Int16Array(125),matched=new Int16Array(slots.length);owner.fill(-1);matched.fill(-1);
  for(let start=0;start<slots.length;start++){
   const seenP=new Uint8Array(125),seenS=new Uint8Array(slots.length),parentP=new Int16Array(125),queue=[start];seenS[start]=1;let freePoint=-1;
   for(let head=0;head<queue.length&&freePoint<0;head++){const s=queue[head];for(const p of slots[s]){if(p===a||p===b||seenP[p])continue;seenP[p]=1;parentP[p]=s;const next=owner[p];if(next<0){freePoint=p;break;}if(!seenS[next]){seenS[next]=1;queue.push(next);}}}
   if(freePoint<0)return false;
   while(freePoint>=0){const s=parentP[freePoint],old=matched[s];matched[s]=freePoint;owner[freePoint]=s;freePoint=old;}
  }
  const used=new Set();for(let s=0;s<matched.length;s++){const p=matched[s];ok(p>=0&&p!==a&&p!==b&&allowed[p]&&slots[s].includes(p)&&!used.has(p),"BFS matching witness");used.add(p);}
  return true;
 }
 const bytes=new Uint8Array(Math.ceil(pairs.length/8));let count=0;for(let k=0;k<pairs.length;k++){const[a,b]=pairs[k];if(allowed[a]&&allowed[b]&&perfect(a,b)){bytes[k>>3]|=1<<(k&7);count++;}}
 actualMatches+=count;out.push({token:info.token,reply:replies[0],axis,source3_tokens:info.exceptional3_tokens,source4_tokens:info.exceptional4_tokens,candidate_only_provenance:!info.exceptional3_tokens.length&&!info.exceptional4_tokens.length,local_keys:localKeys,crossing_lines:cross.length,local_support_cells:support.reduce((a,b)=>a+b,0),covered:count,matrix:{encoding:"LSB0-COLEX-BITSET-V1",universe:6441,bytes:bytes.length,sha256:u.sha(bytes),base64:u.b64encode(bytes)}});
}
return{format:"H591-O6-20-FRESH-PAIR-MATRIX-CHUNK-V1",candidate_only:true,complete_source:false,source_admission:false,lo,hi,base_x:base,before_o7:before,variables,board_row_checks:(hi-lo+1)*6441,actual_crossing_matching_attempts:attempts,positive_matching_cells:actualMatches,new_local_games:newGames,new_local_nodes:newGames.reduce((s,r)=>s+r.nodes,0),rows:out,state};
}
