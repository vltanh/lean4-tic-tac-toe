/* Independent finite geometry only. No source imports or certificate replay. */
(()=>{
const roots=(() => {
"use strict";
const A=(x,m)=>{if(!x)throw Error(m||"assert");};
const ALL=Array.from({length:125},(_,p)=>p),BASE=[1,91,93],BEFORE=[0,24,31,33,62,124],H=[90,92,94];
const B=new Set(BASE),O=new Set(BEFORE),vars=ALL.filter(p=>!B.has(p)&&!O.has(p)),rank=new Map(vars.map((p,i)=>[p,i]));
const key=x=>[...x].sort((a,b)=>a-b).join(",");
const choose=(n,k)=>{if(n<k)return 0;let z=1;for(let i=1;i<=k;i++)z=z*(n-i+1)/i;return Math.round(z);};
const index=x=>[...x].filter(p=>!B.has(p)).sort((a,b)=>a-b).reduce((s,p,i)=>s+choose(rank.get(p),i+1),0);
const comb=(a,k)=>{let out=[];function f(i,r){if(r.length===k){out.push(r);return;}for(;i<=a.length-(k-r.length);i++)f(i+1,[...r,a[i]]);}f(0,[]);return out;};
const lm=new Map();
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],y=[Math.floor(b/25),Math.floor(b/5)%5,b%5];
 const d=x.map((v,i)=>y[i]-v);if(!d.every(v=>v%4===0&&v>=-4&&v<=4))continue;
 const line=Array.from({length:5},(_,t)=>25*(x[0]+t*d[0]/4)+5*(x[1]+t*d[1]/4)+x[2]+t*d[2]/4);
 lm.set(key(line),line.sort((a,b)=>a-b));
}
const L=[...lm.values()].sort((a,b)=>key(a).localeCompare(key(b))),live=L.filter(l=>!l.some(p=>O.has(p)));
A(L.length===109);const won=x=>L.some(l=>l.every(p=>x.has(p)));
const wins=new Set(),fours=new Map();
for(const l of live){
 const seed=new Set([...BASE,...l]),n=7-seed.size;
 if(n>=0)for(const extra of comb(vars.filter(p=>!seed.has(p)),n))wins.add(index(new Set([...seed,...extra])));
 for(const h of l.filter(p=>!B.has(p))){
  const s=new Set([...BASE,...l.filter(p=>p!==h)]),m=7-s.size;
  if(m<0)continue;
  for(const extra of comb(vars.filter(p=>!s.has(p)&&p!==h),m)){
   const x=new Set([...s,...extra]),i=index(x);if(won(x))continue;
   if(fours.has(i))A(fours.get(i).hole===h,"multiple initial holes");
   fours.set(i,{index:i,x7:[...x].sort((a,b)=>a-b),hole:h});
  }
 }
}
A(wins.size===123,"wins");
const required=[],delegated=[];
for(const r of fours.values()){
 if(r.x7.filter(p=>H.includes(p)).length===2){A(H.filter(p=>!r.x7.includes(p)).join()==r.hole,"carrier");delegated.push(r);}
 else required.push(r);
}
required.sort((a,b)=>a.index-b.index);delegated.sort((a,b)=>a.index-b.index);
A(required.length===4770&&delegated.length===18984,"four counts");
return {format:"MAIN24-OUTSIDE-FOUR-ROOT-CENSUS-V1",geometry_only:true,complete_source:false,
 base_x:BASE,before_o6:BEFORE,raw_positions:choose(116,4),line_count:L.length,
 X_win_count:wins.size,required_single_four_count:required.length,delegated_carrier_four_count:delegated.length,
 required,delegated_indices:delegated.map(r=>r.index),lines:L};
})();
const children=(rootData => {
"use strict";
const A=(v,m)=>{if(!v)throw Error(m||"assert");};
const all=Array.from({length:125},(_,p)=>p),base=rootData.base_x,before=rootData.before_o6,L=rootData.lines;
const won=x=>L.some(l=>l.every(p=>x.has(p)));
const totals={parents:0,child_bindings:0,quiet:0,single_four:0,double_four:0,quiet_fork:0,X_win:0,empty_reply_intersection:0,parents_with_tactical_obstruction:0,actual_O7_wins:0};
const parentReports=[],obstructions=[],distinct=new Set();
for(const r of rootData.required){
 const x=new Set(r.x7),o=new Set([...before,r.hole]);
 A(!x.has(r.hole)&&!before.includes(r.hole)&&!won(x),"root");
 const active=L.filter(l=>!l.some(p=>o.has(p))),critical=[];
 for(const l of active){const e=l.filter(p=>!x.has(p));A(e.length>=2,"unblocked four after mandatory O7");if(e.length<=3)critical.push(e);}
 const counts={child_bindings:0,quiet:0,single_four:0,double_four:0,quiet_fork:0,empty_reply_intersection:0};
 const actualO7=won(o);if(actualO7)totals.actual_O7_wins++;
 for(const xp of all){
  if(x.has(xp)||o.has(xp))continue;counts.child_bindings++;
  const xx=new Set([...x,xp]),tails=[],holes=new Set();
  for(const e of critical){
   const hit=e.includes(xp);
   if(e.length===2){if(hit)holes.add(e.find(p=>p!==xp));else tails.push(e);}
   else if(hit)tails.push(e.filter(p=>p!==xp));
  }
  const constraints=[];
  for(let a=0;a<tails.length;a++)for(let b=a+1;b<tails.length;b++){
   if(tails[a].some(p=>tails[b].includes(p)))constraints.push([...new Set([...tails[a],...tails[b]])].sort((a,b)=>a-b));
  }
  let choices=holes.size?[...holes]:null;
  for(const c of constraints)choices=choices===null?c:choices.filter(p=>c.includes(p));
  const bad=holes.size>1||(choices!==null&&!choices.length);
  let kind=holes.size>1?"double_four":holes.size?"single_four":constraints.length?"quiet_fork":"quiet";
  counts[kind]++;if(bad){counts.empty_reply_intersection++;
   const winningO8=all.filter(p=>!xx.has(p)&&!o.has(p)&&won(new Set([...o,p])));
   obstructions.push({parent_index:r.index,xp,x8:[...xx].sort((a,b)=>a-b),before_o7:[...o].sort((a,b)=>a-b),kind,holes:[...holes].sort((a,b)=>a-b),constraints,actual_O7_win:actualO7,ordinary_winning_O8:winningO8});
  }
  const extras=[...xx].filter(p=>!base.includes(p)).sort((a,b)=>a-b);
  distinct.add(r.hole+":"+extras.join(","));
 }
 A(counts.child_bindings===111,"child count");
 if(counts.empty_reply_intersection)totals.parents_with_tactical_obstruction++;
 totals.parents++;for(const [k,v]of Object.entries(counts))totals[k]+=v;
 parentReports.push({index:r.index,reply:r.hole,...counts});
}
A(totals.parents===4770&&totals.child_bindings===529470,"census");
return {format:"MAIN24-OUTSIDE-FOUR-CHILD-TACTICS-V1",geometry_only:true,complete_source:false,
base_x:base,before_o6:before,scope:"All 4770 required outside-carrier single-four parents; the 2867 current candidate zeros must be selected by fresh original-only native reconstruction.",
totals,distinct_actual_X8_O7_boards:distinct.size,parent_reports:parentReports,tactical_obstructions:obstructions,
limits:["This finite tactical screen does not establish existence of a pure allocation or finite source policy.","No current coverage selector or source validity is assumed.","A pure/finite-pure book must retain all111 legal X8 children and freshly validate every actual terminal."]};
})(roots);
const carriers=(rootData=>{
const L=rootData.lines,all=Array.from({length:125},(_,p)=>p),B=rootData.base_x,O=rootData.before_o6,H=[90,92,94],records=[],distinct=new Map();
const holes=(x,o)=>new Set(L.filter(l=>!l.some(p=>o.has(p))&&l.filter(p=>x.has(p)).length===4).map(l=>l.find(p=>!x.has(p))));
for(const r of rootData.required){const x=new Set(r.x7),o=new Set([...O,r.hole]);const twos=L.filter(l=>!l.some(p=>o.has(p))&&l.filter(p=>x.has(p)).length===3).map(l=>l.filter(p=>!x.has(p)));
for(const xp of all){if(x.has(xp)||o.has(xp))continue;const hs=new Set(twos.filter(t=>t.includes(xp)).map(t=>t.find(p=>p!==xp)));if(!hs.size)continue;if(hs.size!==1)throw Error("double");const h=[...hs][0],xx=new Set([...x,xp]),virtual=new Set([...O,h]),vholes=holes(xx,virtual);
const exchange=H.includes(h)&&H.filter(p=>p!==h).every(p=>xx.has(p))&&vholes.size===1&&[...vholes].includes(r.hole);
const rec={parent_index:r.index,xp,x8:[...xx].sort((a,b)=>a-b),actual_O7:r.hole,actual_forced_O8:h,virtual_frame:exchange?"force"+h:null,virtual_forced_reply:exchange?r.hole:null};
records.push(rec);distinct.set(h+":"+r.hole+":"+rec.x8.join(","),rec);
}}
if(records.length!==576)throw Error("forced count");
const totals={unique_H8:distinct.size,X9_bindings:0,quiet:0,single_four:0,double_four:0,quiet_fork:0,empty_reply_intersection:0},bad=[];
for(const r of distinct.values()){const x=new Set(r.x8),o=new Set([...O,r.actual_O7,r.actual_forced_O8]),critical=L.filter(l=>!l.some(p=>o.has(p))).map(l=>l.filter(p=>!x.has(p)));if(critical.some(e=>e.length<2))throw Error("unblocked");const relevant=critical.filter(e=>e.length<=3);
for(const xp of all){if(x.has(xp)||o.has(xp))continue;totals.X9_bindings++;const tails=[],hs=new Set();
for(const e of relevant){const hit=e.includes(xp);if(e.length===2){if(hit)hs.add(e.find(p=>p!==xp));else tails.push(e);}else if(hit)tails.push(e.filter(p=>p!==xp));}
let choices=hs.size?[...hs]:null,hasFork=false;
for(let i=0;i<tails.length;i++)for(let j=i+1;j<tails.length;j++)if(tails[i].some(p=>tails[j].includes(p))){hasFork=true;const u=[...new Set([...tails[i],...tails[j]])];choices=choices===null?u:choices.filter(p=>u.includes(p));}
const kind=hs.size>1?"double_four":hs.size?"single_four":hasFork?"quiet_fork":"quiet";totals[kind]++;
if(hs.size>1||(choices!==null&&!choices.length)){totals.empty_reply_intersection++;bad.push({x8:r.x8,o8:[...o].sort((a,b)=>a-b),xp,kind,holes:[...hs]});}
}}
return {format:"MAIN24-FORCED-H8-CARRIER-EXCHANGE-ASSESSMENT-V1",geometry_only:true,complete_source:false,ordered_forced_H8:records.length,unique_actual_H8:distinct.size,
carrier_exchange_bindings:records.filter(r=>r.virtual_frame).length,other_forced_bindings:records.filter(r=>!r.virtual_frame).length,next_turn:totals,obstructions:bad,bindings:records};
})(roots);
const post=new Set(carriers.bindings.map(r=>r.x8.join(",")+"|"+[r.actual_O7,r.actual_forced_O8].sort((a,b)=>a-b).join(",")));
return {
format:"MAIN24-OUTSIDE-FOUR-FEASIBILITY-V1",geometry_only:true,complete_source:false,
base_x:roots.base_x,before_o6:roots.before_o6,line_count:roots.line_count,raw_positions:roots.raw_positions,
required_single_fours:roots.required_single_four_count,delegated_carrier_fours:roots.delegated_carrier_four_count,actual_X_wins:roots.X_win_count,
required_indices_and_forced_replies:roots.required.map(r=>[r.index,r.hole]),
child_tactics:children.totals,distinct_actual_X8_O7_boards:children.distinct_actual_X8_O7_boards,
parents_with_forced_H8:children.parent_reports.filter(r=>r.single_four).map(r=>[r.index,r.reply,r.single_four]),
forced_H8:{ordered_bindings:carriers.ordered_forced_H8,distinct_before_O8:carriers.unique_actual_H8,distinct_after_O8:post.size,
carrier_exchange_bindings:carriers.carrier_exchange_bindings,other_forced_bindings:carriers.other_forced_bindings,
next_X9:carriers.next_turn,bindings:carriers.bindings.map(r=>[r.parent_index,r.xp,r.actual_forced_O8,r.virtual_frame]),obstructions:carriers.obstructions},
current_pool:{checkpoint:"582ea8666a0eba520686a3aecda086b8b9e355af",baseline_originals:17283,old_seed_records:16005,new_suffix_records:3051,
expected_retained_originals:36207,expected_candidate_coverage:7075726,expected_remaining_flags:{"0":62486,"1":123,"2":2867,"3":59,"4":18984},
exact_2867_target_indices_not_yet_selected:true},
limitations:["Counts above cover all4770 required single-four parents, not just the current2867 candidate zeros.","Every used shadow and every actual terminal still requires a fresh public check.","The tactical census is not an allocation or finite-policy existence proof.","No search, candidate reconstruction, Python/native execution, source replay or opening completion is asserted."]
};
})()
