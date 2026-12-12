(()=>{
"use strict";
const assert=(p,m)=>{if(!p)throw Error(m);};
const lines=[];
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz];if(!d.some(Boolean)||d.find(v=>v!==0)<0)continue;
 for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
  const a=[x,y,z];if(a.some((v,i)=>v+4*d[i]<0||v+4*d[i]>=5))continue;
  lines.push(Array.from({length:5},(_,k)=>25*(x+k*dx)+5*(y+k*dy)+z+k*dz));
 }
}
lines.sort((a,b)=>{for(let i=0;i<5;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;});
assert(lines.length===109&&new Set(lines.map(a=>a.join(","))).size===109,"line geometry");
for(let i=0;i<109;i++)for(let j=0;j<i;j++)assert(lines[i].filter(p=>lines[j].includes(p)).length<=1,"line intersection");
function state(x,o){
 assert(Array.isArray(x)&&Array.isArray(o)&&x.length===o.length,"equal turn");
 const board=new Int8Array(125);
 for(const [a,c]of [[x,1],[o,2]])for(const p of a){assert(Number.isInteger(p)&&p>=0&&p<125&&!board[p],"board overlap/range");board[p]=c;}
 assert(!lines.some(l=>l.every(p=>board[p]===1))&&!lines.some(l=>l.every(p=>board[p]===2)),"completed game");
 return board;
}
function check(x,o,pairs){
 const board=state(x,o),used=new Set(),live=[];
 for(let i=0;i<lines.length;i++)if(!lines[i].some(p=>board[p]===2))live.push(i);
 assert(Array.isArray(pairs)&&pairs.length===live.length,"cover cardinality");
 const got=new Set();
 for(const a of pairs){
  assert(a&&Number.isInteger(a.line)&&live.includes(a.line)&&!got.has(a.line),"line id");
  const pair=a.pair;assert(Array.isArray(pair)&&pair.length===2&&Number.isInteger(pair[0])&&Number.isInteger(pair[1])&&pair[0]<pair[1],"pair shape");
  for(const p of pair){assert(lines[a.line].includes(p)&&!board[p]&&!used.has(p),"pair not free/disjoint/on line");used.add(p);}
  got.add(a.line);
 }
 assert(got.size===live.length,"live cover");
 return {status:"CERTIFIED_O_NONLOSS",live_lines:live.length,free_cells:125-x.length-o.length,pairs:pairs.length};
}
function find(x,o){
 const board=state(x,o),live=[];
 for(let i=0;i<lines.length;i++)if(!lines[i].some(p=>board[p]===2))live.push({line:i,free:lines[i].filter(p=>board[p]===0)});
 const free=125-x.length-o.length,common={live_lines:live.length,free_cells:free,edge_visits:0};
 if(2*live.length>free)return {...common,status:"NO_PAIRING_CERTIFICATE",reason:"density"};
 if(live.some(l=>l.free.length<2))return {...common,status:"NO_PAIRING_CERTIFICATE",reason:"short_line"};
 live.sort((a,b)=>a.free.length-b.free.length||a.line-b.line);
 const slots=live.flatMap(l=>[l,l]),match=new Int16Array(125).fill(-1),seen=new Int16Array(125),edges={n:0};
 function augment(slot,stamp){
  for(const p of slots[slot].free){
   edges.n++;
   if(seen[p]===stamp)continue;seen[p]=stamp;
   if(match[p]===-1||augment(match[p],stamp)){match[p]=slot;return true;}
  }
  return false;
 }
 for(let s=0;s<slots.length;s++)if(!augment(s,s+1))return {...common,edge_visits:edges.n,status:"NO_PAIRING_CERTIFICATE",reason:"matching"};
 const pairs=live.map(l=>({line:l.line,pair:[]}));
 for(let p=0;p<125;p++)if(match[p]>=0)pairs[Math.floor(match[p]/2)].pair.push(p);
 pairs.sort((a,b)=>a.line-b.line);
 const checked=check(x,o,pairs);
 return {...common,edge_visits:edges.n,...checked,pairs};
}
return {lines,find,check};
})()
