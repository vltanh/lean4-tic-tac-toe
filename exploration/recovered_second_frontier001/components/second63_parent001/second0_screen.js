(() => {
"use strict";
const key=a=>[...a].sort((x,y)=>x-y).join(",");
const eq=(a,b)=>key(a)===key(b);
function permutations(a){if(!a.length)return [[]];return a.flatMap((x,i)=>permutations(a.filter((_,j)=>j!==i)).map(t=>[x,...t]));}
function lineSet(){
 const rows=new Map();
 for(let p=0;p<125;p++)for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  if(!(dx||dy||dz))continue;const a=[Math.floor(p/25),Math.floor(p/5)%5,p%5],v=[dx,dy,dz],r=[];
  for(let t=0;t<5;t++){const b=a.map((x,j)=>x+t*v[j]);if(b.some(x=>x<0||x>=5))break;r.push(25*b[0]+5*b[1]+b[2]);}
  if(r.length===5)rows.set(key(r),r.sort((x,y)=>x-y));
 }
 if(rows.size!==109)throw Error("109 lines");
 return [...rows.values()];
}
function motions(){
 const ranks=permutations([0,1,2,3,4]).filter(r=>r.every((x,i)=>r[4-i]===4-x));
 const axes=permutations([0,1,2]),out=new Map();
 for(const rank of ranks)for(const axis of axes)for(let flip=0;flip<8;flip++){
  const m=Array.from({length:125},(_,p)=>{
   const a=[Math.floor(p/25),Math.floor(p/5)%5,p%5];
   const b=axis.map((j,k)=>(flip>>k&1)?4-rank[a[j]]:rank[a[j]]);
   return 25*b[0]+5*b[1]+b[2];
  });out.set(m.join(","),m);
 }
 const rows=[...out.values()].sort((a,b)=>{for(let i=0;i<125;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;});
 const lines=lineSet(),keys=new Set(lines.map(key));
 if(rows.length!==192)throw Error("192 motions");
 for(const m of rows)if(new Set(m).size!==125||m[62]!==62||lines.some(l=>!keys.has(key(l.map(p=>m[p])))))throw Error("line motion");
 return rows;
}
function run(){
 const maps=motions(),target=[0,1,63],before=[31,62],rows=[],direct=[],exchange=[];
 for(let j=0;j<maps.length;j++){
  const m=maps[j];if(![m[0],m[1]].every(p=>target.includes(p)))continue;
  const xp=target.find(p=>p!==m[0]&&p!==m[1]),p=m.indexOf(xp);
  if([0,1,33,62].includes(p))continue;
  const q=p===4?3:4,o2=[m[33],m[62]],oq=m[q];
  const row={motion:j,source_x3:[0,1,p].sort((a,b)=>a-b),source_O3:q,
   source_image_x2:[m[0],m[1]].sort((a,b)=>a-b),image_O2:o2.sort((a,b)=>a-b),image_O3:oq};
  rows.push(row);
  if(eq(o2,before))direct.push(row);
  const actual=o2.find(x=>x!==62);
  if(o2.includes(62)&&oq===31&&!target.includes(actual)&&actual!==31)exchange.push({...row,actual_O3:actual});
 }
 if(rows.length!==2||direct.length||exchange.length)throw Error("unexpected contract matches");
 return {format:"SECOND63-C0-COMPLETE-SECOND0-TRANSPORT-SCREEN-V1",
  scope:"Exact 192-motion source-entry board screen only; no provider execution or impossibility claim.",
  target_X3:target,before_O2:before,motions:maps.length,
  source_contract:{path:"ordinary-5x5x5/second0_openings/strategy.py",
   public_base:"185ce4579e28b6cdbc4bf6e2bf839867ec5c86c8",x2:[0,1],o2:[33,62],q3_if_third4:3,q3_other:4},
  matching_X3_images:rows,direct,order_exchange:exchange};
}
return {run};
})()
