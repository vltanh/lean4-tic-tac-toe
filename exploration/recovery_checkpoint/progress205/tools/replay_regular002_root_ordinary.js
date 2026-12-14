async function replayRegular002RootOrdinary(from,to){
 const{u,fn,save}=eval("("+load("r172:UtilCode")+")")();
 u.ok(Number.isInteger(from)&&Number.isInteger(to)&&from>=89&&to<=178&&to>from&&to-from<=5,"Bounded assigned ordinary shard");
 const next=load("r205:Regular002OrdinaryRootNext")??89;u.ok(from===next,"Continue without duplicate ordinary replay");
 const results=[];
 for(let ordinal=from;ordinal<to;ordinal++){
  const factory=fn(load("r205:Regular002OrdinaryfactoryRaw")),model=u.parse(load("r205:Regular002OrdinarymodelRaw")),engineFactory=fn(load("r205:Regular002OrdinaryengineRaw")),literalFactory=fn(load("r205:Regular002OrdinaryliteralRaw"));
  const api=factory(u,model,engineFactory,literalFactory,{maxNodes:80000000,maxMillis:45000}),result=api.run(ordinal,ordinal+1);
  u.ok(result.from===ordinal&&result.to===ordinal+1&&result.plays.length===1&&result.plays[0].ordinal===ordinal&&result.steps.length===result.plays[0].producer_play.ordinary_steps,"Exact singleton replay");
  const raw=u.encoded(result),p=await save("exploration/recovery_checkpoint/progress205/review/regular002_ordinary_root/case_"+String(ordinal).padStart(3,"0")+".json",raw,"r205:Regular002OrdinaryRoot"+ordinal);
  store("r205:Regular002OrdinaryRootPins",[...(load("r205:Regular002OrdinaryRootPins")||[]),p]);
  store("r205:Regular002OrdinaryRootNext",ordinal+1);
  results.push({ordinal,pin:p,result:result.plays[0].producer_play.ordinary_result,steps:result.steps.length});
 }
 return {from,to,next:load("r205:Regular002OrdinaryRootNext"),results};
}
