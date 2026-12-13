function screenRetiming011Union(u,indexText,files,oldSeedText){
"use strict";
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),IP={bytes:16182,sha256:"7c1fa12f692dca63e91fcd3332b80c8e066d0ca1877d163fe723e3b0724c8935"};
u.checked(u.bytes(indexText),IP,32768);const index=u.parse(indexText);
ok(index.candidate_member_count===52&&index.classification==="RECOVERED_CANDIDATES_ONLY","Exact original candidate index");
const wanted=[748,753,1369,1438,1444,38578,42546,103098,104248,106877,108032,123740,140876,171301,181797,197571,198061,203431,203833,246791,246903,246904],Q=Array.from({length:125},(_,i)=>i);
const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5,sort=a=>a.slice().sort((a,b)=>a-b),lines=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const x=xyz(a),y=xyz(z),d=y.map((v,j)=>v-x[j]);if(d.some(v=>v%4))continue;const step=d.map(v=>v/4);if(step.some(v=>Math.abs(v)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2]));}
const keys=new Set(lines.map(l=>l.join(",")));ok(lines.length===109,"109 independent lines");for(const l of lines)ok(keys.has(sort(l.map(xy)).join(",")),"Exact XY line isometry");
eq(sort([4,30,31,33,62,91].map(xy)),[4,30,31,33,62,91],"Before O6 invariant");
const data=[],byID=new Map(),pool=[],origins=[],seen=new Map();
function transformed(row,swap){
 const [oo,axis,masks]=row;ok(Array.isArray(oo)&&oo.length===8&&new Set(oo).size===8&&oo.every(p=>Number.isInteger(p)&&p>=0&&p<125),"Eight actual O cells");
 ok(Number.isInteger(axis)&&axis>=0&&axis<=2&&Array.isArray(masks)&&masks.length===5&&masks.every(h=>Number.isInteger(h)&&h>=0&&h<33554432),"Flat masks");
 const ax=swap?(axis===0?1:axis===1?0:2):axis,H=new Uint8Array(125),ms=[0,0,0,0,0];
 for(let p=0;p<125;p++){const a=xyz(p),rest=[0,1,2].filter(i=>i!==axis);if(masks[a[axis]]&(1<<(5*a[rest[0]]+a[rest[1]]))){const q=swap?xy(p):p,b=xyz(q),r=[0,1,2].filter(i=>i!==ax);H[q]=1;ms[b[ax]]|=1<<(5*b[r[0]]+b[r[1]]);}}
 const o=sort(swap?oo.map(xy):oo),of=new Uint8Array(125);for(const p of o){ok(!H[p],"O outside local support");of[p]=1;}
 const crossing=[];
 for(let i=0;i<lines.length;i++){const l=lines[i];if(l.some(p=>of[p])||l.every(p=>xyz(p)[ax]===xyz(l[0])[ax]))continue;crossing.push({id:i,cells:l.filter(p=>!H[p]&&!of[p])});}
 return {row:[o,ax,ms],H,of,crossing};
}
for(const path of Object.keys(index.files).sort()){
 const pin=index.files[path],raw=files[path];ok(typeof raw==="string","All52 originals");u.checked(u.bytes(raw),pin,65536);
 const t=u.parse(raw);ok(t.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&t.candidate_only===true&&t.complete_source===false&&t.frame.degree===1&&t.frame.raw===111,"Original frame table");
 ok(!byID.has(t.H7_index),"Unique H7 frame");byID.set(t.H7_index,{path,table:t});data.push(t);
 for(let n=0;n<t.supports.length;n++)for(const swap of[false,true]){
  const row=transformed(t.supports[n],swap),key=u.encoded(row.row);if(seen.has(key))continue;
  seen.set(key,pool.length);pool.push(row);origins.push({file:path,source_row:n,xy_swap:swap});
 }
}
ok(data.length===52&&wanted.every(i=>byID.has(i)),"All target parents present");

const SEED={bytes:267074,sha256:"297b1f80df2c58478a4a7bcd6e47548762d4bde832a3d84ffcb8c68c0a6a4a5a"};
u.checked(u.bytes(oldSeedText),SEED,512*1024);const seed=u.parse(oldSeedText);
ok(seed.candidate_only===true&&seed.complete_source===false&&seed.entries.length===52,"Exact prior011 seed corpus");
let oldSeedRows=0;
for(const e of seed.entries){
 ok(byID.has(e.H7_index),"Prior seed frame known");eq(e.frame,byID.get(e.H7_index).table.frame,"Exact prior seed frame");oldSeedRows+=e.supports.length;
 for(let n=0;n<e.supports.length;n++)for(const swap of[false,true]){
  const row=transformed(e.supports[n],swap),key=u.encoded(row.row);if(seen.has(key))continue;
  seen.set(key,pool.length);pool.push(row);origins.push({file:"exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery011/seeds/candidates.json",H7_index:e.H7_index,source_row:n,xy_swap:swap});
 }
}
ok(oldSeedRows===1450,"1450 prior seed rows");

