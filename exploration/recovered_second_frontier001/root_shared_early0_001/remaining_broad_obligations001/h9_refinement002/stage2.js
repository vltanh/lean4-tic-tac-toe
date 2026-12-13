function refineRemainingFourH9(u,g,makeLocal,refs){
"use strict";const{ok,same,parse,encoded,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m);
eq(rawMeta(bytes(refs.previous)),{bytes:4668,sha256:"9386857e95d4b9c58213b4755f406359d43a5999ecb8e89747316b0b980c4fa8"},"Frozen10 remaining");
eq(rawMeta(bytes(refs.pool)),{bytes:445267,sha256:"58b5d3f90e184cfd3d5f21a0af74046d398788c29662df3b72a18fac0508e61b"},"Frozen016 donor");
eq(rawMeta(bytes(refs.four)),{bytes:21200,sha256:"91c49751246b4b89eaebc5afed6ced4c7688dcdac1beed1de04496ce0090532c"},"Frozen four");
eq(rawMeta(bytes(refs.finite004)),{bytes:9302,sha256:"62d24584212dc5353195eed8eeb6967643992b14707b3e9c63c1536da9a23e44"},"Frozen004 donor");
const previous=parse(refs.previous),pool=parse(refs.pool),four=parse(refs.four),f4=parse(refs.finite004).entries[0].node.book["34"][1],pairs={39460:169583,122063:124058};
const local=makeLocal(g,{maxStates:500000,maxMillis:15000}),results=[],positive=[];let queries=0,checks=0;
function crop(row,x,o){const[,axis,masks]=row,ms=masks.slice();let removedX=0,removedO=0;for(const q of [...x,...o]){const ij=g.C[q].filter((_,k)=>k!==axis),bit=1<<(5*ij[0]+ij[1]),l=g.C[q][axis];if(ms[l]&bit){if(x.includes(q))removedX++;else removedO++;ms[l]&=~bit;}}return{row:[o,axis,ms],removedX,removedO};}
for(const id of [39460,122063]){const f=four.entries.find(e=>e.H7_index===id),gap=previous.remaining.find(e=>e.H7_index===id);
for(const xp of gap.historical_X8){const x=g.sort([...f.frame.base_x,xp,34]),before=g.sort([...f.frame.before_o,32]),possible=new Map();
function add(row,origin,priority){if(row[0].some(p=>x.includes(p))||row[0].length!==9||!before.every(p=>row[0].includes(p)))return;const cr=crop(row,x,row[0]),key=encoded(cr.row);if(!possible.has(key))possible.set(key,{...cr,origin,priority});}
for(const[key,[q,cert]]of Object.entries(f4.book)){const row=[g.sort([...f4.o,q]),...cert];for(const motion of ["identity","XY"])add(motion==="identity"?row:g.transform(row),{source:"finite004",X9:Number(key),motion},0);}
for(let i=0;i<pool.supports.length;i++){const row=pool.supports[i],o=g.sort([...new Set([...row[0],f.forced_O7])]);add([o,...row.slice(1)],{source:"compact016",source_row:i,added_forced_O7:f.forced_O7},1);}
const candidates=[...possible.values()].sort((a,b)=>a.priority-b.priority||a.removedX-b.removedX||a.removedO-b.removedO);
let found=null,tried=0,unknown=0,falseCount=0;
for(const proposal of candidates){queries++;if(!g.match(g.prepare(proposal.row,x,before),x))continue;tried++;checks++;const v=local.check(proposal.row);if(v.result==="TRUE"){found=proposal;break;}if(v.result==="UNKNOWN"){unknown++;break;}falseCount++;if(tried>=256)break;}
results.push({H7_index:id,historical_X8:xp,unique_cropped_rows:candidates.length,matching_local_checks:tried,locally_false_rows:falseCount,unknown_local:unknown,positive:!!found});
if(found){
 positive.push({H7_index:id,historical_X8:xp,x9:x,before_o8:before,row:found.row,origin:found.origin,removed_X_cells:found.removedX,removed_O_cells:found.removedO});
 const other=four.entries.find(e=>e.H7_index===pairs[id]),image=g.transform(found.row),xx=g.sort(x.map(g.xy)),oo=g.sort(before.map(g.xy)),mapped=g.xy(xp);
 eq(xx,g.sort([...other.frame.base_x,mapped,34]),"XY actual X9");eq(oo,g.sort([...other.frame.before_o,32]),"XY actual O8");
 queries++;ok(g.match(g.prepare(image,xx,oo),xx),"Fresh XY matching");checks++;ok(local.check(image).result==="TRUE","Fresh XY local games");
 positive.push({H7_index:pairs[id],historical_X8:mapped,x9:xx,before_o8:oo,row:image,origin:{source:"XY_of_current_positive",parent:id,historical_X8:xp},removed_X_cells:found.removedX,removed_O_cells:found.removedO});
}
}}
const remaining=previous.remaining.map(e=>({H7_index:e.H7_index,historical_X8:e.historical_X8.filter(xp=>!positive.some(p=>p.H7_index===e.H7_index&&p.historical_X8===xp))}));
const stats=local.stats();delete stats.elapsed_ms;
return{format:"REMAINING-FOUR-H9-REFINEMENT-V1",candidate_only:true,complete_source:false,original_unknown:10,matching_queries:queries,local_candidate_checks:checks,
positive_targets:positive.length,remaining_targets:10-positive.length,results,positive,remaining,local_statistics:stats,
maximum_matching_rows_tested_per_representative:256,native_or_public_python_execution:false,source_validity_inherited:false,no_impossibility_inference:true};
}