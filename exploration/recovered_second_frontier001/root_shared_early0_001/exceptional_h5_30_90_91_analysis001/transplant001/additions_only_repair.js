function repairExceptional91Adds(u,g,local,prepared,crossing){
"use strict";const ok=u.ok,MAX_TOTAL=2000000,MAX_GAME=250000;
ok(prepared.targets.length===113&&prepared.rows.length===7256&&crossing.cursor===7256&&crossing.queries===819928&&crossing.rows.length===4,"Frozen small repair input");
const stats={input_rows:4,variant_queries:0,crossing_positive:0,local_games:0,local_nodes:0,local_cache_hits:0,pairing_shortcuts:0,local_false:0,local_unknown:0,locally_positive:0},cache={},variants=[],positive=[],per_row=[];
const pc=n=>{let s=0;for(;n;n&=n-1)s++;return s;};
for(const hit of crossing.rows){
 ok(hit.targets.length===1,"One crossing target");const origin=prepared.rows[hit.row-1],target=prepared.targets[hit.targets[0]],[o,axis,old]=origin.row,layer=g.C[91][axis],add=[];
 for(const cell of g.B){if(g.C[cell][axis]!==layer||o.includes(cell)||target.x.includes(cell))continue;const c=g.C[cell].filter((_,k)=>k!==axis),bit=1<<(5*c[0]+c[1]);if(!(old[layer]&bit))add.push({cell,bit});}
 ok(add.length===11,"Bound eleven available additions");
 const rowStats={input_row:hit.row,target_X6:target.X6,axis,layer,available_additions:add.map(x=>x.cell),variants:1<<add.length,crossing_positive:0,local_positive:0,local_false:0,local_unknown:0};
 for(let bits=0;bits<(1<<add.length);bits++){
  const masks=old.slice(),added=[];for(let k=0;k<add.length;k++)if(bits&(1<<k)){masks[layer]|=add[k].bit;added.push(add[k].cell);}const row=[o.slice(),axis,masks],prep=g.prepare(row,prepared.base,prepared.before);
  ok(prep&&!g.won(o)&&!g.won(target.x)&&target.x.length===o.length,"Actual nonterminal geometry");
  stats.variant_queries++;if(!g.match(prep,target.x))continue;stats.crossing_positive++;rowStats.crossing_positive++;
  const planes=[[],[],[],[],[]];for(const line of g.L){if(line.some(p=>o.includes(p)))continue;const h=g.C[line[0]][axis];if(line.every(p=>g.C[p][axis]===h)){let edge=0;for(const cell of line){const c=g.C[cell].filter((_,k)=>k!==axis);edge|=1<<(5*c[0]+c[1]);}planes[h].push(edge&masks[h]);}}
  let status=true,failed_layer=null;for(let h=0;h<5;h++){const edges=[...new Set(planes[h])].sort((a,b)=>a-b),key=edges.join(",");let game=cache[key];if(game!==undefined)stats.local_cache_hits++;else{const remaining=MAX_TOTAL-stats.local_nodes;if(remaining<=0){status="UNKNOWN";failed_layer=h;break;}const a=local(edges.slice(),{nodes:Math.min(MAX_GAME,remaining)-1,memo:250000,millis:1000000000000});game={result:a.result,nodes:a.nodes,memo:a.memo,pairing:a.pairing};cache[key]=game;stats.local_games++;stats.local_nodes+=game.nodes;stats.pairing_shortcuts+=game.pairing;}if(game.result!==true){status=game.result;failed_layer=h;break;}}
  variants.push({input_row:hit.row,target_X6:target.X6,added,result:status,failed_layer});
  if(status===true){stats.locally_positive++;rowStats.local_positive++;positive.push({row,origin:origin.origin,input_row:hit.row,target_X6:target.X6,added,operation:"remove_O91_then_add_in_its_layer",selected_x:target.x.slice(),actual_O7:origin.new_reply});}
  else if(status===false){stats.local_false++;rowStats.local_false++;}else{stats.local_unknown++;rowStats.local_unknown++;}
 }
 per_row.push(rowStats);
}
ok(stats.variant_queries===8192,"Complete four-by-2048 addition census");
const covered=[...new Set(positive.map(p=>p.target_X6))].sort((a,b)=>a-b);
return{format:"EXCEPTIONAL91-ADDITIONS-ONLY-REPAIR-V1",candidate_only:true,source_validity_inherited:false,ordinary_source_completion:false,bounds:{maximum_variants:8192,maximum_local_nodes:MAX_TOTAL,maximum_nodes_per_game:MAX_GAME},statistics:stats,per_row,crossing_positive_variants:variants,local_cache:cache,positive,covered_X6:covered,residual_X6:prepared.targets.filter(t=>!covered.includes(t.X6)).map(t=>t.X6),explicit_uncovered:prepared.explicit_uncovered,scope:"All supersets of each of the four crossing-compatible masks restricted to the plane that lost O91. Changes to other planes cannot repair that plane's local failure and can only remove crossing choices. Mask removals and new reply/axis proposals are not searched.",original_endpoint_reads:0,ref_changes:0};
}
