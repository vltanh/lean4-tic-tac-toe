function reproducePrimary010Row(u,raw,pins){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=a=>a.slice().sort((x,y)=>x-y);
eq(Object.keys(raw).sort(),Object.keys(pins).sort(),"Exact twelve pinned inputs");
for(const[k,p]of Object.entries(pins)){const b=u.bytes(raw[k]);ok(b.length===p.bytes&&u.sha(b)===p.sha256,"Pinned bytes "+k);}
const g=eval("("+raw.geometry+")")(),literal=eval("("+raw.literal_solver+")"),verify=eval("("+raw.verify+")"),priorVerify=eval("("+raw.prior_verify+")");
const c=u.parse(raw.candidates),prior=u.parse(raw.prior_candidates),target=u.parse(raw.targets),historical=u.parse(raw.historical_addresses),search=u.parse(raw.search),m=u.parse(raw.union_masks);
eq(c.rows[0],search.found.row,"Exact fresh search row");eq(c.rows[1],g.transform(c.rows[0]),"Exact XY row");
const result=verify(u,g,literal,target,historical,c.rows[0]);eq(result,u.parse(raw.expected),"Fresh independent v14 audit");
const old=priorVerify(u,g,literal,target,historical,prior.rows[0]);eq(old,u.parse(raw.prior_expected),"Fresh prior candidate audit");
eq(result.rows,c.rows,"Exact two new supports");eq(old.rows,prior.rows,"Exact prior supports");
eq(c.root_order.map(r=>[r.H7_index,r.H8_index,r.token,r.forced_O8]),result.covered.map(r=>[r.H7_index,r.H8_index,r.selected_token,r.reply_O8]),"Exact seed order");
eq(c.first_selected_witnesses,[1,2].map(token=>{const r=result.covered.find(v=>v.selected_token===token);return{token,H7_index:r.H7_index,H8_index:r.H8_index};}),"First selected witnesses");
const a=result.covered.map(v=>v.H8_index),b=old.covered.map(v=>v.H8_index),overlap=a.filter(i=>b.includes(i)),union=sort([...new Set([...a,...b])]),remaining=sort(target.scan_order.filter(i=>!union.includes(i)));
ok(overlap.length===0&&union.length===10&&remaining.length===160,"Exact disjoint ten-position candidate union");
eq(m.source009_candidate_H8,b,"Prior scope only");eq(m.overlap_with_source009,overlap,"Overlap roster");
function checkMask(k,expected){const v=m[k],bytes=u.b64decode(v.base64),want=new Uint8Array(Math.ceil(target.frame.raw/8));for(const i of expected)want[i>>3]|=1<<(i&7);eq(v.indices,expected,"Mask roster "+k);ok(v.count===expected.length&&v.raw===target.frame.raw&&v.bytes===want.length&&v.sha256===u.sha(want)&&u.b64encode(bytes)===u.b64encode(want),"Exact mask bytes "+k);}
checkMask("new_candidate_covered",a);checkMask("new_candidate_remaining",result.uncovered);checkMask("combined_candidate_covered",union);checkMask("combined_candidate_remaining",remaining);
ok(m.accepted_primary_positions===60225&&m.new_candidate_projection===60230&&m.combined_candidate_projection===60235&&!m.source_admission&&!m.source009_validity_inherited,"Conditional scope only");
return{format:"PRIMARY010-V14-ROW-REPRODUCTION-V1",passed:true,candidate_only:true,source_admission:false,new_row_board_checks:result.row_board_checks,new_literal_slices:10,new_actual_X8_timings:result.actual_X8_prefix_checks,new_earlier_prefix_histories:result.earlier_prefix_timings.length,prior_row_board_checks:old.row_board_checks,prior_literal_slices:10,prior_actual_X8_timings:old.actual_X8_prefix_checks,H7:result.covered.map(v=>v.H7_index),H8:a,selected_tokens:result.covered.map(v=>v.selected_token),source009_overlap:overlap,candidate_union_H8:union,candidate_union_count:10,candidate_unknown_after_union:160,accepted_primary_at_bound_input:60225,original_endpoint_reads:0,refs_changed:false};
}
