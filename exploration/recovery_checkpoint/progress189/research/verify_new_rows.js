function auditResidual160Rows(u,g,literalFactory,target,historical,rows,previousCandidates){
 const f=target.frame,b=u.b64decode(target.target_mask.base64);u.checked(b,target.target_mask,1<<20);u.ok(target.target_count===160&&target.accepted_primary_positions===60235,"Exact accepted frontier");
 const old=new Map(historical.residual_rows.map(r=>[r[0],r])),boards=[],vars=f.variables;
 let rank=0;for(let k=2;k<vars.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++,rank++)if(b[rank>>3]&(1<<(rank&7))){const h=old.get(rank);u.ok(!!h,"Exact address map");boards.push({H8_index:rank,H7_index:h[1],parent_H6_indices:h.slice(5,8),variables:[vars[i],vars[j],vars[k]],x8:g.sort([...f.base_x,vars[i],vars[j],vars[k]])});}
 u.ok(boards.length===160&&rank===f.raw,"Complete frontier");u.ok(u.same(rows[1],g.transform(rows[0])),"Exact XY row");
 const replays=[],preps=[];
 for(const row of rows){const[o,a,m]=row,prep=g.prepare(row,f.base_x,f.before_o);u.ok(!!prep,"Actual frame disjoint support");preps.push(prep);const solver=literalFactory(65536,30000000,40000),local=[];
  for(let layer=0;layer<5;layer++){const edges=[...new Set(g.L.filter(l=>!l.some(p=>o.includes(p))&&l.every(p=>g.C[p][a]===layer)).map(l=>l.reduce((z,p)=>{const c=g.C[p].filter((_,k)=>k!==a);return z|(1<<(5*c[0]+c[1]));},0)&m[layer]))].sort((a,b)=>a-b);u.ok(solver.solve(edges),"Fresh literal component nonloss");local.push({layer,mask:m[layer],edges,nonloss:true});}
  const stats=solver.stats();delete stats.millis;replays.push({row,local,local_stats:stats,crossing_slots:prep.slots.length});
 }
 const covered=[],unknown=[];let checks=0,timings=0,offhole=0;
 for(const board of boards){const valid=preps.map((p,i)=>{checks++;return g.match(p,board.x8)?i:-1;}).filter(i=>i>=0);if(!valid.length){unknown.push(board.H8_index);continue;}
  const x7=board.x8.filter(p=>p!==34),o7=f.before_o,o6=o7.filter(p=>p!==32),reply=rows[valid[0]][0].find(p=>!o7.includes(p));
  u.ok(!g.won(x7)&&!g.won(o6)&&!g.won(o7),"Actual live O7 prefix");u.ok(u.same(g.status(o7,x7).holes,[34]),"Unique counter hole34");
  let count=0;for(const z of g.B.filter(p=>!x7.includes(p)&&!o7.includes(p))){const xx=g.sort([...x7,z]);u.ok(!g.won(xx),"X8 before O8");if(z!==34){u.ok(g.won([...o7,34]),"Immediate legal counter OWIN");offhole++;}else{u.ok(!xx.includes(reply)&&!o7.includes(reply)&&g.match(preps[valid[0]],xx),"Legal forced certificate reply");}count++;timings++;}
  u.ok(count===111,"All actual counter callbacks");covered.push({...board,rows:valid,selected_reply:reply,counter_callbacks:count});
 }
 const previous=new Set(previousCandidates),newIndices=covered.filter(x=>!previous.has(x.H8_index)).map(x=>x.H8_index),union=[...new Set([...previousCandidates,...covered.map(x=>x.H8_index)])].sort((a,b)=>a-b);
 return{format:"CURRENT160-HARD-ROWS-FRESH-AUDIT-V1",candidate_only:true,rows:replays,row_board_checks:checks,local_slices:10,covered,covered_count:covered.length,new_beyond_previous_candidates:newIndices,candidate_union_H8:union,candidate_union_count:union.length,candidate_unknown_after:160-union.length,actual_X8_timings:timings,immediate_counter_OWIN:offhole,current_accepted_primary:60235,current_primary_unknown:160,source_admission:false,ordinary_opening_complete:false,original_endpoint_reads:0};
}
