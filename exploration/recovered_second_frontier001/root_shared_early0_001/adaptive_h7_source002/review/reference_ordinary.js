function adaptiveH7Source002OrdinaryReference(u,model,engineFactory,literalFactory,opts){
"use strict";opts=opts||{};
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),hash=a=>u.sha(u.bytes(u.encoded(a)));
eq(model.literal_indices,[121692,121998,122168,122828,122987,123272,124277,124662,124988,138156],"ten literal H7");
eq(model.statistics,{"roots":10,"root_child_bindings":1110,"finite_nodes":20,"callbacks":2200,"terminals":2190,"pure_terminals":1090,"OWIN_terminals":1100,"max_remaining":2},"finite statistics");
eq(model.unique_flat_rows,142,"142 pure witnesses");eq(model.ordinary_fixtures.length,142,"142 ordinary fixture plan");
const engine=engineFactory(u,literalFactory,opts),fixtures=model.ordinary_fixtures;
function run(from,to){
 ok(Number.isSafeInteger(from)&&Number.isSafeInteger(to)&&from>=0&&to>from&&to<=142,"half-open fixture bounds");
 const plays=[],steps=[];
 for(let ordinal=from;ordinal<to;ordinal++){
  const f=fixtures[ordinal];ok(f.x.length===9&&f.o.length===9&&f.finite_path.length===2&&f.finite_path[0]===34,"rank0 H9 witness");
  ok(!engine.won(f.x)&&!engine.won(f.o),"live pure witness");engine.checkCert(f.x,f.o,f.certificate);
  let state=engine.ordinary(engine.pure(f.x,f.o,f.certificate)),n=0;eq(state.remaining,107,"actual free107 independent of finite0");
  const localSteps=[];
  while(state.kind==="single"){
   const free=engine.free(state.x,state.o),xp=ordinal%2?free[free.length-1]:free[0],old=state;
   const[q,next]=engine.ordinaryStep(state,xp);state=next;n++;
   eq(state.x,old.x.concat(xp).sort((a,b)=>a-b),"actual X update");
   eq(state.o,q===null?old.o:old.o.concat(q).sort((a,b)=>a-b),"actual O update");
   ok(!engine.won(state.x),"X-before-O actual safety");
   const kind=state.kind==="single"?"pure":state.kind,physicalFree=125-state.x.length-state.o.length;
   ok(["pure","OWIN","DRAW"].includes(kind)&&n<=54,"finite0 ordinary continuation bounds");
   if(kind==="pure"){ok(!engine.won(state.o),"live pure continuation");eq(state.remaining,physicalFree,"live actual rank");}
   if(kind==="OWIN"){ok(q!==null&&engine.won(state.o),"actual OWIN timing");eq(state.remaining,0,"ordinary terminal rank0");}
   if(q===null){eq(kind,"DRAW","pass is DRAW");eq(physicalFree,0,"exact full board");eq([state.x.length,state.o.length],[63,62],"full board mark counts");}
   localSteps.push([ordinal,n,xp,q,kind,0,physicalFree,state.remaining]);
  }
  ok((state.kind==="OWIN"&&n>=1&&n<=53)||(state.kind==="DRAW"&&n===54),"ordinary terminal length");
  let rejected=false;try{engine.ordinaryStep(state,0);}catch(e){rejected=true;}ok(rejected,"terminal continuation rejected");
  const producer_play={source_index:f.source_index,finite_path:f.finite_path.slice(),initial_X_marks:9,ordinary_steps:n,ordinary_result:state.kind,terminal_board_sha256:hash([state.x,state.o])};
  plays.push({ordinal,parity:ordinal%2,initial:{x:f.x,o:f.o,certificate:f.certificate},producer_play,terminal:{x:state.x,o:state.o},step_sha256:u.sha(u.bytes(localSteps.map(r=>u.encoded(r)).join("")))});
  steps.push(...localSteps);
 }
 return{format:"ADAPTIVE-H7-INDEPENDENT-ORDINARY-REFERENCE-SHARD-V1",from,to,plays,steps,native_source_execution:false,source_admission:false,original_endpoints_read:0};
}
return{run,fixtures,stats:engine.stats};
}