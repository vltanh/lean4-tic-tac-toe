'use strict';
// Conditional finite geometry only. No source certificates are proved here.

function sha256(text){
 if([...text].some(c=>c.charCodeAt(0)>127))throw Error("ASCII digest input required");
 const K=[0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2];
 const H=[0x6a09e667,0xbb67ae85,0x3c6ef372,0xa54ff53a,0x510e527f,0x9b05688c,0x1f83d9ab,0x5be0cd19],n=text.length,bytes=new Uint8Array(Math.ceil((n+9)/64)*64);
 for(let i=0;i<n;i++)bytes[i]=text.charCodeAt(i);bytes[n]=128;let bits=n*8;for(let i=0;i<8;i++){bytes[bytes.length-1-i]=bits%256;bits=Math.floor(bits/256);}
 const W=new Int32Array(64),rotr=(x,n)=>(x>>>n)|(x<<(32-n));
 for(let at=0;at<bytes.length;at+=64){
  for(let i=0;i<16;i++)W[i]=(bytes[at+4*i]<<24)|(bytes[at+4*i+1]<<16)|(bytes[at+4*i+2]<<8)|bytes[at+4*i+3];
  for(let i=16;i<64;i++){const a=W[i-15],b=W[i-2];W[i]=(W[i-16]+(rotr(a,7)^rotr(a,18)^(a>>>3))+W[i-7]+(rotr(b,17)^rotr(b,19)^(b>>>10)))|0;}
  let [a,b,c,d,e,f,g,h]=H;
  for(let i=0;i<64;i++){const t1=(h+(rotr(e,6)^rotr(e,11)^rotr(e,25))+((e&f)^(~e&g))+K[i]+W[i])|0,t2=((rotr(a,2)^rotr(a,13)^rotr(a,22))+((a&b)^(a&c)^(b&c)))|0;h=g;g=f;f=e;e=(d+t1)|0;d=c;c=b;b=a;a=(t1+t2)|0;}
  for(const [i,v]of[a,b,c,d,e,f,g,h].entries())H[i]=(H[i]+v)|0;
 }
 return H.map(x=>(x>>>0).toString(16).padStart(8,"0")).join("");
}
function geometry(){
 const lines=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const u=[Math.floor(a/25),Math.floor(a/5)%5,a%5],v=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=v.map((z,i)=>z-u[i]);
 if(d.every(z=>[-4,0,4].includes(z)))lines.push(Array.from({length:5},(_,t)=>25*(u[0]+t*d[0]/4)+5*(u[1]+t*d[1]/4)+u[2]+t*d[2]/4));}
 assert(lines.length===109,"109 distinct lines");assert(new Set(lines.map(l=>l.join(","))).size===109,"unique");
 return lines;
}
function assert(p,message){if(!p)throw Error(message||"assertion");}

