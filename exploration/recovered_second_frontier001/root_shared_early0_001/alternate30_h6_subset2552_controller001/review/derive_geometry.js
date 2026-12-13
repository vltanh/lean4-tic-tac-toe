function deriveH62552Geometry(u,g,makeSHA,refs){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pins={
 roots:{bytes:38689,sha256:"737f33b8ab2b90738623485a9f5505997281634187f4c169a726961c7fe4204a"},
 direct_mask:{bytes:41351,sha256:"ce5ef2f3527ad026750a73cbe8973869f44282c5aeb688f9b8eb022a899be7d7"},
 primary_domain:{bytes:81979,sha256:"5379081c45b52439060ec5d4a74ad4a5d1b0eca5ba96065f5d2428827247de52"},
 alternate:{bytes:93872,sha256:"3b2884b327f573194028a2ef7ee4da076499ce14637d0f12af62fd28673c9c33"},
 finite26:{bytes:22984,sha256:"925fd5281202cf001f8a8695c71cb7f6626b8d99651005d19396822aba4a069e"},
 finite22:{bytes:24835,sha256:"9263fc7b91d193620c65035ccfb1246d8af6cba68dfdd5ef6a2f340f51f3f42f"},
 finite4:{bytes:28635,sha256:"24236c7db5dd17ac0cd509146ce0b364c4efda505004ff7dc2a19f4e2f57e990"}};
const v={};for(const[k,p]of Object.entries(pins)){u.checked(u.bytes(refs[k]),p,1<<20);v[k]=u.parse(refs[k]);}
const BASE=[0,1,60,120],BEFORE=[4,31,33,62,91],O=[4,30,31,33,62,91],GBASE=[0,1,120],roles=["direct","primary","alternate","finite26","finite22","finite4","narrow"];
const vars=g.B.filter(p=>!BASE.includes(p)&&!O.includes(p)),globalVars=g.B.filter(p=>!GBASE.includes(p)&&!BEFORE.includes(p));
ok(vars.length===115&&globalVars.length===117&&g.L.length===109,"Exact H6/H7 geometry");
const c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6;
function rank(xs,base,variables){const r=xs.filter(p=>!base.includes(p)).map(p=>variables.indexOf(p)).sort((a,b)=>a-b);ok(r.length===3&&r[0]>=0&&r[0]<r[1]&&r[1]<r[2],"Actual colex triple");return r[0]+c2(r[1])+c3(r[2]);}
function mask(m){ok(m.encoding==="LSB0-COLEX-BITSET-V1"&&m.universe===246905&&m.bytes===30864,"H7 mask shape");const raw=u.b64decode(m.base64);u.checked(raw,m,30864);ok(u.b64encode(raw)===m.base64&&(raw.at(-1)>>>1)===0,"Canonical mask padding");return raw;}
const flags=new Uint8Array(246905),domains=Object.fromEntries(roles.map(r=>[r,0]));
function assign(i,role){ok(Number.isSafeInteger(i)&&i>=0&&i<246905&&flags[i]===0,"Disjoint provider start domain");flags[i]=roles.indexOf(role)+1;domains[role]++;}
for(const[role,m]of [["direct",v.direct_mask],["primary",v.primary_domain.H7_mask]]){const bits=mask(m);for(let i=0;i<246905;i++)if(bits[i>>3]&(1<<(i&7)))assign(i,role);}
for(const row of v.alternate.targets)assign(row.H7_index,"alternate");
for(const role of ["finite26","finite22","finite4"]){eq(v[role].scope.frame.base_x,BASE,"Finite frame");eq(v[role].scope.frame.before_o,O,"Finite O frame");for(const i of v[role].scope.literal_indices)assign(i,role);}
const special=rank([0,1,20,60,90,100,120],BASE,vars);ok(special===124823,"Narrow special index");assign(special,"narrow");
eq(domains,{direct:186095,primary:53262,alternate:362,finite26:26,finite22:22,finite4:4,narrow:1},"Exact seven provider domains");
ok(flags.filter(n=>n===0).length===7133,"Outside joint H7 domain");
const list=v.roots.roots;ok(v.roots.format==="PRIMARY53262-CONDITIONAL-H6-ROOTS-V1"&&list.length===2552,"Exact H6 roster");
const counts=Object.fromEntries(roles.map(r=>[r,0])),distinct=Object.fromEntries(roles.map(r=>[r,new Set()])),first={},hist6=[0,0,0,0,0],hist7=[0,0,0,0,0],hash=makeSHA(),rootHash=makeSHA();
let callbacks=0,forced=0,forcedO6=0,last=-1,batch=[];
function flush(){if(batch.length){hash.update(u.bytes(batch.join("")));batch=[];}}
for(const row of list){
 const[index,a,b]=row,x=g.sort([...BASE,a,b]);ok(row.length===3&&index>last&&a<b&&x.length===new Set(x).size&&x.length===6,"Exact ordered six marks");last=index;
 ok(rank(x,GBASE,globalVars)===index&&!x.some(p=>BEFORE.includes(p)||p===30)&&!g.won(x)&&!g.won(BEFORE)&&!g.won(O),"Legal ordinary O6 timing");
 const before=g.status(x,BEFORE);ok(before.holes.every(q=>q===30),"Only O6=30 may be forced");if(before.holes.length)forcedO6++;
 const s=g.status(x,O);ok(s.live_max<4,"Safe after actual O6");hist6[s.live_max]++;rootHash.update(u.bytes(u.encoded([index,x,30])));
 let children=0;
 for(const xp of g.B){if(x.includes(xp)||O.includes(xp))continue;const xx=g.sort([...x,xp]),i=rank(xx,BASE,vars),code=flags[i];ok(code>=1&&code<=7&&!g.won(xx),"Every actual legal X7 has a bound role");
 const state=g.status(xx,O);ok(state.holes.length<=1&&state.live_max<=4,"Actual child threat geometry");hist7[state.live_max]++;if(state.holes.length)forced++;
 const role=roles[code-1],local=role==="narrow"?4022:i;counts[role]++;distinct[role].add(i);if(!first[role])first[role]={H6_index:index,x6:x,X7_move:xp,H7_index:i,local_H7_index:local};
 batch.push(u.encoded([index,xp,role,i,local]));if(batch.length>=1024)flush();children++;callbacks++;
 }
 ok(children===113,"Every legal X7 move exactly once");
}
flush();ok(callbacks===288376&&!list.some(row=>row[0]===131268),"Complete subset and disjoint hard root");
const routing={format:"O30-H6-2552-ROUTING-V1",candidate_routing_only:true,complete_controller:false,role_names:roles,
 raw_H7_positions:246905,assigned_H7_positions:239772,unassigned_H7_positions:7133,provider_domains:domains,
 encoding:"U8-COLEX-ROLE-CODES-V1",bytes:flags.length,sha256:u.sha(flags),base64:u.b64encode(flags),
 roots:pins.roots,inputs:Object.fromEntries(Object.entries(pins).filter(([k])=>k!=="roots")),primary_completed_boundary_pending:true,
 ordinary_opening_complete:false,concrete_Lean_instance:false};
const report={format:"O30-H6-2552-GEOMETRY-V1",frame:{base_x:BASE,before_o5:BEFORE,selected_O6:30,global_base_x:GBASE,global_raw_positions:260130,local_pair_positions:6555,selected_H6_roots:2552},
 runtime_H6_starts:2552,runtime_X7_interfaces:callbacks,role_handoffs:counts,distinct_H7_children:Object.fromEntries(roles.map(r=>[r,distinct[r].size])),
 H6_after_O6_live_max:hist6,H7_live_max:hist7,forced_O6_starts:forcedO6,forced_X7_children:forced,all_earlier_terminals_checked:true,all_legal_children_present:true,all_provider_domains_disjoint:true,
 routing:u.rawMeta(u.bytes(u.encoded(routing))),root_transcript_sha256:rootHash.digest(),interface_transcript_sha256:hash.digest(),
 transcript_columns:["H6_index","X7_move","role","broad_H7_index","provider_H7_index"],first_interface_by_role:first,
 outside_selected_pair_frame:4003,hard_alternative_H6_index:131268,hard_alternative_disjoint:true,
 completed_child_boundaries_required:roles,primary_completed_boundary_pending:true,complete_controller:false,
 ordinary_opening_complete:false,concrete_Lean_instance:false};
return{routing,report};
}
