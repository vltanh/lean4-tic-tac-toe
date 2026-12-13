function finishPrimary012Compaction(u,create,poolText,targetText,originalBatches,frequencyBatches,closedUnknown){
"use strict";
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),api=create(u,poolText,targetText),source=api.source;
function combine(batches,expectedRanges,limit){
 eq(batches.map(b=>[b.start,b.end]),expectedRanges,"Exact contiguous scan ranges");
 const tokens=[],indices=[],used=new Set();let queries=0;
 for(const b of batches){ok(b.only_original_unknown===false&&b.coverage_mismatches===0,"Every candidate bit reproduced");const raw=u.b64decode(b.tokens_base64);u.checked(raw,b.tokens_pin,256*1024);ok(raw.length===b.indices.length*4,"Token length");const view=new DataView(raw.buffer,raw.byteOffset,raw.byteLength);for(let i=0;i<b.indices.length;i++){const n=view.getUint32(i*4,true);ok(n<=limit,"Token bound");tokens.push(n);indices.push(b.indices[i]);if(n)used.add(n-1);}queries+=b.matching_queries;}
 eq(indices,api.target_indices,"Exact colex target domain");ok(tokens.filter(Boolean).length===49602&&tokens.length===60395,"Exact selected census");return{tokens,used:[...used].sort((a,b)=>a-b),queries};
}
const first=combine(originalBatches,[[0,1000],[1000,11000],[11000,21000],[21000,31000],[31000,41000],[41000,51000],[51000,60395]],3540),usage=new Uint32Array(3540);
for(const n of first.tokens)if(n)usage[n-1]++;
const order=first.used.slice().sort((a,b)=>usage[b]-usage[a]||a-b);
const second=combine(frequencyBatches,[[0,12000],[12000,24000],[24000,36000],[36000,48000],[48000,60395]],order.length),kept=second.used.map(i=>order[i]),values=new Map();
for(const i of kept)values.set(u.encoded(source.supports[i]),{row:source.supports[i],origin:{source_row:i,XY:false}});
for(const i of kept){const row=api.swapped(source.supports[i]),key=u.encoded(row);if(!values.has(key))values.set(key,{row,origin:{source_row:i,XY:true}});}
const sorted=[...values].sort((a,b)=>a[0]<b[0]?-1:a[0]>b[0]?1:0),rows=sorted.map(([k,v])=>v.row),origins=sorted.map(([k,v])=>v.origin),positions=new Map(sorted.map(([k,v],i)=>[k,i+1]));
for(const row of rows){ok(positions.has(u.encoded(api.swapped(row))),"Exact XY closure");eq(api.swapped(api.swapped(row)),row,"Row involution");}
ok(first.used.length===3112&&kept.length===2884&&rows.length===2924,"Deterministic compact counts");
eq(closedUnknown.indices,api.original_unknown_indices,"Every previous unknown checked");ok(closedUnknown.start===0&&closedUnknown.end===60395&&closedUnknown.only_original_unknown===true&&closedUnknown.covered===0&&closedUnknown.unknown===10793,"XY closure preserves all unknowns");
const tail=u.b64decode(closedUnknown.tokens_base64);u.checked(tail,closedUnknown.tokens_pin,64*1024);ok(tail.length===10793*4&&Array.from(tail).every(n=>n===0),"Exact zero residual tokens");
const tokens=second.tokens.map(n=>n?positions.get(u.encoded(source.supports[order[n-1]])):0),raw=new Uint8Array(60395*4),view=new DataView(raw.buffer),unknown=new Uint8Array(29267);
tokens.forEach((n,i)=>{ok(Number.isInteger(n)&&n>=0&&n<=rows.length,"Retained positive origin");view.setUint32(i*4,n,true);if(!n){const index=api.target_indices[i];unknown[index>>>3]|=1<<(index&7);}});
eq(u.rawMeta(unknown),api.original_unknown_pin,"Same exact unknown bytes");
const selector={encoding:"SELECTED-COLEX-UINT32-LE-V1",target_mask:api.target_mask_pin,entries:60395,one_based_support_indices:true,...u.rawMeta(raw),base64:u.b64encode(raw)};
const candidate={format:"PRIMARY012-COMPACT-PROPOSALS-V1",candidate_only:true,complete_source:false,frame:api.frame,source_pool:api.pool_pin,target_file:api.target_pin,target_count:60395,candidate_covered_targets:49602,unknown_targets:10793,unknown_bitset:source.unknown_bitset,supports:rows,origins,source_row_indices_zero_based:true,XY_closed:true,saved_selectors_used:false,fresh_local_games:false,fresh_public_runtime:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
const audit={format:"PRIMARY012-COMPACTION-AUDIT-V1",candidate_only:true,complete_source:false,source_pool:api.pool_pin,target_file:api.target_pin,target_mask:api.target_mask_pin,raw_H8:234136,selected_H8:60395,candidate_covered_H8:49602,unknown_H8:10793,unknown_bitset:api.original_unknown_pin,source_rows:3540,first_witness_originals:3112,frequency_witness_originals:2884,XY_closed_rows:2924,original_rows_not_needed_by_selected_witnesses:656,net_pool_reduction:616,XY_added_rows:40,all49602_selected_matching_witnesses_freshly_checked:true,all10793_unknowns_freshly_checked_after_XY:true,selected_witness_row_identity_preserved:true,matching_queries:{initial:first.queries,frequency:second.queries,XY_unknown:closedUnknown.matching_queries},candidate:u.rawMeta(u.bytes(u.encoded(candidate))),selector:u.rawMeta(raw),normalized_pool:u.rawMeta(u.bytes(u.encoded(rows))),query_bound:{support_cap:4096,initial_import_rows:2924,two_passes:2,per_pass_queries:288,extra_interrupted_query_allowance_per_pass:1,at_most_two_admissions_per_query:true,maximum_rows:4080,remaining_slots_at_bound:16},fresh_local_games:false,fresh_public_runtime:false,source_validity_adopted:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
return{candidate,selector,audit,frequency_order:order};
}
