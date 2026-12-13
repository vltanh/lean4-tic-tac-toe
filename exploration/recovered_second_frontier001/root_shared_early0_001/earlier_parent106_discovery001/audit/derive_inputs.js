function deriveEarlierParent106Inputs(u,refs){
"use strict";
const geo=eval("("+refs.geometry+")")({}),M=eval("("+refs.matching+")")(geo.lines),XY=eval("("+refs.XY+")"),local=eval("("+refs.local+")");
const candidate=u.parse(refs.candidate),source=u.parse(refs.source),oldHints=u.parse(refs.global_hints),X6=[0,1,20,60,106,120],O5=[4,31,33,62,91],O6=[...O5,104],sort=a=>a.slice().sort((a,b)=>a-b);
u.ok(candidate.format==="HARD24-EARLIER-PARENT106-GAIN-RETAINED-PROPOSALS-V1"&&candidate.candidate_only===true&&candidate.complete_source===false&&u.same(candidate.H6_X,X6)&&candidate.early_O6===104,"exact candidate input");
u.ok(source.frames.length===3&&candidate.frames.length===3&&oldHints.mask_count===961&&oldHints.masks.length===961,"source shapes");
const swap=p=>p===100?106:p===106?100:p;
function swapped(row){const[o,a,m]=row,n=[0,0,0,0,0],other=[0,1,2].filter(k=>k!==a);for(let p=0;p<125;p++){const c=[p/25|0,(p/5|0)%5,p%5];if(m[c[a]]&(1<<(5*c[other[0]]+c[other[1]]))){const q=swap(p),d=[q/25|0,(q/5|0)%5,q%5];n[d[a]]|=1<<(5*d[other[0]]+d[other[1]]);}}return[sort(o.map(swap)),a,n];}
function pop(v){let n=0;for(;v;v&=v-1)n++;return n;}
function cmp(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const n=cmp(a[i],b[i]);if(n)return n;}return a.length-b.length;}return a-b;}
const cache=new Map();let calls=0,nodes=0,reconstructed=0,selectedTotal=0;
function checkLocal(row){const[o,a,m]=row,other=[0,1,2].filter(k=>k!==a),edges=Array.from({length:5},()=>[]);for(const line of geo.lines){if(line.some(p=>o.includes(p)))continue;const c=line.map(p=>[p/25|0,(p/5|0)%5,p%5]);if(c.some(v=>v[a]!==c[0][a]))continue;let e=0;for(const v of c)e|=1<<(5*v[other[0]]+v[other[1]]);edges[c[0][a]].push(e&m[c[0][a]]);}for(const es of edges){const k=es.slice().sort((a,b)=>a-b).join(",");if(!cache.has(k)){u.ok(calls<2000&&nodes<3000000,"local aggregate bound");const r=local(es,{nodes:100000,memo:50000,millis:10000});calls++;nodes+=r.nodes;u.ok(r.result===true,"retained proposal local game");cache.set(k,true);}}}
const frames=[],auditFrames=[],allMasks=new Set(oldHints.masks);
for(let j=0;j<3;j++){
 const cf=candidate.frames[j],sf=source.frames[j],name=["h7","virtual_x32","virtual_x34"][j],endpoint=j===1?32:34,base=j===0?X6:sort([...X6,90,endpoint]),before=j===0?O6:sort([...O6,30,endpoint===32?34:32]),variables=geo.B.filter(p=>!base.includes(p)&&!before.includes(p)),raw=variables.length;
 const frame={name:j===0?"earlier_parent106_early104_h7":"earlier_parent106_virtual_x"+endpoint+"_h9",base_x:base,before_o:before,degree:1,variables,raw};
 u.ok(cf.name===name&&sf.name===name&&u.same(cf.base_x,base)&&u.same(cf.before_o,before)&&raw===[113,109,109][j]&&cf.supports.length===[22,22,35][j]&&cf.origins.length===cf.supports.length,"exact frame");
 const chosen=variables.map((_,i)=>i).filter(i=>j!==0||variables[i]!==90),rows=[];
 for(let i=0;i<cf.supports.length;i++){const row=cf.supports[i],o=cf.origins[i];u.ok(Number.isSafeInteger(o.source_row)&&o.source_row>=0&&o.source_row<sf.supports.length&&o.XY===true,"origin");let r=XY(sf.supports[o.source_row]);if(o.kind==="swap_100_variable"){u.ok(o.variable===106,"swap variable");r=swapped(r);}else u.ok(o.kind==="unchanged","origin kind");u.ok(u.same(r,row),"reconstructed row");reconstructed++;
  u.ok(row.length===3&&row[0].length===before.length+1&&u.same(row[0],sort([...new Set(row[0])]))&&before.every(p=>row[0].includes(p))&&!base.some(p=>row[0].includes(p))&&Number.isInteger(row[1])&&row[1]>=0&&row[1]<=2&&row[2].length===5&&row[2].every(h=>Number.isInteger(h)&&h>=0&&h<1<<25),"normalized flat row");
  checkLocal(row);row[2].forEach(h=>allMasks.add(h));rows.push({row,origin:o});
 }
 rows.sort((a,b)=>a.row[2].reduce((s,h)=>s+pop(h),0)-b.row[2].reduce((s,h)=>s+pop(h),0)||cmp(a.row,b.row));
 u.ok(new Set(rows.map(x=>JSON.stringify(x.row))).size===rows.length,"distinct imports");
 const values=Array(raw).fill(0),retained=[],hist={};let frameQueries=0;
 for(const {row}of rows){const p=M.prepare(row),hits=[];for(let i=0;i<raw;i++){frameQueries++;if(M.match(p,sort([...base,variables[i]])))hits.push(i);}u.ok(hits.length>0,"actual import witness");if(hits.some(i=>!values[i])){retained.push(row);for(const i of hits)if(!values[i])values[i]=retained.length;}}
 for(const cell of variables){const s=geo.status(sort([...base,cell]),before);u.ok(s.max<5&&s.holes.length<=1,"actual nonwinning/single-block board");hist[s.max]=(hist[s.max]||0)+1;}
 const missing=chosen.filter(i=>!values[i]),unknown=missing.map(i=>variables[i]),covered=chosen.length-missing.length;
 u.ok(covered===[95,97,108][j]&&u.same(unknown,cf.unknown),"fresh full-domain coverage");selectedTotal+=chosen.length;
 const supports=rows.map(x=>x.row);frames.push({name,frame,required:chosen.length,selected_indices:chosen,supports,origins:rows.map(x=>x.origin),candidate_covered:covered,unknown_indices:missing,unknown_cells:unknown,candidate_only:true,complete_source:false});
 auditFrames.push({name,frame,selected:chosen.length,input_rows:supports.length,normalized_pool_sha256:u.sha(u.bytes(u.encoded(supports))),expected_retained_after_full_import:retained.length,candidate_covered:covered,unknown:unknown.length,unknown_cells:unknown,selector:values,matching_queries:frameQueries,live_max_histogram:hist});
}
u.ok(reconstructed===79&&selectedTotal===330,"exact corpus totals");
const counterX=sort([...X6,90]),counterO=sort([...O6,30]),counter=geo.status(counterX,counterO);
u.ok(counter.max<=2&&!geo.lines.some(l=>l.every(p=>counterO.includes(p))),"counter safety");
u.ok(geo.lines.some(l=>l.every(p=>counterO.includes(p)||p===32||p===34)&&l.includes(32)&&l.includes(34)),"counter endpoints line");
const targets={format:"EARLIER-PARENT106-EARLY104-TARGETS-V1",candidate_only:true,complete_source:false,parent_variable:106,X6,before_O5:O5,O6:104,all_X7_interfaces:113,H7_frame:frames[0].frame,special_X7:90,mandatory_O7:30,special_H7_index:frames[0].frame.variables.indexOf(90),direct_selected_indices:frames[0].selected_indices,pure_virtual_frames:frames.slice(1).map(f=>f.frame),all_virtual_X9_interfaces:218,post_O7_x:counterX,post_O7_o:counterO,counter_endpoints:[32,34],expected_current_seed_coverage:{direct:95,virtual_x32:97,virtual_x34:108},current_unknowns:{direct:17,virtual_x32:12,virtual_x34:1},source_strategy_claimed:false,conditional_composition:"Requires fresh admission of all330 pure book bindings and the ordinary CounterDefenseGeneral controller with actual free-cell rank; candidate completion alone is not source validity.",XY_companion:{X6:sort(X6.map(p=>25*((p/5|0)%5)+5*(p/25|0)+p%5)),O6:24},input_candidate:u.rawMeta(u.bytes(refs.candidate))};
const seeds={format:"EARLIER-PARENT106-EARLY104-PROPOSAL-SEEDS-V1",candidate_only:true,complete_source:false,frames,input_pins:{candidate:u.rawMeta(u.bytes(refs.candidate)),original_hard24:u.rawMeta(u.bytes(refs.source))},native_or_public_admission:false};
const hints={format:"EARLIER-PARENT106-EARLY104-MASK-HINTS-V1",candidate_only:true,complete_source:false,mask_count:allMasks.size,masks:[...allMasks].sort((a,b)=>a-b),sources:{prior_hints:u.rawMeta(u.bytes(refs.global_hints)),candidate:u.rawMeta(u.bytes(refs.candidate))},untrusted_Finder_hints_only:true};
const audit={format:"EARLIER-PARENT106-INPUT-DERIVATION-AUDIT-V1",candidate_only:true,complete_source:false,raw_frame_boards:331,selected_targets:330,initial_candidate_covered:300,initial_unknown:30,origin_rows_reconstructed:reconstructed,local_games:calls,local_nodes:nodes,local_unknowns:0,fresh_matching_queries:M.attempts(),mask_count:allMasks.size,counter_live_X_max:counter.max,frames:auditFrames,outputs:{seeds:u.rawMeta(u.bytes(u.encoded(seeds))),targets:u.rawMeta(u.bytes(u.encoded(targets))),hints:u.rawMeta(u.bytes(u.encoded(hints)))},original_output_accesses:0,native_public_or_Python_execution_claimed:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
return{seeds:u.encoded(seeds),targets:u.encoded(targets),hints:u.encoded(hints),audit:u.encoded(audit)};
}