function smallAndUnsafe(lines){
 const B=Array.from({length:125},(_,i)=>i),F=[0,1,91],D=[4,20,33,43,62],o6=[...D,104],R=[41,83,104],key=a=>a.slice().sort((a,b)=>a-b).join(",");
 const live=o=>lines.filter(l=>!l.some(p=>o.includes(p)));
 const l6=live(o6),ld=live(D),x=new Uint8Array(125);
 function cls(ls){
  const holes=[],triples=[];let max=0,win=false;
  for(const l of ls){let n=0;for(const p of l)n+=x[p];if(n>max)max=n;if(n===5)win=true;if(n===4)holes.push(l.find(p=>!x[p]));if(n===3)triples.push(l.filter(p=>!x[p]));}
  let forks=[];if(triples.length>1){const hit=new Uint8Array(125);for(const t of triples)for(const p of t)if(++hit[p]===2)forks.push(p);}
  return {win,holes:[...new Set(holes)],forks,max};
 }
 const small=new Map(),groups={},initialBad=[];
 function put(a,kind){const k=key(a);if(!small.has(k))small.set(k,{x:a.slice().sort((a,b)=>a-b),kind});}
 const shared=[...F,41,83],v=B.filter(p=>!shared.includes(p)&&!o6.includes(p));
 for(let j=1;j<v.length;j++)for(let i=0;i<j;i++)put([...shared,v[i],v[j]],"shared");
 groups.shared=small.size;
 for(const u of [41,83]){
  const mate=u===41?83:41,o7=[...o6,mate],base=[...F,u],vars=B.filter(p=>!base.includes(p)&&!o7.includes(p)),lu=live(o7);
  const c={raw:0,wins:0,fours:0,forks:0,inserted:0,initialBad:0};
  for(const p of base)x[p]=1;
  for(let k=2;k<vars.length;k++){x[vars[k]]=1;for(let j=1;j<k;j++){x[vars[j]]=1;for(let i=0;i<j;i++){
   x[vars[i]]=1;c.raw++;const z=cls(lu);
   if(z.win)c.wins++;else if(z.holes.length||z.forks.length){
    if(z.holes.length)c.fours++;else c.forks++;
    const cells=[...base,vars[i],vars[j],vars[k]];put(cells,"ghost"+u);c.inserted++;
    x[u]=0;const prior=cls(ld);if(!prior.win&&!prior.holes.length){initialBad.push({u,x:cells.filter(p=>p!==u).sort((a,b)=>a-b),virtual:z});c.initialBad++;}x[u]=1;
   }
   x[vars[i]]=0;
  }x[vars[j]]=0;}x[vars[k]]=0;}
  for(const p of base)x[p]=0;groups["ghost"+u]=c;
 }
 const counts={total:small.size,wins:0,fours:0,doubles:0,quiet:0,quietForks:0},examples=[];
 for(const row of small.values()){for(const p of row.x)x[p]=1;const z=cls(l6);if(z.win)counts.wins++;if(z.holes.length){counts.fours++;if(z.holes.length>1){counts.doubles++;examples.push(row);}}else{counts.quiet++;if(z.forks.length)counts.quietForks++;}for(const p of row.x)x[p]=0;}
 return {groups,counts,initialBad,small:[...small.values()],examples};
}
function postblockNo104(lines,smallRows){
 const B=Array.from({length:125},(_,i)=>i),F=[0,1,91],D=[4,20,33,43,62],R=[41,83,104],small=new Set(smallRows.map(r=>r.x.join(","))),key=a=>a.slice().sort((a,b)=>a-b).join(",");
 const live=o=>lines.filter(l=>!l.some(p=>o.includes(p))),ld=live(D),x=new Uint8Array(125);
 function cls(ls){
  const holes=[],triples=[];let max=0,win=false;
  for(const l of ls){let n=0;for(const p of l)n+=x[p];if(n>max)max=n;if(n===5)win=true;if(n===4)holes.push(l.find(p=>!x[p]));if(n===3)triples.push(l.filter(p=>!x[p]));}
  const forks=[];if(triples.length>1){const hit=new Uint8Array(125);for(const t of triples)for(const p of t)if(++hit[p]===2)forks.push(p);}
  return {win,holes:[...new Set(holes)],forks,max};
 }
 function inspect(xs,os){x.fill(0);for(const p of xs)x[p]=1;return cls(live(os));}
 const initial={raw:0,wins:0,fours:0,doubles:0,quietForks:0},forced=[],vars=B.filter(p=>!F.includes(p)&&!D.includes(p));
 for(let k=2;k<vars.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){
  const xs=[...F,vars[i],vars[j],vars[k]],c=inspect(xs,D);initial.raw++;if(c.win)initial.wins++;else if(c.holes.length){initial.fours++;if(c.holes.length>1)initial.doubles++;}else if(c.forks.length)initial.quietForks++;if(!c.win&&c.holes.length===1)forced.push({x:xs.sort((a,b)=>a-b),h:c.holes[0],postMax:inspect(xs,[...D,c.holes[0]]).max});
 }
 const counts={forced:forced.length,maxPostLive:Math.max(...forced.map(r=>r.postMax)),allRfree:0,owned104:0,ownedPair:0,h104:0,hPair:0,bothPrimary:0,onePrimary:0,noPrimary:0},bad=[],oneSided=[],bindings=[];
 for(const f of forced)for(const p of B.filter(p=>!f.x.includes(p)&&!D.includes(p)&&p!==f.h)){
  const xx=[...f.x,p].sort((a,b)=>a-b),h=f.h;
  if(xx.includes(104)){counts.owned104++;continue;}
  if(xx.includes(41)||xx.includes(83)){counts.ownedPair++;continue;}
  counts.allRfree++;
  if(h===104){
   counts.h104++;const available=[41,83].filter(u=>{const z=inspect([...f.x,u],[...D,104,u===41?83:41]);return!z.win&&!z.holes.length&&!z.forks.length;});
   if(!available.length)bad.push({kind:"h104_no_safe",f,p});continue;
  }
  if(h===41||h===83){
   counts.hPair++;const u=h===41?83:41,z=inspect([...f.x,u],[...D,h,104]);
   if(z.win||z.holes.length||z.forks.length)bad.push({kind:"hPair_no_safe",f,p,actual:z});continue;
  }
  const avail=[];
  for(const u of [41,83]){
   const target=[...xx,u],vo=[...D,104,u===41?83:41],z=inspect(target,vo);
   if(z.win||z.holes.length!==1||z.holes[0]!==h)continue;
   for(const erased of f.x.filter(p=>!F.includes(p))){
    const source=target.filter(p=>p!==erased),c=inspect(source,vo);
    if(!c.win&&!c.holes.length&&!c.forks.length){avail.push({u,erased,source:source.sort((a,b)=>a-b)});break;}
   }
  }
  if(avail.length===2)counts.bothPrimary++;
  else if(avail.length===1){counts.onePrimary++;const v=avail[0].u,u=v===41?83:41;oneSided.push({x:xx,o:[...D,104,h].sort((a,b)=>a-b),u,v,blocks:[h]});bindings.push({x6:f.x,h,x7:p,available:avail[0]});}
  else{counts.noPrimary++;bad.push({kind:"noPrimary",f,p,xx});}
 }
 return {counts,bad,oneSided,bindings,forced,initial};
}
function oneSidedScreen(lines,initialBad,smallRows){
 const B=Array.from({length:125},(_,i)=>i),F=[0,1,91],D=[4,20,33,43,62],O6=[...D,104].sort((a,b)=>a-b),small=new Set(smallRows.map(r=>r.x.join(","))),key=a=>a.slice().sort((a,b)=>a-b).join(",");
 function classify(xs,os){
  const x=new Uint8Array(125),o=new Uint8Array(125);for(const p of xs)x[p]=1;for(const p of os)o[p]=1;
  const hs=[];let won=false,max=0;
  for(const l of lines){if(l.some(p=>o[p]))continue;let n=0;for(const p of l)n+=x[p];max=Math.max(max,n);if(n===5)won=true;if(n===4)hs.push(l.find(p=>!x[p]));}
  return{won,holes:[...new Set(hs)].sort((a,b)=>a-b),max};
 }
 const choose=(a,k)=>k===0?[[]]:a.flatMap((p,i)=>choose(a.slice(i+1),k-1).map(r=>[p,...r]));
 function retime(xx,blocks,u){
  const k=blocks.length;if(k===0)return small.has(key(xx))?{root:xx.slice().sort((a,b)=>a-b),erased:[],replies:[]}:null;
  const removables=xx.filter(p=>!F.includes(p)&&p!==u);
  for(const erased of choose(removables,k)){
    const base=xx.filter(p=>!erased.includes(p));if(!small.has(key(base)))continue;
    function walk(x,o,remaining,rest,path){
      const cl=classify(x,o);if(cl.won||cl.holes.length!==1||!remaining.includes(cl.holes[0]))return null;
      const h=cl.holes[0],rr=remaining.filter(p=>p!==h);
      if(!rr.length)return {root:base.slice().sort((a,b)=>a-b),erased:[...path,...rest],replies:[...blocks.filter(p=>o.includes(p)),h]};
      for(const p of rest){const z=walk([...x,p],[...o,h],rr,rest.filter(z=>z!==p),[...path,p]);if(z)return z;}
      return null;
    }
    const hit=walk(base,O6,blocks,erased,[]);if(hit)return hit;
  }
  return null;
 }
 const queue=initialBad.map(r=>r.o?r:({x:r.x,o:O6,u:r.u,v:r.u===41?83:41,blocks:[]})),seen=new Set(),counts={nodes:0,forced:0,unsafe_endpoint_calls:0,unsafe_endpoint_retimed:0,safe_endpoint_calls:0,quiet_counter:0,counter_on_forced_unsafe:0,max_blocks:0},obstructions=[],witnesses=[];
 for(let at=0;at<queue.length;at++){
  const n=queue[at],nk=n.u+"|"+key(n.x)+"|"+key(n.o);if(seen.has(nk))continue;seen.add(nk);counts.nodes++;assert(n.x.length===n.o.length&&!n.x.some(p=>n.o.includes(p)),"actual equal state");assert(!n.x.includes(n.u)&&!n.x.includes(n.v)&&!n.o.includes(n.u)&&!n.o.includes(n.v),"free endpoints");assert([20,41,62,83,104].every(p=>n.o.includes(p)||p===n.u||p===n.v),"real counter carrier");counts.max_blocks=Math.max(counts.max_blocks,n.blocks.length);
  if(n.blocks.length>5)throw Error("unexpected depth");
  const occupied=new Set([...n.x,...n.o]);
  for(const p of B.filter(z=>!occupied.has(z))){
   const xx=[...n.x,p],c=classify(xx,n.o);
   if(c.won){obstructions.push({kind:"Xwin",node:n,xp:p});continue;}
   if(p===n.u){counts.unsafe_endpoint_calls++;const witness=retime(xx,n.blocks,n.u);if(witness){counts.unsafe_endpoint_retimed++;witnesses.push({u:n.u,x:xx.slice().sort((a,b)=>a-b),o:n.o,blocks:n.blocks,witness});}else obstructions.push({kind:"no_small_retime",node:n,xp:p,actual:c});continue;}
   if(p===n.v){counts.safe_endpoint_calls++;continue;}
   if(c.holes.length>1){obstructions.push({kind:"multiple_holes",node:n,xp:p,actual:c});continue;}
   if(!c.holes.length){assert(classify(xx,[...n.o,n.u]).holes.length===0,"quiet counter safety");counts.quiet_counter++;continue;}
   const h=c.holes[0];
   if(h===n.u){assert(classify(xx,[...n.o,n.u]).holes.length===0,"forced endpoint counter safety");counts.counter_on_forced_unsafe++;continue;}
   if(h===n.v){obstructions.push({kind:"safe_endpoint_hole",node:n,xp:p,actual:c});continue;}
   const virtual=classify([...xx,n.v],[...n.o,n.u]);assert(!virtual.won&&virtual.holes.length===1&&virtual.holes[0]===h,"same forced shadow reply");counts.forced++;queue.push({x:xx,o:[...n.o,h],u:n.u,v:n.v,blocks:[...n.blocks,h]});
  }
 }
 return {counts,obstructions,witnesses};
}
function extraBindings(lines,s,p,c){
 const B=Array.from({length:125},(_,i)=>i),F=[0,1,91],D=[4,20,33,43,62],O6=[...D,104],R=[41,83,104],small=new Set(s.small.map(r=>r.x.join(","))),key=a=>a.slice().sort((a,b)=>a-b).join(",");
 const won=xs=>lines.some(l=>l.every(p=>xs.includes(p)));
 const holes=(xs,os)=>[...new Set(lines.filter(l=>!l.some(p=>os.includes(p))&&l.filter(p=>xs.includes(p)).length===4).map(l=>l.find(p=>!xs.includes(p))))].sort((a,b)=>a-b);
 const safe=(xs,os)=>{
  if(won(xs)||holes(xs,os).length)return false;const hit=new Uint8Array(125);
  for(const l of lines)if(!l.some(p=>os.includes(p))&&l.filter(p=>xs.includes(p)).length===3)for(const a of l.filter(p=>!xs.includes(p)))if(++hit[a]===2)return false;
  return true;
 };
 const predecessor=[];
 for(const r of s.small){
  const erased=r.x.find(a=>!F.includes(a)&&[41,83].some(u=>r.x.includes(u)&&u!==a)&&!holes(r.x.filter(p=>p!==a),D).length);
  assert(erased!==undefined,"small quiet predecessor");
  predecessor.push({x7:r.x,erased});
 }
 const counts={owned104_take31_same:0,owned104_take31_exchange:0,owned104_owns31_same:0,owned104_owns31_exchange:0,owned104_published_counter81:0,ownedPair_small_exchange:0,ownedPair_safe_primary:0};
 const counter81=[],base=[0,1,31,78,91,104],opposite={26:52,52:26,61:121,121:61};
 for(const f of p.forced)for(const xp of B.filter(a=>!f.x.includes(a)&&!D.includes(a)&&a!==f.h)){
  const xx=[...f.x,xp].sort((a,b)=>a-b),h=f.h;
  if(xx.includes(104)){
   if(h===31){assert(!xx.includes(31),"take31 source disjoint");counts.owned104_take31_same++;}
   else if(!xx.includes(31)){assert(key(holes(xx,[...D,31]))===String(h),"forced take31 exchange");counts.owned104_take31_exchange++;}
   else if(h===78){assert(!xx.includes(78),"owns31 source disjoint");counts.owned104_owns31_same++;}
   else if(!xx.includes(78)){assert(key(holes(xx,[...D,78]))===String(h),"forced owns31 exchange");counts.owned104_owns31_exchange++;}
   else{assert(base.every(a=>xx.includes(a))&&xx.length===7,"published counter81 base");const a=xx.find(a=>!base.includes(a));assert(opposite[a]===h,"exact published retimed entry");counter81.push({x7:xx,hole:h});counts.owned104_published_counter81++;}
  }else if(xx.includes(41)||xx.includes(83)){
   if(R.includes(h)){const u=xx.includes(41)?41:83,mate=u===41?83:41;assert(safe(xx,[...D,104,mate]),"h in R safe primary");counts.ownedPair_safe_primary++;}
   else{assert(small.has(key(xx)),"exact small root");assert(key(holes(xx,O6))===String(h),"small unique forced reply");counts.ownedPair_small_exchange++;}
  }
 }
 for(const w of c.witnesses){
  assert(!won(w.o),"actual O continuation is nonterminal");
  if(w.blocks.length){
   assert(w.blocks.length===1,"at most one common block");const h=w.blocks[0],y=w.witness.root,erased=w.witness.erased;
   assert(y.length===7&&erased.length===1&&small.has(key(y)),"retimed small exact domain");
   assert(key([...y,...erased])===key(w.x),"retimed X equality");
   assert(key(holes(y,O6))===String(h),"retimed source forces actual block");
   assert(key([...O6,h])===key(w.o),"retimed O equality");
  }
 }
 return{counts,counter81,predecessor};
}
async function verify(progress=async()=>{}){
 assert(sha256("abc")==="ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad","sha test");
 const lines=geometry(),s=smallAndUnsafe(lines);
 assert(s.small.length===7877&&s.initialBad.length===714,"domains");
 assert(s.counts.wins===0&&s.counts.fours===1421&&s.counts.doubles===0&&s.counts.quiet===6456&&s.counts.quietForks===24,"small classes");
 assert(new Set(s.initialBad.map(r=>r.x.join(","))).size===714,"one unsafe endpoint at most");
 await progress({phase:"small_and_initial",roots:7877,initial_one_sided:714});
 const p=postblockNo104(lines,s.small);
 assert(p.initial.raw===260130&&p.initial.wins===1&&p.initial.fours===382&&p.initial.doubles===0,"sixth domain");
 assert(p.counts.maxPostLive===2&&p.bad.length===0&&p.counts.bothPrimary===39612&&p.counts.onePrimary===98&&p.counts.noPrimary===0,"postblock sources");
 await progress({phase:"postblock",initial_forced:382,ordered_children:43166});
 const c=oneSidedScreen(lines,[...s.initialBad,...p.oneSided],s.small);
 assert(c.obstructions.length===0&&c.counts.nodes===767&&c.counts.max_blocks===1,"one-sided safety");
 assert(c.counts.forced===114&&c.counts.unsafe_endpoint_calls===767&&c.counts.unsafe_endpoint_retimed===767,"endpoint bindings");
 assert(c.counts.safe_endpoint_calls===767&&c.counts.quiet_counter===84185&&c.counts.counter_on_forced_unsafe===732,"counter domain");
 const e=extraBindings(lines,s,p,c),sorted=a=>a.slice().sort((x,y)=>(JSON.stringify(x)<JSON.stringify(y)?-1:JSON.stringify(x)>JSON.stringify(y)?1:0));
 const delayed=c.witnesses.filter(w=>w.blocks.length);
 assert(delayed.length===53,"delayed small bindings");
 const report={
  format:"SELECTED104-ELIMINATION-CONDITIONAL-GEOMETRY-V2",
  finite_geometry_complete:true,whole_guard_complete:false,source_certificates_replayed:false,
  fixed_x:FROZEN_F,base_o5:FROZEN_D,counter:[20,41,62,83,104],
  assumptions:[
   "The two broad primary families at fixed ghost41/83 are complete on exactly their safe post-O7 domains, with pure or one-response-pure policies.",
   "Completion of the exact 7877 small post-X7 roots against O6=D+104 is required: a legal reply followed by pure or complete one-response-pure continuation. Current discovery candidates are not a complete source theorem.",
   "Completion of the broad take31 contract is required, including the stated forced exchanges; that source remains unproved and this checker does not establish it.",
   "The separately verified owns31 source and four published counter81 retimed entries are used only at their exact declared domains.",
   "Every shadow response is a pure Maker-Breaker response; virtual O wins are never terminal substitutes."
  ],
  required_source_status:{broad41:"separately verified premise; not replayed here",broad83:"separately verified premise; not replayed here",owns31:"separately verified premise; not replayed here",counter81:"published exact four-entry premise; not replayed here",take31:"required complete contract; unproved",small7877:"required complete contract; unproved"},
  selected104_policy_used:false,small_groups:s.groups,
  small_classes:{total:7877,current_four:1421,quiet_without_fork:6432,quiet_fork:24,x_wins:0,multiple_holes:0},
  small_legal_quiet_predecessors:e.predecessor.length,
  sixth_domain:p.initial,postblock:p.counts,retained_owned_routes:e.counts,
  one_sided:c.counts,one_sided_obstructions:[],initial_forced_h_in_R:initialForcedRAdapters(),
  initial_one_sided_sha256:sha256(JSON.stringify(sorted(s.initialBad.map(r=>({u:r.u,x:r.x}))))),
  small_domain_sha256:sha256(JSON.stringify(sorted(s.small.map(r=>r.x)))),
  small_predecessor_bindings_sha256:sha256(JSON.stringify(sorted(e.predecessor))),
  all_one_sided_endpoint_bindings_sha256:sha256(JSON.stringify(sorted(c.witnesses))),
  delayed_small_retimings:sorted(delayed),
  postblock_single_primary_bindings:sorted(p.bindings),
  published_counter81_retimings:sorted(e.counter81),
  timing_proof:{
   safe_endpoint:"Play the other endpoint and adopt the exact primary shadow.",
   unsafe_endpoint:"Use the exact small source; after a common block delete the recorded X cell, force that already-played block in the small root, then consume the deleted cell.",
   forced_unsafe_endpoint:"Playing that forced endpoint is also the actual counter. The other endpoint's shadow supplies its pending pure response.",
   other_forced_hole:"The hole remains uniquely forced in the primary shadow. Consume the actual X move there, play its identical reply, and retain the updated pure shadow.",
   quiet_choice:"Play the unsafe endpoint; the resulting actual board has no X four. Any declined forced endpoint gives a genuine O win on the stated line.",
   max_common_blocks:1,new_one_sided_max_O_round:9,two_sided_global_round_bound_claimed:false,virtual_OWIN_used:false,
   actual_source_callback_execution_claimed:false
  }
 };
 await progress({phase:"complete_finite_geometry",one_sided_boards:767,selected104_source_calls:0});
 return report;
}
function initialForcedRAdapters(){
// Conditional h-in-R adapter gate. No source certificate or callback is replayed.
function check(p,m){if(!p)throw Error(m||"assertion");}
function geometry(){
 const ls=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const u=[Math.floor(a/25),Math.floor(a/5)%5,a%5],v=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=v.map((z,i)=>z-u[i]);
 if(d.every(z=>[-4,0,4].includes(z)))ls.push(Array.from({length:5},(_,t)=>25*(u[0]+t*d[0]/4)+5*(u[1]+t*d[1]/4)+u[2]+t*d[2]/4));}
 check(ls.length===109);return ls;
}
function verify(){
 const lines=geometry(),B=Array.from({length:125},(_,i)=>i),D=[4,20,33,43,62],F=[0,1,91],R=[41,83,104];
 const key=xs=>xs.slice().sort((a,b)=>a-b).join(","),won=x=>lines.some(l=>l.every(p=>x.includes(p)));
 function cls(x,o){
  const holes=[],ts=[];let maximum=0;for(const l of lines){if(l.some(p=>o.includes(p)))continue;const n=l.filter(p=>x.includes(p)).length;maximum=Math.max(maximum,n);if(n===4)holes.push(l.find(p=>!x.includes(p)));if(n===3)ts.push(l.filter(p=>!x.includes(p)));}
  const counts=new Uint8Array(125),forks=[];for(const t of ts)for(const p of t)if(++counts[p]===2)forks.push(p);
  return {holes:[...new Set(holes)],forks,maximum};
 }
 const roots=[
  {h:104,x6:[0,1,26,52,78,91],u:83,v:41},
  {h:41,x6:[0,1,16,66,91,116],u:104,v:83},
  {h:83,x6:[0,1,79,87,91,95],u:104,v:41}
 ];
 const counts={root_states:3,actual_X7:0,primary_endpoint_adoptions:0,unsafe104_take31_exchanges:0,quiet_counters:0,forced_primary_bindings:0,actual_decline_wins:0,possible_common_blocks_before_O7:0,possible_X8_104:0},entries=[],take31=[];
 for(const r of roots){
  const o6=[...D,r.h];check(!won(o6),"actual source entry is nonterminal");check(key(cls(r.x6,D).holes)===String(r.h),"initial unique four");
  check(cls(r.x6,o6).maximum===2,"postblock maximum2");
  const primary=[...r.x6,r.v].sort((a,b)=>a-b),po=[...o6,r.u].sort((a,b)=>a-b);
  check(!won(primary)&&cls(primary,po).holes.length===0&&cls(primary,po).forks.length===0,"safe primary exact post-O7");
  check(F.every(p=>primary.includes(p))&&primary.includes(r.v)&&key(po)===key([...D,...R.filter(p=>p!==r.v)]),"primary source domain");
  if(r.h===104){const other=[...r.x6,r.u],oo=[...o6,r.v];check(!won(other)&&cls(other,oo).holes.length===0&&cls(other,oo).forks.length===0,"second primary");}
  let local=0;
  for(const p of B.filter(p=>!r.x6.includes(p)&&!o6.includes(p))){
   counts.actual_X7++;local++;const xx=[...r.x6,p].sort((a,b)=>a-b);
   check(!won(xx)&&cls(xx,o6).holes.length===0,"every X7 quiet");
   let q;
   if(p===104){
    check(r.h===41||r.h===83,"104 interception exists only before actual104");
    const before=[...D,31];check(!xx.some(p=>before.includes(p))&&xx.length===7&&[...F,104].every(p=>xx.includes(p)),"take31 domain");
    check(key(cls(xx,before).holes)===String(r.h),"take31 unique forced reply");
    q=31;check(key([...before,r.h])===key([...o6,q]),"take31 exchanged O equality");
    take31.push({x7:xx,source_before_o6:before.sort((a,b)=>a-b),source_reply:r.h,actual_reply:q});
    counts.unsafe104_take31_exchanges++;
   }else if(p===r.v||(r.h===104&&p===r.u)){
    q=p===r.v?r.u:r.v;const oo=[...o6,q],g=p;
    check(key(oo)===key([...D,...R.filter(p=>p!==g)]),"endpoint source O");
    check(!cls(xx,oo).holes.length&&!cls(xx,oo).forks.length,"endpoint pure-source safe");
    counts.primary_endpoint_adoptions++;
   }else{
    q=r.u;counts.quiet_counters++;const oo=[...o6,q];
    check(cls(xx,oo).holes.length===0&&!won(xx),"quiet actual counter");
    check(lines.some(l=>l.every(p=>oo.includes(p)||p===r.v)),"real finisher");
    for(const t of B.filter(p=>!xx.includes(p)&&!oo.includes(p))){
     const xxx=[...xx,t];check(!won(xxx),"X cannot win before counter");
     if(t===r.v){
      check(key(xxx)===key([...primary,p])&&key(oo)===key(po),"pending primary X/O equality");
      counts.forced_primary_bindings++;
     }else{check(won([...oo,r.v]),"genuine decline win");counts.actual_decline_wins++;}
    }
   }
   const oo=[...o6,q];check(xx.includes(104)||oo.includes(104),"104 occupied by O7");
   counts.possible_X8_104+=Number(!xx.includes(104)&&!oo.includes(104));
  }
  check(local===113,"all X7");entries.push({hole:r.h,x6:r.x6,actual_o6:o6.sort((a,b)=>a-b),safe_primary_x7:primary,safe_primary_o7:po,postblock_max_live_X:2});
 }
 check(counts.actual_X7===339&&counts.primary_endpoint_adoptions===4&&counts.unsafe104_take31_exchanges===2&&counts.quiet_counters===333,"exact branches");
 check(counts.forced_primary_bindings===333&&counts.actual_decline_wins===36630&&counts.possible_X8_104===0,"all later counter cases");
 return{format:"SELECTED104-H-IN-R-CONDITIONAL-ADAPTER-V1",finite_geometry_complete:true,source_certificates_replayed:false,whole_guard_complete:false,counts,entries,take31_exchanges:take31,source_hypotheses:["The exact safe primary41/83 entries have pure or one-response-pure continuations.","Completion of the two stated current-four take31 entries is required: they must return their forced holes and provide pure or one-response-pure continuations. Their proof is not supplied here."],reason_no_two_block_adapter:"The actual X6 live maximum is2 after the initial forced block. Every next X7 is quiet. A nonendpoint X7 immediately gets the actual counter at104, so104 is occupied before X8; no common block can precede a new X8=104 interception. Source replies computed for the pending shadow are not played early."};
}
return verify();
}
const FROZEN_F=[0,1,91],FROZEN_D=[4,20,33,43,62];
if(typeof module!=="undefined"){
 module.exports={verify,geometry,smallAndUnsafe,postblockNo104,oneSidedScreen,initialForcedRAdapters,sha256};
 if(require.main===module)verify().then(r=>process.stdout.write(JSON.stringify(r,null,2)+"\n")).catch(e=>{console.error(e);process.exitCode=1;});
}
