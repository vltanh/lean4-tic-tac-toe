function checkH53090Pair2GeometryAndPlan(u,geo,plan){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=a=>a.slice().sort((x,y)=>x-y);
const X4=[0,1,60,120],O4=[4,31,33,62],B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]),L=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const st=C[z].map((v,j)=>(v-C[a][j])/4);if(st.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*st[0])+5*(C[a][1]+k*st[1])+C[a][2]+k*st[2]));}
ok(L.length===109,"Independent 109 terminal lines");
const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));},free=(x,o)=>B.filter(p=>!x.includes(p)&&!o.includes(p)),add=(x,p)=>sort([...x,p]);
const childRanks={narrow90:2,o30:3,exceptional3:113,exceptional4:113},sem={narrow90:"finite_stage_then_pure",o30:"finite_stage_then_pure",exceptional3:"actual_free_cells",exceptional4:"actual_free_cells"};
const frame={base_x:X4,before_o4:O4,exceptional_actual_O6:20,exceptional_provider_starts:2,legal_X6_interfaces:230,local_H5_only:true,max_start_remaining:115,rank_semantics:"actual_free_cells",retimed_actual_O6:91,retimed_provider_starts:228,selected_H5_roots:2,selected_O5:[90,30],selected_X5:[30,90]};
eq(geo.frame,frame,"Literal pair frame");eq(plan.frame,frame,"Fixture pair frame");
eq(geo.child_rank_semantics,sem,"Separate provider stage semantics");eq(geo.child_max_remaining,childRanks,"Separate provider initial rank");
const canonical=add(O4,91),narrowVars=free(add(X4,30),add(canonical,90)),globalVars=B.filter(p=>![0,1,120,...canonical].includes(p));
function globalIndex(x){const rs=x.filter(p=>![0,1,120].includes(p)).map(p=>globalVars.indexOf(p)).sort((a,b)=>a-b);ok(rs.length===3&&rs.every(r=>r>=0),"Global colex domain");return rs[0]+rs[1]*(rs[1]-1)/2+rs[2]*(rs[2]-1)*(rs[2]-2)/6;}
const first=[],starts=[],byFirst=new Map();let nextChecks=0,retimed=0;
for(const h of [30,90]){
 const o5=h===30?90:30,x5=add(X4,h),before=add(O4,o5);starts.push([h,x5,o5]);
 ok(!won(x5)&&!won(before)&&free(x5,before).length===115,"Actual nonterminal H5 and O5");
 for(const xp of free(x5,before)){
  const x6=add(x5,xp),role=xp===91?(h===30?"exceptional3":"exceptional4"):(h===30?"narrow90":"o30"),q=xp===91?20:91,cq=xp===91?20:o5,cb=xp===91?before:canonical;
  const index=xp===91?0:role==="narrow90"?narrowVars.indexOf(xp):globalIndex(x6),o6=add(before,q);
  ok(index>=0&&!won(x6)&&free(x6,before).includes(q),"Exact legal X6 and exposed O6");
  ok(free(x6,cb).includes(cq),"Canonical provider reply legal");eq(o6,add(cb,cq),"Retimed canonical and actual O sets exactly equal");
  ok(!won(o6)&&free(x6,o6).length===113,"Actual after-O6 rank113");
  if(xp!==91){retimed++;ok(q===91&&cq===o5&&q!==cq,"Canonical reply is not exposed");}
  const row=[h,xp,index,role,q,113,childRanks[role],sem[role],cq];first.push(row);byFirst.set(h+":"+xp,row);
  for(const x7 of free(x6,o6)){ok(!won(add(x6,x7)),"Actual X7 cannot win before O7");nextChecks++;}
 }
}
eq(geo.start_rows,starts,"Both exact actual O5 starts");eq(geo.first_interfaces,first,"All230 exact first handoffs including canonical replies");
ok(retimed===228&&nextChecks===25990,"Independent first and next counts");
eq(geo.first_interface_sha256,u.sha(u.bytes(u.encoded(first))),"Independent first digest");
eq(geo.child_roles,{narrow90:114,o30:114,exceptional3:1,exceptional4:1},"Four exact first roles");
ok(plan.ordinary_fixture_count===351&&plan.rows.length===351&&plan.first_branch_fixture_count===230&&plan.finite_fixture_count===10&&plan.exceptional_counter_fixture_count===111&&plan.fixed_OWIN_on_prefix===112&&plan.DRAW_eligible===239,"Exact351-fixture partition");
eq(plan.scenario_counts,{first_branch:230,finite_lowest:4,finite_highest:4,finite_OWIN:2,exceptional_OWIN:110,exceptional_forced:1},"Exact finite and exceptional scenarios");
const startsSeen=new Set(),counterSeen=[],finiteCounts=new Map(),scenarios={};let fixedWins=0;
for(let i=0;i<plan.rows.length;i++){
 const p=plan.rows[i],f=byFirst.get(p.H5_move+":"+p.X6_move);
 ok(p.id===i&&f&&p.first_child_index===f[2]&&p.role===f[3]&&p.prefix_X_moves[0]===p.X6_move,"Ordered exact fixture first identity");
 ok(p.minimum_X_callbacks===p.prefix_X_moves.length&&p.maximum_X_callbacks===58&&p.rule==="prefix_then_smallest_legal_X_then_actual_ordinary_terminal","Exact callback rule");
 scenarios[p.scenario]=(scenarios[p.scenario]||0)+1;
 if(p.scenario==="first_branch"){ok(p.prefix_X_moves.length===2,"Each first branch enters its child");const k=p.H5_move+":"+p.X6_move;ok(!startsSeen.has(k),"Unique first-branch fixture");startsSeen.add(k);eq(p.expected_prefix_O_replies,[],"Unpinned first-branch reply list");eq(p.expected_child_rank_path,[],"Unpinned first-branch rank list");eq(p.expected_child_kinds,[],"Unpinned first-branch kind list");ok(p.expected_terminal_on_prefix===null&&p.finite_entry_pin===null,"No first-branch terminal assumption");continue;}
 const replies=p.expected_prefix_O_replies,ranks=p.expected_child_rank_path;
 ok(replies.length===p.prefix_X_moves.length&&ranks.length===replies.length&&replies[0]===f[4]&&ranks[0]===childRanks[p.role],"Full exact observed prefix");
 let x=add(X4,p.H5_move),o=add(O4,p.H5_move===30?90:30);
 for(let j=0;j<replies.length;j++){
  const xp=p.prefix_X_moves[j],q=replies[j];ok(!won(x)&&!won(o)&&free(x,o).includes(xp),"Pinned prefix starts before terminal");x=add(x,xp);
  ok(!won(x)&&free(x,o).includes(q),"Pinned actual X precedes legal O");o=add(o,q);
  const term=j===replies.length-1&&p.expected_terminal_on_prefix==="OWIN";ok(won(o)===term,"Exact pinned actual terminal timing");
  if(!term)ok(125-x.length-o.length===115-2*(j+1),"Outer rank remains actual free cells");
 }
 const terminal=p.expected_terminal_on_prefix==="OWIN";if(terminal)fixedWins++;
 if(p.scenario.startsWith("finite_")){
  const k=p.H5_move+":"+p.X6_move+":"+p.prefix_X_moves[1];if(!finiteCounts.has(k))finiteCounts.set(k,[]);finiteCounts.get(k).push(p.scenario);
  ok(p.finite_entry_pin!==null&&p.expected_child_kinds.length===0,"Finite policy pin and no exceptional kind tag");
  if(p.role==="narrow90"){ok(p.H5_move===30&&((p.X6_move===7&&p.prefix_X_moves[1]===8)||(p.X6_move===8&&p.prefix_X_moves[1]===7))&&p.H7_role==="narrow90_finite"&&p.child_H7_index===14&&p.native_child_index===14&&!terminal,"Exact narrow90 finite interface");eq(ranks,[2,1,0],"Narrow90 live finite0");eq(p.finite_entry_pin,geo.finite_entries["narrow90/14"].entry_pin,"Narrow90 finite entry");}
  else{ok(p.role==="o30"&&p.H5_move===90&&((p.X6_move===20&&p.prefix_X_moves[1]===100)||(p.X6_move===100&&p.prefix_X_moves[1]===20))&&p.H7_role==="narrow"&&p.child_H7_index===124823&&p.native_child_index===4022,"Exact nested narrow interface");eq(ranks,terminal?[3,2,0]:[3,2,1,0],"O30 separate nested rank");eq(p.finite_entry_pin,geo.finite_entries["o30/narrow/4022"].entry_pin,"Nested narrow policy pin");}
 }else{
  ok(["exceptional_OWIN","exceptional_forced"].includes(p.scenario)&&p.role==="exceptional4"&&p.H5_move===90&&p.X6_move===91&&p.prefix_X_moves.length===3&&p.prefix_X_moves[1]===93&&p.H7_role==="exceptional4_counter"&&p.child_H7_index===null&&p.finite_entry_pin===null,"Exact fourth pending scope");
  const xp=p.prefix_X_moves[2],forced=xp===34;counterSeen.push(xp);eq(replies,[20,32,forced?41:34],"Actual fourth counter replies");eq(ranks,[113,111,forced?109:0],"Actual fourth counter ranks");eq(p.expected_child_kinds,["start","pending",forced?"single":"OWIN"],"Fourth issued child kind");
  ok(p.scenario===(forced?"exceptional_forced":"exceptional_OWIN")&&terminal===!forced,"Fourth exact terminal branch");
 }
}
eq([...startsSeen].sort(),[...byFirst.keys()].sort(),"All230 first branches covered");eq(scenarios,plan.scenario_counts,"All scenario totals");
const counterFree=free(sort([...X4,90,91,93]),sort([...O4,30,20,32]));eq(counterSeen.slice().sort((a,b)=>a-b),counterFree,"Every one of111 actual X8 replies exactly once");
ok(finiteCounts.size===4&&fixedWins===112,"Four finite routes and112 forced actual OWIN prefixes");
for(const[k,cases]of finiteCounts)eq(cases.slice().sort(),(k.startsWith("30:")?["finite_highest","finite_lowest"]:["finite_OWIN","finite_highest","finite_lowest"]).sort(),"Every finite route behavior");
ok(plan.fixture_batches.length===18,"Eighteen isolated fixture batches");const allIds=[];
for(let i=0;i<plan.fixture_batches.length;i++){const b=plan.fixture_batches[i];ok(b.number===i&&b.phase==="fixtures"+String(i).padStart(3,"0")&&b.ordinary_fixture_count===b.row_ids.length&&b.row_ids.length>=1&&b.row_ids.length<=20,"Bounded ordered fixture batch");ok(b.row_ids.every(j=>plan.rows[j]?.H5_move===b.H5_move),"Single actual H5 per batch");eq(b.fixed_OWIN,b.row_ids.filter(j=>plan.rows[j].expected_terminal_on_prefix==="OWIN").length,"Batch fixed terminals");allIds.push(...b.row_ids);}
eq(allIds,Array.from({length:351},(_,i)=>i),"All fixture IDs partitioned once");
return{H5_roots:2,X6_interfaces:230,X7_checks:nextChecks,retimed_handoffs:retimed,first_interface_sha256:geo.first_interface_sha256,fixtures:351,batches:18,finite_routes:4,fixed_OWIN_prefixes:112,source_execution_claimed:false};
}