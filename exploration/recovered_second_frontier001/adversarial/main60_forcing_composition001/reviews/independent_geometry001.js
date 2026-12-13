(function(plan,source,seed,completed,targets,receipt,sha256Bytes,utf8Bytes){
"use strict";
const need=(p,m)=>{if(!p)throw Error(m);};
const canonical=o=>Array.isArray(o)?o.map(canonical):o&&typeof o==="object"?Object.fromEntries(Object.keys(o).sort().map(k=>[k,canonical(o[k])])):o;
const enc=o=>JSON.stringify(canonical(o))+"\n",eq=(a,b)=>enc(a)===enc(b);
const B=[0,1,120],O=[4,31,33,60,62,91],board=Array.from({length:125},(_,i)=>i);
const vars=board.filter(p=>!B.includes(p)&&!O.includes(p));
const choose=(n,k)=>{if(n<k)return 0;let z=1;for(let j=1;j<=k;j++)z=z*(n-j+1)/j;return Math.round(z);};
const rank=x=>x.filter(p=>!B.includes(p)).sort((a,b)=>a-b).reduce((z,p,j)=>z+choose(vars.indexOf(p),j+1),0);
const ls=[],seen=new Set();
for(let a=0;a<125;a++)for(let d0=-1;d0<=1;d0++)for(let d1=-1;d1<=1;d1++)for(let d2=-1;d2<=1;d2++){
 const ds=[d0,d1,d2];if(ds.every(v=>v===0)||ds.find(v=>v!==0)!==1)continue;
 const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],last=x.map((v,j)=>v+4*ds[j]);
 if(last.some(v=>v<0||v>4))continue;
 const l=Array.from({length:5},(_,k)=>25*(x[0]+k*d0)+5*(x[1]+k*d1)+x[2]+k*d2);
 const key=l.join(",");need(!seen.has(key),"unique direction line");seen.add(key);ls.push(l);
}
need(ls.length===109,"independent109 lines");
function classify(x,o){
 const X=new Uint8Array(125),OO=new Uint8Array(125);for(const p of x)X[p]=1;for(const p of o)OO[p]=1;
 const hs=new Set(),ts=[];
 for(const l of ls){
  let n=0,blocked=false;const tail=[];
  for(const p of l){n+=X[p];blocked=blocked||!!OO[p];if(!X[p])tail.push(p);}
  if(n===5)return {kind:"win",holes:[]};
  if(blocked)continue;
  if(n===4)hs.add(tail[0]);else if(n===3)ts.push(tail);
 }
 if(hs.size)return {kind:hs.size===1?"four":"double",holes:[...hs].sort((a,b)=>a-b)};
 for(let i=0;i<ts.length;i++)for(let j=0;j<i;j++)if(ts[i].some(p=>ts[j].includes(p)))return{kind:"fork",holes:[]};
 return{kind:"quiet",holes:[]};
}
need(plan.targets.length===2963&&source.batches.length===24,"exact complete plan");
const indices=plan.targets.map(t=>t.index);need(eq(indices,[...new Set(indices)].sort((a,b)=>a-b)),"ordered unique domain");
const byIndex=new Map();let total=0;const byBatch=[];
for(let batch=0;batch<24;batch++){
 const part=plan.targets.slice(128*batch,128*batch+128);need(part.length===(batch===23?19:128),"batch size");
 need(eq(source.batches[batch].indices,part.map(t=>t.index))&&eq(plan.batches[batch].indices,source.batches[batch].indices),"exact source slices");
 let children=0;
 for(const t of part){
  need(t.x7.length===7&&new Set(t.x7).size===7&&B.every(p=>t.x7.includes(p))&&!O.some(p=>t.x7.includes(p))&&rank(t.x7)===t.index,"actual colex root");
  need(eq(t.before_o6,O),"before O6");const c=classify(t.x7,O);need(c.kind==="four"&&eq(c.holes,[t.reply]),"unique forced initial reply");
  const o=[...O,t.reply].sort((a,b)=>a-b),legal=board.filter(p=>!t.x7.includes(p)&&!o.includes(p));need(legal.length===111,"all111 legal arrivals");
  for(const xp of legal){need(classify([...t.x7,xp],o).kind==="quiet","all actual H8 quiet");children++;}
  byIndex.set(t.index,{task:t,batch,legal,o});
 }
 byBatch.push({batch,parents:part.length,bindings:children});total+=children;
}
need(total===328893,"full terminal domain");
const repairIndices=source.repair.indices;
need(eq(seed.target_indices,repairIndices)&&eq(completed.target_indices,repairIndices)&&repairIndices.length===96,"exact repair subset");
need(seed.complete_candidate===false&&completed.complete_candidate===true,"repair stage distinction");
need(eq(Object.keys(seed.entries).map(Number).sort((a,b)=>a-b),repairIndices)&&eq(Object.keys(completed.entries).map(Number).sort((a,b)=>a-b),repairIndices),"all96 entries");
let retained=0,added=0;const aliases=[],groups=new Map(),terminalLines=[],missingByBatch=Array(24).fill(0);
function flat(c){return Array.isArray(c)&&c.length===2&&Number.isInteger(c[0])&&c[0]>=0&&c[0]<3&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(m=>Number.isInteger(m)&&m>=0&&m<33554432);}
for(const i of repairIndices){
 const {task:t,batch,legal,o}=byIndex.get(i),old=seed.entries[i],fresh=completed.entries[i];
 need(old.reply===t.reply&&fresh.reply===t.reply&&seed.source_batch_by_index[i]===batch,"reply and source batch");
 need(eq(old.node.x,t.x7)&&eq(fresh.node.x,t.x7)&&eq(old.node.o,o)&&eq(fresh.node.o,o),"exact node boards");
 need(eq(fresh.node.unknown,[])&&eq(Object.keys(fresh.node.book).map(Number).sort((a,b)=>a-b),legal),"complete repaired domain");
 const holes=old.node.unknown;need(eq(holes,[...new Set(holes)].sort((a,b)=>a-b)),"old unknown set");
 need(eq(Object.keys(old.node.book).map(Number).concat(holes).sort((a,b)=>a-b),legal),"exact old partition");
 for(const xp of legal){
  const entry=fresh.node.book[xp];need(Array.isArray(entry)&&entry.length===2&&flat(entry[1]),"flat actual repaired leaf");
  const q=entry[0],x=[...t.x7,xp].sort((a,b)=>a-b);need(Number.isInteger(q)&&q>=0&&q<125&&!x.includes(q)&&!o.includes(q),"legal final O8");
  if(Object.hasOwn(old.node.book,xp)){need(eq(old.node.book[xp],entry),"unchanged old leaf");retained++;}
  else{
   need(holes.includes(xp),"only old missing alias filled");added++;missingByBatch[batch]++;
   const key=x.join(",")+"|"+o.join(",");if(groups.has(key))need(eq(groups.get(key),entry),"duplicate actual board uses identical leaf");
   groups.set(key,entry);aliases.push([batch,i,xp]);
  }
  terminalLines.push(enc([x,[...o,q].sort((a,b)=>a-b),entry[1]]));
 }
}
const key=a=>a.join(","),sortA=a=>a.slice().sort((u,v)=>u[0]-v[0]||u[1]-v[1]||u[2]-v[2]);
const expected=targets.targets.flatMap(t=>t.aliases);
need(eq(sortA(aliases),sortA(expected))&&new Set(aliases.map(key)).size===130,"all exact repaired aliases");
need(retained===10526&&added===130&&groups.size===74,"retention and actual-board dedup");
const repairDigest=sha256Bytes(utf8Bytes(terminalLines.join("")));
need(repairDigest===receipt.terminal_signature_sha256&&receipt.actual_terminal_occurrences===10656,"independent repair structural digest");
need(receipt.root_count===96&&receipt.max_reply_remaining===1&&receipt.unknown_indices.length===0,"completed repair scope");
need(328893-added===328763,"unchanged full-family leaf count");
return{format:"MAIN60-FORCING2963-INDEPENDENT-DOMAIN-PRESERVATION-V1",status:"PASS",
 line_generation:"independent coordinate directions",lines:109,parents:2963,batches:24,by_batch:byBatch,
 actual_H8_bindings:328893,all_actual_H8_quiet:true,repair_parents:96,repair_old_payloads_unchanged:retained,
 grafted_aliases:added,grafted_actual_boards:groups.size,missing_by_original_batch:missingByBatch,
 full_family_old_payloads_required_unchanged:328763,repair_structural_terminal_digest:repairDigest,
 no_certificate_validity_adopted:true,native_or_source_replay:false};
})