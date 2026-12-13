function deriveH5AfterO5Incidence(u,g,makeSHA,refs){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pins={"h6_partition":{"bytes":273672,"sha256":"45d3b9945f5d9c79d7b31dba2354e24d324d4051f361fda0c4c3283b601270ca","git_blob":"14f2649d8b43f82c378acccabf9da7384d446ed6"},"h6_mapping":{"bytes":225803,"sha256":"228c96eeceba7fa9c617dedf5aa44e771d393d55c4739b30e20fc0abf878841f","git_blob":"0c371dc49f7b9d4e810af634474a3dcf00ac0f2d"},"h6_geometry":{"bytes":8140,"sha256":"06fd4af80fa36a71e70e209adda799d95a6fc82c83fa2432f4f9745b286b74c1","git_blob":"172fab2d565fcc25c3f3e8592b99c398f7626ffb"},"old_roots":{"bytes":38689,"sha256":"737f33b8ab2b90738623485a9f5505997281634187f4c169a726961c7fe4204a","git_blob":"91ea18fb0eea9cabccc35d8a1221783b152e2966"},"accepted2552_receipt":{"bytes":166061,"sha256":"4bb6bda6404595aa51cb53e0785877717449740e81c0ef845c4a24e0df29c2ae","git_blob":"6ff3c88a25eaae83b258326a9d00a21b4fa8f028"},"narrow90_receipt":{"bytes":14482,"sha256":"70fe12b38041663030015435709a0e00656b732f373914b3ae44cb9ff8b6d184","git_blob":"a793cd3a57aff430c438238b1642c661e07b1c45"},"hard24_receipt":{"bytes":71377,"sha256":"78df07bfb4a2066afc4446a8c49b18416f15c1d1f5131c24f5ea9c704c98887f","git_blob":"bf10aa0679eef9722f3473a713a2cdd88a3b8d70"}};
eq(Object.keys(refs).sort(),Object.keys(pins).sort(),"Exact input roster");
const v={};for(const[k,p]of Object.entries(pins)){u.checked(u.bytes(refs[k]),p,1<<20);v[k]=u.parse(refs[k]);}
const B=Array.from({length:125},(_,i)=>i),BASE=[0,1,60,120],O4=[4,31,33,62],O5=[4,31,33,62,91],O5move=91,GBASE=[0,1,120],PVAR=B.filter(p=>!BASE.includes(p)&&!O5.includes(p)&&p!==30),GVAR=B.filter(p=>!GBASE.includes(p)&&!O5.includes(p));
const sort=a=>a.slice().sort((a,b)=>a-b),c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6;
function rank6(x){const a=sort(x.filter(p=>!GBASE.includes(p)).map(p=>GVAR.indexOf(p)));ok(a.length===3&&a[0]>=0&&a[0]<a[1]&&a[1]<a[2],"H6 colex");return a[0]+c2(a[1])+c3(a[2]);}
function won(x){const s=new Set(x);return g.L.some(l=>l.every(p=>s.has(p)));}
function holes(x,o){const a=new Set(x),b=new Set(o),out=[];for(const l of g.L)if(!l.some(p=>b.has(p))&&l.filter(p=>a.has(p)).length===4)out.push(l.find(p=>!a.has(p)));return [...new Set(out)].sort((a,b)=>a-b);}
ok(g.L.length===109&&BASE.length===4&&O4.length===4&&!BASE.some(p=>O4.includes(p))&&!won(BASE)&&!won(O4)&&!won(O5),"Literal earlier board geometry");
ok(PVAR.length===115&&GVAR.length===117,"Exact child frames");
const oldSet=new Set(v.old_roots.roots.map(r=>r[0])),combinedSet=new Set(v.h6_partition.combined_roots.map(r=>r[0])),newSet=new Set([...combinedSet].filter(i=>!oldSet.has(i)));
ok(oldSet.size===2552&&newSet.size===3100&&combinedSet.size===5652,"Exact old/new H6 partition");
const ar=v.accepted2552_receipt,nr=v.narrow90_receipt,hr=v.hard24_receipt;
ok(ar.complete_source===true&&ar.complete_local_H6_controller===true&&ar.runtime_H6_starts===2552&&ar.runtime_X7_interfaces===288376,"Accepted2552 contract");
ok(nr.complete_local_H6_controller===true&&nr.runtime_H6_starts===114&&nr.runtime_X7_interfaces===12882&&nr.frame.reply_o6===90,"Accepted narrow90 contract");
eq(nr.frame.base_x6,[0,1,30,60,120],"Narrow90 Xbase");eq(nr.frame.before_o5,O5,"Narrow90 beforeO5");
ok(hr.complete_source===true&&hr.complete_local_H6_controller===true&&hr.scope.H6_index===131268&&hr.scope.reply_O6===24&&hr.max_start_remaining===113,"Accepted hard24 singleton");
const m=v.h6_mapping;eq(m.residual_columns,["H8_index","H7_index","variable0","variable1","variable2","H6_without_variable0","H6_without_variable1","H6_without_variable2"],"Residual schema");
ok(m.H6_rows.length===6555&&m.residual_rows.length===945,"Exact current residual scope");
const pairRows=new Map(m.H6_rows.map(r=>[r[0],r])),targetRows=new Map(),targetByPair=new Map(),targetsByCell=new Map();
for(const r of m.residual_rows){
 const [h8,h7,a,b,c,...pre]=r,t=[a,b,c];ok(a<b&&b<c&&PVAR.includes(a)&&PVAR.includes(b)&&PVAR.includes(c),"Actual residual triple");
 eq(pre,t.map((_,j)=>rank6([...BASE,...t.filter((_,k)=>k!==j)])),"Exact three H6 predecessors");
 const hv=t.map(p=>m.H7_frame.variables.indexOf(p)),cv=t.map(p=>m.H8_frame.variables.indexOf(p));
 ok(h7===hv[0]+c2(hv[1])+c3(hv[2])&&h8===cv[0]+c2(cv[1])+c3(cv[2]),"Exact H7/H8 indices");
 const hard=t.includes(20)&&t.includes(100);targetRows.set(h8,{H8_index:h8,H7_index:h7,variables:t,H6_predecessors:pre,hard20_100:hard});
 for(const i of pre){if(!targetByPair.has(i))targetByPair.set(i,new Set());targetByPair.get(i).add(h8);}
 for(const p of t){if(!targetsByCell.has(p))targetsByCell.set(p,new Set());targetsByCell.get(p).add(h8);}
}
ok(targetRows.size===945&&[...targetRows.values()].filter(r=>r.hard20_100).length===100,"Distinct945/100");
for(const r of m.H6_rows)ok((targetByPair.get(r[0])?.size||0)===r[7],"Residual pair incidence exactly matches H6 census");
const allowedX5=B.filter(p=>!BASE.includes(p)&&!O4.includes(p)),parents=[],exceptions=[],interfaceRows=[],interfaceHash=makeSHA(),counts={accepted2552:0,pending3100:0,accepted_narrow90:0,accepted_hard24:0,unresolved_O30:0};
ok(allowedX5.length===117,"All legal fifth-X choices");
for(const p of allowedX5){
 const x5=sort([...BASE,p]);ok(!won(x5),"No initial X5 win");
 if(p===O5move){exceptions.push({X5_move:p,x5,reason:"O5=91 is already occupied by X",O5_legal:false,source_adopted:false});continue;}
 const x6Wins=holes(x5,O5);if(x6Wins.length){eq(x6Wins,p===30?[90]:p===90?[30]:[],"Only the two diagonal threats");
 exceptions.push({X5_move:p,x5,reason:"X has an immediate sixth-move win after O5=91",O5_legal:true,winning_X6_moves:x6Wins,source_adopted:false});continue;}
 const children=B.filter(q=>!x5.includes(q)&&!O5.includes(q));ok(children.length===115,"Every legal sixth-X move");
 const local={accepted2552:0,pending3100:0,accepted_narrow90:0,accepted_hard24:0,unresolved_O30:0},gaps=[],targetSet=new Set(),oldGaps=[];
 for(const xp of children){const x6=sort([...x5,xp]);ok(!won(x6),"Actual X6 is nonwinning before O6");const i=rank6(x6);
 let role,q;
 if(xp===30){role="accepted_narrow90";q=90;ok(p!==90&&!x6.includes(q)&&holes(x6,O5).length===1&&holes(x6,O5)[0]===90,"Exact exceptional X6=30 branch");}
 else{const pair=sort([p,xp]);ok(PVAR.includes(pair[0])&&PVAR.includes(pair[1]),"O30 pair domain");
 const rr=pairRows.get(i);ok(rr&&rr[2]===pair[0]&&rr[3]===pair[1],"Pair index identity");
 if(!oldSet.has(i))oldGaps.push(i);
 if(i===131268){role="accepted_hard24";q=24;eq(x6,hr.scope.x6,"Hard24 actual board");}
 else if(oldSet.has(i)){role="accepted2552";q=30;}
 else if(newSet.has(i)){role="pending3100";q=30;}
 else{role="unresolved_O30";q=null;ok(rr[7]>0,"Missing root has actual primary gaps");
 const targets=sort([...(targetByPair.get(i)||[])]);ok(targets.length===rr[7],"Exact missing continuations");for(const t of targets)targetSet.add(t);
 gaps.push({X6_move:xp,H6_index:i,remaining_primary_targets:targets});}
 if(q===30)ok(!x6.includes(30)&&holes(x6,O5).every(x=>x===30),"Chosen O6 legal and blocks prior X threat");
 }
 if(q!==null)ok(!x6.includes(q)&&!O5.includes(q),"Every known actual O6 legal");
 counts[role]++;local[role]++;
 const row=[p,xp,i,role,q];interfaceRows.push(row);interfaceHash.update(u.bytes(u.encoded(row)));
 }
 const required=sort([...targetSet]),directTargetList=sort([...(targetsByCell.get(p)||[])]);
 eq(required,directTargetList,"Exact H5 target union after removing hard24 singleton branch");
 const hard=required.filter(t=>targetRows.get(t).hard20_100),regular=required.filter(t=>!targetRows.get(t).hard20_100);
 parents.push({X5_move:p,x5,O5_move:91,O5_legal:true,all_X6_nonwinning:true,legal_X6_interfaces:115,role_handoffs:local,
 conditional_complete:gaps.length===0,accepted2552_plus_narrow90_only:oldGaps.length===0,
 pending_H6_roots:children.filter(xp=>xp!==30&&newSet.has(rank6(sort([...x5,xp])))).map(xp=>rank6(sort([...x5,xp]))).sort((a,b)=>a-b),
 unresolved_H6_branches:gaps.length,unresolved_branches:gaps,required_primary_targets:required,regular_targets:regular,hard_targets:hard,
 old2552_missing_H6_roots:sort(oldGaps)});
}
ok(parents.length===114&&exceptions.length===3&&interfaceRows.length===13110,"Complete legal/safe H5 partition");
const complete=parents.filter(p=>p.conditional_complete),oldComplete=parents.filter(p=>p.accepted2552_plus_narrow90_only);
eq(complete.map(p=>p.X5_move),[32,34,37,57],"Exact four conditional H5 continuations");eq(oldComplete.map(p=>p.X5_move),[32,34],"Old two H5 continuations");
const regularBundles=parents.filter(p=>p.required_primary_targets.length>0&&p.hard_targets.length===0).sort((a,b)=>a.regular_targets.length-b.regular_targets.length||a.X5_move-b.X5_move);
eq(regularBundles.map(p=>p.X5_move),[9,29,47,107,39,59,40,80],"Eight regular-only completion bundles");
const oneHard=parents.filter(p=>p.required_primary_targets.length===1&&p.hard_targets.length===1);
eq(oneHard.map(p=>p.X5_move),[2,3,41,44,61,63,64,81,84,92,93,94],"Twelve one-hard-target H5 parents");
const priority=[],seen=new Set();function push(t){if(!seen.has(t)){seen.add(t);priority.push(t);}}
for(const p of regularBundles)for(const t of p.regular_targets)push(t);
const regular=[...targetRows.values()].filter(t=>!t.hard20_100);
const best=t=>Math.min(...parents.filter(p=>t.variables.includes(p.X5_move)).map(p=>p.required_primary_targets.length));
regular.sort((a,b)=>best(a)-best(b)||a.H8_index-b.H8_index);for(const t of regular)push(t.H8_index);
ok(priority.length===845,"All regular targets exactly once");
const hardPriority=[],hardSeen=new Set();for(const p of oneHard)for(const t of p.hard_targets)if(!hardSeen.has(t)){hardSeen.add(t);hardPriority.push(t);}
for(const t of [...targetRows.values()].filter(t=>t.hard20_100).sort((a,b)=>best(a)-best(b)||a.H8_index-b.H8_index))if(!hardSeen.has(t.H8_index)){hardSeen.add(t.H8_index);hardPriority.push(t.H8_index);}
ok(hardPriority.length===100,"All hard targets retained explicitly");
const completeCounts={};for(const p of complete)for(const[r,n]of Object.entries(p.role_handoffs))completeCounts[r]=(completeCounts[r]||0)+n;
eq(completeCounts,{accepted2552:362,pending3100:94,accepted_narrow90:4,accepted_hard24:0,unresolved_O30:0},"All460 complete-parent interfaces");
const report={format:"H5-O5-91-CONDITIONAL-INCIDENCE-V1",geometric_conditional_only:true,complete_H5_controller:false,concrete_Lean_instance:false,ordinary_opening_complete:false,
literal_earlier_state:{x4:BASE,o4:O4,selected_O5:91,after_o5:O5,earlier_caller_completion_inherited:false},
legal_X5_choices:117,safe_O5_choices:114,exceptions,
conditional_complete_X5_moves:complete.map(p=>p.X5_move),accepted2552_plus_narrow90_only:oldComplete.map(p=>p.X5_move),
new_conditional_complete_X5_moves:[37,57],conditional_complete_interfaces:460,complete_parent_role_handoffs:completeCounts,
all_safe_H5_interfaces:13110,all_safe_role_handoffs:counts,
remaining_H6_pair_roots_before_hard24:903,remaining_H6_pair_roots_after_hard24:902,unresolved_H5_parents:110,
regular_only_next_bundles:regularBundles.map(p=>({X5_move:p.X5_move,H6_branches:p.unresolved_H6_branches,targets:p.regular_targets})),
one_target_hard_parents:oneHard.map(p=>({X5_move:p.X5_move,H6_branches:p.unresolved_H6_branches,target:p.hard_targets[0],variables:targetRows.get(p.hard_targets[0]).variables})),
all_actual_O5_and_X6_timing_checked:true,exceptional_X6_30_always_routed_to_accepted_narrow90:true,
hard24_only_applies_to_its_exact_H6_board:true,primary002_and_additional3100_composition_pending:true,
interface_transcript_columns:["X5_move","X6_move","H6_index","role","O6_reply_or_null"],interface_transcript_sha256:interfaceHash.digest(),
input_pins:pins,source_validity_replayed_here:false};
const mapping={format:"H5-O5-91-PARENT-OBLIGATIONS-V1",geometric_conditional_only:true,parents,
residual_primary_targets:[...targetRows.values()].sort((a,b)=>a.H8_index-b.H8_index),input_pins:pins,complete_source:false,concrete_Lean_instance:false};
const priorities={format:"H5-O5-91-COMPLETE-PARENT-PRIORITIES-V1",candidate_only:true,complete_source:false,
target_count:945,regular_targets:845,hard_targets:100,
ordering:"First exhaust the smallest hard-free H5 bundles, then remaining regular targets by the smallest parent target set; keep all hard obligations in a separate explicit order.",
regular_scan_order:priority,hard_scan_order:hardPriority,
regular_completion_bundles:report.regular_only_next_bundles,
one_target_hard_parents:report.one_target_hard_parents,
no_current_discovery_workflow_changed:true,source_validity_requires_fresh_admission:true,
concrete_Lean_instance:false,ordinary_opening_complete:false};
return{report:u.encoded(report),mapping:u.encoded(mapping),priorities:u.encoded(priorities)};
}