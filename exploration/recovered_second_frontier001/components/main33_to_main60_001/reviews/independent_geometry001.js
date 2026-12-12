// Independent endpoint and coordinate-basis audit of the four cross-pool motions.
// No catalog, certificate, native propagation or coverage input is consumed.
(function checkCrossGeometry(){
 const assert=(x,m)=>{if(!x)throw Error(m)},same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
 const coords=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],cell=v=>25*v[0]+5*v[1]+v[2];
 const board=Array.from({length:125},(_,i)=>i),sourceBefore=[0,4,31,62,63,124],sourceBase=[1,33,93],targetBefore=[4,31,33,60,62,91],targetBase=[0,1,120];
 const lineSet=new Set();
 for(const a of board)for(const b of board)if(a<b){
  const u=coords(a),v=coords(b),delta=v.map((x,k)=>(x-u[k])/4);
  if(!delta.every(x=>Number.isInteger(x)&&Math.abs(x)<=1)||delta.every(x=>x===0))continue;
  const line=Array.from({length:5},(_,i)=>cell(u.map((x,k)=>x+i*delta[k]))).sort((x,y)=>x-y);
  lineSet.add(line.join(","));
 }
 assert(lineSet.size===109,"109 endpoint lines");
 const descriptions=[[[1,0,2,4,3],[0,1,2],4],[[1,0,2,4,3],[1,0,2],4],[[1,4,2,0,3],[0,1,2],3],[[1,4,2,0,3],[1,0,2],3]];
 const publicSlot=(axis,p)=>{const [x,y,z]=coords(p);return axis===0?25*y+5*z+x:axis===1?25*x+5*z+y:p;};
 const decodeSlot=(axis,plane,bit)=>{const other=[0,1,2].filter(k=>k!==axis),v=[0,0,0];v[axis]=plane;v[other[0]]=Math.floor(bit/5);v[other[1]]=bit%5;return cell(v);};
 const report=[];let slots=0,lineImages=0;
 for(let mi=0;mi<4;mi++){
  const [rank,axes,flips]=descriptions[mi];
  const map=board.map(p=>{const v=coords(p),w=axes.map(k=>rank[v[k]]);for(let k=0;k<3;k++)if(flips&(1<<k))w[k]=4-w[k];return cell(w);});
  assert(new Set(map).size===125,"bijection");const inverse=board.map(p=>map.indexOf(p));
  const axisMap=[0,1,2].map(axis=>{const end=[0,0,0];end[axis]=1;const a=coords(map[0]),b=coords(map[cell(end)]),changed=[0,1,2].filter(k=>a[k]!==b[k]);assert(changed.length===1,"one changed axis");return changed[0];});
  assert(new Set(axisMap).size===3,"axis permutation");
  for(const text of lineSet){const image=text.split(",").map(Number).map(p=>map[p]).sort((a,b)=>a-b).join(",");assert(lineSet.has(image),"line image");lineImages++;}
  for(let axis=0;axis<3;axis++)for(let plane=0;plane<5;plane++)for(let bit=0;bit<25;bit++){
   const p=decodeSlot(axis,plane,bit),s=publicSlot(axis,p);assert(s%5===plane&&Math.floor(s/5)===bit,"public source slots");
   const q=map[p],nextAxis=axisMap[axis],nextSlot=publicSlot(nextAxis,q);
   assert(decodeSlot(nextAxis,nextSlot%5,Math.floor(nextSlot/5))===q&&inverse[q]===p,"mask basis roundtrip");slots++;
  }
  const before=sourceBefore.map(p=>map[p]).sort((a,b)=>a-b),base=sourceBase.map(p=>map[p]).sort((a,b)=>a-b),compatible=[];
  for(const q of board)if(!sourceBefore.includes(q)&&!sourceBase.includes(q)){
   const o=before.concat(map[q]).sort((a,b)=>a-b);if(new Set(o).size===7&&targetBefore.every(p=>o.includes(p))&&!o.some(p=>targetBase.includes(p)))
    compatible.push({source_reply:q,actual_reply:o.find(p=>!targetBefore.includes(p))});
  }
  assert(!same(base,targetBase),"not a colored-frame strategy isomorphism");
  report.push({motion:mi,description:{p:rank,axes,flips},axis_map:axisMap,before_image:before,base_image:base,exact_O6_image:same(before,targetBefore),compatible_O7_count:compatible.length,forced_O_exchange:same(before,targetBefore)?null:compatible});
 }
 assert(slots===1500&&lineImages===436,"full coordinate basis census");
 assert(report[0].exact_O6_image&&report[1].exact_O6_image&&!report[2].exact_O6_image&&!report[3].exact_O6_image,"two exact/two exchange images");
 return {format:"MAIN33-TO-MAIN60-INDEPENDENT-GEOMETRY-REVIEW-V1",candidate_only:true,complete_source:false,independent_lines:109,motions:report,point_images:500,line_images:436,planar_single_bit_roundtrips:1500,arbitrary_masks_follow_by_disjoint_bit_union:true,actual_certificate_or_native_check:false,new_coverage_claim:false};
})
