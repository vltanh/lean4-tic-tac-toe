function censusFamily19Primary170(u,g,target,historical){
 const B=g.B,sort=g.sort,ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),O5=[4,31,33,62,91],O6=[4,30,31,33,62,91],O7=[4,30,31,32,33,62,91],mask=target.target_mask,bytes=u.b64decode(mask.base64);
 u.checked(bytes,{bytes:mask.bytes,sha256:mask.sha256},1<<20);ok(mask.universe===234136,"Primary H8 universe");
 const indices=[];for(let i=0;i<mask.universe;i++)if(bytes[i>>3]&(1<<(i&7)))indices.push(i);eq(indices.length,170,"Current primary residual170");
 const live=new Set(indices),index=(cells,variables)=>{const r=sort(cells.map(p=>variables.indexOf(p)));ok(r.length===3&&r[0]>=0&&r[0]<r[1]&&r[1]<r[2],"Exact colex triple");return r[0]+r[1]*(r[1]-1)/2+r[2]*(r[2]-1)*(r[2]-2)/6;};
 const roots=[{index:26387,x:[0,1,19,20,60,120]},{index:132449,x:[0,1,60,79,100,120]}],out=[];let firstChecks=0,secondChecks=0;
 for(const root of roots){
  ok(!g.won(root.x)&&!g.won(O5)&&!g.won(O6)&&!root.x.includes(30),"Live H6 before and after O6");
  const gaps=[];
  for(const p of B.filter(p=>!root.x.includes(p)&&!O6.includes(p))){
   const xx=sort([...root.x,p]);firstChecks++;ok(!g.won(xx),"Actual X7 before O7");
   if(xx.includes(32)||xx.includes(34))continue;
   const vars=xx.filter(p=>![0,1,60,120].includes(p)),i=index(vars,target.frame.variables);
   if(!live.has(i))continue;
   const H7=index(vars,historical.H7_frame.variables),old=historical.residual_rows.find(r=>r[0]===i);ok(old&&old[1]===H7&&old.slice(5,8).includes(root.index),"Independent historical index agreement");
   eq(g.status(O7,xx).holes,[34],"O7=32 threatens exactly34");ok(!g.won(O7),"Pending actual O7");
   const children=B.filter(v=>!xx.includes(v)&&!O7.includes(v)),timing=[];
   eq(children.length,111,"Counter callback domain");for(const z of children){const x=sort([...xx,z]);secondChecks++;ok(!g.won(x),"Actual X8 before O8");if(z===34){timing.push([z,null,"UNKNOWN",109]);continue;}ok(!x.includes(34)&&g.won([...O7,34]),"Off-hole actual OWIN");timing.push([z,34,"OWIN",0]);}
   gaps.push({X7:p,H7_index:H7,forced_X8:34,H8_index:i,hard_pair_excluded_by_discovery026:target.hard_query_excluded_indices.includes(i),x7:xx,o7:O7,x8:sort([...xx,34]),timing});
  }
  eq(gaps.length,1,"One current primary gap per H6");out.push({...root,first_callbacks:113,current_primary_gaps:gaps});
 }
 eq(sort(roots[0].x.map(g.xy)),roots[1].x,"Exact XY H6");eq(sort(out[0].current_primary_gaps[0].x8.map(g.xy)),out[1].current_primary_gaps[0].x8,"Exact XY hard leaf");
 return{format:"FAMILY19-CURRENT-PRIMARY170-BLOCKERS-V1",candidate_only:true,primary_total:60395,accepted_primary_positions:target.accepted_primary_positions,current_primary_unknown:170,actual_X7_prefix_checks:firstChecks,actual_X8_prefix_checks:secondChecks,roots:out,all_nonprimary_providers_replayed_here:false,full_H6_controller_accepted:false,ordinary_opening_complete:false,source_outputs_read:false,original_endpoints_read:false,refs_mutated:false};
}