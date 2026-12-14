function summarizeExceptional91Experiment(u,g,prepared,screen,crossing,repair){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m);
ok(prepared.rows.length===7256&&prepared.targets.length===113&&screen.cursor===7256&&crossing.cursor===7256,"Complete fixed experiment");
ok(!screen.budget_stopped&&screen.row_status.length===7256&&screen.row_status.every(n=>n===2),"Every cropped row freshly locally false");
ok(crossing.queries===7256*113&&crossing.positive_pairs===4&&crossing.covered.filter(Boolean).length===2,"Full crossing diagnostic");
ok(repair.statistics.variant_queries===8192&&repair.statistics.locally_positive===0&&repair.statistics.local_unknown===0,"Bounded addition result");
const capacities=crossing.rows.map(hit=>{ok(hit.targets.length===1,"One target");const proposal=prepared.rows[hit.row-1],target=prepared.targets[hit.targets[0]],prep=g.prepare(proposal.row,prepared.base,prepared.before),available=[...new Set(prep.slots.flat().filter(c=>!target.x.includes(c)))].sort((a,b)=>a-b),tested=repair.per_row.find(r=>r.input_row===hit.row);
ok(prep.slots.length===50&&available.length===50&&tested.available_additions.every(p=>available.includes(p)),"Tight full crossing reservation");
const failed_layer=g.C[91][proposal.row[1]],empty_edges=[];for(const line of g.L){if(line.some(p=>proposal.row[0].includes(p))||!line.every(p=>g.C[p][proposal.row[1]]===failed_layer))continue;let edge=0;for(const p of line){const c=g.C[p].filter((_,k)=>k!==proposal.row[1]);edge|=1<<(5*c[0]+c[1]);}if((edge&proposal.row[2][failed_layer])===0)empty_edges.push(line.slice());}
ok(empty_edges.length>0,"Concrete empty planar edge");
return{donor_ordinal:hit.row,origin:proposal.origin,candidate_row:proposal.row,actual_X6:target.X6,actual_x:target.x,actual_O7:proposal.new_reply,failed_layer,empty_planar_edges:empty_edges,crossing_slots:prep.slots.length,crossing_available:available.length,crossing_reserved_cells:available,all_eleven_possible_additions_reserved:true};});
const terminal={children:0,legal_O7:0,immediate_X7_wins:0,immediate_O7_wins:[],after_O7_threats:[],O6_live_histogram:[0,0,0,0,0,0],O7_live_histogram:[0,0,0,0,0,0]};
for(const t of prepared.targets){terminal.children++;ok(t.x.length===7&&prepared.before.length===6&&!t.x.some(p=>prepared.before.includes(p)),"Actual O turn");if(g.won(t.x))terminal.immediate_X7_wins++;const os=g.status(prepared.before,t.x);terminal.O6_live_histogram[os.live_max]++;for(const reply of g.B){if(t.x.includes(reply)||prepared.before.includes(reply))continue;terminal.legal_O7++;const o=prepared.before.concat(reply);if(g.won(o))terminal.immediate_O7_wins.push([t.X6,reply]);const s=g.status(o,t.x);terminal.O7_live_histogram[s.live_max]++;if(s.holes.length)terminal.after_O7_threats.push([t.X6,reply,s.holes]);}}
ok(terminal.legal_O7===12656&&terminal.immediate_X7_wins===0&&!terminal.immediate_O7_wins.length&&!terminal.after_O7_threats.length,"Immediate terminal/next-threat census");
const residual=prepared.targets.map(t=>({H5:91,O5:30,X6:t.X6,O6:32,forced_X7:34,x:t.x,o_before_O7:prepared.before,h5_90_X6_91_same_child:t.h5_90_exception}));
eq(residual.map(r=>r.X6),repair.residual_X6,"All113 remain unknown");
return{format:"EXCEPTIONAL-H5-COUNTER32-TRANSPLANT-SUMMARY-V1",candidate_only:true,source_completion_claimed:false,source_validity_inherited:false,original_endpoint_reads:0,ref_changes:0,
scope:{base_x:prepared.base,before_o:prepared.before,forced_children:113,shared_H5_90_exception_X6:90,donor_source_counts:prepared.source_counts,original_rows:prepared.raw_rows,original_plus_XY_proposals:prepared.raw_rows*2,deduplicated_cropped_rows:prepared.unique_rows},
fresh_counter_timing:prepared.fresh_counter_timing,local_screen:screen.statistics,local_budget_stopped:screen.budget_stopped,
crossing_only:{queries:crossing.queries,positive_pairs:crossing.positive_pairs,target_cells:[37,57],locally_valid:false,records:capacities},
addition_repair:{statistics:repair.statistics,scope:repair.scope,positive_rows:0,unknown_results:0},
immediate_terminal_census:terminal,
coverage:{new_candidate_rows:0,selected_children_covered:0,residual_children:113,H5_90_X6_91_exception_covered:false},
residual,explicit_uncovered:prepared.explicit_uncovered,
prepared_digest:u.rawMeta(u.bytes(u.encoded(prepared))),
interpretation:["Deleting O91 from these exact donor masks does not yield a single locally admissible proposal.","The four crossing-compatible crops have exactly50 crossing slots and50 available cells. Every possible addition in the failed plane consumes a reserved crossing cell; the8192-variant enumeration confirms that none preserves both obligations.","The113 selected forced boards and three separately listed interfaces remain unresolved. This is a bounded donor/mask result, not a proof that those game positions lack an ordinary strategy.","No actual O7 move immediately wins or creates a four-in-line threat on these113 forced children. Different masks, axes, O7 choices with adaptive continuations, and earlier-move constructions remain open."]};
}
