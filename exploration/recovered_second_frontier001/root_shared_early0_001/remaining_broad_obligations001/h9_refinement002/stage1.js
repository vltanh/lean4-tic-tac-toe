function screenRemainingFourWith016(u,g,makeLocal,refs){
"use strict";const{ok,same,parse,encoded,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m);
eq(rawMeta(bytes(refs.pool)),{bytes:445267,sha256:"58b5d3f90e184cfd3d5f21a0af74046d398788c29662df3b72a18fac0508e61b"},"Frozen016 compact pool");
eq(rawMeta(bytes(refs.four)),{bytes:21200,sha256:"91c49751246b4b89eaebc5afed6ced4c7688dcdac1beed1de04496ce0090532c"},"Frozen four H8 frames");
eq(rawMeta(bytes(refs.audit)),{bytes:2461,sha256:"2843cefd75c4cc6b5cd0784699a3f2c4f3a87c7e9b9d5ca7a3944013c4949303"},"Frozen18 gaps");
const pool=parse(refs.pool),four=parse(refs.four),prior=parse(refs.audit),rows=pool.supports;
ok(rows.length===3388&&pool.XY_closed===true&&pool.candidate_only===true&&pool.complete_source===false,"Candidate pool only");
const representatives=[39460,122063],pairs={39460:169583,122063:124058};
function crop(row,x,o){const[,axis,masks]=row,ms=masks.slice();let removedX=0,removedO=0;
 for(const q of [...x,...o]){const ij=g.C[q].filter((_,k)=>k!==axis),bit=1<<(5*ij[0]+ij[1]),layer=g.C[q][axis];if(ms[layer]&bit){if(x.includes(q))removedX++;else removedO++;ms[layer]&=~bit;}}
 return{row:[o,axis,ms],removedX,removedO};}
const local=makeLocal(g,{maxStates:500000,maxMillis:15000}),positive=[],results=[];let queries=0,checks=0;
for(const id of representatives){const f=four.entries.find(e=>e.H7_index===id),unknown=prior.rows.find(e=>e.H7_index===id).unresolved_targets;
 for(const xp of unknown){const x=g.sort([...f.frame.base_x,xp,34]),before=g.sort([...f.frame.before_o,32]);
  ok(x.length===9&&!g.won(x)&&!x.some(p=>before.includes(p))&&before.length===8,"Actual forced H9 board");
  const possible=new Map();
  for(let i=0;i<rows.length;i++){const row=rows[i];if(row[0].some(p=>x.includes(p)))continue;const o=g.sort([...new Set([...row[0],f.forced_O7])]);if(o.length!==9||!before.every(p=>o.includes(p)))continue;
   const cr=crop(row,x,o),key=encoded(cr.row);if(!possible.has(key))possible.set(key,{...cr,origin:{source:"compact016",source_row:i,added_forced_O7:f.forced_O7}});}
  const candidates=[...possible.values()].sort((a,b)=>a.removedX-b.removedX||a.removedO-b.removedO||a.origin.source_row-b.origin.source_row);
  let found=null,matchCount=0,unknownLocal=0,falseLocal=0;
  for(const proposal of candidates){queries++;if(!g.match(g.prepare(proposal.row,x,before),x))continue;
   matchCount++;const verdict=local.check(proposal.row);checks++;
   if(verdict.result==="TRUE"){found=proposal;break;}if(verdict.result==="UNKNOWN"){unknownLocal++;break;}falseLocal++;
   if(matchCount>=64)break;
  }
  results.push({H7_index:id,historical_X8:xp,unique_cropped_rows:candidates.length,matching_candidates_checked:matchCount,locally_false_rows:falseLocal,local_unknown:unknownLocal,positive:!!found});
  if(found){positive.push({H7_index:id,historical_X8:xp,x9:x,before_o8:before,row:found.row,origin:found.origin,removed_X_cells:found.removedX,removed_O_cells:found.removedO});
   const other=four.entries.find(e=>e.H7_index===pairs[id]),image=g.transform(found.row),xx=g.sort(x.map(g.xy)),oo=g.sort(before.map(g.xy)),mappedXp=g.xy(xp);
   eq(xx,g.sort([...other.frame.base_x,mappedXp,34]),"Exact XY actual X9");eq(oo,g.sort([...other.frame.before_o,32]),"Exact XY actual O8");
   ok(g.match(g.prepare(image,xx,oo),xx),"Fresh XY target matching");const verdict=local.check(image);ok(verdict.result==="TRUE","Fresh transformed local games");
   positive.push({H7_index:pairs[id],historical_X8:mappedXp,x9:xx,before_o8:oo,row:image,origin:{source:"XY_of_current_positive",parent:id,historical_X8:xp},removed_X_cells:found.removedX,removed_O_cells:found.removedO});
  }
 }}
const stats=local.stats();delete stats.elapsed_ms;
const remaining=prior.rows.map(e=>({H7_index:e.H7_index,historical_X8:e.unresolved_targets.filter(xp=>!positive.some(p=>p.H7_index===e.H7_index&&p.historical_X8===xp))}));
return{format:"REMAINING-FOUR-COMPACT016-H9-SCREEN-V1",candidate_only:true,complete_source:false,original_unknown:18,representative_targets:9,
matching_queries:queries+positive.length/2,proposal_matching_queries:queries,XY_matching_checks:positive.length/2,
local_candidate_checks:checks+positive.length/2,representative_local_checks:checks,XY_local_checks:positive.length/2,positive_targets:positive.length,remaining_targets:18-positive.length,
results,positive,remaining,local_statistics:stats,native_or_public_python_execution:false,source_validity_inherited:false,no_impossibility_inference:true};
}