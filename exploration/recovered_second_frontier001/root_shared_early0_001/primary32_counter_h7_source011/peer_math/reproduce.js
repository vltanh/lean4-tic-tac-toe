function reproducePrimary011Row(u,raw,pins){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m);
eq(Object.keys(raw).sort(),Object.keys(pins).sort(),"Exact twelve input identities");
for(const[k,p]of Object.entries(pins))u.checked(u.bytes(raw[k]),p,8<<20);
const g=eval("("+raw.geometry+")")(),literal=eval("("+raw.literal_solver+")"),verify=eval("("+raw.verify+")");
const c=u.parse(raw.candidates),up=u.parse(raw.upstream_rows),target=u.parse(raw.targets),historical=u.parse(raw.historical_addresses),prior=u.parse(raw.prior_targets),m=u.parse(raw.masks);
eq(c.rows,up.rows,"Exact fresh candidate delivery rows");
const a=verify(u,g,literal,target,historical,c.rows[0],prior,u.parse(raw.accepted009),u.parse(raw.accepted010));
eq(a,u.parse(raw.expected),"Fresh independent audit");
eq(c.root_order.map(v=>[v.H7_index,v.H8_index,v.token,v.forced_O8]),a.covered.map(v=>[v.H7_index,v.H8_index,v.selected_token,v.reply_O8]),"Exact seed order");
eq(c.first_selected_witnesses,[1,2].map(token=>{const v=a.covered.find(v=>v.selected_token===token);return{token,H7_index:v.H7_index,H8_index:v.H8_index};}),"Token-order first selected witnesses");
eq(up.selected_H7,a.covered.map(v=>v.H7_index),"Upstream H7 compared after recomputation");
eq(up.selected_H8,a.covered.map(v=>v.H8_index),"Upstream H8 compared after recomputation");
eq(up.first_fit_tokens,a.covered.map(v=>v.selected_token),"Upstream first fit compared after recomputation");
for(const[k,indices]of [["covered",a.covered.map(v=>v.H8_index)],["remaining",a.uncovered]]){
 const p=m[k],bytes=u.b64decode(p.base64),wanted=new Uint8Array(Math.ceil(target.frame.raw/8));
 for(const i of indices)wanted[i>>3]|=1<<(i&7);
 eq(p.indices,indices,"Scope roster "+k);ok(p.count===indices.length&&p.universe===target.frame.raw&&p.bytes===wanted.length&&p.sha256===u.sha(wanted)&&u.b64encode(bytes)===u.b64encode(wanted),"Scope mask "+k);
}
eq(m.accepted_exclusions,a.accepted_exclusions,"Accepted predecessors exclude exactly ten");
ok(m.accepted_primary_positions===60235&&m.new_candidate_projection===60237&&!m.source_admission,"Conditional candidate scope");
return{format:"PRIMARY011-V49-V109-INDEPENDENT-REPRODUCTION-V1",passed:true,candidate_only:true,source_admission:false,local_slices:10,distinct_local_games:a.distinct_local_games,row_board_checks:a.row_board_checks,actual_X8_timings:a.actual_X8_prefix_checks,earlier_prefix_histories:a.earlier_prefix_timings.length,H7:a.covered.map(v=>v.H7_index),H8:a.covered.map(v=>v.H8_index),tokens:a.covered.map(v=>v.selected_token),O8:a.covered.map(v=>v.reply_O8),accepted_scope_at_bound_input:60235,remaining_candidate_unknown:158,accepted_predecessor_validity_replayed:false,original_endpoint_reads:0,refs_changed:false};
}
