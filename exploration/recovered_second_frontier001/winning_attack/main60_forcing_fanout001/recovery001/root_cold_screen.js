function screenFanout(input,c){
 const canon=v=>Array.isArray(v)?"["+v.map(canon).join(",")+"]":v&&typeof v==="object"?"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+canon(v[k])).join(",")+"}":JSON.stringify(v),same=(a,b)=>canon(a)===canon(b),ok=(v,m)=>{if(!v)throw Error(m)},sort=a=>a.slice().sort((a,b)=>a-b),union=(a,b)=>sort([...new Set([...a,...b])]);
 const B=[0,1,120],D=[4,31,33,60,62,91],all=Array.from({length:125},(_,i)=>i),complete=[],unknown=[],summaries=[];
 for(const b of input.batches){
  const ts=input.plan.targets.slice(128*b.batch,128*(b.batch+1)),ids=ts.map(t=>t.index),good=[],bad=[],lines=[];let missing=0;
  ok(same(b.targets.targets,ts)&&same(b.candidate.target_indices,ids),"domain");ok(same(Object.keys(b.candidate.entries).map(Number).sort((a,b)=>a-b),ids),"entries");
  ok(b.candidate.candidate_only===true&&b.candidate.complete_source===false,"scope");
  for(const t of ts){const e=b.candidate.entries[t.index],n=e.node,o=union(D,[t.reply]);
   ok(e.reply===t.reply&&same(n.x,t.x7)&&same(n.o,o),"actual parent");
   const legal=all.filter(p=>!n.x.includes(p)&&!n.o.includes(p)),known=Object.keys(n.book).map(Number);
   ok(legal.length===111&&same(sort([...known,...n.unknown]),legal)&&same(n.unknown,sort([...new Set(n.unknown)])),"partition");
   const ready=n.unknown.length===0;(ready?good:bad).push(t.index);missing+=n.unknown.length;
   for(const xp of known){const leaf=n.book[xp],xx=union(n.x,[xp]),q=leaf[0],cert=leaf[1];
    ok(Number.isSafeInteger(q)&&q>=0&&q<125&&!xx.includes(q)&&!n.o.includes(q),"legal reply");
    ok(Array.isArray(cert)&&cert.length===2&&[0,1,2].includes(cert[0])&&Array.isArray(cert[1])&&cert[1].length===5&&cert[1].every(v=>Number.isSafeInteger(v)&&v>=0&&v<33554432),"flat");
   }
   if(ready)for(const xp of legal){const [q,cert]=n.book[xp];lines.push(JSON.stringify([union(n.x,[xp]),union(n.o,[q]),cert])+"\n");}
  }
  const r=b.receipt,s=b.structural,sha=c.sha256Bytes(c.utf8Bytes(lines.join("")));
  ok(s.status==="PASS"&&same(s.complete_indices,good)&&same(s.unknown_indices,bad),"strict result");
  ok(same(r.complete_indices,good)&&same(r.unknown_indices,bad)&&r.complete_exact_subset===true&&r.whole_main60_complete===false&&r.new_opening_claimed===false,"cold subset");
  ok(r.terminal_signature_sha256===sha&&s.terminal_signature_sha256===sha&&r.actual_terminal_occurrences===lines.length&&r.actual_callbacks===lines.length&&lines.length===111*good.length&&r.root_count===good.length&&r.max_reply_remaining===1,"cold digest/count");
  ok(Object.keys(r.proof_inputs).length===87&&same(r.proof_inputs[b.output+"/materialized/candidate.json"],{bytes:b.candidatePin.bytes,sha256:b.candidatePin.sha256}),"receipt candidate binding");
  ok(s.remaining_H8_bindings===missing&&s.remaining_H9_groups===0,"residual");ok(b.candidate.complete_candidate===(bad.length===0),"readiness");
  for(const i of good)ok(input.currentFour.includes(i)&&!input.excluded.includes(i),"disjoint current four");
  complete.push(...good);unknown.push(...bad);summaries.push({batch:b.batch,complete:good.length,partial:bad.length,missing_aliases:missing,actual_terminals:lines.length,terminal_sha256:sha});
 }
 ok(new Set(complete).size===complete.length&&new Set(unknown).size===unknown.length,"disjoint batches");
 return {format:"MAIN60-FANOUT-ROOT-COLD-SCREEN-V1",status:"PASS",batches:summaries,complete_indices:sort(complete),unknown_indices:sort(unknown),complete_roots:complete.length,partial_roots:unknown.length,actual_terminals:summaries.reduce((n,b)=>n+b.actual_terminals,0),missing_aliases:summaries.reduce((n,b)=>n+b.missing_aliases,0),native_or_certificate_replay:false,whole_main60_complete:false};
}
