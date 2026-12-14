function censusFamily19DonorRows(u,g,donors){
 const sort=g.sort,B=g.B,eq=(a,b,m)=>u.ok(u.same(a,b),m),X6=[0,1,19,20,60,120],O5=[4,31,33,62,91],O6=sort([...O5,104]),X7=sort([...X6,90]),O7=sort([...O6,30]);
 const frames=[{frame:0,base_x:X6,before_o:O6,excluded:[90]},{frame:1,base_x:sort([...X7,32]),before_o:sort([...O7,34]),excluded:[]},{frame:2,base_x:sort([...X7,34]),before_o:sort([...O7,32]),excluded:[]}];
 u.ok(!g.won(X6)&&!g.won(O5)&&!g.won(O6),"Nonterminal H6 prefixes");
 eq(g.status(X7,O6).holes,[30],"Exact forced O7");u.ok(!g.won(X7)&&!g.won(O7),"Nonterminal special prefix");
 const initial_X8=B.filter(p=>!X7.includes(p)&&!O7.includes(p));eq(initial_X8.length,111,"Initial counter domain");
 for(const p of initial_X8)u.ok(!g.won([...X7,p]),"No actual initial X8 win");
 const rows=[],counts=[],out=[];let checks=0,xy_checks=0;
 for(const f of frames){
  const seen=new Map(),rr=[];
  for(const donor of donors)for(let i=0;i<donor.candidates.frames[f.frame].supports.length;i++){
   const row=donor.candidates.frames[f.frame].supports[i],key=JSON.stringify(row),origin={provider:donor.provider,local_row:i,global_token:1+i+Object.values(donor.candidates.frames).slice(0,f.frame).reduce((n,x)=>n+x.supports.length,0)};
   if(seen.has(key)){rr[seen.get(key)].origins.push(origin);continue;}
   seen.set(key,rr.length);rr.push({frame:f.frame,row,origins:[origin],token:rows.length+rr.length+1});
  }
  rows.push(...rr);const prepared=rr.map(r=>g.prepare(r.row,f.base_x,f.before_o)),mx=sort(f.base_x.map(g.xy)),mo=sort(f.before_o.map(g.xy)),mirrors=rr.map(r=>g.prepare(g.transform(r.row),mx,mo));
  const variables=B.filter(p=>!f.base_x.includes(p)&&!f.before_o.includes(p)&&!f.excluded.includes(p)),bindings=[],uncovered=[],witnesses=new Map(),compatible=[];
  for(const p of variables){
   const x=sort([...f.base_x,p]),hits=[];
   u.ok(!g.won(x)&&!g.won(f.before_o),"X-before-O selected frame");
   for(let i=0;i<rr.length;i++){checks++;const yes=g.match(prepared[i],x);xy_checks++;eq(g.match(mirrors[i],sort(x.map(g.xy))),yes,"Exact XY matching");if(yes){hits.push(rr[i].token);if(!witnesses.has(rr[i].token))witnesses.set(rr[i].token,p);}}
   if(hits.length)bindings.push({cell:p,token:hits[0],reply:rr.find(r=>r.token===hits[0]).row[0].find(q=>!f.before_o.includes(q)),x});else uncovered.push(p);
   compatible.push([p,hits]);
  }
  const selected=[...new Set(bindings.map(v=>v.token))].sort((a,b)=>a-b);
  out.push({...f,variables,bindings,uncovered,selected_tokens:selected,first_compatible_witnesses:[...witnesses].map(([token,cell])=>({token,cell})),compatible});
  counts.push({frame:f.frame,rows:rr.length,eligible:prepared.filter(Boolean).length,targets:variables.length,covered:bindings.length,uncovered,selected_rows:selected.length});
 }
 return {format:"FAMILY19-DONOR-MATCHING-CENSUS-V1",candidate_only:true,source_admitted:false,canonical_H6_index:26387,canonical_X6:X6,canonical_O5:O5,canonical_O6:O6,mirror_H6_index:132449,mirror_X6:sort(X6.map(g.xy)),mirror_O6:sort(O6.map(g.xy)),special_X7:90,special_O7:30,initial_X8_callbacks:111,counter_endpoints:[32,34],counts,row_board_checks:checks,independent_XY_row_board_checks:xy_checks,rows,frames:out,all_three_domains_covered:out.every(f=>f.uncovered.length===0),fresh_local_games_replayed:false,original_endpoints_read:false,refs_mutated:false};
}