const owner=new Int16Array(125),visit=new Uint32Array(125),sizes=new Uint8Array(109),order=new Uint16Array(218);let stamp=0,queries=0;
function match(edges,x,extra){
 owner.fill(-1);let slots=0,max=0;
 for(let e=0;e<edges.length;e++){let n=0;for(const p of edges[e].cells)if(!x[p]&&p!==extra)n++;if(n<2)return null;sizes[e]=n;max=Math.max(max,n);}
 for(let n=2;n<=max;n++)for(let e=0;e<edges.length;e++)if(sizes[e]===n){order[slots++]=2*e;order[slots++]=2*e+1;}
 function augment(slot){
  const edge=edges[Math.floor(slot/2)].cells;
  for(const p of edge)if(!x[p]&&p!==extra&&visit[p]!==stamp&&owner[p]===-1){visit[p]=stamp;owner[p]=slot;return true;}
  for(const p of edge){if(x[p]||p===extra||visit[p]===stamp)continue;visit[p]=stamp;if(augment(owner[p])){owner[p]=slot;return true;}}
  return false;
 }
 for(let s=0;s<slots;s++){stamp=(stamp+1)>>>0;if(!stamp){visit.fill(0);stamp=1;}if(!augment(order[s]))return null;}
 const assigned=new Int16Array(slots);assigned.fill(-1);for(let p=0;p<125;p++)if(owner[p]>=0){ok(assigned[owner[p]]===-1,"Unique matching slot");assigned[owner[p]]=p;}
 const result=edges.map((e,i)=>[e.id,assigned[2*i],assigned[2*i+1]]),used=new Set();
 for(const[id,a,b]of result){ok(a>=0&&b>=0&&a!==b&&lines[id].includes(a)&&lines[id].includes(b)&&!x[a]&&!x[b]&&a!==extra&&b!==extra&&!used.has(a)&&!used.has(b),"Fresh actual matching witness");used.add(a);used.add(b);}
 return result;
}
const parents=[],witnesses=[];let covered=0,unknown=0;
for(const id of wanted){
 const {path,table:t}=byID.get(id),F=t.frame,xf=new Uint8Array(125);for(const p of F.base_x)xf[p]=1;
 eq(F.before_o,sort([4,30,31,33,62,91,t.forced_O7]),"Actual forced O7 board");
 eq(F.variables,Q.filter(p=>!xf[p]&&!F.before_o.includes(p)),"Actual H8 colex variables");
 const applicable=[];for(let k=0;k<pool.length;k++){const r=pool[k];if(!F.before_o.every(p=>r.of[p])||F.base_x.some(p=>r.of[p]||r.H[p]))continue;applicable.push(k);}
 const selector=[],missing=[],used=new Set(),oldbits=u.b64decode(t.unknown_bitset.base64);let gain=0;
 for(let i=0;i<111;i++){
  const extra=F.variables[i],xx=F.base_x.concat(extra);ok(Math.max(...lines.filter(l=>!l.some(p=>F.before_o.includes(p))).map(l=>l.filter(p=>xx.includes(p)).length))<=3,"Every actual H8 quiet");
  let token=0;for(const k of applicable){const r=pool[k];if(r.of[extra]||r.H[extra])continue;queries++;const witness=match(r.crossing,xf,extra);if(witness){token=k+1;used.add(k);witnesses.push([id,i,k,witness]);break;}}
  selector.push(token);if(token){covered++;if(oldbits[i>>>3]&(1<<(i&7)))gain++;}else{unknown++;missing.push(i);}
 }
 const retained=[...used].sort((a,b)=>a-b),map=new Map(retained.map((r,i)=>[r+1,i+1]));
 parents.push({H7_index:id,forced_O7:t.forced_O7,frame:F,source_table:index.files[path],supports:retained.map(k=>pool[k].row),origins:retained.map(k=>origins[k]),proposal_selector:selector.map(k=>k?map.get(k):0),unknown_indices:missing,unknown_X8:missing.map(i=>F.variables[i]),candidate_covered_targets:111-missing.length,new_candidate_targets:gain,all_targets_have_candidates:missing.length===0});
}
const report={format:"RETIMING44-011-CROSSFRAME-XY-PROPOSAL-SCREEN-V1",candidate_only:true,complete_source:false,source_index:IP,prior_seed:SEED,prior_seed_rows:oldSeedRows,
input_frames:52,input_rows:data.reduce((n,t)=>n+t.supports.length,0),deduplicated_original_XY_rows:pool.length,
selected_parents:22,required_H8:2442,candidate_covered_H8:covered,unknown_H8:unknown,
complete_candidate_parents:parents.filter(p=>p.all_targets_have_candidates).map(p=>p.H7_index),
fresh_actual_matching_queries:queries,selected_matching_witnesses:witnesses.length,
matching_witness_digest:u.rawMeta(u.bytes(u.encoded(witnesses))),
fresh_local_games:false,fresh_public_runtime:false,new_original_job_log_retrievals:0,ordinary_opening_complete:false,concrete_Lean_instance:false};
return {report,parents};
}
