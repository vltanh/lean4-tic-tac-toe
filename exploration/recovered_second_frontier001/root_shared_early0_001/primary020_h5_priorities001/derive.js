function derivePrimary020H5Priorities(u,refs){
"use strict";const pins={"h5_mapping":{"bytes":443410,"git_blob":"db569a12eba0d49e1924f33b72b26d3e6518dc19","sha256":"62cd939c9d97bc6839724ec964e1ae61349773a2a6c3e664de1103389fa841f1"},"h5_report":{"bytes":4822,"git_blob":"8dd5aabebd4479d6bb2e0b01a188f32dfa42b63d","sha256":"f9f756e2e75a95df9ff5336a7c8bdae3bcfc3c3c196f8acbcb30a7b01b47ded6"},"h6_mapping":{"bytes":218690,"sha256":"7da29446db1dedb2756de9e0458b4db8824ea9d39a413bb33be7eed2ee002fc1","git_blob":"56c29848ae6ef445055ec80f4748fbea05789604"},"h6_priorities":{"bytes":66119,"sha256":"111228860e8abcce2f33b352b966e515762c7766d6068b40b37c7746f5177b1b","git_blob":"6b685fba7c805039b6c2890529c66bf7420eaec0"},"search_union":{"bytes":469377,"sha256":"d6746caeb24d7a648d4c2f7a3ec53df9c40c9cb1a2c59d901db96cbdb0b560c9","git_blob":"ffdace777fe3a0dbffb426ca8d186e06ff4ed6ea"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b);
eq(Object.keys(refs).sort(),Object.keys(pins).sort(),"Exact priority inputs");
const v={};for(const[k,p]of Object.entries(pins)){u.checked(u.bytes(refs[k]),p);v[k]=u.parse(refs[k]);}
const old=v.h5_mapping,oldReport=v.h5_report,m=v.h6_mapping,pr=v.h6_priorities,pool=v.search_union;
ok(old.geometric_conditional_only===true&&old.complete_source===false&&old.parents.length===114&&old.residual_primary_targets.length===945,"Frozen full earlier incidence");
eq(oldReport.literal_earlier_state,{x4:[0,1,60,120],o4:[4,31,33,62],selected_O5:91,after_o5:[4,31,33,62,91],earlier_caller_completion_inherited:false},"Literal earlier state");
ok(pool.candidate_only===true&&pool.complete_source===false&&pool.unknown_targets===476&&pool.full60395_candidate_covered===59919,"Current candidate boundary");
ok(m.H6_rows.length===6555&&m.residual_rows.length===476&&pr.target_count===476&&pr.rows.length===476,"Current incidence domain");
const mask=u.b64decode(pool.unknown_bitset.base64);u.checked(mask,pool.unknown_bitset);const targetIndices=[];for(let i=0;i<234136;i++)if(mask[i>>3]>>(i&7)&1)targetIndices.push(i);
eq(m.residual_rows.map(r=>r[0]),targetIndices,"Current residual exactly union mask");
const targetSet=new Set(targetIndices),targets=new Map(m.residual_rows.map(r=>[r[0],r])),hard=new Set(m.residual_rows.filter(r=>r.slice(2,5).includes(20)&&r.slice(2,5).includes(100)).map(r=>r[0]));
ok(hard.size===100,"Persistent hard100");
const byPair=new Map(m.H6_rows.map(r=>[r[0],r])),parents=[];
for(const oldp of old.parents){
 const p=oldp.X5_move,required=oldp.required_primary_targets.filter(i=>targetSet.has(i)),direct=m.residual_rows.filter(r=>r.slice(2,5).includes(p)).map(r=>r[0]);
 eq(required,direct,"Filtered earlier obligations equal literal current triples");
 const branchTargets=new Set(),gaps=[];
 for(const r of m.H6_rows)if((r[2]===p||r[3]===p)&&r[0]!==131268&&r.at(-1)>0){const ids=m.residual_rows.filter(t=>t.slice(5,8).includes(r[0])).map(t=>t[0]);ok(ids.length===r.at(-1),"Actual pair gap count");ids.forEach(i=>branchTargets.add(i));gaps.push(r[0]);}
 eq(sort([...branchTargets]),required,"Every remaining H6 branch accounted");
 const hardIds=required.filter(i=>hard.has(i)),regular=required.filter(i=>!hard.has(i));
 parents.push({X5_move:p,required_targets:required,regular_targets:regular,hard_targets:hardIds,remaining_H6_branches:gaps.length,H6_indices:sort(gaps),candidate_conditionally_complete:required.length===0});
}
const complete=parents.filter(p=>p.candidate_conditionally_complete).map(p=>p.X5_move),bundles=parents.filter(p=>p.regular_targets.length&&p.hard_targets.length===0).sort((a,b)=>a.regular_targets.length-b.regular_targets.length||a.X5_move-b.X5_move),byId=new Map(pr.rows.map(r=>[r[0],r])),seen=new Set(),order=[];
function add(i){ok(targetSet.has(i),"Priority remains inside exact residual");if(!seen.has(i)){seen.add(i);order.push(i);}}
for(const b of bundles)for(const i of b.regular_targets)add(i);
for(const i of pr.scan_order)if(!hard.has(i))add(i);
ok(order.length===376,"All regular targets exactly once");
for(const i of pr.scan_order)if(hard.has(i))add(i);
eq(sort(order),targetIndices,"Priority retains all476 targets");ok(order.slice(0,376).every(i=>!hard.has(i))&&order.slice(376).every(i=>hard.has(i)),"Honest hard-query exclusion");
const priorities={...pr,rows:order.map(i=>byId.get(i)),scan_order:order,ordering:"Smallest remaining hard-free H5 completion bundles first; then the frozen H6 priority for remaining regular targets; all100 hard targets remain last.",H5_priority_source:pins.h5_mapping,current_union_source:pins.search_union,complete_source:false,candidate_only:true};
const report={format:"PRIMARY020-H5-PRIORITY-DERIVATION-V1",candidate_only:true,complete_source:false,concrete_Lean_instance:false,ordinary_opening_complete:false,earlier_state:oldReport.literal_earlier_state,input_pins:pins,old_targets:945,current_targets:476,regular_targets:376,hard_targets:100,safe_X5_choices:114,all_current_H6_branch_incidences_checked:true,exceptions_unchanged:oldReport.exceptions,candidate_conditionally_complete_X5:complete,new_conditional_X5_vs019:complete.filter(p=>!oldReport.conditional_complete_X5_moves.includes(p)),regular_completion_bundles:bundles,remaining_H5_parents:parents.filter(p=>!p.candidate_conditionally_complete).length,source_admission_claimed:false,all476_query_output_obligations_preserved:true};
return {priorities:u.encoded(priorities),report:u.encoded(report),parents:u.encoded({format:"PRIMARY020-H5-PARENT-PRIORITIES-V1",candidate_only:true,complete_source:false,parents,input_pins:pins})};
}
