function exhaustFamily19FrozenPools(u,g,target,pools){
 const pc=n=>{let c=0;for(;n;n&=n-1)c++;return c;},out=[];
 for(const pool of pools){
  const a=pool.axis,o=pool.o,X=target.frames[0].base_x,cross=g.L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>g.C[p][a]===g.C[l[0]][a])),slots=cross.flatMap(l=>[l,l]),projection=p=>{const c=g.C[p].filter((_,i)=>i!==a);return 1<<(5*c[0]+c[1]);},free=[0,0,0,0,0],neighbor=[0,0,0,0,0];
  u.ok(pool.frame.name===target.frames[0].name&&pool.pools.length===5&&pool.pools.every(p=>p.length===128),"Exact frozen five128-choice pools");
  u.ok(!g.won(X)&&!g.won(o),"Live target");
  for(const p of g.B)if(!X.includes(p)&&!o.includes(p))free[g.C[p][a]]|=projection(p);
  for(const l of cross)for(const p of l)if(!X.includes(p)&&!o.includes(p))neighbor[g.C[p][a]]|=projection(p);
  const layers=pool.pools.map((choices,h)=>{
   const all=choices.map((v,index)=>{const m=v.mask;u.ok(Number.isInteger(m)&&m>=0&&m<2**25&&(m&free[h])===m,"Every support disjoint from actual marks");
    const support_cells=pc(m),unused_non_crossing=pc(free[h]&~neighbor[h]&~m),crossing_neighbors=pc(free[h]&neighbor[h]&~m);
    u.ok(support_cells+unused_non_crossing+crossing_neighbors===pc(free[h]),"Exact free-cell partition");return{index,mask:m,support_cells,unused_non_crossing,crossing_neighbors};});
   const sizes=[...new Set(all.map(v=>v.support_cells))].sort((a,b)=>a-b),profiles=sizes.map(size=>{const c=all.filter(v=>v.support_cells===size);return{size,choices:c.length,maximum_crossing_neighbors:Math.max(...c.map(v=>v.crossing_neighbors))};});
   const upper=Math.max(...all.map(v=>v.crossing_neighbors)),witness=all.find(v=>v.crossing_neighbors===upper);
   return{layer:h,free_cells:pc(free[h]),crossing_cells_before_support:pc(free[h]&neighbor[h]),minimum_reservation:Math.min(...sizes),maximum_crossing_neighbors:upper,maximizing_choice:witness,profiles,choice_census_sha256:u.sha(u.bytes(u.encoded(all)))};
  });
  const available=layers.reduce((n,l)=>n+l.free_cells,0),demand=slots.length,allowance=available-demand,profiles=[];
  function visit(h,size,count,upper,sizes){if(h===5){profiles.push({sizes,total_support:size,tuples:count,maximum_crossing_neighbors:upper,budget_feasible:size<=allowance,Hall_feasible:upper>=demand});return;}for(const p of layers[h].profiles)visit(h+1,size+p.size,count*p.choices,upper+p.maximum_crossing_neighbors,[...sizes,p.size]);}
  visit(0,0,1,0,[]);const total=profiles.reduce((n,p)=>n+p.tuples,0),budgetFeasible=profiles.filter(p=>p.budget_feasible),rootUpper=layers.reduce((n,l)=>n+l.maximum_crossing_neighbors,0);
  u.ok(total===128**5&&available===109&&demand===46&&allowance===63,"Exact five-choice budget domain");
  u.ok(rootUpper<demand&&budgetFeasible.every(p=>!p.Hall_feasible),"Full crossing-slot set has too few possible neighbors");
  out.push({reply:pool.reply,axis:a,crossing_lines:cross.length,crossing_slots:demand,free_cells:available,reservation_allowance:allowance,minimum_total_reservation:layers.reduce((n,l)=>n+l.minimum_reservation,0),layers,profiles,all_tuples:total,budget_feasible_tuples:budgetFeasible.reduce((n,p)=>n+p.tuples,0),budget_feasible_profiles:budgetFeasible.length,root_optimistic_Hall_upper:rootUpper,Hall_deficit:demand-rootUpper,matching_calls:0,CSP_nodes_visited:1,fully_enumerated_size_profiles:true,all_pool_combinations_excluded:true,continuation_frontier:[]});
 }
 return{format:"FAMILY19-FROZEN-POOL-DETERMINISTIC-EXHAUSTION-V1",status:"ALL_SAMPLED_POOL_COMBINATIONS_EXCLUDED_BY_ROOT_HALL_BOUND",method:"Exhaustive size-profile census and full crossing-slot Hall pruning at the CSP root",target_H8:113716,X8:target.frames[0].base_x,before_O8:target.frames[0].before_o,results:out,pool_specific:true,format_specific:true,new_rows:[],resource_stop:false,local_validity_from_frozen_fresh_pools:true,new_local_or_native_execution:false,ordinary_strategy_impossibility_claimed:false,source_admission:false,original_endpoints_read:false,refs_mutated:false};
}