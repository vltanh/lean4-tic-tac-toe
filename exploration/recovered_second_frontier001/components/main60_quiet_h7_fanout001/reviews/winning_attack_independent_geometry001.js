(function(remaining,pilot,hints,reference,sha256Bytes,utf8Bytes){
"use strict";
const need=(p,m)=>{if(!p)throw Error(m);};
const stable=x=>Array.isArray(x)?x.map(stable):x&&typeof x==="object"?Object.fromEntries(Object.keys(x).sort().map(k=>[k,stable(x[k])])):x;
const encoded=x=>JSON.stringify(stable(x))+"\n";
const equal=(a,b)=>encoded(a)===encoded(b);
const B=[0,1,120],O=[4,31,33,60,62,91],BS=new Set(B),OS=new Set(O);
const cells=Array.from({length:125},(_,i)=>i),vars=cells.filter(i=>!BS.has(i)&&!OS.has(i));
const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5];
const lines=new Map();
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const aa=xyz(a),bb=xyz(b),d=bb.map((v,j)=>(v-aa[j])/4);
 if(d.some(v=>!Number.isInteger(v)||Math.abs(v)>1)||d.every(v=>v===0))continue;
 const l=Array.from({length:5},(_,k)=>25*(aa[0]+k*d[0])+5*(aa[1]+k*d[1])+aa[2]+k*d[2]).sort((x,y)=>x-y);
 lines.set(l.join(","),l);
}
need(lines.size===109,"109 endpoint-generated lines");const ls=[...lines.values()];
const choose=(n,k)=>{if(n<k)return 0;let z=1;for(let j=1;j<=k;j++)z=z*(n-j+1)/j;return Math.round(z);};
const rank=x=>x.filter(p=>!BS.has(p)).sort((a,b)=>a-b).reduce((n,p,j)=>n+choose(vars.indexOf(p),j+1),0);
const decode=i=>{const old=i,x=B.slice();let max=115;for(let k=4;k;k--){let lo=k-1,hi=max;while(lo<hi){const m=Math.ceil((lo+hi)/2);if(choose(m,k)<=i)lo=m;else hi=m-1;}x.push(vars[lo]);i-=choose(lo,k);max=lo-1;}x.sort((a,b)=>a-b);need(i===0&&rank(x)===old,"colex round trip");return x;};
const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;
need(equal(B.map(xy).sort((a,b)=>a-b),B)&&equal(O.map(xy).sort((a,b)=>a-b),O),"XY preserves frame");
for(const l of ls)need(lines.has(l.map(xy).sort((a,b)=>a-b).join(",")),"XY preserves every line");
function classify(x){
 const X=new Set(x),holes=new Set(),tails=[];
 for(const l of ls){
  if(l.every(p=>X.has(p)))return 1;
  if(l.some(p=>OS.has(p)))continue;
  const tail=l.filter(p=>!X.has(p));if(tail.length===1)holes.add(tail[0]);if(tail.length===2)tails.push(tail);
 }
 need(holes.size<=1,"no double four in frame");if(holes.size)return 2;
 for(let k=0;k<tails.length;k++)for(let j=0;j<k;j++)if(tails[k].some(p=>tails[j].includes(p)))return 3;
 return 0;
}
need(remaining.indices.length===7059&&equal(remaining.indices,[...new Set(remaining.indices)].sort((a,b)=>a-b)),"exact sorted zero list");
const flags={0:0,1:0,2:0,3:0},quiet=[];
for(const i of remaining.indices){need(Number.isSafeInteger(i)&&i>=0&&i<7160245,"rank");const f=classify(decode(i));flags[f]++;if(f===0)quiet.push(i);}
need(equal(flags,{0:3934,1:0,2:3121,3:4}),"independent flag census");
const qs=new Set(quiet),reps=quiet.filter(i=>{const j=rank(decode(i).map(xy));return !qs.has(j)||i<=j;});
need(reps.length===2004,"diagnostic XY representatives");
const prior=pilot.complete_indices;
need(pilot.complete_exact_subset===true&&pilot.all_target_roots_complete===true&&pilot.root_count===16,"completed pilot scope");
need(equal(prior,reference.prior_pilot_indices)&&prior.length===16&&new Set(prior).size===16&&prior.every(i=>qs.has(i)),"exact pilot subtraction");
need(pilot.unknown_indices.length===0&&pilot.actual_terminal_occurrences===16&&pilot.actual_callbacks===0&&pilot.finite_nodes===0&&pilot.max_reply_remaining===0,"flat prior subset");
const chosen=quiet.filter(i=>!prior.includes(i));
need(chosen.length===3918,"all actual remaining quiet roots");
const batches=Array.from({length:62},(_,k)=>chosen.slice(64*k,64*k+64));
need(batches.every((b,k)=>b.length===(k===61?14:64))&&equal(batches,reference.batches),"exact disjoint sorted batches");
const freq=hints.source.reply_frequencies;
need(hints.source.records===45689&&Object.values(freq).reduce((a,b)=>a+b,0)===45689,"frequency hint record count");
need(hints.masks.length===13042&&equal(hints.masks,[...new Set(hints.masks)].sort((a,b)=>a-b)),"distinct sorted mask hints");
const targetPins=[],preferredOccupied={24:0,104:0},firstReplies={},lastBatchReplyCount=[];
for(let k=0;k<62;k++){
 const targets=batches[k].map((i,j)=>{
  const x=decode(i),X=new Set(x);need(classify(x)===0,"every actual selected root quiet");
  const legal=cells.filter(q=>!X.has(q)&&!OS.has(q)),first=j%2?[104,24]:[24,104];
  for(const q of [24,104])if(!legal.includes(q))preferredOccupied[q]++;
  const byFrequency=legal.slice().sort((a,b)=>(freq[String(b)]||0)-(freq[String(a)]||0)||a-b);
  const replies=[];
  for(const q of first.concat(byFrequency))if(legal.includes(q)&&!replies.includes(q)&&replies.length<8)replies.push(q);
  need(replies.length===8&&new Set(replies).size===8,"eight distinct legal replies");
  firstReplies[replies[0]]=(firstReplies[replies[0]]||0)+1;
  return {index:i,x7:x,before_o6:O.slice(),reply_order:replies,xy_image_index:rank(x.map(xy)),selection_ordinal:j};
 });
 const raw=utf8Bytes(encoded(targets)),pin={batch:k,targets:targets.length,bytes:raw.length,sha256:sha256Bytes(raw)};
 need(equal(pin,reference.target_batch_pins[k]),"all target/reply bytes match batch "+k);
 targetPins.push(pin);
}
need(reference.xy_admission===false&&reference.certificate_or_coverage_claim===false,"no symmetry or proof adoption");
const fullTags=3918*8*3,lastTags=14*8*3;
need(fullTags===94032&&lastTags===336,"distinct query START ceilings");
return {format:"MAIN60-QUIET62-INDEPENDENT-GEOMETRY-AND-PARTITION-V1",status:"PASS",
 line_generation:"independent endpoint pairs",lines:109,
 input_required_zeros:7059,classified_actual_zeros:flags,quiet_xy_representatives:2004,
 completed_pilot_roots:16,remaining_actual_quiet_roots:3918,batches:62,batch_sizes:[...Array(61).fill(64),14],
 exact_disjoint_partition:true,all_target_and_reply_hashes_match:true,target_batch_pins:targetPins,
 preferred_reply_occupied_counts:preferredOccupied,first_reply_counts:firstReplies,
 distinct_replies_per_root_per_profile:8,profile_count:3,maximum_full_batch_starts:1536,
 maximum_last_batch_starts:336,maximum_all_batches_distinct_starts:94032,
 source_mask_count:13042,frequency_hint_records:45689,XY_certificate_admission:false,
 native_or_certificate_replay:false,source_completion_claim:false};
})