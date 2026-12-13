function reviewQuietH7FanoutSelection(remaining,receipt,pilot,batches,sha256Bytes,utf8Bytes){
"use strict";
const assert=(b,m)=>{if(!b)throw Error(m)},same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const base=[0,1,120],before=[4,31,33,60,62,91],board=Array.from({length:125},(_,i)=>i);
const variables=board.filter(p=>!base.includes(p)&&!before.includes(p));
const binom=Array.from({length:117},()=>Array(5).fill(0));
for(let n=0;n<=116;n++){binom[n][0]=1;for(let k=1;k<=4;k++)binom[n][k]=n?((binom[n-1][k]||0)+(binom[n-1][k-1]||0)):0;}
const rank=x=>x.filter(p=>!base.includes(p)).sort((a,b)=>a-b).reduce((s,p,k)=>s+binom[variables.indexOf(p)][k+1],0);
function unrank(index){assert(Number.isInteger(index)&&index>=0&&index<binom[116][4],"rank range");let rem=index,hi=115,extra=[];
for(let k=4;k>=1;k--){while(binom[hi][k]>rem)hi--;assert(hi>=k-1,"rank digit");extra.push(variables[hi]);rem-=binom[hi][k];hi--;}
const x=[...base,...extra].sort((a,b)=>a-b);assert(rem===0&&rank(x)===index,"rank roundtrip");return x;}
const coords=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],lineKeys=new Set(),lines=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
const x=coords(a),y=coords(b),d=y.map((v,j)=>(v-x[j])/4);if(d.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;
const cells=Array.from({length:5},(_,k)=>25*(x[0]+k*d[0])+5*(x[1]+k*d[1])+x[2]+k*d[2]).sort((a,b)=>a-b);
const key=cells.join(",");assert(!lineKeys.has(key),"duplicate endpoint line");lineKeys.add(key);lines.push(cells);}
assert(lines.length===109,"109 lines");
const live=lines.filter(l=>!l.some(p=>before.includes(p)));
function classify(x){const xs=new Set(x);assert(!lines.some(l=>l.every(p=>xs.has(p))),"excluded win in remaining");
const gaps=live.map(l=>l.filter(p=>!xs.has(p))),holes=new Set(gaps.filter(t=>t.length===1).map(t=>t[0]));
assert(holes.size<=1,"double four");if(holes.size)return 2;
const tails=gaps.filter(t=>t.length===2);return tails.some((t,i)=>tails.slice(0,i).some(u=>t.some(p=>u.includes(p))))?3:0;}
const xy=p=>{const[x,y,z]=coords(p);return 25*y+5*x+z;};
assert(same(base.map(xy).sort((a,b)=>a-b),base)&&same(before.map(xy).sort((a,b)=>a-b),before),"XY frame");
assert(lines.every(l=>lineKeys.has(l.map(xy).sort((a,b)=>a-b).join(","))),"XY lines");
assert(remaining.indices.every((n,i,a)=>Number.isInteger(n)&&(!i||a[i-1]<n)),"sorted remaining");
const counts={"0":0,"1":11,"2":0,"3":0},quiet=[];
for(const i of remaining.indices){const f=classify(unrank(i));counts[f]++;if(f===0)quiet.push(i);}
assert(same(counts,remaining.remaining_by_flag)&&same(counts,receipt.remaining_by_flag),"counts");
assert(receipt.covered===7160234-remaining.indices.length&&receipt.remaining_required===remaining.indices.length,"receipt total");
const prior=pilot.complete_indices;assert(pilot.complete_exact_subset===true&&pilot.all_target_roots_complete===true&&prior.length===16&&pilot.unknown_indices.length===0,"prior exact16");
assert(prior.every(i=>quiet.includes(i)),"prior roots quiet");const outstanding=quiet.filter(i=>!prior.includes(i));
assert(outstanding.length===3918&&batches.length===62&&batches.every((b,k)=>b.length===(k===61?14:64)),"exact batch sizes");
assert(same(outstanding,batches.flat()),"all actual quiet roots partitioned exactly");
return{format:"MAIN60-QUIET-H7-FANOUT-INDEPENDENT-REVIEW-V1",lines:109,colex_positions:remaining.indices.length,remaining_by_flag:counts,
prior_roots:prior,remaining_actual_quiet:outstanding.length,batches:62,batch_sizes:"61x64+14",
partition_sha256:sha256Bytes(utf8Bytes(JSON.stringify(batches)+"\n")),all_targets_actual_quiet:true,certificate_or_coverage_replay:false};
}
