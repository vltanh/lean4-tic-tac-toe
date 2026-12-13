function derivePrimary017H6Incidence(u,g,refs){
 "use strict";
 const inputPins={
  mapping:{bytes:484327,sha256:"841947e0f1559821f151d4bb6c6e4705a863d45c9e11339980d3d6e0b7b52481"},
  residual:{bytes:128652,sha256:"52c8dfe9425d573db0960e16578e69cdffb72c57a9b4c435290162c21c585330"},
  pool:{bytes:262108,sha256:"c856d301531deef1cb6fe94a20938942bab7855300d825b21c3faa4181a8db40"},
  audit:{bytes:89417,sha256:"688d68bf607f4dc5dea6b4a6ebc32a8d540af40df94317329ed2e5a8348be48f"}
 };
 for(const k of Object.keys(inputPins))u.checked(u.bytes(refs[k]),inputPins[k],1<<20);
 const m=u.parse(refs.mapping),r=u.parse(refs.residual),p=u.parse(refs.pool),a=u.parse(refs.audit);
 u.ok(m.residual_rows.length===7133&&m.H6_rows.length===6555,"prior domain");
 u.ok(r.format==="PRIMARY017-REPAIR-RESIDUAL-V1"&&p.format==="PRIMARY017-REPAIR-UNION-PROPOSALS-V1","formats");
 u.ok(r.candidate_only===true&&r.complete_source===false&&p.candidate_only===true&&p.complete_source===false,"candidate status");
 u.ok(u.same(r.frame,p.frame)&&u.same(r.frame,m.H8_frame),"frame");
 u.ok(u.same(r.unknown_bitset,p.unknown_bitset)&&u.same(r.unknown_bitset,a.unknown_bitset),"exact mask agreement");
 const bm=r.unknown_bitset;
 u.ok(bm.encoding==="LSB0-COLEX-BITSET-V1"&&bm.universe===234136&&bm.bytes===29267&&bm.set_bits===3363,"mask shape");
 const bytes=u.b64decode(bm.base64);u.checked(bytes,{bytes:bm.bytes,sha256:bm.sha256},29267);
 u.ok(u.b64encode(bytes)===bm.base64,"canonical mask");
 u.ok((bytes[bytes.length-1]>>> (234136%8||8))===0,"padding");
 const ids=[];for(let i=0;i<234136;i++)if(bytes[i>>3]&(1<<(i&7)))ids.push(i);
 u.ok(ids.length===3363&&r.rows.length===3363&&u.same(ids,r.rows.map(x=>x[0])),"residual rows exact");
 u.ok(p.target_count===7133&&p.candidate_covered_targets===3770&&p.unknown_targets===3363&&p.supports.length===1752,"pool counts");
 u.ok(a.full60395_candidate_covered===57032&&a.unknown_targets===3363&&a.counts.union===3770,"audit counts");
 const rank=new Map(r.frame.variables.map((v,i)=>[v,i])),colex=vs=>{const t=vs.map(v=>rank.get(v)).sort((a,b)=>a-b);return t[0]+t[1]*(t[1]-1)/2+t[2]*(t[2]-1)*(t[2]-2)/6;};
 const oldRows=new Map(m.residual_rows.map(x=>[x[0],x])),h6=new Map(m.H6_rows.map(x=>[x[0],x])),counts=new Map(m.H6_rows.map(x=>[x[0],0])),active=[];
 for(const row of r.rows){
  u.ok(Array.isArray(row)&&row.length===6,"row");const [index,v0,v1,v2,xy,n]=row,vs=[v0,v1,v2],old=oldRows.get(index);
  u.ok(old&&u.same(old.slice(2,5),vs)&&colex(vs)===index&&colex(vs.map(g.xy))===xy,"actual colex and predecessor binding");
  u.ok(ids.includes(xy),"XY closed residual");
  const xx=g.sort([...r.frame.base_x,...vs]);u.ok(!g.won(xx)&&g.status(xx,r.frame.before_o).live_max===n&&n<4,"quiet actual H8");
  for(const parent of old.slice(5,8)){u.ok(h6.has(parent),"parent");counts.set(parent,counts.get(parent)+1);}
  active.push(old.slice(0,8));
 }
 const hist={},oldHist={},repairHist={},closed=[],newlyClosed=[],after50New=[];
 for(const [index,row]of h6){const n=counts.get(index);hist[n]=(hist[n]||0)+1;oldHist[row[4]]=(oldHist[row[4]]||0)+1;repairHist[row[5]]=(repairHist[row[5]]||0)+1;
  if(n===0){closed.push([index,row[2],row[3]]);if(row[4]>0)newlyClosed.push(index);if(row[5]>0)after50New.push(index);}
 }
 u.ok(oldHist[0]===2552&&repairHist[0]===2572,"prior conditional counts");
 u.ok(Object.entries(hist).reduce((s,[k,n])=>s+Number(k)*n,0)===3*3363,"incidence degree");
 const priorityRows=active.map(row=>{const parents=row.slice(5,8),ns=parents.map(i=>counts.get(i)),closing=parents.filter((_,j)=>ns[j]===1);return [...row.slice(0,5),closing,ns];});
 priorityRows.sort((x,y)=>y[5].length-x[5].length||Math.min(...x[6])-Math.min(...y[6])||x[6].reduce((s,n)=>s+n,0)-y[6].reduce((s,n)=>s+n,0)||x[0]-y[0]);
 const gainHist={};for(const x of priorityRows)gainHist[x[5].length]=(gainHist[x[5].length]||0)+1;
 const hardest=[...h6].map(([i,r])=>[i,r[2],r[3],counts.get(i)]).filter(x=>x[3]).sort((a,b)=>b[3]-a[3]||a[0]-b[0]);
 const report={format:"PRIMARY017-H6-INCIDENCE-V1",candidate_only:true,complete_source:false,input_pins:inputPins,
  full_H6_domain:6555,prior_primary_unknown:7133,new_primary_unknown:3363,prior_conditional_closed_H6:2552,
  conditional_closed_H6:closed.length,blocked_H6:6555-closed.length,new_conditional_H6_roots:newlyClosed.length,
  new_conditional_H6_roots_beyond_repair50:after50New.length,closed_H6_interfaces:closed.length*113,
  earlier_incidence_edges:3*3363,gap_histogram:hist,immediate_H6_gain_histogram:gainHist,
  priority_rows_with_immediate_H6_gain:priorityRows.filter(x=>x[5].length).length,
  newly_closed_H6_indices:newlyClosed,newly_closed_beyond_repair50:after50New,hardest_H6:hardest.slice(0,40),
  exact_source_validity_replayed:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
  semantics:"Conditional incidence after candidate union only. It preserves every old covered domain; source admission and a complete earlier controller remain separate."};
 const priorities={format:"PRIMARY017-H6-PRIORITIES-V1",candidate_only:true,complete_source:false,input_pins:inputPins,
  target_count:3363,columns:["H8_index","H7_index","variable0","variable1","variable2","closing_H6_indices","current_H6_gap_counts"],
  rows:priorityRows,scan_order:priorityRows.map(x=>x[0]),conditional_closed_roots:closed};
 return {report,priorities,report_utf8:u.encoded(report),priorities_utf8:u.encoded(priorities)};
}
