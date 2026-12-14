function buildExceptionalHints(u,g,refs){
"use strict";
const wanted=["p001","p003","p004","p005","p006","p007","parent106","parent116","parent92","hard24"],source_inputs={},rows=[],hints=[],planeMasks=[],seen=new Map(),planes=new Map(),counts={};
function append(row,origin){
 u.ok(Array.isArray(row)&&row.length===3,"row shape");
 const[o,a,m]=row;u.ok(Array.isArray(o)&&[0,1,2].includes(a)&&Array.isArray(m)&&m.length===5&&m.every(x=>Number.isSafeInteger(x)&&x>=0&&x<33554432),"row fields");
 rows.push({row,origin});
 for(const XY of [false,true]){const t=XY?g.transform(row):row,key=t[1]+":"+t[2].join(",");if(!seen.has(key)){seen.set(key,hints.length);hints.push({axis:t[1],masks:t[2],origin:{...origin,XY}});}for(let h=0;h<5;h++){const mask=t[2][h];if(!planes.has(mask)){planes.set(mask,planeMasks.length);planeMasks.push({mask,origin:{...origin,XY,plane:h}});}}}
}
for(const name of wanted){
 const raw=refs[name];u.ok(typeof raw==="string","source "+name);source_inputs[name]=u.rawMeta(u.bytes(raw));const j=u.parse(raw);let n=0;
 if(j.supports)for(let i=0;i<j.supports.length;i++){append(j.supports[i],{source:name,path:["supports",i]});n++;}
 else if(j.direct_partial_book){
  for(const [path,b] of [[["direct_partial_book"],j.direct_partial_book],...Object.entries(j.complete_pure_virtual_books).map(([k,v])=>[["complete_pure_virtual_books",k],v])]){
   for(const cell of Object.keys(b.book).sort((a,b)=>Number(a)-Number(b))){const[q,[a,m]]=b.book[cell];append([g.sort([...b.o,q]),a,m],{source:name,path:[...path,"book",cell]});n++;}
  }
 }else{u.ok(Array.isArray(j.frames),"source frames");for(let f=0;f<j.frames.length;f++)for(let i=0;i<j.frames[f].supports.length;i++){append(j.frames[f].supports[i],{source:name,path:["frames",f,"supports",i]});n++;}}
 counts[name]=n;
}
u.ok(hints.length<=16384,"hint cap");
return{format:"EXCEPTIONAL-ADAPTIVE-MASK-HINTS-V1",candidate_only:true,source_validity_inherited:false,local_validity_inherited:false,source_inputs,source_rows_by_input:counts,source_row_references:rows.length,tuple_hint_count:hints.length,plane_hint_count:planeMasks.length,hints,plane_masks:planeMasks,original_endpoint_reads:0,ref_changes:0};
}
