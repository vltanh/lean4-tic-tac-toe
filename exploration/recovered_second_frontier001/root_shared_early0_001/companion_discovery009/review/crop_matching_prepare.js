function prepareCropped008Matching(screen,maskDoc,geometry){
"use strict";
const B=[0,1,34,60,120],O=[4,30,31,32,33,62,91],V=Array.from({length:125},(_,i)=>i).filter(p=>!B.includes(p)&&!O.includes(p));
if(V.length!==113||maskDoc.universe!==234136||maskDoc.set_bits!==45304)throw Error("target frame");
const rows=[];
for(let i=0;i<screen.supports.length;i++){
 const row=screen.supports[i],[o,axis,masks]=row,excluded=new Uint8Array(125),layer=new Uint8Array(125);
 for(let p=0;p<125;p++){
  const xyz=[p/25|0,(p/5|0)%5,p%5],ij=xyz.filter((_,a)=>a!==axis);layer[p]=xyz[axis];
  excluded[p]=+(o.includes(p)||!!(masks[xyz[axis]]&(1<<(5*ij[0]+ij[1]))));
 }
 if(B.some(p=>excluded[p]))throw Error("occupied base");
 const slots=geometry.lines.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>layer[p]===layer[l[0]]))
  .map(l=>l.filter(p=>!B.includes(p)&&!excluded[p])).sort((a,b)=>a.length-b.length).flatMap(l=>[l,l]);
 rows.push({ordinal:i+1,reply:o.find(p=>!O.includes(p)),excluded:[...excluded],slots});
}
return{rows,variables:V,base:B,before:O,candidate_only:true,complete_source:false};
}