function deriveRemainingFourH9ContinuationCandidates(u,g,makeLocal,refs){
"use strict";const{ok,same,parse,encoded,bytes,rawMeta,sha}=u,eq=(a,b,m)=>ok(same(a,b),m);
const pins={four:{bytes:21200,sha256:"91c49751246b4b89eaebc5afed6ced4c7688dcdac1beed1de04496ce0090532c"},
old_positive:{bytes:10730,sha256:"a1dedc2d9be5789d8d36101e4aea11f5e0ee9bda2d45d77f2e681c58569d78a8"},
stage1:{bytes:4668,sha256:"9386857e95d4b9c58213b4755f406359d43a5999ecb8e89747316b0b980c4fa8"},
stage3:{bytes:3142,sha256:"40c209a512d8c2b5b785e748308540a6efb1bdf293dc55d1c18a1ca203cebc04"}};
for(const[k,p]of Object.entries(pins))eq(rawMeta(bytes(refs[k])),p,"Frozen "+k);
const four=parse(refs.four),old=parse(refs.old_positive),a=parse(refs.stage1),b=parse(refs.stage3),local=makeLocal(g,{maxStates:500000,maxMillis:15000});
ok(old.entries.length===14&&a.positive.length===8&&b.positive.length===2,"Exact positive inputs");
const all=[
 ...old.entries.map((e,i)=>({...e,O8:32,forced_X9:34,origin:{source_file:"old_positive",entry:i,original:e.origin}})),
 ...a.positive.map((e,i)=>({...e,O8:32,forced_X9:34,origin:{source_file:"stage1",entry:i,original:e.origin}})),
 ...b.positive.map((e,i)=>({...e,origin:{source_file:"stage3",entry:i,original:e.origin}}))
],map=new Map(),positive=[],pending=[],parents=[],timing=[];let matchings=0,localChecks=0,actualWins=0,counter32=0,counter34=0;
for(const e of all){const key=e.H7_index+":"+e.historical_X8;ok(!map.has(key),"Unique actual H8 obligation");map.set(key,e);}
for(const f of four.entries){const x7=f.frame.base_x,o7=f.frame.before_o,o6=o7.filter(q=>q!==f.forced_O7),start=g.status(x7,o6);
ok(x7.length===7&&o6.length===6&&!g.won(x7)&&!g.won(o6),"Actual H7 board");
eq(start.holes,[f.forced_O7],"Unique current X winning hole");
ok(!x7.includes(f.forced_O7)&&!o6.includes(f.forced_O7)&&!g.won(o7),"Legal necessary O7 block");
const used=[],remaining=[];
for(const xp of f.unknown_X8){ok(!x7.includes(xp)&&!o7.includes(xp)&&xp!==32&&xp!==34,"Historical X8 target");
const chosen=map.get(f.H7_index+":"+xp),endpoint=chosen?.O8??32,forced=66-endpoint;
ok(endpoint===32||endpoint===34,"Counter choice");const x8=g.sort([...x7,xp]),before=g.sort([...o7,endpoint]),base=g.sort([...x7,forced]),x9=g.sort([...x8,forced]);
ok(!g.won(x8)&&!g.won(before)&&!x8.some(p=>before.includes(p))&&!g.won(x9),"Counter actual nonterminal timing");
const variables=g.B.filter(p=>!base.includes(p)&&!before.includes(p));
ok(variables.length===109&&variables.includes(xp),"Exact H9 colex frame");
let branches=0,wins=0;for(const next of g.B.filter(p=>!x8.includes(p)&&!before.includes(p))){branches++;ok(!g.won([...x8,next]),"No earlier X9 win");
if(next!==forced){ok(g.won([...before,forced]),"Actual O9 win after deviation");wins++;}}
ok(branches===109&&wins===108,"Counter full callback domain");actualWins+=wins;endpoint===32?counter32++:counter34++;
timing.push([f.H7_index,xp,endpoint,forced,branches,wins]);
const frame={base_x:base,before_o:before,degree:1,raw:109,variables};
if(chosen){eq(chosen.x9??g.sort([...chosen.frame.base_x,xp]),x9,"Selected actual X9");eq(chosen.before_o8??chosen.frame.before_o,before,"Selected actual O8");
ok(g.match(g.prepare(chosen.row,base,before),x9),"Fresh actual H9 crossing matching");matchings++;
ok(local.check(chosen.row).result==="TRUE","Fresh exact planar recurrence");localChecks++;
const reply=chosen.row[0].find(q=>!before.includes(q));ok(Number.isInteger(reply)&&!x9.includes(reply),"Legal selected O9");
positive.push({H7_index:f.H7_index,historical_X8:xp,O8:endpoint,forced_X9:forced,frame,x9,row:chosen.row,origin:chosen.origin,
candidate_only:true,complete_source:false,fresh_native_public_gate_required:true});used.push(xp);
}else{const alternatives=[32,34].map(q=>{const forcedMove=66-q,xx=g.sort([...x8,forcedMove]),oo=g.sort([...o7,q]);ok(!g.won(xx)&&!g.won(oo)&&!xx.some(p=>oo.includes(p)),"Alternative actual H9 board");
return{O8:q,forced_X9:forcedMove,x9:xx,before_o8:oo,live_status:g.status(xx,oo)};});
pending.push({H7_index:f.H7_index,historical_X8:xp,alternatives});remaining.push(xp);}
}
parents.push({H7_index:f.H7_index,H8_obligations:f.unknown_X8.length,positive_H9:used.length,positive_X8:used,remaining_H9:remaining.length,remaining_X8:remaining});
}
ok(map.size===24&&positive.length===24&&pending.length===8,"Exact24/8 partition");
const stats=local.stats();delete stats.elapsed_ms;
const candidates={format:"REMAINING-FOUR-H9-CONTINUATION-CANDIDATES-V2",candidate_only:true,complete_source:false,
parents:4,original_H8_obligations:32,positive_H9:24,unknown_H9:8,entries:positive};
const targets={format:"REMAINING-FOUR-H9-PENDING-TARGETS-V2",candidate_only:true,complete_source:false,
parents:4,targets:8,XY_orbits:4,representatives:pending.filter(e=>e.H7_index===39460||e.H7_index===122063),entries:pending};
const report={format:"REMAINING-FOUR-H9-CONTINUATION-AUDIT-V2",candidate_only:true,complete_source:false,
parents,original_H8_obligations:32,previous_positive_H9:14,new_positive_H9:10,positive_H9:24,unknown_H9:8,
O8_orientation_counts:{32:counter32,34:counter34},actual_callbacks:32*109,actual_O9_wins:actualWins,forced_H9_continuations:32,
timing_sha256:sha(bytes(encoded(timing))),fresh_actual_H9_matchings:matchings,fresh_local_policy_checks:localChecks,local_statistics:stats,
candidate_pin:rawMeta(bytes(encoded(candidates))),target_pin:rawMeta(bytes(encoded(targets))),
native_or_public_python_execution:false,source_validity_inherited:false,no_impossibility_inference:true,
remaining_UNKNOWN_is_not_an_impossibility_claim:true};
return{candidates,targets,report};
}
