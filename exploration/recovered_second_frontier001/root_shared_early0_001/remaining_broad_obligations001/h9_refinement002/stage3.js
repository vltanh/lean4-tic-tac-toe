function screenRemainingFourOtherDonors(u,g,makeLocal,refs){
"use strict";const{ok,same,parse,encoded,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m);
const pins={previous:{bytes:1475,sha256:"c160cb4833543d35759da2525b145a444586edd77af9d094e1241f3983b725ab"},
pool:{bytes:445267,sha256:"58b5d3f90e184cfd3d5f21a0af74046d398788c29662df3b72a18fac0508e61b"},
four:{bytes:21200,sha256:"91c49751246b4b89eaebc5afed6ced4c7688dcdac1beed1de04496ce0090532c"},
alternate:{bytes:55797,sha256:"e20bf81243155b48f88f4d7432ac7b9a6e7ed97f4a27afe2846cda35222cf277"}};
for(const[k,p]of Object.entries(pins))eq(rawMeta(bytes(refs[k])),p,"Frozen "+k);
const previous=parse(refs.previous),pool=parse(refs.pool),four=parse(refs.four),alternate=parse(refs.alternate),pairs={39460:169583,122063:124058};
const local=makeLocal(g,{maxStates:500000,maxMillis:15000}),results=[],positive=[];let queries=0,checks=0,timing=0,owins=0;
function crop(row,x,o){const[,axis,masks]=row,ms=masks.slice();let removedX=0,removedO=0;for(const q of [...x,...o]){const ij=g.C[q].filter((_,k)=>k!==axis),bit=1<<(5*ij[0]+ij[1]),l=g.C[q][axis];if(ms[l]&bit){if(x.includes(q))removedX++;else removedO++;ms[l]&=~bit;}}return{row:[o,axis,ms],removedX,removedO};}
for(const id of [39460,122063]){const f=four.entries.find(e=>e.H7_index===id),gap=previous.remaining.find(e=>e.H7_index===id);
for(const xp of gap.historical_X8){let solved=false;
for(const endpoint of [32,34]){if(solved)break;const forced=66-endpoint,x8=g.sort([...f.frame.base_x,xp]),x=g.sort([...x8,forced]),before=g.sort([...f.frame.before_o,endpoint]),possible=new Map();
ok(x8.length===8&&!g.won(x8)&&!g.won(f.frame.before_o)&&!x8.some(p=>before.includes(p))&&before.length===8&&!before.includes(forced),"Actual counter timing");
for(const next of g.B.filter(p=>!x8.includes(p)&&!before.includes(p))){timing++;ok(!g.won([...x8,next]),"X9 before O9 never wins");if(next!==forced){ok(g.won([...before,forced]),"Actual O9 counter win");owins++;}}
function add(row,origin,priority){if(row[0].some(p=>x.includes(p))||row[0].length!==9||!before.every(p=>row[0].includes(p)))return;const cr=crop(row,x,row[0]),key=encoded(cr.row);if(!possible.has(key))possible.set(key,{...cr,origin,priority});}
for(let i=0;i<f.supports.length;i++){const r=f.supports[i];add([g.sort([...new Set([...r[0],endpoint])]),...r.slice(1)],{source:"own_H8",source_row:i,added_O8:endpoint},0);}
for(let i=0;i<alternate.supports.length;i++){const r=alternate.supports[i],o=g.sort([...new Set([...r[0].map(q=>q===34?endpoint:q),f.forced_O7])]);add([o,...r.slice(1)],{source:"alternate005",source_row:i,retargeted_endpoint:34!==endpoint,added_forced_O7:f.forced_O7},1);}
if(endpoint===34)for(let i=0;i<pool.supports.length;i++){const r=pool.supports[i],o=g.sort([...new Set([...r[0].map(q=>q===32?34:q),f.forced_O7])]);add([o,...r.slice(1)],{source:"compact016",source_row:i,retargeted_endpoint:true,added_forced_O7:f.forced_O7},2);}
const candidates=[...possible.values()].sort((a,b)=>a.priority-b.priority||a.removedX-b.removedX||a.removedO-b.removedO);
let found=null,tried=0,unknown=0,falseCount=0;
for(const proposal of candidates){queries++;if(!g.match(g.prepare(proposal.row,x,before),x))continue;tried++;checks++;const v=local.check(proposal.row);if(v.result==="TRUE"){found=proposal;break;}if(v.result==="UNKNOWN"){unknown++;break;}falseCount++;if(tried>=256)break;}
results.push({H7_index:id,historical_X8:xp,O8:endpoint,forced_X9:forced,unique_cropped_rows:candidates.length,matching_local_checks:tried,locally_false_rows:falseCount,unknown_local:unknown,positive:!!found});
if(found){solved=true;positive.push({H7_index:id,historical_X8:xp,O8:endpoint,forced_X9:forced,x9:x,before_o8:before,row:found.row,origin:found.origin,removed_X_cells:found.removedX,removed_O_cells:found.removedO});
 const other=four.entries.find(e=>e.H7_index===pairs[id]),image=g.transform(found.row),xx=g.sort(x.map(g.xy)),oo=g.sort(before.map(g.xy)),mapped=g.xy(xp);
 eq(xx,g.sort([...other.frame.base_x,mapped,forced]),"XY actual X9");eq(oo,g.sort([...other.frame.before_o,endpoint]),"XY actual O8");
 queries++;ok(g.match(g.prepare(image,xx,oo),xx),"Fresh XY matching");checks++;ok(local.check(image).result==="TRUE","Fresh XY local games");
 positive.push({H7_index:pairs[id],historical_X8:mapped,O8:endpoint,forced_X9:forced,x9:xx,before_o8:oo,row:image,origin:{source:"XY_of_current_positive",parent:id,historical_X8:xp},removed_X_cells:found.removedX,removed_O_cells:found.removedO});
}
}}}
const remaining=previous.remaining.map(e=>({H7_index:e.H7_index,historical_X8:e.historical_X8.filter(xp=>!positive.some(p=>p.H7_index===e.H7_index&&p.historical_X8===xp))}));
const stats=local.stats();delete stats.elapsed_ms;
return{format:"REMAINING-FOUR-H9-OTHER-DONORS-V1",candidate_only:true,complete_source:false,original_unknown:10,matching_queries:queries,local_candidate_checks:checks,actual_timing_branches:timing,actual_O9_wins:owins,
positive_targets:positive.length,remaining_targets:10-positive.length,results,positive,remaining,local_statistics:stats,
maximum_matching_rows_tested_per_orientation:256,native_or_public_python_execution:false,source_validity_inherited:false,no_impossibility_inference:true};
}
