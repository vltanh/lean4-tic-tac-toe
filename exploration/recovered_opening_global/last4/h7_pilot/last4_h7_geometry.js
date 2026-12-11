'use strict';
function assert(p,m){if(!p)throw Error(m||"assertion");}

function last4Geometry(){
 const board=Array.from({length:125},(_,i)=>i),lines=[];
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
  const u=[Math.floor(a/25),Math.floor(a/5)%5,a%5],v=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=v.map((z,i)=>z-u[i]);
  if(!d.every(z=>[-4,0,4].includes(z)))continue;
  lines.push(Array.from({length:5},(_,t)=>25*(u[0]+t*d[0]/4)+5*(u[1]+t*d[1]/4)+u[2]+t*d[2]/4));
 }
 const unique=Array.from(new Map(lines.map(l=>[l.join(","),l])).values());if(unique.length!==109)throw Error("lines");
 const U=(...xs)=>new Set(xs.flatMap(s=>[...s])),minus=(a,...bs)=>{const b=U(...bs);return [...a].filter(p=>!b.has(p));};
 const X3=new Set([0,1,4]),O2=new Set([33,62]);
 const live=(o)=>unique.filter(l=>!l.some(p=>o.has(p)));
 function cls(x,o){
  const ls=live(o),holes=new Set(),ts=[],wins=[];
  for(const l of ls){const n=l.filter(p=>x.has(p)).length;if(n===5)wins.push(l);if(n===4)holes.add(l.find(p=>!x.has(p)));if(n===3)ts.push(l.filter(p=>!x.has(p)));}
  const forkAt=board.filter(p=>!x.has(p)&&!o.has(p)&&ts.filter(t=>t.includes(p)).length>=2);
  return {win:wins.length>0,holes:[...holes].sort((a,b)=>a-b),forkAt:forkAt,maxLive:Math.max(0,...ls.map(l=>l.filter(p=>x.has(p)).length)),triples:ts.length};
 }
 function bound(o,axis){
  let cost=0,cross=0,details=[];
  for(let layer=0;layer<5;layer++){
   let rows=new Set(),cols=new Set(),diag=0,empty=true;
   for(const p of o){let z=[Math.floor(p/25),Math.floor(p/5)%5,p%5];if(z[axis]===layer)empty=false;}
   for(const l of live(o)){const cs=l.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]);if(!cs.every(z=>z[axis]===layer))continue;const ats=[0,1,2].filter(a=>a!==axis);if(cs.every(z=>z[ats[0]]===cs[0][ats[0]]))rows.add(cs[0][ats[0]]);else if(cs.every(z=>z[ats[1]]===cs[0][ats[1]]))cols.add(cs[0][ats[1]]);else diag++;}
   const r=rows.size,c=cols.size;let b=Math.max(3*Math.min(r,c),2*Math.max(r,c));if((r===4&&c===3)||(r===3&&c===4))b=Math.max(b,10);if(empty)b=Math.max(b,16);cost+=b;details.push({rows:r,cols:c,diagonals:diag,min:b});
  }
  for(const l of live(o)){const z=l.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5][axis]);if(new Set(z).size>1)cross++;}
  return {axis,total:cost+2*cross,local:cost,cross,details};
 }
 const starts=[];
 for(const q of minus(board,X3,O2)){
  const o=U(O2,[q]),c=cls(X3,o),carriers=live(X3).filter(l=>l.filter(p=>o.has(p)).length>=2);
  starts.push({q,maxLiveX:c.maxLive,liveOpairLines:carriers});
 }
 const frames=[];
 for(const q of []){
  const o3=U(O2,[q]),carrier=live(X3).find(l=>l.filter(p=>o3.has(p)).length===2),trio=carrier.filter(p=>!o3.has(p));
  for(const g of trio){
   const o5=U(o3,trio.filter(p=>p!==g)),base=U(X3,[g]),vars=minus(board,base,o5),counts={total:0,wins:0,quiet:0,singleFour:0,multipleFour:0,quietFork:0},special=[];
   for(let j=1;j<vars.length;j++)for(let i=0;i<j;i++){
    const x=U(base,[vars[i],vars[j]]),c=cls(x,o5);counts.total++;
    if(c.win)counts.wins++;else if(c.holes.length>1)counts.multipleFour++;else if(c.holes.length===1)counts.singleFour++;else {counts.quiet++;if(c.forkAt.length)counts.quietFork++;}
    if(c.holes.length||c.forkAt.length){const post=c.holes.length===1?cls(x,U(o5,c.holes)):null;special.push({x:[...x].sort((a,b)=>a-b),holes:c.holes,forkAt:c.forkAt,postMax:post?.maxLive??null});}
   }
   const feasible=minus(board,base,o5).map(reply=>({reply,bounds:[0,1,2].map(a=>bound(U(o5,[reply]),a).total)})).filter(r=>Math.min(...r.bounds)<=113);
   const forcedCapacityExcluded=special.filter(s=>s.holes.length===1&&Math.min(...[0,1,2].map(a=>bound(U(o5,s.holes),a).total))>113);
   frames.push({q,ghost:g,base:[...base].sort((a,b)=>a-b),before_o5:[...o5].sort((a,b)=>a-b),variableCount:vars.length,counts,special,feasibleReplyBounds:feasible,forcedCapacityExcluded});
  }
 }
 return {board,lines:unique,cls,bound,live,U,minus};
}
function binom2(n){return n*(n-1)/2;}
function binom3(n){return n*(n-1)*(n-2)/6;}
function analyseH7(ghost,h){
 const mate=ghost===41?83:41,base=[0,1,4,ghost],o=[3,20,33,62,104,mate].sort((a,b)=>a-b),B=new Set(base),O=new Set(o),vars=h.minus(h.board,B,O),live=h.live(O),mark=new Uint8Array(125);
 for(const p of base)mark[p]=1;
 const cls=()=>{
  let max=0;const holes=new Set(),tails=[],tripleLines=[];
  for(const l of live){let n=0;for(const p of l)n+=mark[p];max=Math.max(max,n);
   if(n===4)holes.add(l.find(p=>!mark[p]));else if(n===3){tails.push(l.filter(p=>!mark[p]));tripleLines.push(l);}
  }
  const pivots=new Set();for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++){
   if(tails[i][0]===tails[j][0]&&tails[i][1]===tails[j][1])continue;
   for(const p of tails[i])if(tails[j].includes(p))pivots.add(p);
  }
  return {max,holes:[...holes].sort((a,b)=>a-b),fork_pivots:[...pivots].sort((a,b)=>a-b),triples:tripleLines};
 };
 const h6={raw:0,wins:0,current_fours:0,quiet_forks:0,with_live_triple:0,max_live:0};
 for(let j=1;j<vars.length;j++)for(let i=0;i<j;i++){
  const z=h.cls(h.U(B,[vars[i],vars[j]]),O);h6.raw++;h6.wins+=+z.win;h6.current_fours+=+(z.holes.length>0);h6.quiet_forks+=+(z.forkAt.length>0);h6.with_live_triple+=+(z.maxLive===3);h6.max_live=Math.max(h6.max_live,z.maxLive);
 }
 assert(h6.raw===6555&&h6.wins===0&&h6.current_fours===0&&h6.quiet_forks===0&&h6.with_live_triple===84&&h6.max_live===3,"H6 exact source roots");
 const predecessors=new Uint16Array(6555);
 const counts={raw:0,wins:0,current_fours:0,multiple_holes:0,quiet_forks:0,quiet:0,with_live_triple:0,max_live:0};
 const tactical=[],forcedByHole={},postForcedMax={},forkLegalCounts={},quietSamples=[];
 for(let k=2;k<vars.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
  const extra=[vars[i],vars[j],vars[k]],index=i+binom2(j)+binom3(k);
  assert(index===counts.raw,"colex");
  predecessors[i+binom2(j)]++;predecessors[i+binom2(k)]++;predecessors[j+binom2(k)]++;
  for(const p of extra)mark[p]=1;const s=cls(),x=[...base,...extra].sort((a,b)=>a-b);
  counts.raw++;counts.max_live=Math.max(counts.max_live,s.max);
  if(s.max===5)counts.wins++;
  else if(s.holes.length){counts.current_fours++;if(s.holes.length>1)counts.multiple_holes++;
   for(const q of s.holes)forcedByHole[q]=(forcedByHole[q]||0)+1;
   if(s.holes.length===1){const q=s.holes[0],post=h.cls(new Set(x),h.U(O,[q]));postForcedMax[post.maxLive]=(postForcedMax[post.maxLive]||0)+1;}
  }else if(s.fork_pivots.length)counts.quiet_forks++;else counts.quiet++;
  if(s.triples.length)counts.with_live_triple++;
  if(s.holes.length||s.fork_pivots.length){
   const row={index,extras:extra,x7:x,kind:s.holes.length?"four":"fork",holes:s.holes,fork_pivots:s.fork_pivots,live_triples:s.triples};
   if(row.kind==="fork"){
    const legal=h.minus(h.board,new Set(x),O),safe=legal.filter(q=>{const z=h.cls(new Set(x),h.U(O,[q]));return !z.win&&!z.holes.length&&!z.forkAt.length;});
    row.replies_clearing_fork=safe;forkLegalCounts[safe.length]=(forkLegalCounts[safe.length]||0)+1;
   }
   tactical.push(row);
  }else if(index%17000===0||quietSamples.length<6)quietSamples.push({index,extras:extra,x7:x,kind:"quiet",holes:[],fork_pivots:[]});
  for(const p of extra)mark[p]=0;
 }
 assert(counts.raw===246905&&counts.wins===0&&counts.current_fours===56&&counts.multiple_holes===0&&counts.quiet_forks===0&&counts.quiet===246849,"all degree3 states");
 assert([...predecessors].every(n=>n===113),"all actual H6-X7 bindings");
 assert(h.live(O).filter(l=>l.some(p=>B.has(p))).length===14,"14 live fixed-mark carriers");
 const qBounds=h.minus(h.board,B,O).map(q=>({reply:q,bounds:[0,1,2].map(axis=>h.bound(h.U(O,[q]),axis).total)}));
 const map=new Map(qBounds.map(r=>[r.reply,r]));
 const forcedExcluded=tactical.filter(r=>r.kind==="four"&&r.holes.length===1&&Math.min(...map.get(r.holes[0]).bounds)>111).map(r=>({index:r.index,x7:r.x7,forced:r.holes[0],bounds:map.get(r.holes[0]).bounds}));
 for(const r of tactical)if(r.kind==="four")r.capacity=r.holes.map(q=>map.get(q));else r.capacity_feasible_replies=r.replies_clearing_fork.filter(q=>Math.min(...map.get(q).bounds)<=111);
 return {ghost,mate,base_x:base.sort((a,b)=>a-b),before_o6:o,variables:vars,degree:3,counts,
  h6_counts:h6,predecessor_h6_roots:6555,legal_x7_per_h6:113,ordered_h6_x7_bindings:6555*113,predecessors_per_x7:3,
  base_live_max:h.cls(B,O).maxLive,forced_by_hole:forcedByHole,forced_postblock_max_histogram:postForcedMax,
  fork_legal_reply_counts:forkLegalCounts,forced_capacity_excluded:forcedExcluded,
  reply_capacity_bounds:qBounds,tactical,quiet_samples:quietSamples};
}
function verify(){
 const h=last4Geometry();const frames=[41,83].map(g=>analyseH7(g,h));
 return{format:"LAST4-BODY-COUNTER-H7-GEOMETRY-V1",complete:false,source_certificates_proved:false,lines:h.lines,
  prefix:{x3:[0,1,4],before_o2:[33,62],o3:3,normal_o4:20,normal_o5:104,endpoints:[41,83]},
  source_contract:"For every listed X7 at its fixed before O6, choose a legal O7 and a flat pure certificate at the exact equal-turn X7/O7; current fours force the unique hole. Each full source provides one pure response for all 6555 underlying H6 boards. No virtual OWIN shortcut.",
  frames,
  remaining_prefix_obligations:["early outer setup interceptions","early104 setup interception","both primary endpoints already X-owned"],
  status:"Finite geometry only; no complete H7 source, H6 policy, third root or earlier opening is claimed."};
}
if(typeof module!=="undefined"){module.exports={verify,geometry:last4Geometry};if(require.main===module)process.stdout.write(JSON.stringify(verify(),null,2)+"\n");}
