function selectMain60QuietPilot(remaining,receipt,replyFrequency){
 "use strict";
 const ok=(v,m)=>{if(!v)throw Error(m)},same=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
 const BASE=[0,1,120],O=[4,31,33,60,62,91],B=Array.from({length:125},(_,i)=>i);
 const vars=B.filter(p=>!BASE.includes(p)&&!O.includes(p));
 const choose=(n,k)=>{if(n<k)return 0;let c=1;for(let i=1;i<=k;i++)c=c*(n-i+1)/i;return Math.round(c);};
 const rank=x=>x.filter(p=>!BASE.includes(p)).sort((a,b)=>a-b).reduce((s,p,j)=>s+choose(vars.indexOf(p),j+1),0);
 function decode(i){const original=i;let maximum=115,extra=[];for(let k=4;k;k--){let q=maximum;while(choose(q,k)>i)q--;ok(q>=k-1,"Colex");extra.push(vars[q]);i-=choose(q,k);maximum=q-1;}const x=[...BASE,...extra].sort((a,b)=>a-b);ok(i===0&&rank(x)===original,"Round-trip");return x;}
 const lines=[],seen=new Set();
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
  const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],y=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=y.map((v,j)=>v-x[j]);
  if(d.some(v=>v%4))continue;const st=d.map(v=>v/4);if(st.some(v=>Math.abs(v)>1))continue;
  const l=Array.from({length:5},(_,k)=>25*(x[0]+k*st[0])+5*(x[1]+k*st[1])+x[2]+k*st[2]).sort((a,b)=>a-b),key=l.join(",");
  if(!seen.has(key)){seen.add(key);lines.push(l);}
 }
 ok(lines.length===109,"Line census");
 function flag(x){const live=lines.filter(l=>!l.some(p=>O.includes(p)));if(live.some(l=>l.every(p=>x.includes(p))))return 1;
  const hs=new Set(live.filter(l=>l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))));
  ok(hs.size<=1,"Unexpected double-four");if(hs.size)return 2;
  const tails=live.filter(l=>l.filter(p=>x.includes(p)).length===3).map(l=>l.filter(p=>!x.includes(p)));
  for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++)if(tails[i].some(p=>tails[j].includes(p)))return 3;return 0;
 }
 const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;
 ok(same(BASE.map(xy).sort((a,b)=>a-b),BASE)&&same(O.map(xy).sort((a,b)=>a-b),O),"Frame XY");
 ok(lines.every(l=>seen.has(l.map(xy).sort((a,b)=>a-b).join(","))),"All109 XY line images");
 ok(remaining.format==="MAIN60-LITERAL4-REMAINING-V1"&&remaining.candidate_only===true&&remaining.complete_source===false,"Remaining schema");
 ok(receipt.format==="MAIN60-LITERAL4-PROPAGATION-CHECK-V1"&&receipt.measurement_validated===true&&receipt.full_domain_selector_and_retained_equality===true,"Accepted-measurement schema");
 ok(receipt.candidate_only===true&&receipt.complete_source===false&&receipt.native_game_queries===0&&receipt.source_or_opening_completion_claim===false,"Receipt scope");
 ok(receipt.baseline_covered===7153168&&receipt.input_originals===45693&&receipt.new_actual_originals===4,"Exact four-literal phase");
 const indices=remaining.indices;ok(Array.isArray(indices)&&indices.length<=7066&&indices.every((n,j)=>Number.isSafeInteger(n)&&n>=0&&n<7160245&&(j===0||indices[j-1]<n)),"Sorted required zero set");
 ok(receipt.remaining_required===indices.length&&receipt.covered===7160234-indices.length,"Measured remaining count");
 const counts={"0":0,"1":11,"2":0,"3":0},quiet=[];
 for(const i of indices){const f=flag(decode(i));ok(f!==1,"No excluded win in zero set");counts[f]++;if(f===0)quiet.push(i);}
 for(const [name,v]of Object.entries(counts))ok(remaining.remaining_by_flag[name]===v&&receipt.remaining_by_flag[name]===v,"Independent remaining flag "+name);
 ok(Object.keys(remaining.remaining_by_flag).length===4&&Object.keys(receipt.remaining_by_flag).length===4,"Exact flag keys");
 const qs=new Set(quiet),representatives=quiet.filter(i=>{const image=rank(decode(i).map(xy));return !qs.has(image)||i<=image;});
 const maximum=16,k=Math.min(maximum,representatives.length),positions=k<=1?[0]:Array.from({length:k},(_,j)=>Math.floor(j*(representatives.length-1)/(k-1)));
 const chosen=k?positions.map(j=>representatives[j]):[];
 ok(new Set(chosen).size===chosen.length,"Distinct strata");
 ok(replyFrequency&&typeof replyFrequency==="object"&&!Array.isArray(replyFrequency),"Reply frequency map");
 for(const [q,n]of Object.entries(replyFrequency))ok(String(Number(q))===q&&Number.isInteger(Number(q))&&Number(q)>=0&&Number(q)<125&&Number.isSafeInteger(n)&&n>=0,"Frequency hints");
 const targets=chosen.map((index,ordinal)=>{
  const x=decode(index),legal=B.filter(q=>!x.includes(q)&&!O.includes(q));
  const first=ordinal%2?[104,24]:[24,104],ranked=legal.slice().sort((a,b)=>(replyFrequency[b]||0)-(replyFrequency[a]||0)||a-b);
  const replies=[...new Set([...first,...ranked].filter(q=>legal.includes(q)))].slice(0,8);
  ok(replies.length===8&&flag(x)===0,"Quiet target/reply shape");
  return{index,x7:x,before_o6:O.slice(),reply_order:replies,xy_image_index:rank(x.map(xy)),selection_ordinal:ordinal};
 });
 return{format:"MAIN60-QUIET-H7-PILOT-SELECTION-DRAFT-V1",bound:false,launch_ready:false,candidate_only:true,complete_source:false,
  current_required_zero_count:indices.length,current_quiet_zero_count:quiet.length,quiet_xy_representatives:representatives.length,
  selection:"At most16 equally spaced colex representatives,one per currently unresolved XY pair; no transport admission.",
  maximum_targets:16,targets,reply_heuristic:"Alternate24/104 priority,then descending accepted-cross reply frequency and cell order.",
  receipt_and_file_hash_authentication_required:true,certificate_or_coverage_claim:false};
}