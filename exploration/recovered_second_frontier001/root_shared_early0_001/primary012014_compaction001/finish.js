function finishPrimary012014Compaction(u,create,kernelRaw,pool012Raw,pool014Raw,targetRaw,firstBatches,frequencyBatches,closedUnknown){
"use strict";
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),api=create(u,kernelRaw,pool012Raw,pool014Raw,targetRaw),indices=api.target_indices,initial=api.initial_rows,unknownBytes=u.b64decode(api.diagnostic_union_unknown_base64);
function combine(batches,rows){
 const tokens=[],seenIndices=[],used=new Set(),expectedPool=u.rawMeta(u.bytes(u.encoded(rows)));let queries=0,at=0;
 for(const b of batches){
  ok(b.start===at&&Number.isInteger(b.end)&&b.end>b.start&&b.end<=60395&&!b.only_original_unknown,"Contiguous full scan");
  eq(b.proposed_rows,expectedPool,"Exact scanned row pool");
  const raw=u.b64decode(b.tokens_base64);u.checked(raw,b.tokens_pin,256*1024);ok(raw.length===b.indices.length*4&&b.indices.length===b.end-b.start,"Exact token bytes");
  const v=new DataView(raw.buffer,raw.byteOffset,raw.byteLength),localUsed=new Set();let positive=0;
  for(let j=0;j<b.indices.length;j++){const n=v.getUint32(j*4,true),index=b.indices[j];ok(n<=rows.length&&index===indices[at+j],"Exact selected token domain");const priorUnknown=!!(unknownBytes[index>>>3]&(1<<(index&7)));ok(!!n===!priorUnknown,"Fresh scan reproduces exact candidate-union bits");tokens.push(n);seenIndices.push(index);if(n){used.add(n-1);localUsed.add(n-1);positive++;}}
  ok(b.covered===positive&&b.unknown===b.indices.length-positive&&b.selected_witnesses_freshly_checked===positive,"Witness count consistency");
  eq(b.used_rows,[...localUsed].sort((a,b)=>a-b),"Exact used rows");ok(b.gains_over_original_union===0&&b.losses_against_original_union===0,"No claimed gains or losses");
  ok(Number.isSafeInteger(b.matching_queries)&&b.matching_queries>=positive,"Matching query counter");queries+=b.matching_queries;at=b.end;
 }
 eq(seenIndices,indices,"Complete60395 target roster");ok(at===60395&&tokens.filter(Boolean).length===51812,"Exact fresh full census");
 return{tokens,used:[...used].sort((a,b)=>a-b),queries};
}
const first=combine(firstBatches,initial),usage=new Uint32Array(initial.length);for(const n of first.tokens)if(n)usage[n-1]++;
const order=first.used.slice().sort((a,b)=>usage[b]-usage[a]||a-b),frequencyRows=order.map(i=>initial[i]),second=combine(frequencyBatches,frequencyRows),kept=second.used.map(i=>order[i]),values=new Map();
for(const i of kept)values.set(u.encoded(initial[i]),{row:initial[i],origin:api.initial_origins[i]});
for(const i of kept){const row=api.swapped(initial[i]),key=u.encoded(row);if(!values.has(key)){const o=api.initial_origins[i];values.set(key,{row,origin:{source:o.source,source_row:o.source_row,XY:!o.XY}});}}
const sorted=[...values].sort((a,b)=>a[0]<b[0]?-1:a[0]>b[0]?1:0),rows=sorted.map(([k,v])=>v.row),origins=sorted.map(([k,v])=>v.origin),positions=new Map(sorted.map(([k,v],i)=>[k,i+1])),sources={"012":u.parse(pool012Raw),"014":u.parse(pool014Raw)};
ok(initial.length===4414&&first.used.length===3685&&kept.length===3333&&rows.length===3388,"Deterministic compact census");
for(let i=0;i<rows.length;i++){const row=rows[i],o=origins[i];ok(Object.hasOwn(sources,o.source)&&Number.isInteger(o.source_row)&&o.source_row>=0&&o.source_row<sources[o.source].supports.length&&typeof o.XY==="boolean","Exact row origin");const original=sources[o.source].supports[o.source_row];eq(o.XY?api.swapped(original):original,row,"Original or exact XY row value");ok(positions.has(u.encoded(api.swapped(row))),"Final XY closure");}
eq(closedUnknown.proposed_rows,u.rawMeta(u.bytes(u.encoded(rows))),"Exact final closed pool");ok(closedUnknown.start===0&&closedUnknown.end===60395&&closedUnknown.only_original_unknown===true,"Full original012 unknown scan");eq(closedUnknown.indices,api.original_unknown_indices,"All original012 unknown indices");
const tail=u.b64decode(closedUnknown.tokens_base64);u.checked(tail,closedUnknown.tokens_pin,64*1024);ok(tail.length===10793*4,"Residual token length");const tv=new DataView(tail.buffer,tail.byteOffset,tail.byteLength);
let residualPositive=0;for(let j=0;j<closedUnknown.indices.length;j++){const i=closedUnknown.indices[j],n=tv.getUint32(j*4,true);ok(n<=rows.length&&!!n===!(unknownBytes[i>>>3]&(1<<(i&7))),"Final closed-pool residual equality");if(n)residualPositive++;}
ok(residualPositive===2210&&closedUnknown.covered===2210&&closedUnknown.unknown===8583&&closedUnknown.gains_over_original_union===0&&closedUnknown.losses_against_original_union===0,"No residual change after closure");
const tokens=second.tokens.map(n=>n?positions.get(u.encoded(initial[order[n-1]])):0),raw=new Uint8Array(60395*4),v=new DataView(raw.buffer),unknown=new Uint8Array(29267);
tokens.forEach((n,i)=>{ok(Number.isInteger(n)&&n>=0&&n<=rows.length,"Selected witness row retained unchanged");v.setUint32(i*4,n,true);if(!n)unknown[indices[i]>>>3]|=1<<(indices[i]&7);});
eq(u.rawMeta(unknown),api.diagnostic_union_unknown,"Exact8583 residual bytes");
const selector={encoding:"SELECTED-COLEX-UINT32-LE-V1",target_mask:api.target_mask,entries:60395,one_based_support_indices:true,...u.rawMeta(raw),base64:u.b64encode(raw)};
const unknownBitset={encoding:"LSB0-COLEX-UNKNOWN-BITSET-V1",universe:234136,...u.rawMeta(unknown),set_bits:8583,base64:u.b64encode(unknown)};
const candidate={format:"PRIMARY012014-COMPACT-PROPOSALS-V1",candidate_only:true,complete_source:false,frame:api.frame,source_pools:api.sources,target_file:api.target_file,target_count:60395,candidate_covered_targets:51812,unknown_targets:8583,unknown_bitset:unknownBitset,supports:rows,origins,source_row_indices_zero_based:true,XY_closed:true,saved_selectors_used:false,fresh_local_games:false,fresh_public_runtime:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
const pop=n=>{let k=0;for(;n;n&=n-1)k++;return k;};function cmp(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const d=cmp(a[i],b[i]);if(d)return d;}return a.length-b.length;}return a-b;}
const importRows=rows.slice().sort((a,b)=>a[2].reduce((n,h)=>n+pop(h),0)-b[2].reduce((n,h)=>n+pop(h),0)||cmp(a,b)),maskCount=new Set(rows.flatMap(row=>row[2])).size;
const counts={original012_rows:3540,original014_rows:3290,deduplicated_original_union:4367,initial_XY_added_rows:47,initial_XY_closed_rows:4414,first_witness_rows:3685,frequency_witness_rows:3333,final_XY_added_rows:55,final_XY_closed_rows:3388,selected_targets:60395,covered_targets:51812,unknown_targets:8583};
const audit={format:"PRIMARY012014-COMPACTION-AUDIT-V1",candidate_only:true,complete_source:false,sources:api.sources,target_file:api.target_file,target_mask:api.target_mask,kernel:api.kernel,counts,unknown_bitset:u.rawMeta(unknown),all_selected_witnesses_freshly_checked:true,all_remaining_unknowns_freshly_checked_after_XY:true,original_and_XY_row_values_preserved:true,original_candidate_union_bits_exactly_reproduced:true,recorded_matching_queries:{initial:first.queries,frequency:second.queries,closed_original012_unknowns:closedUnknown.matching_queries},candidate:u.rawMeta(u.bytes(u.encoded(candidate))),selector:u.rawMeta(raw),normalized_pool:u.rawMeta(u.bytes(u.encoded(rows))),normalized_import_pool:u.rawMeta(u.bytes(u.encoded(importRows))),distinct_import_masks:maskCount,query_bound:{support_cap:4096,initial_import_rows:3388,two_passes:2,at_most_two_admissions_per_query:true,extra_interrupted_query_allowance_per_pass:1,maximum_safe_queries_per_pass:176,maximum_rows_at176:4096,suggested_queries_per_pass:160,maximum_rows_at160:4032,spare_rows_at160:64},fresh_local_games:false,fresh_public_runtime:false,source_validity_adopted:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
return{candidate,selector,audit,frequency_order:order};
}
