(function(reference, remaining){
"use strict";
const need=(ok,message)=>{if(!ok)throw Error(message);};
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const base=[0,1,120],before=[4,31,33,60,62,91],B=new Set(base),O=new Set(before);
const board=Array.from({length:125},(_,i)=>i),vars=board.filter(p=>!B.has(p)&&!O.has(p));
const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5];
const lines=new Map();
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const aa=xyz(a),bb=xyz(b),d=bb.map((x,j)=>(x-aa[j])/4);
 if(d.every(x=>Number.isInteger(x)&&Math.abs(x)<=1)&&d.some(x=>x!==0)){
  const l=Array.from({length:5},(_,k)=>25*(aa[0]+k*d[0])+5*(aa[1]+k*d[1])+aa[2]+k*d[2]).sort((x,y)=>x-y);
  lines.set(l.join(","),l);
 }
}
need(lines.size===109,"line count");
const ls=[...lines.values()];
const choose=(n,k)=>{if(n<k)return 0;let z=1;for(let j=1;j<=k;j++)z=z*(n-j+1)/j;return Math.round(z);};
const rank=x=>x.filter(p=>!B.has(p)).sort((a,b)=>a-b).reduce((n,p,j)=>n+choose(vars.indexOf(p),j+1),0);
const decode=n=>{const out=[...base],old=n;let max=115;for(let k=4;k;k--){let lo=k-1,hi=max;while(lo<hi){const m=Math.ceil((lo+hi)/2);if(choose(m,k)<=n)lo=m;else hi=m-1;}out.push(vars[lo]);n-=choose(lo,k);max=lo-1;}out.sort((a,b)=>a-b);need(n===0&&rank(out)===old,"colex roundtrip");return out;};
const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;
need(eq(base.map(xy).sort((a,b)=>a-b),base)&&eq(before.map(xy).sort((a,b)=>a-b),before),"frame XY");
for(const l of ls)need(lines.has(l.map(xy).sort((a,b)=>a-b).join(",")),"line XY");
function classify(x){
 const X=new Set(x),holes=new Set(),tails=[];
 for(const l of ls){
  if(l.every(p=>X.has(p)))return 1;
  if(l.some(p=>O.has(p)))continue;
  const free=l.filter(p=>!X.has(p));
  if(free.length===1)holes.add(free[0]);else if(free.length===2)tails.push(free);
 }
 need(holes.size<=1,"double-four");if(holes.size)return 2;
 for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++)if(tails[i].some(p=>tails[j].includes(p)))return 3;
 return 0;
}
need(remaining.indices.length===7059&&eq([...new Set(remaining.indices)].sort((a,b)=>a-b),remaining.indices),"remaining indices");
const counts={0:0,1:0,2:0,3:0},quiet=[];
for(const i of remaining.indices){const f=classify(decode(i));counts[f]++;if(f===0)quiet.push(i);}
need(counts[1]===0&&counts[0]===3934&&counts[2]===3121&&counts[3]===4,"classification");
const qs=new Set(quiet),reps=quiet.filter(i=>{const mate=rank(decode(i).map(xy));return !qs.has(mate)||i<=mate;});
need(reps.length===2004,"XY representatives");
const selected=Array.from({length:16},(_,j)=>reps[Math.floor(j*(reps.length-1)/15)]);
const selectedBoards=selected.map((i,j)=>({index:i,x7:decode(i),before_o6:before,xy_image_index:rank(decode(i).map(xy)),selection_ordinal:j}));
need(eq(reference.selected_indices,selected)&&eq(reference.selected_boards,selectedBoards),"exact reference selection");
return {format:"MAIN60-QUIET16-INDEPENDENT-SELECTION-CHECK-V1",status:"PASS",line_generation:"independent endpoint pairs",lines:109,required_zero_count:7059,quiet_zero_count:3934,single_four_zero_count:3121,fork_zero_count:4,quiet_xy_representatives:2004,selected_indices:selected,selected_boards:selectedBoards,prepared_reply_frequency_order_executed:false,native_or_certificate_replay:false,symmetry_for_scheduling_only:true};
})
