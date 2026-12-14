function auditAdaptiveH7Source002OrdinaryReference(u,git,raws,pins){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m);
for(const k of ["prefix","tail","model","geometry"]){u.checked(u.bytes(raws[k]),pins[k],2<<20);eq(git.gitBlob(raws[k]),pins[k].git_blob,"exact input "+k);}
const prefix=u.parse(raws.prefix),tail=u.parse(raws.tail),model=u.parse(raws.model),g=eval("("+raws.geometry+")")();
eq([prefix.range[0],prefix.range[1],tail.from,tail.to],[0,71,71,142],"complete independent shard ranges");
ok(prefix.native_source_execution===false&&tail.native_source_execution===false&&prefix.source_admission===false&&tail.source_admission===false&&prefix.original_endpoints_read===0&&tail.original_endpoints_read===0,"Reference-only provenance");
eq(prefix.factory,"4643ae9f0d67008ae474c0b01a9769268d1e1fe0","Root factory identity");eq(prefix.model,pins.model.git_blob,"Root model identity");
const plays=prefix.plays.concat(tail.plays),steps=prefix.steps.concat(tail.steps),expected=model.ordinary_fixtures;
eq([prefix.individuals.length,tail.individuals.length],[71,71],"All142 singleton pins");
eq(plays.length,142,"142 fullplays");eq(expected.length,142,"142 witnesses");eq(plays.map(p=>p.ordinal),Array.from({length:142},(_,i)=>i),"ordered unique ordinals");
let cursor=0,owin=0,draw=0,min=Infinity,max=0,responseCount=0;const producerPlays=[];
for(let ordinal=0;ordinal<142;ordinal++){
 const play=plays[ordinal],f=expected[ordinal],p=play.producer_play;eq(play.parity,ordinal%2,"raw ordinal parity");eq(play.initial,{x:f.x,o:f.o,certificate:f.certificate},"exact selected witness");
 eq([p.source_index,p.finite_path,p.initial_X_marks],[f.source_index,f.finite_path,9],"producer record address");eq(Object.keys(p).sort(),["finite_path","initial_X_marks","ordinary_result","ordinary_steps","source_index","terminal_board_sha256"],"producer field set");
 let x=f.x.slice(),o=f.o.slice(),n=0,kind="pure";const local=[];
 ok(!g.won(x)&&!g.won(o)&&!x.some(v=>o.includes(v)),"live initial H9");eq(125-x.length-o.length,107,"actual initial free107");
 while(cursor<steps.length&&steps[cursor][0]===ordinal){
  const s=steps[cursor++];local.push(s);eq(s.length,8,"step schema");const[i,step,xp,q,result,finiteRemaining,physicalFree,ordinaryRemaining]=s;
  eq([i,step],[ordinal,++n],"contiguous steps");eq(finiteRemaining,0,"source finite rank stays0");ok(kind==="pure","terminal continuation forbidden");
  const free=g.B.filter(v=>!x.includes(v)&&!o.includes(v));eq(xp,ordinal%2?free[free.length-1]:free[0],"minimum/maximum X move");x=g.sort(x.concat(xp));ok(!g.won(x),"actual X cannot win before O");
  if(q===null){eq(free.length,1,"only last cell may pass");eq(result,"DRAW","pass result");eq([x.length,o.length],[63,62],"full-board mark counts");ok(!g.won(o),"draw has no O win");draw++;}
  else{ok(Number.isSafeInteger(q)&&q>=0&&q<125&&!x.includes(q)&&!o.includes(q),"legal O reply");o=g.sort(o.concat(q));responseCount++;eq(result,g.won(o)?"OWIN":"pure","actual OWIN timing");if(result==="OWIN")owin++;}
  kind=result;eq(physicalFree,125-x.length-o.length,"physical free count");eq(ordinaryRemaining,kind==="pure"?physicalFree:0,"actual adapter rank independent from source finite0");
 }
 eq(n,p.ordinary_steps,"reported fixture length");eq(kind,p.ordinary_result,"reported terminal kind");ok((kind==="OWIN"&&n>=1&&n<=53)||(kind==="DRAW"&&n===54),"exact ordinary stop");
 eq(play.terminal,{x,o},"terminal board");eq(p.terminal_board_sha256,u.sha(u.bytes(u.encoded([x,o]))),"terminal board hash");eq(play.step_sha256,u.sha(u.bytes(local.map(r=>u.encoded(r)).join(""))),"per-fixture step hash");
 const singleton={format:"ADAPTIVE-H7-INDEPENDENT-ORDINARY-REFERENCE-SHARD-V1",from:ordinal,to:ordinal+1,plays:[play],steps:local,native_source_execution:false,source_admission:false,original_endpoints_read:0},raw=u.encoded(singleton);
 const ip=ordinal<71?prefix.individuals[ordinal]:tail.individuals[ordinal-71].pin;
 if(ordinal>=71)eq(tail.individuals[ordinal-71].ordinal,ordinal,"Tail singleton ordinal");
 eq(u.rawMeta(u.bytes(raw)),{bytes:ip.bytes,sha256:ip.sha256},"Exact original singleton bytes");eq(git.gitBlob(raw),ip.git_blob,"Exact original singleton Git");
 producerPlays.push(p);min=Math.min(min,n);max=Math.max(max,n);
}
eq(cursor,steps.length,"all step records consumed");eq(owin+draw,142,"one terminal per fixture");
return{format:"ADAPTIVE-H7-INDEPENDENT-ORDINARY-REFERENCE-AUDIT-V1",status:"PASS_ALL142_ORDINARY_REFERENCE_PLAYS",inputs:pins,count:142,steps:steps.length,OWIN:owin,DRAW:draw,min_steps:min,max_steps:max,O_responses:responseCount,expected_runtime_opaque_public_payloads:1235+responseCount,opaque_baseline_breakdown:{all_pure_leaves:1090,fixture_restarts:142,premature_DRAW_setup:1,mutable_pure_setup:1,restored_pure_mutation:1,restored_finite_OWIN_probes:0},producer_plays_sha256:u.sha(u.bytes(u.encoded(producerPlays))),producer_play_stream_sha256:u.sha(u.bytes(producerPlays.map(r=>u.encoded(r)).join(""))),step_sha256:u.sha(u.bytes(steps.map(r=>u.encoded(r)).join(""))),producer_plays:producerPlays,checks:{all_addresses_and_witnesses:true,ordinal_parity:true,actual_X_before_O:true,actual_OWIN_timing:true,exact_terminal_stops:true,terminal_boards:true,all142_singletons_byte_exact:true,finite_rank0_separate_from_physical_free:true},native_source_execution:false,source_admission:false,original_endpoints_read:0};
}