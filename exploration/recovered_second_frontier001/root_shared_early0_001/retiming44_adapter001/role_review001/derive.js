function deriveRetiming44Roles(u,g,refs){
"use strict";const{ok,same,parse,encoded,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m);
eq(rawMeta(bytes(refs.plan)),{bytes:7620,sha256:"a2510247ac96dc4fcda6c02a8e8ce40f9df9d2392abce047611f26a5e7d2d5a1"},"Frozen role partition plan");
eq(rawMeta(bytes(refs.scope)),{bytes:67212,sha256:"e0ff1dfc83e948841691714de5cbb0661bd7666f52434be359e34924fc7d3a14"},"Frozen independent scope");
const plan=parse(refs.plan),scope=parse(refs.scope),base=[0,1,120],before=[4,31,33,62,91],mainBefore=g.sort([...before,60]),broadBase=g.sort([...base,60]),broadBefore=g.sort([...before,30]);
const comb=(n,k)=>{if(n<k)return 0;let v=1;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;ok(Number.isSafeInteger(v),"Exact binomial");return v;};
function colex(x,b,o,degree){const variables=g.B.filter(p=>!b.includes(p)&&!o.includes(p)),marks=g.sort(x.filter(p=>!b.includes(p)));ok(marks.length===degree&&b.every(p=>x.includes(p))&&!x.some(p=>o.includes(p)),"Colex frame");return marks.reduce((s,p,j)=>{const rank=variables.indexOf(p);ok(rank>=0,"Colex rank");return s+comb(rank,j+1);},0);}
const children=new Map();for(const line of g.L){if(line.some(p=>mainBefore.includes(p)))continue;const x=g.sort([...new Set([...base,...line])]);if(x.length===7)children.set(encoded(x),x);}
ok(children.size===11,"Eleven excluded actual X wins");const childWins=[...children.values()].map(x=>colex(x,base,mainBefore,4)).sort((a,b)=>a-b);
eq(childWins,[2623,3377,6479,2266403,2376494,2845283,2973187,3380219,5337058,5546245,7160244],"Excluded H7 colex set");
const rootMap=new Map();for(const child of children.values()){ok(g.won(child),"Actual excluded X win");for(const q of child.filter(p=>!base.includes(p))){const x=child.filter(p=>p!==q);ok(!g.won(x)&&!x.some(p=>before.includes(p))&&!x.some(p=>[30,60,90].includes(p))&&![30,60,90].includes(q),"Retiming H6 frame");eq(g.status(x,before).holes,[q],"Unique H6 forced hole");const key=encoded(x);ok(!rootMap.has(key),"Unique retiming predecessor");rootMap.set(key,{index:colex(x,base,before,3),x,q});}}
const roots=[...rootMap.values()].sort((a,b)=>a.index-b.index);ok(roots.length===44,"Exactly44 roots");
const roleMap=new Map();for(const[role,indices]of Object.entries(plan.special_partition)){const name=role==="pending22"?"finite22":role;for(const index of indices){ok(!roleMap.has(index),"Disjoint role partition");roleMap.set(index,name);}}
ok(roleMap.size===44,"Exact special partition");
const roles={main60:0,direct:0,finite26:0,finite22:0},regular=[],oldScopeRegular=[],oldScopeBroad=[],transcript=[],boardTranscript=[],parents=[],seen=new Set(),counts={};
for(const r of roots){const record=scope.retiming.records.find(e=>e.H6_index===r.index);ok(record,"Scope H6 index");eq(record.x6,r.x,"Scope actual X6");ok(record.reply_O6===r.q,"Scope forced O6");
const actualO=g.sort([...before,r.q]);ok(!g.won(r.x)&&!g.won(before)&&!g.won(actualO),"No earlier terminal");
let n=0,special=null;
for(const xp of g.B.filter(p=>!r.x.includes(p)&&!actualO.includes(p))){n++;const xx=g.sort([...r.x,xp]),isSpecial=xp===60,virtualO=isSpecial?broadBefore:mainBefore,answer=isSpecial?30:60,b=isSpecial?broadBase:base,degree=isSpecial?3:4;
ok(!g.won(xx)&&!g.won(virtualO)&&!xx.some(p=>virtualO.includes(p)),"Actual and virtual X7/O6 nonterminal");
eq(g.status(xx,virtualO).holes,[r.q],"Forced virtual O7");eq(g.status(virtualO,xx).holes,[],"No earlier virtual O winning threat");
ok(!xx.includes(answer)&&!actualO.includes(answer)&&!xx.includes(r.q)&&!virtualO.includes(r.q),"Both exchanged replies legal");
const postActual=g.sort([...actualO,answer]),postVirtual=g.sort([...virtualO,r.q]);eq(postActual,postVirtual,"Identical actual/virtual post-O7 O board");
const ci=colex(xx,b,virtualO,degree),role=isSpecial?roleMap.get(ci):"main60";ok(role,"Exact role");
if(isSpecial){ok(ci===record.broad_H7_index,"Scope broad colex");oldScopeBroad.push([r.index,xp,ci,r.q]);special={child_index:ci,role,virtual_O7:r.q,actual_O7:answer};}
else{ok(!childWins.includes(ci)&&!seen.has(ci),"Distinct admitted main60 child");seen.add(ci);regular.push([r.index,xp,ci,r.q,answer]);oldScopeRegular.push([r.index,xp,ci,r.q]);}
roles[role]++;transcript.push([r.index,xp,role,ci,r.q,answer]);boardTranscript.push([r.index,xp,role,xx,actualO,virtualO,r.q,answer,postActual]);
}
ok(n===113&&special,"All113 interfaces per root");counts[r.index]=n;parents.push({H6_index:r.index,x6:r.x,reply_O6:r.q,special});
}
eq(roles,{main60:4928,direct:2,finite26:20,finite22:22},"Exact role counts");ok(transcript.length===4972,"All4972 interfaces");
eq(rawMeta(bytes(encoded(regular))),{bytes:124073,sha256:"8ccb0005bf1f7bef391493c27d00f643ac05a7bb832dcfa01c1974f18a214a45"},"Original geometric regular digest");
eq(rawMeta(bytes(encoded(oldScopeRegular))),scope.retiming.main60_transcript,"Existing scope regular digest");
eq(rawMeta(bytes(encoded(oldScopeBroad))),scope.retiming.broad_transcript,"Existing scope special digest");
return{format:"RETIMING44-ROLE-INTERFACE-GEOMETRY-V1",roots:44,interfaces:4972,role_counts:roles,
row_fields:["H6_index","X7_move","role","child_H7_index","virtual_O7","actual_O7"],row_order:"H6 colex ascending, then legal X7 ascending",encoding:"Canonical JSON array plus newline",
role_transcript:rawMeta(bytes(encoded(transcript))),board_equality_transcript:rawMeta(bytes(encoded(boardTranscript))),
original_regular_transcript:rawMeta(bytes(encoded(regular))),scope_regular_transcript:rawMeta(bytes(encoded(oldScopeRegular))),scope_special_transcript:rawMeta(bytes(encoded(oldScopeBroad))),
excluded_main60_wins:childWins,parents,all_actual_and_virtual_X7_nonwinning:true,all_earlier_O_boards_nonwinning:true,all_forced_replies_unique:true,all_handoff_boards_identical:true,
child_validity_adopted:false,accepted_finite22_required_before_parent_authority:true,Python_or_native_execution:false,complete_local_H6_controller:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}
