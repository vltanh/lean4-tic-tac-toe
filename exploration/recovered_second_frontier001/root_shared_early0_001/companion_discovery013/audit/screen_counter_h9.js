function screenRetimingCounterH9Lift(entry,primary,geometry,u,counter){
"use strict";
if(counter===undefined)counter=32;
const {ok,same}=u,B=Array.from({length:125},(_,i)=>i),sort=a=>a.slice().sort((a,b)=>a-b),opposite=66-counter,eq=(a,b,m)=>ok(same(a,b),m);
ok([32,34].includes(counter),"Counter orientation");
const base=sort([...entry.frame.base_x,opposite]),before=sort([...entry.frame.before_o,counter]),variables=B.filter(p=>!base.includes(p)&&!before.includes(p)),targets=entry.unknown_X8.slice();
ok(base.length===8&&before.length===8&&new Set(base).size===8&&new Set(before).size===8&&!base.some(p=>before.includes(p))&&variables.length===109,"H9 frame");
ok(targets.length>0&&targets.every(p=>variables.includes(p)),"Selected H8 continuation cells");
const lines=geometry.lines.map(l=>[...l]),coords=B.map(p=>[p/25|0,(p/5|0)%5,p%5]);ok(lines.length===109,"Geometry");
for(const p of targets){const x=[...base,p];ok(!lines.some(l=>l.every(p=>x.includes(p)))&&Math.max(...lines.filter(l=>!l.some(p=>before.includes(p))).map(l=>l.filter(p=>x.includes(p)).length))<=3,"Actual selected H9 quiet");}
const sourceRows=entry.supports.map((r,i)=>({row:r,origin:{source:"retiming013_H8_seeds",H7_index:entry.H7_index,row:i},reply:r[0].find(p=>!entry.frame.before_o.includes(p))})).concat(primary.supports.map((r,i)=>({row:r,origin:{source:"primary012",row:i},reply:r[0].find(p=>!primary.frame.before_o.includes(p))})));
ok(sourceRows.length<=4096,"Bounded donor input");
const LOCAL_CAP=100000,CACHE_CAP=100000,memo=new Map(),cacheSeen=new Set(),rows=[],origins=[],coverage={},unknown=new Set(targets),seenRows=new Set(),stats={source_rows:sourceRows.length,processed_rows:0,deduplicated_rows:0,structurally_ineligible:0,matching_queries:0,matching_positive:0,matching_rejected:0,local_checked_rows:0,local_true:0,local_false:0,local_unknown:0,local_nodes:0,max_local_row_nodes:0,cache_hits:0,cache_clears:0};
let localNodes=0;class Budget extends Error{}
function defend(edges){if(++localNodes>LOCAL_CAP)throw new Budget();stats.local_nodes++;const key=edges.join(",");if(memo.has(key)){stats.cache_hits++;return memo.get(key);}let result;
if(!edges.length)result=true;
else if(edges.some(e=>(e&(e-1))===0))result=false;
else{let active=0;for(const e of edges)active|=e;result=true;for(let rest=active;rest;){const x=rest&-rest;rest^=x;const short=edges.map(e=>e&~x),threats=[...new Set(short.filter(e=>(e&(e-1))===0))];if(threats.length>1){result=false;break;}let replies=threats.length?threats[0]:active&~x,answer=false;for(;replies;){const y=replies&-replies;replies^=y;const next=[...new Set(short.filter(e=>!(e&y)))].sort((a,b)=>a-b);if(defend(next)){answer=true;break;}}if(!answer){result=false;break;}}}
if(memo.size<CACHE_CAP)memo.set(key,result);return result;}
function matches(slots,excluded,xp){stats.matching_queries++;if(excluded[xp])return false;for(let s=0;s<slots.length;s+=2)if(slots[s].filter(p=>p!==xp).length<2)return false;const owner=new Int16Array(125);owner.fill(-1);const seen=new Int16Array(125);let stamp=0;function aug(s){for(const p of slots[s])if(p!==xp&&seen[p]!==stamp){seen[p]=stamp;if(owner[p]<0||aug(owner[p])){owner[p]=s;return true;}}return false;}
for(let s=0;s<slots.length;s++){stamp++;if(!aug(s))return false;}const counts=new Uint8Array(slots.length);for(let p=0;p<125;p++)if(owner[p]>=0){const s=owner[p];ok(p!==xp&&!base.includes(p)&&!excluded[p]&&slots[s].includes(p),"Actual matching witness");counts[s]++;}ok(counts.every(n=>n===1),"Complete matching witness");return true;}
for(const src of sourceRows){if(!unknown.size)break;stats.processed_rows++;const r=src.row,o=sort([...new Set([...before,src.reply])]),axis=r[1],masks=r[2].slice();
if(o.length!==9||!before.every(p=>o.includes(p))||o.some(p=>base.includes(p))){stats.structurally_ineligible++;continue;}
ok([0,1,2].includes(axis)&&masks.length===5&&masks.every(h=>Number.isInteger(h)&&h>=0&&h<33554432),"Donor shape");
for(const p of [...base,...o]){const xyz=coords[p],ij=xyz.filter((_,a)=>a!==axis);masks[xyz[axis]]&=~(1<<(5*ij[0]+ij[1]));}
const row=[o,axis,masks],key=JSON.stringify(row);if(seenRows.has(key))continue;seenRows.add(key);stats.deduplicated_rows++;
const layer=coords.map(x=>x[axis]),excluded=B.map(p=>{const ij=coords[p].filter((_,a)=>a!==axis);return o.includes(p)||!!(masks[layer[p]]&(1<<(5*ij[0]+ij[1])));});
const slots=lines.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>layer[p]===layer[l[0]])).map(l=>l.filter(p=>!base.includes(p)&&!excluded[p])).sort((a,b)=>a.length-b.length).flatMap(l=>[l,l]);
const hits=[];for(const xp of unknown)if(matches(slots,excluded,xp))hits.push(xp);stats.matching_positive+=hits.length;
if(!hits.length){stats.matching_rejected++;continue;}
const planar=Array.from({length:5},()=>[]);for(const line of lines){if(line.some(p=>o.includes(p))||!line.every(p=>layer[p]===layer[line[0]]))continue;let edge=0;for(const p of line){const ij=coords[p].filter((_,a)=>a!==axis);edge|=1<<(5*ij[0]+ij[1]);}planar[layer[line[0]]].push(edge&masks[layer[line[0]]]);}
if(memo.size>=CACHE_CAP){memo.clear();stats.cache_clears++;}localNodes=0;stats.local_checked_rows++;let passed=false,stopped=false;
try{passed=planar.every(es=>defend([...new Set(es)].sort((a,b)=>a-b)));}catch(e){if(!(e instanceof Budget))throw e;stopped=true;stats.local_unknown++;}
stats.max_local_row_nodes=Math.max(stats.max_local_row_nodes,localNodes);
if(!passed){if(!stopped)stats.local_false++;continue;}stats.local_true++;rows.push(row);origins.push({...src.origin,counter_O8:counter,forced_X9:opposite,operation:"replace_actual_O_set_and_crop_all_fixed_occupied_cells"});for(const xp of hits){coverage[xp]=rows.length;unknown.delete(xp);}
}
const target_indices=targets.map(p=>variables.indexOf(p)).sort((a,b)=>a-b),selector=variables.map(p=>coverage[p]||0);
return{format:"RETIMING44-COUNTER-H9-LIFT-SCREEN-V1",candidate_only:true,complete_source:false,H7_index:entry.H7_index,forced_O7:entry.forced_O7,counter_O8:counter,forced_X9:opposite,frame:{name:"retiming44_counter"+counter+"_h9_"+entry.H7_index,base_x:base,before_o:before,degree:1,raw:109,variables},target_indices,target_X8_cells:sort(targets),supports:rows,origins,proposal_selector:selector,candidate_covered_targets:targets.length-unknown.size,unknown_X8:sort([...unknown]),statistics:stats,limits:{donor_rows:4096,local_nodes_per_row:LOCAL_CAP,local_cache_entries:CACHE_CAP},all_selected_matching_witnesses_checked:true,retained_local_games_replayed:true,native_public_admission_required:true,source_validity_inherited:false};
}
