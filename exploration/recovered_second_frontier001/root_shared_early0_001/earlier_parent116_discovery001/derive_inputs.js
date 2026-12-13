function deriveEarlierParent116Inputs(u,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s)),g=eval("("+refs.geometry+")")({}),M=eval("("+refs.matching+")")(g.lines),local=eval("("+refs.local+")");
const X6=[0,1,20,60,116,120],O5=[4,31,33,62,91],O6=[4,31,33,62,91,104],sort=a=>a.slice().sort((a,b)=>a-b),names=["h7","virtual_x32","virtual_x34"];
const originalBinding=u.parse(refs.source_binding),recovery=u.parse(refs.recovery_receipt),oldHints=u.parse(refs.global_hints),transfer=u.parse(refs.transfer_batch);
u.ok(originalBinding.format==="EARLIER-PARENT106-EARLY104-DISCOVERY001-SOURCE-V1"&&originalBinding.run_id===49143413280&&originalBinding.job_id===151173357567&&originalBinding.head_sha==="c85d37e5e94a6b6005823b0c288bbe35dc129c26","Exact archived original source");
u.ok(recovery.status==="RECOVERED_CANDIDATES_ONLY"&&recovery.candidate_only===true&&recovery.complete_source===false&&recovery.total_targets===330&&recovery.candidate_covered===330&&recovery.retained_support_rows===102,"Archived transport remains candidate-only");
eq(recovery.source_binding,pin(refs.source_binding),"Recovered original binding pin");
for(const k of ["run_id","job_id","run_attempt","head_sha","workflow_path"])eq(recovery.observed_source[k],originalBinding[k],"Recovered source "+k);
u.ok(recovery.observed_source.status==="completed"&&recovery.observed_source.conclusion==="success","Archived producer status");
u.ok(oldHints.format==="EARLIER-PARENT106-EARLY104-MASK-HINTS-V1"&&oldHints.mask_count===1003&&oldHints.masks.length===1003,"Original hint pool");
const prior=transfer.cases.find(v=>v.index===183);u.ok(prior&&prior.variable===116&&prior.early_O6===104&&prior.covered===294&&prior.unknown===36,"Exact prior transfer case");
eq(prior.H6_X,X6,"Earlier parent");u.ok(prior.H6_parent_index===211436&&prior.mirrored_H6_parent_index===133737,"Both H6 identities");
const cache=new Map();let localCalls=0,localNodes=0,sourceRows=0;
function checkLocal(row){const[o,a,m]=row,other=[0,1,2].filter(k=>k!==a),edges=Array.from({length:5},()=>[]);for(const line of g.lines){if(line.some(p=>o.includes(p)))continue;const c=line.map(p=>[p/25|0,(p/5|0)%5,p%5]);if(c.some(v=>v[a]!==c[0][a]))continue;let e=0;for(const v of c)e|=1<<(5*v[other[0]]+v[other[1]]);edges[c[0][a]].push(e&m[c[0][a]]);}for(const es of edges){const key=es.slice().sort((a,b)=>a-b).join(",");if(!cache.has(key)){u.ok(localCalls<2000&&localNodes<3000000,"Bounded local audit");const r=local(es,{nodes:100000,memo:50000,millis:10000});localCalls++;localNodes+=r.nodes;u.ok(r.result===true,"Retained row local recurrence");cache.set(key,true);}}}
function pop(v){let n=0;for(;v;v&=v-1)n++;return n;}
function cmp(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const n=cmp(a[i],b[i]);if(n)return n;}return a.length-b.length;}return a-b;}
const frames=[],audits=[],allMasks=new Set(oldHints.masks),sourcePins={};
for(let j=0;j<3;j++){
 const name=names[j],rawInput=refs[name],table=u.parse(rawInput),endpoint=j===1?32:34,base=j?sort([...X6,90,endpoint]):X6,before=j?sort([...O6,30,endpoint===32?34:32]):O6,variables=g.B.filter(p=>!base.includes(p)&&!before.includes(p));
 sourcePins[name]=pin(rawInput);
 u.ok(table.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&table.candidate_only===true&&table.complete_source===false&&table.parent_variable===106&&table.scope_name===name&&table.fixed_reply===null,"Archived proposal shape");
 u.ok(table.supports.length===[35,31,36][j]&&table.unknown_bitset.set_bits===0,"Original row census only");
 const oldBase=j?sort([0,1,20,60,106,120,90,endpoint]):[0,1,20,60,106,120];
 eq(table.frame.base_x,oldBase,"Exact old base");eq(table.frame.before_o,before,"Identical final-O premise");
 const frame={name:j?"earlier_parent116_virtual_x"+endpoint+"_h9":"earlier_parent116_early104_h7",base_x:base,before_o:before,degree:1,variables,raw:variables.length},chosen=variables.map((_,i)=>i).filter(i=>j!==0||variables[i]!==90);
 u.ok(frame.raw===[113,109,109][j]&&chosen.length===[112,109,109][j],"Exact selected domain");
 const useful=[],allSourceKeys=new Set();
 for(let k=0;k<table.supports.length;k++){
  const row=table.supports[k];sourceRows++;
  u.ok(Array.isArray(row)&&row.length===3&&row[0].length===before.length+1&&u.same(row[0],sort([...new Set(row[0])]))&&before.every(p=>row[0].includes(p))&&!base.some(p=>row[0].includes(p))&&Number.isInteger(row[1])&&row[1]>=0&&row[1]<=2&&row[2].length===5&&row[2].every(h=>Number.isInteger(h)&&h>=0&&h<1<<25),"Current normalized row");
  const key=JSON.stringify(row);u.ok(!allSourceKeys.has(key),"Distinct original rows");allSourceKeys.add(key);row[2].forEach(h=>allMasks.add(h));
  const prepared=M.prepare(row),hits=[];for(let i=0;i<frame.raw;i++)if(M.match(prepared,sort([...base,variables[i]])))hits.push(i);
  if(hits.some(i=>chosen.includes(i))){checkLocal(row);useful.push({row,hits,origin:{source_frame:name,source_row:k,XY:false,kind:"unchanged_parent106_original"}});}
 }
 useful.sort((a,b)=>a.row[2].reduce((s,h)=>s+pop(h),0)-b.row[2].reduce((s,h)=>s+pop(h),0)||cmp(a.row,b.row));
 const values=Array(frame.raw).fill(0),retained=[],hist={};
 for(const item of useful)if(item.hits.some(i=>!values[i])){retained.push(item.row);for(const i of item.hits)if(!values[i])values[i]=retained.length;}
 for(const cell of variables){const s=g.status(sort([...base,cell]),before);u.ok(s.max<5&&s.holes.length<=1,"Current X-before-O geometry");hist[s.max]=(hist[s.max]||0)+1;}
 const missing=chosen.filter(i=>!values[i]),unknown=missing.map(i=>variables[i]),covered=chosen.length-missing.length;
 eq(unknown,prior.frames[j].unknown_cells,"Fresh complete-domain transfer replay");u.ok(covered===[97,92,105][j],"Exact initial coverage");
 const supports=useful.map(v=>v.row),origins=useful.map(v=>v.origin);
 frames.push({name,frame,required:chosen.length,selected_indices:chosen,supports,origins,candidate_covered:covered,unknown_indices:missing,unknown_cells:unknown,candidate_only:true,complete_source:false});
 audits.push({name,frame,selected:chosen.length,source_rows:table.supports.length,input_rows:supports.length,normalized_pool_sha256:u.sha(u.bytes(u.encoded(supports))),expected_retained_after_full_import:retained.length,source_matching_queries:table.supports.length*frame.raw,normalized_pool_board_pairs:useful.length*frame.raw,candidate_covered:covered,unknown:unknown.length,unknown_cells:unknown,selector:values,live_max_histogram:hist});
}
u.ok(sourceRows===102&&M.attempts()<=102*113,"Bounded source row/current-board matching");
const counterX=sort([...X6,90]),counterO=sort([...O6,30]),counter=g.status(counterX,counterO);
u.ok(counter.max<=2&&!g.lines.some(l=>l.every(p=>counterO.includes(p))),"Counter safeTwo sufficient geometry");
u.ok(g.lines.some(l=>l.every(p=>counterO.includes(p)||p===32||p===34)&&l.includes(32)&&l.includes(34)),"Both counter endpoints complete an actual O line");
const targets={format:"EARLIER-PARENT116-EARLY104-TARGETS-V1",candidate_only:true,complete_source:false,parent_variable:116,X6,before_O5:O5,O6:104,H6_parent_index:211436,all_X7_interfaces:113,H7_frame:frames[0].frame,special_X7:90,mandatory_O7:30,special_H7_index:frames[0].frame.variables.indexOf(90),direct_selected_indices:frames[0].selected_indices,pure_virtual_frames:frames.slice(1).map(f=>f.frame),all_virtual_X9_interfaces:218,post_O7_x:counterX,post_O7_o:counterO,counter_endpoints:[32,34],expected_current_seed_coverage:{direct:97,virtual_x32:92,virtual_x34:105},current_unknowns:{direct:15,virtual_x32:17,virtual_x34:4},source_strategy_claimed:false,conditional_composition:"Requires fresh native/public admission of all330 pure book bindings and an ordinary CounterDefenseGeneral controller with actual free-cell rank; candidates alone do not prove a source.",XY_companion:{H6_parent_index:133737,X6:sort(X6.map(p=>25*((p/5|0)%5)+5*(p/25|0)+p%5)),O6:24},prior_transfer_batch:pin(refs.transfer_batch)};
const seeds={format:"EARLIER-PARENT116-EARLY104-PROPOSAL-SEEDS-V1",candidate_only:true,complete_source:false,frames,input_pins:sourcePins,source_binding:pin(refs.source_binding),recovery_receipt:pin(refs.recovery_receipt),native_or_public_admission:false};
const hints={format:"EARLIER-PARENT116-EARLY104-MASK-HINTS-V1",candidate_only:true,complete_source:false,mask_count:allMasks.size,masks:[...allMasks].sort((a,b)=>a-b),sources:{prior_hints:pin(refs.global_hints),original_candidates:sourcePins},untrusted_Finder_hints_only:true};
const audit={format:"EARLIER-PARENT116-INPUT-DERIVATION-AUDIT-V1",candidate_only:true,complete_source:false,raw_frame_boards:331,selected_targets:330,initial_candidate_covered:294,initial_unknown:36,original_rows:sourceRows,origin_rows_reconstructed:frames.reduce((n,f)=>n+f.supports.length,0),local_games:localCalls,local_nodes:localNodes,local_unknowns:0,fresh_matching_queries:M.attempts(),mask_count:allMasks.size,counter_live_X_max:counter.max,frames:audits,outputs:{seeds:pin(u.encoded(seeds)),targets:pin(u.encoded(targets)),hints:pin(u.encoded(hints))},original_output_accesses:0,native_public_or_Python_execution_claimed:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
return{seeds:u.encoded(seeds),targets:u.encoded(targets),hints:u.encoded(hints),audit:u.encoded(audit)};
}
