async function replayAdaptive2OrdinaryRange(stop){
const{u,fn,save}=eval("("+load("r172:UtilCode")+")")();let next=load("r196:Adaptive2ReferenceNext"),pins=load("r196:Adaptive2ReferencePins"),plays=load("r196:Adaptive2ReferencePlays"),steps=load("r196:Adaptive2ReferenceSteps");
u.ok(Number.isSafeInteger(next)&&stop>next&&stop<=71,"Assigned root reference shard0..71");
for(;next<stop;next++){
const factory=fn(load("r196:Adaptive2OrdinaryFactoryRaw")),engine=fn(load("r196:ReferenceEngineRaw")),literal=fn(load("r196:LiteralSolverRaw")),model=u.parse(load("r196:Adaptive2ModelRaw"));
const result=factory(u,model,engine,literal,{maxNodes:80000000,maxMillis:45000}).run(next,next+1);
const pin=await save("exploration/recovery_checkpoint/progress196/review/adaptive2_ordinary/root_case_"+String(next).padStart(3,"0")+".json",u.encoded(result),null);
pins.push(pin);plays.push(...result.plays);steps.push(...result.steps);store("r196:Adaptive2ReferencePins",pins);store("r196:Adaptive2ReferencePlays",plays);store("r196:Adaptive2ReferenceSteps",steps);store("r196:Adaptive2ReferenceNext",next+1);
}return{completed:stop,assigned:71,steps:steps.length,pins:pins.length};
}