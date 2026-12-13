function createPrimary012014Compactor(u,kernelRaw,pool012Raw,pool014Raw,targetRaw,proposedRows){
"use strict";
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),KERNEL={bytes:7351,sha256:"58ac7b68e49ab3c0b191e1069a185516baa64f408271e20468ec3527c76599de"},P012={bytes:301923,sha256:"5970afbaba218a598b0dfd7e4e560b8390b8d9137b1c2b24cf5303338cf8ddb8"},P014={bytes:283139,sha256:"daa187b575b060ecbba429679aee78d7f5fa82c930b2b68befb744dc57a5eb10"};
u.checked(u.bytes(kernelRaw),KERNEL,16384);u.checked(u.bytes(pool012Raw),P012,524288);u.checked(u.bytes(pool014Raw),P014,524288);
const create=eval("("+kernelRaw+")"),A=u.parse(pool012Raw),B=u.parse(pool014Raw),T=u.parse(targetRaw);
const geometry=create(u,pool012Raw,targetRaw,[A.supports[0]]);
eq(B.frame,A.frame,"Same exact014 frame");eq(B.target_file,geometry.target_pin,"Same014 target file");eq(B.target_selection,T.selection,"Same014 target mask");
ok(B.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&B.candidate_only===true&&B.complete_source===false&&B.fixed_reply===null&&B.saved_selectors_used===false&&B.finite_books_materialized===false,"014 proposal scope");
ok(B.supports.length===3290&&B.target_count===60395&&B.candidate_covered_targets===50509&&B.unknown_bitset.set_bits===9886,"014 original metadata");
const mask=u.b64decode(T.target_mask.base64),ua=u.b64decode(A.unknown_bitset.base64),ub=u.b64decode(B.unknown_bitset.base64),unknown=new Uint8Array(29267);
u.checked(ub,B.unknown_bitset,29267);ok(ua.length===29267&&ub.length===29267,"Unknown byte shapes");
let na=0,nb=0,nu=0;
function pop(x){let n=0;for(;x;x&=x-1)n++;return n;}
for(let i=0;i<29267;i++){ok(!(ua[i]&~mask[i])&&!(ub[i]&~mask[i]),"Unknown bits only selected");unknown[i]=ua[i]&ub[i];na+=pop(ua[i]);nb+=pop(ub[i]);nu+=pop(unknown[i]);}
ok(na===10793&&nb===9886&&nu===8583,"Original diagnostic mask counts");
const values=new Map();
for(const[label,source]of[["012",A],["014",B]])for(let i=0;i<source.supports.length;i++){const row=source.supports[i],key=u.encoded(row);if(!values.has(key))values.set(key,{row,origin:{source:label,source_row:i,XY:false}});}
const direct=[...values.values()];ok(direct.length===4367,"Exact original row union");
for(const v of direct){const row=geometry.swapped(v.row),key=u.encoded(row);if(!values.has(key))values.set(key,{row,origin:{source:v.origin.source,source_row:v.origin.source_row,XY:true}});}
const closed=[...values.values()],rows=closed.map(v=>v.row),origins=closed.map(v=>v.origin);ok(rows.length===4414,"Exact XY closed union");
for(const row of rows){ok(values.has(u.encoded(geometry.swapped(row))),"Union XY closure");eq(geometry.swapped(geometry.swapped(row)),row,"XY row involution");}
const chosen=proposedRows===undefined?rows:proposedRows;
ok(Array.isArray(chosen)&&chosen.length>0&&chosen.length<=rows.length,"Bounded derived subset");for(const row of chosen)ok(values.has(u.encoded(row)),"Derived row belongs to authenticated closed union");
const api=create(u,pool012Raw,targetRaw,chosen),chosenPin=u.rawMeta(u.bytes(u.encoded(chosen)));
function scan(start,end,onlyOriginalUnknown){
 const result=api.scan(start,end,onlyOriginalUnknown),raw=u.b64decode(result.tokens_base64),view=new DataView(raw.buffer,raw.byteOffset,raw.byteLength);
 let gains=0,losses=0;
 for(let j=0;j<result.indices.length;j++){const index=result.indices[j],covered=view.getUint32(j*4,true)!==0,priorUnknown=!!(unknown[index>>>3]&(1<<(index&7)));if(covered&&priorUnknown)gains++;if(!covered&&!priorUnknown)losses++;}
 return {...result,proposed_rows:chosenPin,gains_over_original_union:gains,losses_against_original_union:losses};
}
return{scan,swapped:api.swapped,target_indices:api.target_indices,original_unknown_indices:api.original_unknown_indices,frame:api.frame,initial_rows:rows,initial_origins:origins,source_union_rows:4367,XY_added_initial_rows:47,row_count:chosen.length,proposed_rows:chosenPin,kernel:KERNEL,sources:{"012":P012,"014":P014},target_file:api.target_pin,target_mask:api.target_mask_pin,diagnostic_union_unknown:u.rawMeta(unknown),diagnostic_union_unknown_base64:u.b64encode(unknown),diagnostic_union_covered:51812,diagnostic_union_unknown_count:8583,candidate_only:true,complete_source:false};
}
