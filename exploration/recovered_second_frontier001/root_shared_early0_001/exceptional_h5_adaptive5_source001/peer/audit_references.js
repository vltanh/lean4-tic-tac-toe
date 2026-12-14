function auditExceptional5Reference(u,g,rows,index,pure,ordinary,plan){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=g.sort,add=(a,p)=>sort([...a,p]),free=(x,o)=>g.B.filter(p=>!x.includes(p)&&!o.includes(p)),bases=[[0,1,9,60,91,120],[0,1,40,60,91,120],[0,1,57,60,91,120],[0,1,9,37,60,91,120],[0,1,9,60,91,118,120],[0,1,40,60,91,93,120]],O6=[4,20,30,31,33,62],defs=[[0,37,3],[0,118,4],[1,93,5]],sha=a=>u.sha(u.bytes(a.map(r=>u.encoded(r)).join("")));
ok(rows.length===119&&index.bindings.length===339&&index.row_witnesses.length===119&&pure.plays.length===119&&pure.steps.length===6661,"Pure domains");
let pi=0,pureAfter=0;for(let t=1;t<=119;t++){
 const w=index.row_witnesses[t-1],[f,row]=rows[t-1],record=pure.plays[t-1];let x=add(bases[f],w.cell),o=row[0].slice(),ordinaryEnd=0;
 ok(!g.won(x)&&!g.won(o),"Pure initial actual board");
 eq([record.token,record.frame,record.index,record.cell],[t,f,w.index,w.cell],"Exact pure witness");
 const limit=f<3?56:55;ok(record.virtual_steps===limit&&record.virtual_result==="DRAW","Pure full-board limit");
 for(let n=0;n<limit;n++){
  const step=pure.steps[pi++];ok(step.length===5&&step[0]===t&&step[1]===n,"Pure step ordering");
  const xp=step[2],q=step[3],empty=free(x,o);ok(xp===(t%2?empty.at(-1):empty[0]),"Pure X parity");
  x=add(x,xp);ok(!g.won(x),"Pure X before O");const remaining=free(x,o);
  if(q===null)ok(!remaining.length&&step[4]==="DRAW"&&n===limit-1,"Virtual final X-only draw");
  else{ok(Number.isInteger(q)&&remaining.includes(q)&&step[4]==="pure","Virtual legal O reply");o=add(o,q);}
  if(!ordinaryEnd&&(g.won(o)||q===null))ordinaryEnd=n+1;
 }
 ok(x.length===63&&o.length===62&&!free(x,o).length&&!g.won(x),"Final virtual full board");
 ok(record.ordinary_steps===ordinaryEnd&&record.ordinary_result===(g.won(o)?"OWIN":"DRAW")&&record.virtual_steps_after_actual_terminal===limit-ordinaryEnd,"Pure ordinary projection stop");
 pureAfter+=limit-ordinaryEnd;
}
ok(pi===pure.steps.length,"No extra pure step");
ok(ordinary.plays.length===669&&plan.fixtures.length===669,"Ordinary domain");
const bindings=new Map(index.bindings.map(b=>[b.frame+":"+b.cell,b]));let oi=0;const terminals={},books=[0,1,2].map(root=>({root,fixtures:0,steps:0,min:Infinity,max:0}));let counterEarly=0,forced=0;
for(let ordinal=0;ordinal<669;ordinal++){
 const f=plan.fixtures[ordinal],record=ordinary.plays[ordinal],isCounter=f.second!==null;let x=bases[f.root].slice(),o=O6.slice(),terminal=false;
 eq([record.frame,record.initial_X7,record.initial_X8],[f.root,f.first,f.second],"Ordinary fixture address");ok(record.ordinary_steps>=2&&record.ordinary_steps<=57,"Ordinary finite step limit");
 for(let n=0;n<record.ordinary_steps;n++){
  ok(!terminal&&!g.won(x)&&!g.won(o),"Ordinary stops at actual terminal");const s=ordinary.steps[oi++];ok(s.length===8,"Ordinary step shape");eq(s.slice(0,4),[f.root,f.first,f.second,n],"Ordinary step address");
  const xp=s[4],q=s[5],kind=s[6],rank=s[7],empty=free(x,o),expected=n===0?f.first:n===1&&isCounter?f.second:f.parity?empty.at(-1):empty[0];
  ok(xp===expected&&Number.isInteger(xp)&&empty.includes(xp),"Exact legal ordinary X choice");
  x=add(x,xp);ok(!g.won(x),"Ordinary X win precedes any O reply");const remaining=free(x,o);
  if(q===null)ok(!remaining.length,"Ordinary pass only on full board");else{ok(Number.isInteger(q)&&remaining.includes(q),"Legal ordinary O reply");o=add(o,q);}
  if(n===0){const c=defs.find(([r,a])=>r===f.root&&a===f.first);ok(q===(c?32:bindings.get(f.root+":"+f.first).reply),"Exact first reply");ok(kind===(c?"pending":"single")&&rank===111,"Exact first handoff");}
  if(n===1&&isCounter)ok(q===(f.second===34?41:34),"Exact counter reply");
  const actual=g.won(o)?"OWIN":!free(x,o).length?"DRAW":n===0&&isCounter?"pending":"single";
  ok(kind===actual&&rank===(["OWIN","DRAW"].includes(actual)?0:free(x,o).length),"Truthful ordinary result and rank");terminal=["OWIN","DRAW"].includes(actual);
 }
 ok(terminal&&record.result===(g.won(o)?"OWIN":"DRAW"),"Ordinary terminal truth");eq(record.final_x,x,"Final X board");eq(record.final_o,o,"Final O board");
 if(isCounter){if(f.second===34){ok(record.ordinary_steps>=3,"Forced pure continuation exercised");forced++;}else{ok(record.ordinary_steps===2&&record.result==="OWIN","Off-hole immediate OWIN");counterEarly++;}}
 terminals[record.result]=(terminals[record.result]||0)+1;const b=books[f.root];b.fixtures++;b.steps+=record.ordinary_steps;b.min=Math.min(b.min,record.ordinary_steps);b.max=Math.max(b.max,record.ordinary_steps);
}
ok(oi===ordinary.steps.length&&oi===9777&&counterEarly===330&&forced===3,"Complete ordinary transcript and counter census");
const initial=[],counter=index.counter_timing;
for(let root=0;root<3;root++)for(const p of free(bases[root],O6)){const b=bindings.get(root+":"+p);initial.push([root,p,b?b.reply:32,b?"single":"pending",111,b?b.token:0]);}
return{format:"EXCEPTIONAL5-INDEPENDENT-FULLPLAY-AUDIT-V1",passed:true,candidate_only:true,ordinary_source_accepted:false,complete_source:false,pure_fixtures:119,pure_virtual_steps:6661,pure_steps_after_actual_terminal:pureAfter,ordinary_fixtures:669,ordinary_steps:oi,terminal_counts:terminals,books,immediate_counter_OWIN:counterEarly,forced_pure_handoffs:forced,first_interfaces:339,counter_interfaces:333,initial_H7_sha256:sha(initial),counter_H8_sha256:sha(counter),pure_fixture_sha256:sha(pure.steps),ordinary_fixture_sha256:sha(ordinary.steps),all_transcript_addresses_checked:true,all_X_before_O_checked:true,all_actual_terminal_timing_checked:true,all_final_boards_checked:true,original_endpoint_reads:0,source_execution_claimed:false};
}
