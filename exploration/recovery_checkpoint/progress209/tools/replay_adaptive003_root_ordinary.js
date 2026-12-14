async function replayAdaptive003RootOrdinary(from,to){
const {u,git,fn,save}=eval("("+load("r172:UtilCode")+")")(),ns="r209:Adaptive003Ordinary",req=u.parse(load(ns+"RequirementsRaw"));
u.ok(Number.isInteger(from)&&Number.isInteger(to)&&from>=0&&to<=63&&to>from&&to-from<=5&&load(ns+"Next")===from,"Exclusive next root range0..63 at most5");
const rawKeys={factory:"FactoryRaw",model:"ModelRaw",engine:"EngineRaw",literal:"LiteralRaw"};
for(const[k,s]of Object.entries(rawKeys)){const raw=load(ns+s);u.checked(u.bytes(raw),req[k],1<<20);u.ok(git.gitBlob(raw)===req[k].git_blob,"Frozen input "+k);}
const pins=load(ns+"Pins"),out=[];
for(let i=from;i<to;i++){
u.ok(load(ns+"Next")===i&&!pins.some(p=>p.ordinal===i),"No repeated completed fixture");
const api=fn(load(ns+"FactoryRaw"))(u,u.parse(load(ns+"ModelRaw")),fn(load(ns+"EngineRaw")),fn(load(ns+"LiteralRaw")),{maxNodes:80000000,maxMillis:45000});
store(ns+"Active",i);const result=api.run(i,i+1);
u.ok(result.from===i&&result.to===i+1&&result.plays.length===1&&result.plays[0].ordinal===i&&!result.source_admission&&!result.native_source_execution&&result.original_endpoints_read===0,"Exact singleton result");
const pin=await save(req.singleton_path_prefix+String(i).padStart(3,"0")+req.singleton_path_suffix,u.encoded(result),null),item={ordinal:i,...pin};
pins.push(item);store(ns+"Pins",pins);store(ns+"Next",i+1);store(ns+"Active",null);
const row={ordinal:i,git_blob:pin.git_blob,bytes:pin.bytes,steps:result.steps.length,result:result.plays[0].producer_play.ordinary_result};out.push(row);notify(row);
}
const progress={format:"ADAPTIVE003-ROOT-ORDINARY-DURABLE-PROGRESS-V1",assigned:[0,63],completed:pins.length,next:to,factory:req.factory,model:req.model,individuals:pins,original_endpoints_read:0,source_admission:false,native_source_execution:false};
await save("exploration/recovery_checkpoint/progress209/review/adaptive003_ordinary_root/progress_"+String(to).padStart(3,"0")+".json",u.encoded(progress),ns+"Progress");
return{completed:pins.length,next:to,progress:load(ns+"ProgressPin"),cases:out};
}