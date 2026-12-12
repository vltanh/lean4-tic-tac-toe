(() => {
"use strict";
const BOARD=Array.from({length:125},(_,i)=>i),BASE=[0,1,120],BEFORE=[4,31,33,60,62,91];
const LEGACY=[317,703,748,753,847,897,902,1369,1438,1444,6412,9567,9722,9729,38578,42546,51129,60818,103098,104248,104270,106877,108032,122453,123718,123740,126593,127881,127903,139473,140853,140876,144058,145438,145485,171301,181797,197571,198061,198066,203431,203833,246791,246903,246904];
const cmp=(a,b)=>{for(let j=0;j<Math.min(a.length,b.length);j++)if(a[j]!==b[j])return a[j]-b[j];return a.length-b.length;};
const key=a=>[...a].sort((a,b)=>a-b).join(",");
function check(ok,message){if(!ok)throw Error(message);}
function choose(n,k){if(k<0||n<k)return 0;let v=1;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;return Math.round(v);}
function lines(){
 const found=new Map();
 for(const p of BOARD)for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  if(!(dx||dy||dz))continue;const a=[Math.floor(p/25),Math.floor(p/5)%5,p%5],v=[dx,dy,dz],r=[];
  for(let i=0;i<5;i++){const b=a.map((x,j)=>x+i*v[j]);if(b.some(x=>x<0||x>=5))break;r.push(25*b[0]+5*b[1]+b[2]);}
  if(r.length===5)found.set(key(r),r.sort((a,b)=>a-b));
 }
 const out=[...found.values()].sort(cmp);check(out.length===109,"109 lines");
 for(let i=0;i<out.length;i++)for(let j=0;j<i;j++)check(out[i].filter(x=>out[j].includes(x)).length<=1,"distinct line intersection");
 return out;
}
const LINES=lines(),VARS=BOARD.filter(x=>!BASE.includes(x)&&!BEFORE.includes(x)),RANK=new Map(VARS.map((x,i)=>[x,i]));
const BIN=Array.from({length:117},(_,n)=>Array.from({length:6},(_,k)=>choose(n,k)));
const LIVE=LINES.filter(l=>!l.some(p=>BEFORE.includes(p)));
const INTO=BOARD.map(p=>LINES.flatMap((l,i)=>l.includes(p)?[i]:[]));
function indexOf(x){
 check(x.length===7&&new Set(x).size===7&&BASE.every(p=>x.includes(p))&&!BEFORE.some(p=>x.includes(p)),"H7 frame");
 const e=x.filter(p=>!BASE.includes(p)).map(p=>RANK.get(p)).sort((a,b)=>a-b);
 check(e.length===4&&e.every(Number.isInteger),"colex variables");
 return e.reduce((s,n,j)=>s+BIN[n][j+1],0);
}
function decode(i,base=BASE,variables=VARS){
 const original=i,k0=7-base.length;check(Number.isInteger(i)&&i>=0&&i<choose(variables.length,k0),"colex index");
 let upper=variables.length-1;const out=[...base];
 for(let k=k0;k>0;k--){while(choose(upper,k)>i)upper--;check(upper>=k-1,"colex digit");out.push(variables[upper]);i-=choose(upper,k);upper--;}
 check(i===0,"colex remainder");out.sort((a,b)=>a-b);if(base===BASE)check(indexOf(out)===original,"colex roundtrip");return out;
}
function flags(x,o){
 const xx=new Uint8Array(125),oo=new Uint8Array(125);for(const p of x)xx[p]=1;for(const p of o)oo[p]=1;
 let xwin=false,owin=false;const holes=new Set(),tails=[],owinReplies=[];
 for(const l of LINES){
  let nx=0,no=0;for(const p of l){nx+=xx[p];no+=oo[p];}
  if(nx===5)xwin=true;if(no===5)owin=true;
  if(!no&&nx===4)holes.add(l.find(p=>!xx[p]));
  if(!no&&nx===3)tails.push(l.filter(p=>!xx[p]));
  if(!nx&&no===4)owinReplies.push(l.find(p=>!oo[p]));
 }
 const constraints=[],cs=new Set();
 for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++){
  if(!tails[i].some(p=>tails[j].includes(p)))continue;
  const u=[...new Set([...tails[i],...tails[j]])].sort((a,b)=>a-b);
  check(u.length===3,"fork tail union");
  if(!cs.has(key(u))){cs.add(key(u));constraints.push(u);}
 }
 let safe=holes.size>1?[]:holes.size?[...holes]:BOARD.filter(p=>!xx[p]&&!oo[p]);
 for(const u of constraints)safe=safe.filter(p=>u.includes(p));
 return {xwin,owin,holes:[...holes].sort((a,b)=>a-b),constraints:constraints.sort(cmp),safe:safe.sort((a,b)=>a-b),owinReplies:[...new Set(owinReplies)].sort((a,b)=>a-b)};
}
function fourTasks(){
 const found=new Map(),wins=new Set(),base=new Set(BASE);
 function extend(fixed,n,except,visit){
  if(n===0){visit([...fixed].sort((a,b)=>a-b));return;}
  check(n===1,"live base incidence implies degree at most one");
  for(const p of BOARD)if(!BEFORE.includes(p)&&!fixed.has(p)&&p!==except)visit([...fixed,p].sort((a,b)=>a-b));
 }
 for(const line of LIVE){
  check(line.filter(p=>base.has(p)).length<=1,"live fixed incidence");
  const whole=new Set([...BASE,...line]);
  if(whole.size<=7)extend(whole,7-whole.size,-1,x=>wins.add(indexOf(x)));
  for(const h of line.filter(p=>!base.has(p))){
   const mandatory=new Set([...BASE,...line.filter(p=>p!==h)]),n=7-mandatory.size;
   if(n<0)continue;
   extend(mandatory,n,h,x=>{
    const f=flags(x,BEFORE);if(f.xwin)return;
    check(f.holes.length===1&&f.holes[0]===h,"unique actual O7");
    const i=indexOf(x),row={index:i,x7:x,reply:h};
    if(found.has(i))check(JSON.stringify(found.get(i))===JSON.stringify(row),"consistent duplicate");
    found.set(i,row);
   });
  }
 }
 check(wins.size===11&&found.size===5223,"exact main60 roots");
 const tasks=[...found.values()].sort((a,b)=>a.index-b.index);
 check(tasks.filter(t=>t.x7.includes(30)).length===52,"X30 four subset");
 return {tasks,byIndex:found,wins:[...wins].sort((a,b)=>a-b)};
}
function legacyIndices(byIndex){
 const base=[0,1,30,120],variables=BOARD.filter(x=>!base.includes(x)&&!BEFORE.includes(x));
 const result=LEGACY.map(i=>{const x=decode(i,base,variables),n=indexOf(x);check(byIndex.has(n),"known45 is exact four");return n;}).sort((a,b)=>a-b);
 check(new Set(result).size===45,"45 rekey");
 return result;
}
function tally(map,key,n=1){map[key]=(map[key]||0)+n;}
function classify(f){
 if(f.xwin)return "XWIN";
 if(f.owin)return "already_OWIN";
 if(f.holes.length>1)return "double_four";
 if(f.holes.length===1)return "single_four";
 if(f.constraints.length)return "quiet_fork";
 return "quiet";
}
function childFlags(xflag,parentCounts,blocked,xp,parentOwinReplies){
 const counts=parentCounts.slice();for(const li of INTO[xp])counts[li]++;
 xflag[xp]=1;const holes=new Set(),tails=[];let xwin=false;
 for(let li=0;li<LINES.length;li++){
  const n=counts[li];if(n===5)xwin=true;
  if(blocked[li])continue;
  if(n===4)holes.add(LINES[li].find(p=>!xflag[p]));
  else if(n===3)tails.push(LINES[li].filter(p=>!xflag[p]));
 }
 const constraints=[],seen=new Set();
 for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++){
  if(!tails[i].some(p=>tails[j].includes(p)))continue;
  const u=[...new Set([...tails[i],...tails[j]])].sort((a,b)=>a-b);
  check(u.length===3,"child tail union");
  if(!seen.has(key(u))){seen.add(key(u));constraints.push(u);}
 }
 let safe=null;
 if(holes.size>1)safe=[];
 else if(holes.size===1)safe=[...holes];
 for(const u of constraints)safe=safe===null?u.slice():safe.filter(p=>u.includes(p));
 const result={xwin,owin:false,holes:[...holes].sort((a,b)=>a-b),constraints:constraints.sort(cmp),safe:safe===null?null:safe.sort((a,b)=>a-b),
  owinReplies:parentOwinReplies.filter(p=>p!==xp)};
 xflag[xp]=0;return result;
}
function run(){
 const {tasks,byIndex,wins}=fourTasks(),legacy=legacyIndices(byIndex),legacySet=new Set(legacy);
 const binding={},unique={},multiplicity={},parentKinds={},forcedReplies={},safeCounts={},constraintCounts={},known45={binding:{},unique:0},exceptions=[];
 let childBindings=0,uniqueBoards=0,owinOptions=0,noSafe=0,parentPostBlockForks=0,maxMultiplicity=0;
 const independentSpot=[];
 for(const t of tasks){
  const xflag=new Uint8Array(125),oflag=new Uint8Array(125);for(const p of t.x7)xflag[p]=1;for(const p of [...BEFORE,t.reply])oflag[p]=1;
  const o7=[...BEFORE,t.reply].sort((a,b)=>a-b),post=flags(t.x7,o7);
  check(!post.xwin&&!post.owin&&post.holes.length===0,"actual forced block");
  if(post.constraints.length)parentPostBlockForks++;
  const counts=LINES.map(l=>l.reduce((s,p)=>s+xflag[p],0)),blocked=LINES.map(l=>l.some(p=>oflag[p]));
  const local={};let localChildren=0;
  for(const xp of BOARD){
   if(xflag[xp]||oflag[xp])continue;
   const xx=[...t.x7,xp].sort((a,b)=>a-b),f=childFlags(xflag,counts,blocked,xp,post.owinReplies),kind=classify(f);
   const predecessors=xx.filter(p=>!BASE.includes(p)).map(p=>indexOf(xx.filter(q=>q!==p))).filter(i=>byIndex.has(i)&&byIndex.get(i).reply===t.reply).sort((a,b)=>a-b);
   check(predecessors.includes(t.index),"every actual board retains own parent");
   const mult=predecessors.length;maxMultiplicity=Math.max(maxMultiplicity,mult);
   tally(binding,kind);tally(local,kind);tally(multiplicity,mult);childBindings++;localChildren++;
   if(legacySet.has(t.index))tally(known45.binding,kind);
   if(t.index!==predecessors[0])continue;
   uniqueBoards++;tally(unique,kind);
   if(predecessors.some(i=>legacySet.has(i)))known45.unique++;
   if(f.owinReplies.length)owinOptions++;
   if(f.safe!==null&&f.safe.length===0)noSafe++;
   if(f.holes.length===1)tally(forcedReplies,f.holes[0]);
   if(f.constraints.length){tally(constraintCounts,f.constraints.length);tally(safeCounts,(f.safe||[]).length);}
   if(kind!=="quiet"){
    const row={representative_parent:t.index,parent_indices:predecessors,first_reply:t.reply,x8:xx,arrival:xp,before_o7:o7,kind,holes:f.holes,constraints:f.constraints,safe_replies:f.safe,actual_O8_wins:f.owinReplies};
    exceptions.push(row);
   }
   if(independentSpot.length<16||kind!=="quiet"){
    const ref=flags(xx,o7);
    check(ref.xwin===f.xwin&&ref.owin===f.owin&&key(ref.holes)===key(f.holes)&&JSON.stringify(ref.constraints)===JSON.stringify(f.constraints),"fresh independent child scan");
    if(f.safe!==null)check(key(ref.safe)===key(f.safe),"independent safe reply");
    check(key(ref.owinReplies)===key(f.owinReplies),"independent O win reply");
    if(independentSpot.length<16)independentSpot.push({parent:t.index,xp,kind});
   }
  }
  check(localChildren===111,"111 legal X8 arrivals");
  for(const [kind,count]of Object.entries(local))if(count)tally(parentKinds,kind);
 }
 check(childBindings===5223*111,"all 579753 bindings");
 let inferredUnique=0;for(const [n,count]of Object.entries(multiplicity)){check(count%Number(n)===0,"complete duplicate classes");inferredUnique+=count/Number(n);}
 check(inferredUnique===uniqueBoards,"unique-board count via multiplicities");
 const report={format:"MAIN60-ALL-FOURS-H8-STRUCTURAL-CENSUS-V1",geometry_only:true,complete_source:false,provider_or_certificate_replay:false,
  base_x:BASE,before_o6:BEFORE,independent_lines:109,raw_H7_roots:choose(116,4),Xwin_roots_excluded:wins.length,
  single_four_parents:tasks.length,child_bindings:childBindings,unique_actual_H8_boards:uniqueBoards,
  duplicate_child_bindings:childBindings-uniqueBoards,bindings_by_kind:binding,unique_boards_by_kind:unique,
  binding_multiplicity_histogram:multiplicity,maximum_predecessors:maxMultiplicity,parent_counts_with_child_kind:parentKinds,
  parent_post_block_forks:parentPostBlockForks,unique_H8_with_actual_O8_win:owinOptions,unique_H8_without_tactical_safe_reply:noSafe,
  forced_O8_reply_histogram:forcedReplies,fork_constraint_count_histogram:constraintCounts,fork_safe_reply_count_histogram:safeCounts,
  exact_completed45_membership_only:{indices:legacy,...known45,completion_is_separate_receipt_premise:true},
  exception_boards:exceptions,independent_scan_sample:independentSpot,
  historical_candidate_four_zero_count:3299,candidate_pool_or_selectors_used:false,
  limits:"Structural census only. Quiet does not imply a pure certificate. The candidate zero subset must be rebuilt from the forthcoming exact pool."};
 return {report,tasks};
}
function deep(report){
 const post=new Map();
 for(const e of report.exception_boards){
  check(e.kind==="single_four"&&e.holes.length===1,"only forced H8 exceptions");
  const o8=[...e.before_o7,e.holes[0]].sort((a,b)=>a-b),k=key(e.x8)+"|"+key(o8);
  if(!post.has(k))post.set(k,{x8:e.x8,o8,origins:[]});
  post.get(k).origins.push({first_reply:e.first_reply,second_reply:e.holes[0],
    parent_indices:e.parent_indices,representative_parent:e.representative_parent,arrival:e.arrival});
 }
 const byKind={},bad=[],owins=[],multiplicities={},seen=new Map();let calls=0,originalHistories=0;
 for(const t of post.values()){
  const own=new Set([...t.x8,...t.o8]);check(t.origins.length===2,"two block orders");
  check(t.origins.every(x=>x.parent_indices.length===2),"two H7 predecessors per H8 board");
  const histories=t.origins.reduce((s,x)=>s+x.parent_indices.length,0);check(histories===4,"four original H7 histories");
  for(const xp of BOARD){
   if(own.has(xp))continue;
   const x9=[...t.x8,xp].sort((a,b)=>a-b),f=flags(x9,t.o8),kind=classify(f);
   calls++;originalHistories+=histories;tally(byKind,kind);
   const k=key(x9)+"|"+key(t.o8);
   if(seen.has(k))seen.get(k).multiplicity++;
   else seen.set(k,{kind,multiplicity:1});
   if(kind!=="quiet")bad.push({x9,before_o8:t.o8,kind,...f});
   if(f.owinReplies.length)owins.push({x9,before_o8:t.o8,replies:f.owinReplies});
  }
 }
 for(const x of seen.values())tally(multiplicities,x.multiplicity);
 check(post.size===54&&calls===5886&&seen.size===5886&&originalHistories===23544,"exact deeper census");
 check(bad.length===0&&owins.length===0,"all H9 quiet without OWIN shortcut");
 return {format:"MAIN60-FORCED-H8-MANDATORY-H9-CENSUS-V1",geometry_only:true,
  distinct_forced_H8_boards:report.exception_boards.length,post_O8_physical_states:post.size,
  H8_block_orders_per_post_O8_state:2,original_H7_histories_per_post_O8_state:4,
  unique_post_O8_X9_bindings:calls,ordered_distinct_H8_to_X9_bindings:2*calls,
  original_H7_history_to_X9_bindings:originalHistories,distinct_actual_H9_boards:seen.size,
  H9_by_kind:byKind,H9_duplicate_class_histogram:multiplicities,actual_O9_win_boards:owins.length,
  exceptions:bad,post_O8_states:[...post.values()],certificate_replay:false};
}
function runAll(){const x=run();return {report:x.report,deep:deep(x.report)};}
return {run,deep,runAll,lines,fourTasks,flags,indexOf,decode,BASE,BEFORE,BOARD};
})()
