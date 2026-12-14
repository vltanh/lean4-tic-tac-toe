function deriveExceptionalFourDiscoveryInputs(u,g,local,auditRows,refs) {
"use strict";
const expected={
 targets:{bytes:71548,sha256:"b743bebeb916eb64b4d1f2f81b84ba04529226c2a659262ad9dd00cb1ee833ce"},
 screen:{bytes:71748,sha256:"a8c1317b4b724f9ced2593a0b5e61e436a6f0014a29f2b489a45ce164faf7caa"},
 donor_hints:{bytes:1089394,sha256:"cdcd4183292735b66f6b3a8e0535a3b93f8896bedbea8d285c53ab527b413559"},
 finder_hints:{bytes:18664,sha256:"6a6a4008e82f52758468b1464d07c9dd4cce7f26d378140b1079dcf0c0445214"}
};
for(const [key,pin] of Object.entries(expected))u.checked(u.bytes(refs[key]),pin,2<<20);
const t=u.parse(refs.targets),screen=u.parse(refs.screen),donors=u.parse(refs.donor_hints),hintSource=u.parse(refs.finder_hints);
u.ok(t.selected_unique_boards===338&&t.book_bindings===339&&screen.rows.length===14,"Exact prior proposal scope");
u.ok(t.frames.length===2&&t.books.length===3&&t.prior_forced_child_count===113,"Separate alternatives");
const X4=[0,1,60,120],O4=[4,31,33,62],familyValues=[30,32,34,90],prefixes=[
 {family_value:30,id:"H5_30_X6_91",H5:30,O5:90,X6:91,frame:"exceptional30"},
 {family_value:32,id:"H5_91_X6_32",H5:91,O5:30,X6:32,frame:"exceptional91"},
 {family_value:34,id:"H5_91_X6_34",H5:91,O5:30,X6:34,frame:"exceptional91"},
 {family_value:90,id:"H5_90_X6_91",H5:90,O5:30,X6:91,frame:"exceptional91"}
];
const union=(...xs)=>g.sort([...new Set(xs.flat())]);
const safe=(x,o,label)=>u.ok(!x.some(p=>o.includes(p))&&!g.won(x)&&!g.won(o),label);
const bases=[[0,1,30,60,91,120],[0,1,60,91,120]],befores=[[4,20,31,33,62,90],[4,20,30,31,33,62]];
function decode(f,i){if(f.degree===1)return union(f.base_x,[f.variables[i]]);let j=1;while((j+1)*j/2<=i)j++;const k=i-j*(j-1)/2;return union(f.base_x,[f.variables[k],f.variables[j]]);}
function index(f,x){const v=x.filter(p=>!f.base_x.includes(p)).map(p=>f.variables.indexOf(p)).sort((a,b)=>a-b);u.ok(v.length===f.degree&&v.every(p=>p>=0),"Frame variables");return f.degree===1?v[0]:v[0]+v[1]*(v[1]-1)/2;}
const rawWins=[],frameMap=new Map();
for(let fi=0;fi<2;fi++){
 const f=t.frames[fi];u.ok(f.name===["exceptional30","exceptional91"][fi]&&u.same(f.base_x,bases[fi])&&u.same(f.before_o,befores[fi]),"Exact actual frame");
 u.ok(u.same(f.variables,g.B.filter(p=>!f.base_x.includes(p)&&!f.before_o.includes(p)))&&f.degree===fi+1,"Exact variables");
 f.targets=[];const bits=new Uint8Array(Math.ceil(f.raw/8));let wins=0;
 for(let i=0;i<f.raw;i++){
  const x=decode(f,i);if(g.won(x))wins++;
  if(fi===0||x.some(p=>[32,34,90].includes(p))){
   safe(x,f.before_o,"Actual X7 before O7");u.ok(g.status(x,f.before_o).holes.length<=1,"No selected X fork");
   f.targets.push({index:i,x,status:"UNKNOWN"});bits[i>>3]|=1<<(i&7);
  }
 }
 u.ok(f.raw===[113,6441][fi]&&f.targets.length===[113,336][fi]&&wins===0,"Exact domain and timing census");
 f.selected={encoding:"LSB0-COLEX-BITSET-V1",universe:f.raw,...u.rawMeta(bits),set_bits:f.targets.length,base64:u.b64encode(bits)};
 rawWins.push(wins);frameMap.set(f.name,f);
}
const interfaces=[],books=[];
for(const p of prefixes){
 const x5=union(X4,[p.H5]),o5=union(O4,[p.O5]),x6=union(x5,[p.X6]),o6=union(o5,[20]);
 u.ok(!X4.includes(p.H5)&&!O4.includes(p.H5)&&!x5.includes(p.O5)&&!O4.includes(p.O5),"Legal fifth moves");
 safe(x5,O4,"X5 before O5");safe(x5,o5,"After O5");u.ok(!x5.includes(p.X6)&&!o5.includes(p.X6),"Legal X6");safe(x6,o5,"X6 before O6");
 u.ok(!x6.includes(20)&&!o5.includes(20),"Legal O6");safe(x6,o6,"After O6");
 const f=frameMap.get(p.frame),fi=t.frames.indexOf(f);u.ok(u.same(o6,f.before_o),"Actual O6 frame");
 const moves=g.B.filter(q=>!x6.includes(q)&&!o6.includes(q));u.ok(moves.length===113,"All113 legal children");
 const children=moves.map(move=>{const x=union(x6,[move]),i=index(f,x);safe(x,o6,"X7 callback timing");
  u.ok(u.same(decode(f,i),x)&&f.targets.some(z=>z.index===i),"Exact literal callback");
  interfaces.push([p.family_value,fi,move,i]);return{X7:move,frame:p.frame,index:i};
 });
 books.push({...p,x6,before_O6:o5,O6:20,after_O6:o6,children});
}
t.books=books;t.selected_unique_boards=449;t.book_bindings=452;
u.ok(interfaces.length===452&&new Set(interfaces.map(r=>r[1]+":"+r[3])).size===449,"Shared callback multiplicity");
const fresh=auditRows(u,g,local,t,donors,screen);
u.ok(fresh.candidate.rows.length===14&&fresh.audit.local_games===70&&fresh.audit.covered+fresh.audit.unknown===449,"Fresh rows and full selected domain");
u.ok(fresh.audit.previous_gain_map_used===false&&fresh.audit.matching_calls<=10000&&fresh.audit.local_nodes<=1000000,"Bounded independent replay");
const pop=n=>{let c=0;for(;n;n&=n-1)c++;return c;};
function lex(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const c=lex(a[i],b[i]);if(c)return c;}return a.length-b.length;}return a-b;}
const importFrames=t.frames.map(f=>{
 const entries=fresh.candidate.rows.map((r,source_token)=>({r,source_token})).filter(e=>e.r.frame===f.name);
 entries.sort((a,b)=>a.r.row[2].reduce((n,m)=>n+pop(m),0)-b.r.row[2].reduce((n,m)=>n+pop(m),0)||lex(a.r.row,b.r.row));
 return{name:f.name,supports:entries.map(e=>e.r.row),origins:entries.map(e=>({source:"screen",source_token:e.source_token,actual_frame:f.name,donor_origin:e.r.origin}))};
});
u.ok(u.same(importFrames.map(f=>f.supports.length),[3,11]),"Exact proposed row counts");
const masks=hintSource.masks;u.ok(hintSource.mask_count===1934&&masks.length===1934&&u.same(masks,[...new Set(masks)].sort((a,b)=>a-b)),"Untrusted mask roster");
const scope={candidate_only:true,complete_source:false,ordinary_opening_complete:false,concrete_Lean_instance:false,original_outputs_read:false};
const frames=t.frames.map((f,fi)=>({name:f.name,frame:{name:"exceptional_h5_adaptive4_"+f.name,base_x:f.base_x,before_o:f.before_o,degree:f.degree,variables:f.variables,raw:f.raw},role:"H7_ADAPTIVE_PURE",raw_X_wins:rawWins[fi],selected_count:f.targets.length,selection:{mode:"only_pinned_bitset",...f.selected},selected_colex_cells:f.targets.map(x=>[x.index,...x.x.filter(p=>!f.base_x.includes(p))])}));
const targets={format:"EXCEPTIONAL-H5-ADAPTIVE4-TARGETS-V1",...scope,actual_X4:X4,actual_O4:O4,O6:20,family_values:familyValues,books,frames,interfaces,interface_columns:["family_value","frame_index","actual_X7","shared_colex_index"],shared_target_count:449,book_bindings:452,all_selected_X_before_O_checked:true,rank_semantics:"actual_free_cells",start_free_cells:113,old_validity_inherited:false,prior_forced_children:t.prior_forced_children,prior_forced_child_count:113,prior_forced_children_not_in_current_query_domain:true,deeper6327_alternative_not_in_current_query_domain:true};
const proposals={format:"EXCEPTIONAL-H5-ADAPTIVE4-PROPOSALS-V1",...scope,old_validity_inherited:false,saved_selectors_used:false,source_inputs:expected,source_rows:14,deduplicated_rows:14,frames:importFrames};
const hints={format:"EXCEPTIONAL-H5-ADAPTIVE4-MASK-HINTS-V1",...scope,untrusted_Finder_hints_only:true,source_refreshed_masks:expected.finder_hints,mask_count:1934,masks};
u.ok(u.bytes(u.encoded(hints)).length<=32<<10,"Explicit32KiB hint limit");
const hit=new Set(fresh.candidate.selected.map(w=>w.frame+":"+w.index)),priority=[30,34,32,90];
const schedule={format:"EXCEPTIONAL-H5-ADAPTIVE4-PILOT-SCHEDULE-V1",...scope,scheduling_only:true,no_imported_Coverage:true,all_selected_targets_remain_eligible:true,query_scope_from_prior_candidates:false,pass_count:2,frames_per_pass:2,one_active_frame:true,maximum_queries_per_frame_pass:512,attempt_history_per_frame:1024,frame_seconds:170,process_wall_seconds:210,import_seconds_per_frame_pass:45,native_seconds_per_query:2,public_seconds_per_check:3,native_local_calls:500000,native_nodes:500000,plane_options:256,initial_growth:8,native_seeds:[30191,913290],support_caps:[1027,1035],maximum_retained_rows_all_frames:2062,family_priority:priority,candidate_books_require_all113_callbacks:true,ordinary_strategy_claimed:false,pure_virtual_OWIN_shortcuts_forbidden:true,partial_frames_and_UNKNOWN_retained:true,snapshots_current_admissions_only:true,preferred_O7:[41,43,24,44,67,101,103,104,119,26,48,78,84,93,96],schedules:frames.map((f,fi)=>{
 const rank=i=>Math.min(...interfaces.filter(r=>r[1]===fi&&r[3]===i).map(r=>priority.indexOf(r[0])));
 return{name:f.name,index_order:f.selected_colex_cells.map(r=>r[0]).sort((a,b)=>Number(hit.has(f.name+":"+a))-Number(hit.has(f.name+":"+b))||rank(a)-rank(b)||a-b)};
})};
const audit={...fresh.audit,format:"EXCEPTIONAL-H5-ADAPTIVE4-INPUT-DERIVATION-V1",source_inputs:expected,callback_histories:452,distinct_targets:449,overlap_histories:3,import_pool_sha256:importFrames.map(f=>u.sha(u.bytes(u.encoded(f.supports)))),import_rows_by_frame:[3,11],all_four_actual_prefixes_checked:true,maximum_support_rows:2062,maximum_current_attempts:2048,per_frame_attempt_file_cap_bytes:512<<10,attempt_file_cap_can_stop_before_query_cap:true};
return{targets:u.encoded(targets),proposals:u.encoded(proposals),hints:u.encoded(hints),schedule:u.encoded(schedule),candidate_audit:u.encoded(fresh.candidate),audit:u.encoded(audit)};
}
