function peerLiteralPlanarSolver(cap=32768,maxNodes=30000000,maxMillis=45000){
 const memo=new Map();let calls=0,misses=0,hits=0;
 const start=Date.now(), bits=m=>{const a=[];for(let v=m;v;v&=v-1)a.push(v&-v);return a;};
 const norm=e=>[...new Set(e)].sort((a,b)=>a-b);
 function solve(e){
  if(++calls>maxNodes||(calls%4096===0&&Date.now()-start>maxMillis))throw Error("peer literal recurrence budget "+calls);
  if(!e.length)return true;
  for(const k of e)if((k&(k-1))===0)return false;
  const key=e.join(",");
  if(memo.has(key)){const v=memo.get(key);memo.delete(key);memo.set(key,v);hits++;return v;}
  misses++;let active=0;for(const k of e)active|=k;
  let answer=true;
  for(const x of bits(active)){
   const short=e.map(k=>k&~x);let threat=0;
   for(const k of short)if((k&(k-1))===0){if(threat&&threat!==k){answer=false;break;}threat=k;}
   if(!answer)break;
   let found=false;
   for(const y of threat?[threat]:bits(active&~x)){if(solve(norm(short.filter(k=>!(k&y))))){found=true;break;}}
   if(!found){answer=false;break;}
  }
  if(memo.size>=cap)memo.delete(memo.keys().next().value);memo.set(key,answer);return answer;
 }
 return{solve:e=>solve(norm(e)),stats:()=>({calls,misses,hits,memo:memo.size,millis:Date.now()-start})};
}
