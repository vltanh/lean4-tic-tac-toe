function deriveExceptionalAdaptiveDomains(u,g,capacity,checkTemplates,refs){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),plan=u.parse(refs.plan),old=u.parse(refs.interfaces),table=u.parse(refs.table),templates=u.parse(refs.templates).templates;
ok(plan.roots.length===3&&table.length===4096&&templates.length===24,"Frozen research scope");
const X4=[0,1,60,120],O4=[4,31,33,62],census=[],books=[],unique=new Map(),patterns=new Set(),timing=[];let timingChecks=0;
for(const [ri,root]of plan.roots.entries()){
const X5=g.sort([...X4,root.H5]),O5=g.sort([...O4,root.O5]),X6=g.sort([...X5,root.X6]);
eq(root.x,X6,"Actual X6");eq(root.before_o,O5,"Actual O5");
ok(!X4.includes(root.H5)&&!O4.includes(root.H5)&&!g.won(X5)&&!g.won(O4),"Legal nonterminal X5");
ok(!X5.includes(root.O5)&&!O4.includes(root.O5)&&!g.won(O5),"Legal nonterminal O5");
ok(!X5.includes(root.X6)&&!O5.includes(root.X6)&&!g.won(X6),"Legal nonterminal X6");
ok(g.status(X6,O5).live_max===1&&g.status(O5,X6).live_max===1,"Both actual live maxima1");
const c=capacity(table,X6,O5,6);ok(c.replies.length===114&&c.available_free_cells===113,"114 legal O6 moves");
for(const q of c.replies){const O6=g.sort([...O5,q.reply]),moves=g.B.filter(p=>!X6.includes(p)&&!O6.includes(p));
ok(moves.length===113&&!g.won(O6)&&g.status(O6,X6).holes.length===0,"No O6 win or four");
for(const p of moves){ok(!g.won([...X6,p]),"X7 before O7 timing");timing.push([ri,q.reply,p]);timingChecks++;}
for(const axis of q.axes){for(const b of axis.blocked)patterns.add(b);ok(axis.total>113,"Flat five-plane capacity excludes O6");}}
ok(c.allowed_reply_count===0&&Math.min(...c.replies.map(r=>r.min_total))===[114,116,116][ri],"Exact flat minima");
const O6=g.sort([...O5,20]);ok(!X6.includes(20)&&!O5.includes(20),"Proposed O6 legal");
const childCapacity=capacity(table,X6,O6,7),byReply=new Map(childCapacity.replies.map(r=>[r.reply,r]));
for(const q of childCapacity.replies)for(const a of q.axes)for(const b of a.blocked)patterns.add(b);
const children=g.B.filter(p=>!X6.includes(p)&&!O6.includes(p)).map(p=>{
const x=g.sort([...X6,p]),key=JSON.stringify([x,O6]),allowed=childCapacity.replies.filter(q=>q.reply!==p&&q.allowed_axes.length).map(q=>({reply:q.reply,axes:q.allowed_axes,minimum:q.min_total}));
ok(!g.won(x)&&!g.won(O6)&&g.status(x,O6).live_max<=2,"Actual adaptive X7 nonterminal");
ok(allowed.length>0,"Adaptive child not excluded by generic capacity");
const row={X7:p,x,before_o:O6,status:"UNKNOWN",legal_O7:112,capacity_allowed_replies:allowed.length,best_capacity_replies:allowed.sort((a,b)=>a.minimum-b.minimum||a.reply-b.reply).slice(0,12)};
if(!unique.has(key))unique.set(key,{x,before_o:O6,histories:[]});unique.get(key).histories.push({book:root.id,X7:p});return row;});
ok(children.length===113,"Exact113 child book");
books.push({id:root.id,H5:root.H5,O5:root.O5,X6:root.X6,x6:X6,before_O6:O5,O6:20,after_O6:O6,children});
census.push({id:root.id,x6:X6,before_O6:O5,prefix_X5:X5,prefix_O5:O5,initial_X_live_max:1,initial_O_live_max:1,
legal_O6:114,actual_X7_timing_checks:114*113,O6_wins:0,O6_four_threats:0,flat_free_cells:113,flat_minimum_required:[114,116,116][ri],
all_flat_replies_excluded:true,flat_capacity:c.replies,adaptive_O6:20,adaptive_capacity:childCapacity.replies});
}
ok(timingChecks===38646&&unique.size===338&&books.reduce((n,b)=>n+b.children.length,0)===339,"Exact three-book/shared-board census");
const prior=old.H5_91_candidate_counter.rows.map(r=>{
eq(r.after_O6,[4,30,31,32,33,62],"Existing counter O6");eq(r.forced_board,g.sort([...r.x6,34]),"Existing forced board");
ok(r.forced_X7===34&&!g.won(r.forced_board)&&!g.won(r.after_O6),"Existing nonterminal child");
return{X6:r.X6,x:r.forced_board,before_o:r.after_O6,status:"UNKNOWN",h5_90_X6_91_same_actual_board:r.X6===90};});
ok(prior.length===113&&new Set(prior.map(r=>r.X6)).size===113,"All prior113 forced children explicit");
const witnesses=checkTemplates(table,templates,[...patterns].sort((a,b)=>a-b));
ok(witnesses.all_4096_table_values_reconstructed&&witnesses.all_used_nonzero_template_images_checked,"Accepted template images freshly reconstructed");
return{format:"EXCEPTIONAL-H5-ADAPTIVE-DERIVATION-V1",candidate_only:true,source_completion_claimed:false,ordinary_impossibility_claimed:false,source_validity_inherited:false,
scope:{exceptional_roots:3,legal_O6_each:114,axes:3,direct_capacity_cases:1026,actual_X7_timing_checks:timingChecks,adaptive_books:3,adaptive_children_each:113,adaptive_bindings:339,unique_adaptive_boards:338,prior_forced_children:113},
timing_sha256:u.sha(u.bytes(timing.map(u.encoded).join(""))),census,books,unique_boards:[...unique.values()],prior_forced_children:prior,template_witnesses:witnesses,
interpretation:"All legal O6 moves are excluded only for flat five-plane-support plus disjoint-crossing-pair certificates. The reply-dependent O7 books are unresolved candidates; passing a capacity bound is no certificate. Prior113 forced children stay unknown.",
original_endpoint_reads:0,ref_changes:0};
}
