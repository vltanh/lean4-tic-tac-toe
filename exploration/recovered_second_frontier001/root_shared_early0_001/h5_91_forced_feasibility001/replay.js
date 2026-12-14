function replayH591ForcedFeasibility(u,g,local,build,targets,hints,union,counter){
"use strict";
const pc=n=>{let k=0;for(;n;n&=n-1)k++;return k;},pools=[];let state;
for(const[reply,pool_limit]of[[20,64],[41,64],[24,1]]){
 const config={frame:targets.frames[0].name,reply,axis:0,total_node_limit:4000000,game_node_limit:100000,pool_limit};
 const r=build(u,g,local,targets,hints,config,state);state=r.state;const{cache,...stats}=state;
 pools.push({...r,state:{...stats,cache_entries:cache.length,cache_sha256:u.sha(u.bytes(u.encoded(cache)))}});
}
const donors=union.frames[1].supports.concat([counter.continuation_response.row]),donor_checks=[],geometry=[];
for(const f of targets.frames){
 for(const q of g.B.filter(p=>!f.base_x.includes(p)&&!f.before_o.includes(p)))for(const axis of[0,1,2]){
  const o=[...f.before_o,q],cross=g.L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>g.C[p][axis]===g.C[l[0]][axis])).length;
  geometry.push({frame:f.name,q,axis,crossing_lines:cross,max_support:111-2*cross});
 }
 for(const q of[20,41,43]){
  const o=g.sort([...f.before_o,q]),trim=donors.map(r=>{const ms=r[2].slice();for(const p of[...f.base_x,...o]){const c=g.C[p],ij=c.filter((_,i)=>i!==r[1]);ms[c[r[1]]]&=~(1<<(5*ij[0]+ij[1]));}return[o,r[1],ms];}),unique=[...new Map(trim.map(r=>[JSON.stringify(r),r])).values()],sizes=unique.map(r=>r[2].reduce((s,m)=>s+pc(m),0));
  donor_checks.push({frame:f.name,reply:q,unique_trimmed_tuples:unique.length,minimum_support:Math.min(...sizes),at_most61: sizes.filter(n=>n<=61).length});
 }
}
const minima=pools.map(p=>({frame:p.frame.name,reply:p.reply,axis:p.axis,minima:p.pools.map(a=>Math.min(...a.map(v=>pc(v.mask)))),unknown_games:p.state.unknown_games,budget_stopped:p.budget_stopped}));
for(const p of minima){u.ok(!p.budget_stopped&&p.unknown_games===0,"Pool completed without unknown");u.ok(p.minima.reduce((s,n)=>s+n,0)>61,"Finite hint-family capacity exclusion");}
const counter_geometry=targets.frames.map(f=>({frame:f.name,maximum_live_O_stones:g.status(f.before_o,f.base_x).live_max,O7_cannot_create_four_or_win:g.status(f.before_o,f.base_x).live_max<=2}));
return{pools,geometry:{format:"H591-FORCED-REPLY-GEOMETRY-V1",candidate_only:true,complete_source:false,rows:geometry},audit:{format:"H591-FRESH-FORCED-FEASIBILITY-V1",candidate_only:true,complete_source:false,source_admission:false,targets_per_orientation:112,geometry_cases:geometry.length,maximum_local_support_by_frame:targets.frames.map(f=>({frame:f.name,maximum:Math.max(...geometry.filter(r=>r.frame===f.name).map(r=>r.max_support))})),donor_checks,finite_hint_pool_minima:minima,counter_geometry,new_witnesses:0,matching_search_performed:false,matching_search_reason:"Necessary support cardinality already fails for all examined donor and hinted combinations.",scope_limit:"Finite donor and transformed-hint mask families only. No global pure-certificate impossibility or game result.",new_local_mask_search_required:true}};
}
