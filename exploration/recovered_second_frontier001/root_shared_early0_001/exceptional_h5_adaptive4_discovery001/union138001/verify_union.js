function makeUnion138Verifier(u,git,refs){
 "use strict";
 const PINS={"deriver":{"bytes":27794,"sha256":"f8e31b4aca4329a405b464d0a6dba3a3fedd606f6347836c842f0d845b4911ce","git_blob":"150d504e572ea82360eba806b90cfa791a8eaf0f"},"literal":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive3_source001/review/peer/literal_local.js","bytes":1247,"sha256":"507e968e17436e86ebe823d40692f1821ff902e204b7080acbb538a05da0edb7","git_blob":"3d89cc6aacf47f89797af3d08f1ccb3b23ce4e62"},"union":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001/union138001/candidates.json","bytes":59287,"sha256":"179e5a5901586efaafec255916360e15d08a94fad16274e356896414730b720b","git_blob":"1287a5bc4dcc0287472d559bd6c9bb2edba35698"},"coverage":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001/union138001/coverage.json","bytes":25711,"sha256":"591a799ae9ee16d1518154c489203f35810e1538f3f3fa6c6e967e1ae2ad1247","git_blob":"d9720081cb2afb8b444d5976e66b081f217dc6b6"},"new_row_audit":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001/union138001/new_row_audit.json","bytes":1761,"sha256":"f5ec6994ec1256afffaeff458e58388295aba0ac4d4145362801f0c7b8a7caea","git_blob":"7ba8c74b7ed1f6e06b51844eafb6c9d1ecf0d5b6"},"local_games":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001/union138001/local_games.json","bytes":88318,"sha256":"e862d3ac2094cdd00110155e98e0d0cfb35662e7796f7ea644b45ce83c8664b2","git_blob":"9419b499fe636cbcc486ea79cf8db1f0c6f1d31b"},"remaining":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001/union138001/remaining_targets.json","bytes":612,"sha256":"2af852eb51f8a005531cd02f009209797d5abbc4777231d5f25bf0f856a78073","git_blob":"b0bed4586009af21b3f73d97df98d4c334cc2b9a"},"audit":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001/union138001/audit.json","bytes":1618,"sha256":"2f2c88e87d0b68b559c6577d3011aaa53a6a75943efa7b5e33d76569dc07a1fe","git_blob":"cc21ad7703ecaacf89ae0a137d448cfaf36a6af1"},"root_audit":{"bytes":2531,"sha256":"b8868163486eda3d19e5caf45bc1ccf35a163d0f896a7e3490530fb4db81036d","git_blob":"1285db1aca36659a6535ff2bcbeb7e46f9ec72fc"},"pool":{"bytes":12884,"sha256":"f86dd8da5dfdc862c54df98bcdf9fdfe2c806660fd961af9f04acdb943e86aff","git_blob":"009f389ac480ddce7ab6cf82d667eb0df8864302"},"search":{"bytes":1597,"sha256":"67219434131fe83f0c9ac1c8d6501d4325e75895e9870d9052b5c852bbb3d58e","git_blob":"ab0f1be08f4e4aeedc1a7ba9120958ad994d09b7"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),parse=u.parse;
 for(const[k,p]of Object.entries(PINS)){u.checked(u.bytes(refs[k]),p,2<<20);ok(git.gitBlob(refs[k])===p.git_blob,"Git "+k);}
 const base=eval("("+refs.deriver+")")(u,git,refs.old_refs),G=eval("("+refs.old_refs["input/geometry"]+")")(),local=eval("("+refs.old_refs["input/local"]+")"),literal=eval("("+refs.literal+")");
 function verify(frameResults,localResults){
  const old=base.finish(frameResults,localResults);for(const[n,s]of Object.entries(old))eq(s,refs.old_outputs[n],"Old six outputs fresh "+n);
  const union=parse(refs.union),coverage=parse(refs.coverage),rowAudit=parse(refs.new_row_audit),localReport=parse(refs.local_games),remaining=parse(refs.remaining),root=parse(refs.root_audit),pool=parse(refs.pool),search=parse(refs.search),audit=parse(refs.audit);
  const row=[[4,20,30,31,33,41,62],0,[335340,22048788,20546394,29260017,6774649]],targets=parse(refs.old_refs["input/inputs/targets.json"]),names=["exceptional30","exceptional91"];
  for(const d of[union,coverage,rowAudit,localReport,remaining,audit])ok(d.candidate_only===true&&d.complete_source===false&&d.ordinary_source_accepted===false,"No source admission");
  eq(root.row,row,"Root row");eq(search.state.rows[0].row,row,"Search row");eq(root.origin,search.state.rows[0].origin,"Exact provenance");eq(pool.o,row[0],"Pool O7");
  for(const e of root.origin.plane_pool){eq(pool.pools[e.plane][e.index],{mask:e.mask,hint:e.hint,symmetry:e.symmetry},"Pool choice");eq(row[2][e.plane],e.mask,"Mask choice");}
  const frames=names.map((name,fi)=>{
   const t=parse(refs.old_refs["output/"+name+"/candidates.json"]),spec=t.frame,v=spec.variables,boards=[];
   if(spec.degree===1)for(const p of v)boards.push(G.sort([...spec.base_x,p]));
   else for(let j=1;j<v.length;j++)for(let i=0;i<j;i++)boards.push(G.sort([...spec.base_x,v[i],v[j]]));
   const rows=t.supports.concat(fi===1?[row]:[]),selected=targets.frames[fi].selected_colex_cells.map(x=>x[0]);
   eq(union.frames[fi].frame,spec,"Shared frame");eq(union.frames[fi].supports,rows,"Exact138 union rows");eq(union.frames[fi].selected_indices,selected,"Complete selected domain");eq(union.frames[fi].origins.length,rows.length,"Origins complete");
   return{name,spec,boards,rows,selected,selector:frameResults[fi].selector.slice()};
  });
  const f=frames[1],prep=G.prepare(row,f.spec.base_x,f.spec.before_o);ok(prep!==null&&!G.won(row[0]),"New row legal/disjoint/nonterminal");
  const all=[],gains=[];for(let i=0;i<f.boards.length;i++){if(!G.match(prep,f.boards[i]))continue;all.push(i);if(!f.selector[i]){f.selector[i]=103;gains.push(i);}}
  eq([all.length,gains.length,gains[0]],[64,4,2713],"New raw gains");eq(coverage.new_row.all_raw_covered,all,"All new matching coverage");eq(coverage.new_row.new_raw_indices,gains,"Exact raw new gains");
  for(let fi=0;fi<2;fi++)eq(coverage.frames[fi].fresh_candidate_selector,frames[fi].selector,"Fresh full raw selector");
  const interfaces=targets.interfaces.map(([v,fi,p,i])=>[v,fi,p,i,frames[fi].selector[i]]),missing=interfaces.filter(x=>!x[4]),distinct=new Map(interfaces.map(r=>[r[1]+":"+r[3],r[4]]));
  eq(interfaces,coverage.interfaces,"Every literal interface");eq(missing,[[90,1,93,3484,0]],"One exact last93 gap");
  eq([distinct.size,[...distinct.values()].filter(Boolean).length,interfaces.length,interfaces.filter(x=>x[4]).length],[449,448,452,451],"Exact union counts");
  const oldInterfaces=parse(old["interfaces.json"]).rows;eq(interfaces.filter(x=>x[0]!==90),oldInterfaces.filter(x=>x[0]!==90),"Three complete selections unchanged");
  const oldRoute=parse(refs.old_refs["output/route_candidates.json"]);
  for(let k=0;k<4;k++){const def=targets.books[k],fi=names.indexOf(def.frame),fr=frames[fi],book={},unknown=[];
   for(const c of def.children){const token=fr.selector[c.index];if(!token){unknown.push(c.X7);continue;}const r=fr.rows[token-1],q=r[0].find(p=>!fr.spec.before_o.includes(p));ok(!G.won(fr.boards[c.index])&&!fr.boards[c.index].includes(q),"Actual X-before-O/legal O7");book[c.X7]=[q,r.slice(1)];}
   const expected={...oldRoute.books[k],book,unknown,candidate_covered:Object.keys(book).length,all113_selected_leaves_have_candidates:unknown.length===0};eq(union.books[k],expected,"Exact candidate book");if(k<3)eq(expected,oldRoute.books[k],"Complete3 book unchanged");
  }
  eq(remaining.books[0].children,[{X7:93,frame:"exceptional91",index:3484,x:f.boards[3484],o:f.spec.before_o,status:"UNKNOWN"}],"Remaining actual board");
  const games=new Map(parse(old["local_games.json"]).games.map(g=>[g.key,{...g,origins:g.origins.map(x=>x.slice())}])),literalSolve=literal(),newResults=[];
  for(let z=0;z<5;z++){const es=[];for(const line of G.L)if(line.every(p=>G.C[p][0]===z)&&!line.some(p=>row[0].includes(p))){let e=0;for(const p of line)e|=row[2][z]&(1<<(5*G.C[p][1]+G.C[p][2]));es.push(e);}
   const r=local(es.slice(),{nodes:1000000,memo:250000,millis:15000});ok(r.result===true&&literalSolve.solve(es),"Fresh optimized/literal local");
   const result={plane:z,edges:es,result:true,nodes:r.nodes,memo:r.memo,pairing:r.pairing,independent_literal_result:true};newResults.push(result);
   const edges=[...new Set(es)].sort((a,b)=>a-b),key=edges.join(",");if(games.has(key)){const g=games.get(key);eq([g.nodes,g.memo,g.pairing],[r.nodes,r.memo,r.pairing],"Existing local game agrees");g.origins.push([1,102,z]);}
   else games.set(key,{key,edges,origins:[[1,102,z]],result:true,nodes:r.nodes,memo:r.memo,pairing:r.pairing,edge_sha256:u.sha(u.bytes(u.encoded(edges)))});
  }
  eq(newResults,rowAudit.local_games,"New five local games exact");eq(literalSolve.stats().calls,rowAudit.independent_literal_calls,"Independent literal replay");
  const allGames=[...games.entries()].sort(([a],[b])=>a<b?-1:a>b?1:0).map(([,g],id)=>({...g,id}));eq(allGames,localReport.games,"Exact complete union game evidence");
  eq([allGames.length,allGames.reduce((s,g)=>s+g.nodes,0),allGames.reduce((s,g)=>s+g.origins.length,0)],[279,709850,690],"Union local census");
  eq(union.statistics,{retained_rows:138,frame_rows:[35,103],raw_boards:6554,raw_covered_boards:2393,selected_boards:449,covered_boards:448,unknown_boards:1,literal_callbacks:452,covered_callbacks:451,unknown_callbacks:1,local_slices:690,distinct_local_games:279,distinct_local_nodes:709850},"Exact stated statistics");eq(audit.statistics,union.statistics,"Audit statistics");
  return{format:"EXCEPTIONAL4-UNION138-INDEPENDENT-VERIFICATION-V1",all_checks_passed:true,old_six_outputs_byte_exact:true,all_380_archived_events_replayed:true,retained_rows:138,local_games:279,local_nodes:709850,local_slices:690,distinct_boards:[448,449],literal_callbacks:[451,452],new_raw_gain:4,new_selected_gain:1,last_gap:missing[0],three_complete_books_unchanged:true,candidate_only:true,complete_source:false,ordinary_source_accepted:false,native_or_Python_executed:false,original_endpoint_reads:0,refs_changed:false};
 }
 return{catalog:base.catalog,frame:base.frame,localBatch:base.localBatch,verify};
}
