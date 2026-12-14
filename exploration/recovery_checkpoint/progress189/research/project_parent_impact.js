function projectPrimaryParentImpact(u,target,historical,audit,census,prior,acceptedH5){
const mask=u.b64decode(target.target_mask.base64);u.checked(mask,target.target_mask,1<<20);
const rows=historical.residual_rows.filter(r=>mask[r[0]>>3]&(1<<(r[0]&7)));u.ok(rows.length===target.target_count,"Complete current residual");
const newSet=new Set(audit.covered.map(r=>r.H8_index));u.ok(newSet.size===audit.covered.length&&audit.current_accepted_primary===target.accepted_primary_positions,"Candidate exact current scope");
const gaps=new Map();for(const r of rows)for(const h of r.slice(5,8)){if(!gaps.has(h))gaps.set(h,[]);gaps.get(h).push(r[0]);}
const closed=[...gaps].filter(([h,gs])=>gs.every(g=>newSet.has(g))).map(([index,prior_gaps])=>({index,prior_gaps})).sort((a,b)=>a.index-b.index);
const earlier=new Set(prior.fixed_O6_30_H6_complete_candidates.map(r=>r.index)),all=new Set([...earlier,...closed.map(r=>r.index)]);
const before=census.parents.filter(p=>p.missing.every(m=>earlier.has(m.H6_index))).map(p=>p.H5);
const after=census.parents.filter(p=>p.missing.every(m=>all.has(m.H6_index))).map(p=>p.H5);
const newly=after.filter(h=>!before.includes(h)&&!acceptedH5.includes(h)),pending=after.filter(h=>!acceptedH5.includes(h));
return{format:"CURRENT-PRIMARY-PARENT-PROJECTION-V1",candidate_only:true,current_primary_accepted:target.accepted_primary_positions,current_remaining:target.target_count,new_leaf_candidates:audit.covered.length,remaining_if_admitted:target.target_count-audit.covered.length,new_H6_candidates:closed,earlier_H6_controllers_pending:earlier.size,combined_H6_controllers_pending:all.size,new_H5_candidates_beyond_prior:newly,all_new_H5_pending:pending,accepted_H5_before:acceptedH5.length,H5_if_all_gates_pass:acceptedH5.length+pending.length,source_admission:false,H6_and_H5_controllers_pending:true,ordinary_opening_complete:false};
}