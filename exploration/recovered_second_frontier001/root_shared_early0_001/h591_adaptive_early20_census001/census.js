async function censusH591AdaptiveEarly20(u,git,refs,progress){
"use strict";
const PINS={"union":{"git_blob":"1287a5bc4dcc0287472d559bd6c9bb2edba35698","bytes":59287,"sha256":"179e5a5901586efaafec255916360e15d08a94fad16274e356896414730b720b"},"source3_policies":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive3_source001/runs/actions-49222299968-1/policies.jsonl","bytes":8354,"sha256":"ffe401d9c18128cd4aba86311f7c22197ec5f6d7d75ec36445e29e043033685a","git_blob":"dfc42096775bef6e0e7b98492d4ee7daf8c630e6"},"source4_policies":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_source001/runs/actions-49233991923-1/policies.jsonl","bytes":3067,"sha256":"44bb0cfa302d42f2572c4c482a9c5373a58629465655db5e19324c1c95046501","git_blob":"942ef4486d23129dcc5aad0d416efc6a439ca8e9"},"source3_recovery":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive3_source001/recovery001/recovery_receipt.json","bytes":11170,"sha256":"db8892a1bd76c8230ac5ef26d2578a337fec2012a17a84863fd6e59f046cb9b3","git_blob":"65cc8b77d8303e451040537736fbeffe6be5034d"},"source4_recovery":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_source001/recovery001/recovery_receipt.json","bytes":11329,"sha256":"a2ad4429d8035c90735bd85f85a53512e875940c6ff9bc6ab025c16b909c8dd8","git_blob":"cc652543b4b0a28c37259b45569f905d942977cd"},"counter":{"git_blob":"eee2dc00ba106cd14659d70762ca3d87b8f4336d","bytes":1438,"sha256":"71773049b1552aa79590569f6bb094428ae2becc64725131617dbc174e4cd615"},"geometry":{"git_blob":"20def01e310a5aff3fe19f0a6732c07dcebe3518","bytes":2873,"sha256":"860bf98147905a132dfac6be2535e83ade18b94f824f20bbdd16da0222107614"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b),key=r=>u.encoded(r);
eq(Object.keys(refs).sort(),Object.keys(PINS).sort(),"Exact immutable census inputs");
for(const[k,p]of Object.entries(PINS)){u.checked(u.bytes(refs[k]),p,4<<20);ok(git.gitBlob(u.bytes(refs[k]))===p.git_blob,"Input Git "+k);}
const s3=u.parse(refs.source3_recovery),s4=u.parse(refs.source4_recovery);
ok(s3.sourceCompletionAccepted===true&&s4.sourceCompletionAccepted===true,"Two accepted original sources");
const union=u.parse(refs.union),rows=union.frames.flatMap(f=>f.supports);
ok(rows.length===138&&new Set(rows.map(key)).size===138,"138 distinct donor rows");
const issued=new Set();
for(const k of["source3_policies","source4_policies"])for(const line of refs[k].trim().split("\n")){
 const entry=u.parse(line);ok(Array.isArray(entry)&&entry.length===2,"Issued policy record");if(entry[1][0].length===7)issued.add(key(entry[1]));
}
ok(issued.size===137&&[...issued].every(k=>rows.some(r=>key(r)===k)),"Exactly137 issued seven-O donors");
const g=eval("("+refs.geometry+")")(),X5=[0,1,60,91,120],O5=[4,20,31,33,62],U=g.B.filter(p=>!X5.includes(p)&&!O5.includes(p));
ok(U.length===115&&!g.won(X5)&&!g.won(O5),"Actual nonterminal H5 after O5=20");
const index=new Map(U.map((p,i)=>[p,i])),rank=(a,b)=>{let i=index.get(a),j=index.get(b);if(i>j)[i,j]=[j,i];return i+j*(j-1)/2;};
const pairs=[];for(let j=1;j<U.length;j++)for(let i=0;i<j;i++)pairs.push([U[i],U[j]]);
ok(pairs.length===6555&&pairs.every(([a,b],i)=>rank(a,b)===i),"Exact colex unordered pairs");
const extras=rows.map(r=>{const e=r[0].filter(p=>!O5.includes(p));ok(r[0].length===7&&e.length===2&&O5.every(p=>r[0].includes(p)),"Two extra O cells");return e;});
const options=sort([...new Set(extras.flat())]);eq(options,[30,41,43,67,90],"Exact candidate O6 choices");
const all=Object.fromEntries(options.map(q=>[q,new Array(pairs.length).fill(0)])),accepted=Object.fromEntries(options.map(q=>[q,new Array(pairs.length).fill(0)]));
let matchingChecks=0,matchingHits=0;
for(let n=0;n<rows.length;n++){
 const r=rows[n],isIssued=issued.has(key(r)),prep=g.prepare(r,X5,sort([...O5,extras[n][0]]));ok(prep,"Valid donor geometry");
 for(let i=0;i<pairs.length;i++){
  const[a,b]=pairs[i],x=sort([...X5,a,b]);matchingChecks++;
  if(!g.match(prep,x))continue;matchingHits++;
  for(const q of extras[n]){if(!all[q][i])all[q][i]=n+1;if(isIssued&&!accepted[q][i])accepted[q][i]=n+1;}
 }
 if(progress&&(n%8===7||n===rows.length-1))await progress({donor_rows:n+1,total_rows:rows.length,matching_checks:matchingChecks});
}
ok(matchingChecks===904590,"All138 by6555 checks");
const before7=sort([...O5,30]),after7=sort([...before7,32]),forcedBase=sort([...X5,34]),counterRow=u.parse(refs.counter).continuation_response.row;
const counterPrep=g.prepare(counterRow,forcedBase,after7);ok(counterPrep,"Existing forced eight-O row geometry");
ok(g.won(sort([...after7,34])),"Counter reply34 is an actual O win");
const counter={},counterChecks=[],knownCounter=rank(90,93);let X8checks=0;
for(let i=0;i<pairs.length;i++){
 const[a,b]=pairs[i];if([a,b].some(p=>[30,32,34].includes(p)))continue;
 const X7=sort([...X5,a,b]),X8=sort([...X7,34]);if(g.won(X7)||!g.match(counterPrep,X8))continue;
 const free=g.B.filter(p=>!X7.includes(p)&&!after7.includes(p));ok(free.length===111,"Counter X8 cardinality");
 if(free.some(p=>g.won(sort([...X7,p]))))continue;
 for(const p of free){ok(!g.won(sort([...X7,p])),"Every actual X8 checked before O8");if(p!==34)ok(!X7.includes(34)&&!after7.includes(34)&&g.won(sort([...after7,34])),"Every deviation actual OWIN");X8checks++;}
 ok(!X8.includes(41)&&!after7.includes(41)&&u.same(sort([...after7,41]),counterRow[0]),"Forced O8=41 exact final board");
 counter[i]=true;counterChecks.push({pair:[a,b],index:i,first_reply:32,forced_X8:34,forced_reply:41,X8_interfaces:111,immediate_OWIN:110,known_original_counter:i===knownCounter});
}
ok(counter[rank(90,93)]&&counter[rank(40,93)],"Known90/93 and newly checked40/93 counters");
const rootRows=[];let prefixChecks=0;
for(const a of U){
 const X6=sort([...X5,a]);ok(!g.won(X6),"Actual X6 before O6");const choices=[];
 for(const q of options){if(q===a)continue;const O6=sort([...O5,q]);ok(O6.length===6&&!g.won(O6),"Nonterminal actual O6");const replies=U.filter(b=>b!==a&&b!==q);ok(replies.length===113,"All legal actual X7");
  const missIssued=[],missAll=[],missKnown=[],missExtended=[],winning=[];
  for(const b of replies){const i=rank(a,b);prefixChecks++;if(g.won(sort([...X6,b])))winning.push(b);
   const hit=accepted[q][i]>0,any=all[q][i]>0,known=hit||(q===30&&i===knownCounter),extended=hit||(q===30&&counter[i]===true);
   if(!hit)missIssued.push(b);if(!any)missAll.push(b);if(!known)missKnown.push(b);if(!extended)missExtended.push(b);
   if(hit||any||known||extended)ok(!g.won(sort([...X6,b])),"Every covered X7 is nonterminal before reply");
  }
  choices.push({O6:q,issued_direct:113-missIssued.length,all_direct:113-missAll.length,with_known_counter:113-missKnown.length,with_extended_counter:113-missExtended.length,missing_issued:missIssued,missing_all:missAll,missing_known:missKnown,missing_extended:missExtended,winning_X7_prefixes:winning});
 }
 rootRows.push({X6:a,choices,direct_complete_O6:choices.filter(c=>c.issued_direct===113).map(c=>c.O6),known_counter_complete_O6:choices.filter(c=>c.with_known_counter===113).map(c=>c.O6),extended_counter_complete_O6:choices.filter(c=>c.with_extended_counter===113).map(c=>c.O6)});
}
const countNonzero=a=>a.filter(Boolean).length;
ok(countNonzero(accepted[30])===2279&&countNonzero(all[30])===2280,"Independent fixed-O6 baseline count");
eq(rootRows.filter(r=>r.choices.some(c=>c.O6===30&&c.issued_direct===113)).map(r=>r.X6),[32,34,57],"Known fixed-O6 direct parents");
const complete=field=>rootRows.filter(r=>r[field].length).map(r=>({X6:r.X6,O6:r[field]}));
return{format:"H591-ADAPTIVE-EARLY20-FRESH-MATCH-CENSUS-V1",candidate_only:true,ordinary_source_accepted:false,ordinary_opening_complete:false,complete_source:false,base_X5:X5,actual_O5:20,before_O6:O5,variable_cells:U,ordinary_X6_branches:115,O6_options:options,donor_rows:138,issued_donor_rows:137,unissued_candidate_tokens:rows.map((r,i)=>issued.has(key(r))?null:i+1).filter(x=>x!==null),input_sources:{exceptional3:s3.source,exceptional4:s4.source},raw_pair_count:6555,matching_checks:matchingChecks,matching_hits:matchingHits,actual_X7_prefix_checks:prefixChecks,counter_X8_prefix_checks:X8checks,counter_row:counterRow,counter_pairs:counterChecks,row_metadata:rows.map((r,i)=>({token:i+1,issued:issued.has(key(r)),extra_O_cells:extras[i],row:r})),issued_selections:accepted,all_selections:all,parents:rootRows,complete_direct:complete("direct_complete_O6"),complete_with_known_counter:complete("known_counter_complete_O6"),complete_with_fresh_counter_extensions:complete("extended_counter_complete_O6"),local_certificate_validity:"137 donor rows were issued by accepted sources; unused138th row remains candidate-only. Local games are not replayed by this matching-only census. The forced row has a prior independent local audit; every new matching and111 X8 prefixes are checked here.",new_source_gate_required:true,original_endpoint_reads:0};
}