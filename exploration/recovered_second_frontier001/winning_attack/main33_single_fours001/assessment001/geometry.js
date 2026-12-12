(function main33SingleFourAssessment(sha256Bytes) {
"use strict";
const assert=(p,m)=>{if(!p)throw Error(m||"assert");};
const R=(() => {
"use strict";
const A=(x,m)=>{if(!x)throw Error(m||"assert");};
const ALL=Array.from({length:125},(_,p)=>p),BASE=[1,33,93],BEFORE=[0,4,31,62,63,124];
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
A(wins.size===11,"wins");A(fours.size===5223,"four counts");
return {format:"MAIN33-SINGLE-FOUR-ROOT-CENSUS-V1",geometry_only:true,complete_source:false,
 base_x:BASE,before_o6:BEFORE,raw_positions:choose(116,4),line_count:L.length,
 X_win_count:wins.size,win_indices:[...wins].sort((a,b)=>a-b),required_single_four_count:fours.size,
 required:[...fours.values()].sort((a,b)=>a.index-b.index),lines:L};
})();
const B=new Set(R.base_x),D=new Set(R.before_o6),L=R.lines,ALL=Array.from({length:125},(_,p)=>p);
const sorted=a=>[...a].sort((a,b)=>a-b),key=a=>sorted(a).join(",");
const vars=ALL.filter(p=>!B.has(p)&&!D.has(p)),rank=new Map(vars.map((p,i)=>[p,i]));
const choose=(n,k)=>{if(n<k)return 0;let z=1;for(let i=1;i<=k;i++)z=z*(n-i+1)/i;return Math.round(z);};
const index=x=>sorted(x).filter(p=>!B.has(p)).reduce((n,p,i)=>n+choose(rank.get(p),i+1),0);
const comb=(a,k)=>{let out=[];function f(i,r){if(r.length===k){out.push(r);return;}for(;i<=a.length-k+r.length;i++)f(i+1,r.concat(a[i]));}f(0,[]);return out;};
assert(vars.length===116);
assert(L.every((a,i)=>L.slice(0,i).every(b=>a.filter(p=>b.includes(p)).length<=1)));
const live=L.filter(l=>!l.some(p=>D.has(p)));
assert(Math.max(...live.map(l=>l.filter(p=>B.has(p)).length))===1);
const flags=new Uint8Array(R.raw_positions),forkRoots=new Map();
for(const i of R.win_indices)flags[i]=1;for(const t of R.required)flags[t.index]=2;
for(let i=0;i<live.length;i++)for(let j=0;j<i;j++){
 const a=live[i],b=live[j],meet=a.filter(p=>b.includes(p));
 if(!meet.length||B.has(meet[0]))continue;
 const p=meet[0],na=3-a.filter(q=>B.has(q)).length,nb=3-b.filter(q=>B.has(q)).length;
 if(na+nb>4)continue;
 for(const xa of comb(a.filter(q=>!B.has(q)&&q!==p),na))for(const xb of comb(b.filter(q=>!B.has(q)&&q!==p),nb)){
  const x=new Set([...B,...xa,...xb]),left=7-x.size;if(left<0)continue;
  for(const ex of comb(ALL.filter(q=>!x.has(q)&&!D.has(q)&&q!==p),left)){
   const xx=new Set([...x,...ex]),i=index(xx);if(flags[i]===1||flags[i]===2)continue;
   const tails=live.filter(l=>l.filter(q=>xx.has(q)).length===3).map(l=>l.filter(q=>!xx.has(q)));
   if(tails.some((a,k)=>tails.slice(0,k).some(b=>a.some(q=>b.includes(q))))){flags[i]=3;forkRoots.set(i,sorted(xx));}
  }
 }
}
const counts=[0,0,0,0];for(const f of flags)counts[f]++;
assert(counts.join(",")==="7154975,11,5223,36");
const flagsHash=sha256Bytes(flags);
assert(flagsHash==="a0ff4d74b225df3c8d2b6a538a066f0fcaa39edddd6a8260eee002c51ed08da1");
function classify(x,o) {
 const hs=new Set(),tails=[];
 for(const l of L){if(l.some(p=>o.has(p)))continue;const n=l.filter(p=>x.has(p)).length;
  if(n===5)return {kind:"X_win",holes:[],constraints:[]};
  if(n===4)hs.add(l.find(p=>!x.has(p)));
  if(n===3)tails.push(l.filter(p=>!x.has(p)));
 }
 const constraints=[];
 for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++)if(tails[i].some(p=>tails[j].includes(p)))constraints.push(sorted(new Set([...tails[i],...tails[j]])));
 return {kind:hs.size>1?"double_four":hs.size?"single_four":constraints.length?"quiet_fork":"quiet",holes:sorted(hs),constraints};
}
const stats={parents:R.required.length,H8_bindings:0,distinct_actual_H8:0,quiet:0,single_four:0,double_four:0,quiet_fork:0,X_win:0,empty_safe_reply:0,parents_with_forced_child:0};
const distinct=new Set(),forced=[],bad=[];
for(const t of R.required) {
 const x=new Set(t.x7),o=new Set([...D,t.hole]),threes=[],twos=[];
 assert(classify(x,D).holes.join(",")===String(t.hole));
 for(const l of L){if(l.some(p=>o.has(p)))continue;const n=l.filter(p=>x.has(p)).length;assert(n<=3);
  if(n===3)threes.push(l);else if(n===2)twos.push(l);}
 let hasForced=false,childCount=0;
 for(const xp of ALL){if(x.has(xp)||o.has(xp))continue;childCount++;
  const xx=new Set([...x,xp]),hs=new Set(),tails=[];
  for(const l of threes){const tail=l.filter(p=>!x.has(p));if(tail.includes(xp))hs.add(tail.find(p=>p!==xp));else tails.push(tail);}
  for(const l of twos)if(l.includes(xp))tails.push(l.filter(p=>!xx.has(p)));
  const constraints=[];
  for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++)if(tails[i].some(p=>tails[j].includes(p)))constraints.push(new Set([...tails[i],...tails[j]]));
  const kind=hs.size>1?"double_four":hs.size?"single_four":constraints.length?"quiet_fork":"quiet";
  const safe=sorted(hs.size?hs:ALL.filter(p=>!xx.has(p)&&!o.has(p))).filter(p=>constraints.every(c=>c.has(p)));
  stats.H8_bindings++;stats[kind]++;if(!safe.length)stats.empty_safe_reply++;
  distinct.add(key(xx)+"|"+key(o));
  if(kind==="single_four"){
   hasForced=true;const slow=classify(xx,o);assert(slow.kind===kind&&slow.holes.join(",")===sorted(hs).join(","));
   forced.push({index:t.index,xp,x8:sorted(xx),before_o7:sorted(o),reply:[...hs][0]});
  }
  if(!safe.length||kind==="double_four"||kind==="quiet_fork")bad.push({index:t.index,xp,kind,holes:sorted(hs)});
 }
 assert(childCount===111);if(hasForced)stats.parents_with_forced_child++;
}
stats.distinct_actual_H8=distinct.size;
assert(stats.H8_bindings===579753&&stats.quiet===579609&&stats.single_four===144&&stats.parents_with_forced_child===72);
assert(distinct.size===306249&&!bad.length&&!stats.X_win);
const forcedBoards=new Set(),finalGroups=new Map(),h9Boards=new Set();
let h9Bindings=0;
for(const t of forced){
 const o=sorted([...t.before_o7,t.reply]),k=key(t.x8)+"|"+key(o);
 forcedBoards.add(key(t.x8)+"|"+key(t.before_o7));
 const group=finalGroups.get(k)||{x8:t.x8,o8:o,bindings:[]};group.bindings.push([t.index,t.xp,t.reply]);finalGroups.set(k,group);
 let n=0;
 for(const xp of ALL){if(t.x8.includes(xp)||o.includes(xp))continue;n++;h9Bindings++;
  const x=new Set([...t.x8,xp]);assert(classify(x,new Set(o)).kind==="quiet","nonquiet forced H9");
  h9Boards.add(key(x)+"|"+key(o));
 }
 assert(n===109);
}
assert(forcedBoards.size===72&&finalGroups.size===36&&h9Bindings===15696&&h9Boards.size===3924);
assert([...finalGroups.values()].every(g=>g.bindings.length===4));
const sameFrame=[30,123,121].map(b=>({fixed_mark:b,parent_indices:R.required.filter(t=>t.x7.includes(b)).map(t=>t.index)}));
assert(sameFrame.every(s=>s.parent_indices.length===52));
assert(new Set(sameFrame.flatMap(s=>s.parent_indices)).size===156);
return {format:"MAIN33-SINGLE-FOUR-FEASIBILITY-V1",geometry_only:true,complete_source:false,
 source_frame:{base_x:R.base_x,before_o6:R.before_o6,raw_positions:R.raw_positions,required_positions:R.raw_positions-11,counts,classification_sha256:flagsHash},
 line_count:109,lines:L,excluded_win_indices:R.win_indices,
 required_four_roots:R.required.map(t=>({index:t.index,x7:t.x7,reply:t.hole})),
 quiet_fork_roots:[...forkRoots].sort((a,b)=>a[0]-b[0]).map(([index,x7])=>({index,x7})),
 all_four_child_census:stats,forced_H8_bindings:forced,
 forced_final_groups:[...finalGroups.values()].sort((a,b)=>key(a.x8).localeCompare(key(b.x8))||key(a.o8).localeCompare(key(b.o8))),
 H9_after_forced_reply:{ordered_bindings:h9Bindings,distinct_actual_X9_before_O8:h9Boards.size,all_quiet:true},
 same_frame_fixed_mark_subsets:sameFrame,
 current_3342_zero_indices_reconstructed_here:false,
 certificate_existence_or_new_source_validity_inferred:false};
})