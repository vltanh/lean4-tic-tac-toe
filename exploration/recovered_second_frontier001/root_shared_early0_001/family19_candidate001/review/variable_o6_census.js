function censusFamily19VariableO6(u,g,donors){
 const B=g.B,sort=g.sort,X6=[0,1,19,20,60,120],O5=[4,31,33,62,91],rows=[],seen=new Map();
 for(const donor of donors)for(let i=0;i<donor.candidates.frames[0].supports.length;i++)for(const projection of["canonical","xy"]){
  const original=donor.candidates.frames[0].supports[i],row=projection==="xy"?g.transform(original):original,k=JSON.stringify(row),origin={provider:donor.provider,projection,token:i+1};
  if(seen.has(k)){rows[seen.get(k)].origins.push(origin);continue;}seen.set(k,rows.length);rows.push({token:rows.length+1,row,origins:[origin]});
 }
 const replies=sort([...new Set(rows.flatMap(r=>r.row[0].filter(p=>!O5.includes(p)&&!X6.includes(p))))]),out=[];let checks=0;
 for(const q6 of replies){
  const o6=sort([...O5,q6]);u.ok(!g.won(X6)&&!g.won(o6),"Live O6");const rr=rows.filter(r=>r.row[0].includes(q6)),prep=rr.map(r=>g.prepare(r.row,X6,o6)),bindings=[],gaps=[],x_wins=[];
  for(const p of B.filter(p=>!X6.includes(p)&&!o6.includes(p))){const x=sort([...X6,p]);if(g.won(x)){x_wins.push(p);continue;}let chosen=null;for(let i=0;i<rr.length;i++){checks++;if(g.match(prep[i],x)&&!chosen)chosen=rr[i];}if(chosen)bindings.push({X7:p,O7:chosen.row[0].find(q=>!o6.includes(q)),token:chosen.token});else gaps.push(p);}
  out.push({O6:q6,candidate_rows:rr.length,direct_covered:bindings.length,gaps,immediate_X7_wins:x_wins,complete_direct:bindings.length===113,bindings});
 }
 return{format:"FAMILY19-VARIABLE-O6-DONOR-CENSUS-V1",candidate_only:true,rows,root_X6:X6,before_O5:O5,row_board_checks:checks,alternatives:out,fresh_matching:true,fresh_local_validation_for_unselected_donors:false,retiming_admission:false,full_counter_books_checked:false,source_admission:false};
}