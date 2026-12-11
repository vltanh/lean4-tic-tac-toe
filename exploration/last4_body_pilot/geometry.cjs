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
function verify(){
 const h=last4Geometry(),C=[0,1,4],out=[];
 for(const ghost of [41,83]){
  const mate=ghost===41?83:41,base=new Set([...C,ghost]),o=new Set([3,20,33,62,104,mate]),vars=h.minus(h.board,base,o),all=[],counts={total:0,wins:0,fours:0,doubleFours:0,quietForks:0,withLiveTriple:0,maxLive:0};
  for(let j=1;j<vars.length;j++)for(let i=0;i<j;i++){
   const xx=new Set([...base,vars[i],vars[j]]),z=h.cls(xx,o);
   counts.total++;counts.wins+=+z.win;counts.fours+=+(z.holes.length>0);counts.doubleFours+=+(z.holes.length>1);counts.quietForks+=+(!z.holes.length&&z.forkAt.length>0);counts.withLiveTriple+=+(z.maxLive===3);counts.maxLive=Math.max(counts.maxLive,z.maxLive);
   all.push({index:all.length,pair:[vars[i],vars[j]],x6:[...xx].sort((a,b)=>a-b),liveTriple:z.maxLive===3});
  }
  assert(counts.total===6555&&counts.wins===0&&counts.fours===0&&counts.doubleFours===0&&counts.quietForks===0&&counts.withLiveTriple===84&&counts.maxLive===3,"complete safe frame");
  assert(h.cls(base,o).maxLive===1,"fixed live incidence");
  const selected=new Map();
  for(let i=0;i<12;i++){const r=all[Math.floor(i*(all.length-1)/11)];selected.set(r.index,r);}
  for(const pair of [[24,100],[2,12],[31,121],[63,123]]){const k=pair.slice().sort((a,b)=>a-b).join(","),r=all.find(r=>r.pair.join(",")===k);assert(r,"pilot pair");selected.set(r.index,r);}
  out.push({ghost,mate,base_x:[...base].sort((a,b)=>a-b),final_o6:[...o].sort((a,b)=>a-b),variables:vars.length,counts,base_live_max:h.cls(base,o).maxLive,elementary_capacity:[0,1,2].map(a=>h.bound(o,a).total),preferred_axes:ghost===41?[2,0,1]:[0,1,2],pilot:[...selected.values()].sort((a,b)=>a.index-b.index)});
 }
 return{format:"LAST4-BODY-COUNTER-H6-PILOT-V1",complete:false,source_certificates_proved:false,prefix:{x3:C,before_o2:[33,62],o3:3,normal_o4:20,normal_o5:104,counter_endpoints:[41,83]},frames:out,discovery_budget:{whole_batch_seconds:170,per_query_seconds:4,queries:32,local_call_cap:200000,options:256,growth:2,packing_nodes:300000,peak_rss_target_MiB:240,address_limit_MiB:512},acceptance:"Every positive must independently pass the public literal local-game recurrence and fresh crossing matching at the actual X6/O6. UNKNOWN remains unproved.",candidate_hints:"Exact public original supports and reconstructed recovery pool; no copied success or matching status.",unproved_other_branches:["early104 setup interception","both primary counter endpoints already X-owned","early outer setup branches not discharged merely by this pilot"]};
}
if(typeof module!=="undefined"){module.exports={verify};if(require.main===module)process.stdout.write(JSON.stringify(verify(),null,2)+"\n");}
