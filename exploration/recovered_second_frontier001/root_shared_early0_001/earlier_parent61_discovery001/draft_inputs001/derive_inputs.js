function deriveEarlierParent61Inputs(u,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s)),g=eval("("+refs.geometry+")")({}),M=eval("("+refs.matching+")")(g.lines),local=eval("("+refs.local+")"),XY=eval("("+refs.XY+")");
const X6=[0,1,20,60,61,120],O5=[4,31,33,62,91],O6=[4,31,33,62,91,104],sort=a=>a.slice().sort((a,b)=>a-b),names=["h7","virtual_x32","virtual_x34"];
const oldHints=u.parse(refs.global_hints),prepared=u.parse(refs.prepared),transfer=u.parse(refs.transfer_batch);
u.ok(oldHints.format==="EARLIER-PARENT106-EARLY104-MASK-HINTS-V1"&&oldHints.mask_count===1003&&oldHints.masks.length===1003,"Pinned prior hints");
u.ok(prepared.format==="EARLIER-PARENT106116-TRANSFER-PREPARED-V1"&&prepared.candidate_only===true&&prepared.complete_source===false&&prepared.pool.length===260,"Bounded union proposal pool");
eq(transfer.prepared,pin(refs.prepared),"Exact union batch premise");
const prior=transfer.cases.find(v=>v.index===86);u.ok(prior&&prior.variable===61&&prior.early_O6===104&&prior.covered===210&&prior.unknown===120,"Exact frozen transfer case");
eq(prior.H6_X,X6,"Current earlier parent");u.ok(prior.H6_parent_index===29222&&prior.mirrored_H6_parent_index===131361,"Both current H6 identities");
const pool=[],seen=new Map(),sourcePins={},bindingPins={},recoveryPins={};let originalRows=0;
for(const parent of [106,116]){
 const raw=refs["source"+parent],b=u.parse(raw.source_binding),r=u.parse(raw.recovery_receipt),expected=parent===106?{run:49143413280,job:151173357567,head:"c85d37e5e94a6b6005823b0c288bbe35dc129c26",counts:[35,31,36]}:{run:49154036094,job:151207278731,head:"3f494cf43d537b4936b33868d2b672115a3592f9",counts:[32,35,35]};
 u.ok(b.format==="EARLIER-PARENT"+parent+"-EARLY104-DISCOVERY001-SOURCE-V1"&&b.run_id===expected.run&&b.job_id===expected.job&&b.head_sha===expected.head,"Exact archived source identity");
 u.ok(r.status==="RECOVERED_CANDIDATES_ONLY"&&r.candidate_only===true&&r.complete_source===false&&r.total_targets===330&&r.candidate_covered===330&&r.retained_support_rows===102,"Archived candidate-only result");
 eq(r.source_binding,pin(raw.source_binding),"Archived binding pin");for(const k of ["run_id","job_id","run_attempt","head_sha","workflow_path"])eq(r.observed_source[k],b[k],"Observed source "+k);
 u.ok(r.observed_source.status==="completed"&&r.observed_source.conclusion==="success","Archived successful discovery");
 sourcePins[parent]={};bindingPins[parent]=pin(raw.source_binding);recoveryPins[parent]=pin(raw.recovery_receipt);
 for(let j=0;j<3;j++){const name=names[j],t=u.parse(raw.candidates[name]),endpoint=j===1?32:34,base=j?sort([0,1,20,60,parent,120,90,endpoint]):[0,1,20,60,parent,120],before=j?sort([...O6,30,endpoint===32?34:32]):O6;
  sourcePins[parent][name]=pin(raw.candidates[name]);
  u.ok(t.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&t.candidate_only===true&&t.complete_source===false&&t.parent_variable===parent&&t.scope_name===name&&t.fixed_reply===null&&t.supports.length===expected.counts[j],"Exact archived table scope");
  eq(t.frame.base_x,base,"Archived X base");eq(t.frame.before_o,before,"Archived O base");
  for(let k=0;k<t.supports.length;k++){originalRows++;for(const mirrored of [false,true]){
   const row=mirrored?XY(t.supports[k]):t.supports[k],early=mirrored?24:104,origin={source_parent:parent,scope_name:name,source_row:k,XY:mirrored},key=u.encoded([name,early,row]);
   const old=seen.get(key);if(old===undefined){seen.set(key,pool.length);pool.push({scope_name:name,early_O6:early,row,origin,origins:[origin]});}else pool[old].origins.push(origin);
  }}
 }
}
u.ok(originalRows===204&&pool.length===260,"Bounded reconstructed donor union");
eq(pool,prepared.pool.map(e=>({scope_name:e.scope_name,early_O6:e.early_O6,row:e.row,origin:e.origin,origins:e.origins})),"Every original/XY origin reconstructs; saved local flags ignored");
const cache=new Map();let localCalls=0,localNodes=0;
function checkLocal(row){const[o,a,m]=row,other=[0,1,2].filter(k=>k!==a),edges=Array.from({length:5},()=>[]);for(const line of g.lines){if(line.some(p=>o.includes(p)))continue;const c=line.map(p=>[p/25|0,(p/5|0)%5,p%5]);if(c.some(v=>v[a]!==c[0][a]))continue;let e=0;for(const v of c)e|=1<<(5*v[other[0]]+v[other[1]]);edges[c[0][a]].push(e&m[c[0][a]]);}for(const es of edges){const key=es.slice().sort((a,b)=>a-b).join(",");if(!cache.has(key)){u.ok(localCalls<2000&&localNodes<3000000,"Bounded fresh local audit");const r=local(es,{nodes:100000,memo:50000,millis:10000});localCalls++;localNodes+=r.nodes;u.ok(r.result===true,"Current proposal local recurrence");cache.set(key,true);}}}
function pop(v){let n=0;for(;v;v&=v-1)n++;return n;}
function cmp(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const n=cmp(a[i],b[i]);if(n)return n;}return a.length-b.length;}return a-b;}
const frames=[],audits=[],allMasks=new Set(oldHints.masks),currentSelector=new Uint8Array(660);let selectorOffset=0,originRows=0;
for(const e of pool)e.row[2].forEach(h=>allMasks.add(h));
for(let j=0;j<3;j++){
 const name=names[j],endpoint=j===1?32:34,base=j?sort([...X6,90,endpoint]):X6,before=j?sort([...O6,30,endpoint===32?34:32]):O6,variables=g.B.filter(p=>!base.includes(p)&&!before.includes(p));
 const frame={name:j?"earlier_parent61_virtual_x"+endpoint+"_h9":"earlier_parent61_early104_h7",base_x:base,before_o:before,degree:1,variables,raw:variables.length},chosen=variables.map((_,i)=>i).filter(i=>j!==0||variables[i]!==90),selected=new Set(chosen),sourceItems=[];
 u.ok(frame.raw===[113,109,109][j]&&chosen.length===[112,109,109][j],"Exact selected domain");
 let sourceQueries=0;const first=Array(frame.raw).fill(0),usefulTokens=new Set();
 for(let k=0;k<pool.length;k++){const e=pool[k];if(e.scope_name!==name||e.early_O6!==104)continue;const row=e.row;
  u.ok(row.length===3&&row[0].length===before.length+1&&u.same(row[0],sort([...new Set(row[0])]))&&before.every(v=>row[0].includes(v))&&Number.isInteger(row[1])&&row[1]>=0&&row[1]<=2&&row[2].length===5&&row[2].every(h=>Number.isInteger(h)&&h>=0&&h<1<<25),"Normalized original/XY row");
  const rp=M.prepare(row),hits=[];for(let i=0;i<frame.raw;i++){sourceQueries++;if(M.match(rp,sort([...base,variables[i]])))hits.push(i);}
  sourceItems.push({row,hits,origin:{...e.origin,union_row:k,kind:"unchanged_archived_original_or_XY"}});
  for(const i of hits)if(!first[i])first[i]=k+1;
 }
 for(const i of chosen){const token=first[i];currentSelector[selectorOffset++]=token&255;currentSelector[selectorOffset++]=token>>>8;if(token)usefulTokens.add(token);}
 const useful=sourceItems.filter(e=>usefulTokens.has(e.origin.union_row+1));u.ok(useful.length===[6,17,16][j],"Exact gain-witness proposal subset");originRows+=useful.length;
 for(const e of useful){u.ok(!base.some(p=>e.row[0].includes(p)),"Legal current final O");checkLocal(e.row);}
 useful.sort((a,b)=>a.row[2].reduce((s,h)=>s+pop(h),0)-b.row[2].reduce((s,h)=>s+pop(h),0)||cmp(a.row,b.row));
 const values=Array(frame.raw).fill(0),retained=[],hist={},forced=[];
 for(const item of useful)if(item.hits.some(i=>!values[i])){retained.push(item.row);for(const i of item.hits)if(!values[i])values[i]=retained.length;}
 for(const cell of variables){const s=g.status(sort([...base,cell]),before);u.ok(s.max<5&&s.holes.length<=1,"Current X-before-O geometry");hist[s.max]=(hist[s.max]||0)+1;if(s.holes.length)forced.push([cell,s.holes]);}
 const missing=chosen.filter(i=>!values[i]),unknown=missing.map(i=>variables[i]),covered=chosen.length-missing.length;
 eq(unknown,prior.frames[j].unknown_cells,"Fresh complete-domain crossing replay");u.ok(covered===[49,74,87][j],"Exact initial current coverage");
 const supports=useful.map(v=>v.row),origins=useful.map(v=>v.origin);
 frames.push({name,frame,required:chosen.length,selected_indices:chosen,supports,origins,candidate_covered:covered,unknown_indices:missing,unknown_cells:unknown,candidate_only:true,complete_source:false});
 audits.push({name,frame,selected:chosen.length,source_rows:sourceItems.length,input_rows:supports.length,normalized_pool_sha256:u.sha(u.bytes(u.encoded(supports))),expected_retained_after_full_import:retained.length,source_matching_queries:sourceQueries,normalized_pool_board_pairs:useful.length*frame.raw,candidate_covered:covered,unknown:unknown.length,unknown_cells:unknown,selector:values,live_max_histogram:hist,forced});
}
u.ok(selectorOffset===660,"Selected compact selector length");eq(u.rawMeta(currentSelector),{bytes:prior.selector.bytes,sha256:prior.selector.sha256},"Fresh full donor-selector digest");eq(u.b64encode(currentSelector),prior.selector.base64,"Fresh full donor-selector bytes");
u.ok(originRows===39&&M.attempts()<=260*113,"Bounded reconstructed union matching");
const counterX=sort([...X6,90]),counterO=sort([...O6,30]),counter=g.status(counterX,counterO);
u.ok(counter.max<=2&&!g.lines.some(l=>l.every(p=>counterO.includes(p))),"Counter safeTwo sufficient geometry");
u.ok(g.lines.some(l=>l.every(p=>counterO.includes(p)||p===32||p===34)&&l.includes(32)&&l.includes(34)),"Both actual O counter endpoints");
const targets={format:"EARLIER-PARENT61-EARLY104-TARGETS-V1",candidate_only:true,complete_source:false,parent_variable:61,X6,before_O5:O5,O6:104,H6_parent_index:29222,all_X7_interfaces:113,H7_frame:frames[0].frame,special_X7:90,mandatory_O7:30,special_H7_index:frames[0].frame.variables.indexOf(90),direct_selected_indices:frames[0].selected_indices,pure_virtual_frames:frames.slice(1).map(f=>f.frame),all_virtual_X9_interfaces:218,post_O7_x:counterX,post_O7_o:counterO,counter_endpoints:[32,34],expected_current_seed_coverage:{direct:49,virtual_x32:74,virtual_x34:87},current_unknowns:{direct:63,virtual_x32:35,virtual_x34:22},source_strategy_claimed:false,conditional_composition:"Requires fresh native/public admission of all330 pure book bindings and an ordinary CounterDefenseGeneral controller with actual free-cell rank; candidates alone do not prove a source.",XY_companion:{H6_parent_index:131361,X6:sort(X6.map(p=>25*((p/5|0)%5)+5*(p/25|0)+p%5)),O6:24},prior_transfer_batch:pin(refs.transfer_batch)};
const seeds={format:"EARLIER-PARENT61-EARLY104-PROPOSAL-SEEDS-V1",candidate_only:true,complete_source:false,frames,input_pins:sourcePins,source_bindings:bindingPins,recovery_receipts:recoveryPins,union_prepared:pin(refs.prepared),native_or_public_admission:false};
const hints={format:"EARLIER-PARENT61-EARLY104-MASK-HINTS-V1",candidate_only:true,complete_source:false,mask_count:allMasks.size,masks:[...allMasks].sort((a,b)=>a-b),sources:{prior_hints:pin(refs.global_hints),original_candidates:sourcePins,union_prepared:pin(refs.prepared)},untrusted_Finder_hints_only:true};
const audit={format:"EARLIER-PARENT61-INPUT-DERIVATION-AUDIT-V1",candidate_only:true,complete_source:false,raw_frame_boards:331,selected_targets:330,initial_candidate_covered:210,initial_unknown:120,original_rows:originalRows,reconstructed_union_rows:pool.length,origin_rows_reconstructed:originRows,local_games:localCalls,local_nodes:localNodes,local_unknowns:0,fresh_matching_queries:M.attempts(),mask_count:allMasks.size,counter_live_X_max:counter.max,frames:audits,outputs:{seeds:pin(u.encoded(seeds)),targets:pin(u.encoded(targets)),hints:pin(u.encoded(hints))},original_output_accesses:0,native_public_or_Python_execution_claimed:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
return{seeds:u.encoded(seeds),targets:u.encoded(targets),hints:u.encoded(hints),audit:u.encoded(audit)};
}