async function runAdaptive003RootControls(from,to){
"use strict";const {u,fn,save}=eval("("+load("r172:UtilCode")+")")(),n="r209:Adaptive003";
const modules=load(n+"ReceiverModules"),refs=load(n+"ReceiverRawRefs"),pins=load(n+"ReceiverInputPins");
u.ok(load(n+"RootNext")===from&&from>=89&&to<=113&&to>from&&to-from<=5,"Assigned exclusive root control range");
u.ok(!load(n+"RootInProgress"),"No interrupted root control batch");
for(const [name,pin]of Object.entries(pins.modules)){const raw=modules[name];u.ok(u.bytes(raw).length===pin.bytes&&u.sha(u.bytes(raw))===pin.sha256,"Frozen module "+name);}
for(const [name,pin]of Object.entries(pins.refs)){const raw=refs[name];u.ok(u.bytes(raw).length===pin.bytes&&u.sha(u.bytes(raw))===pin.sha256,"Frozen reference "+name);}
const api=fn(modules["instantiate_tests.js"])(u,modules),prefix="exploration/recovery_checkpoint/progress209/review/adaptive003_receiver_root";
store(n+"RootInProgress",{from,to});
const singles=[];
const report=await api.test(api,refs,u,api.makeSHA,from,to,load(n+"RootPrepared"),async row=>{
 const pin=await save(prefix+"/case_"+String(row.index).padStart(3,"0")+".json",u.encoded(row),null);
 singles.push({index:row.index,...pin});store(n+"RootBatchSingletons",singles);
});
u.ok(report.results.length===to-from&&report.results.every(r=>r.passed===true),"Every exclusive root control passed");
const pin=await save(prefix+"/control_"+from+"_"+to+".json",u.encoded(report),null);
const saved=load(n+"RootReportPins")||[];saved.push({from,to,...pin,singletons:singles});
store(n+"RootReportPins",saved);store(n+"RootNext",to);store(n+"RootInProgress",null);
await save(prefix+"/progress_"+to+".json",u.encoded({format:"ADAPTIVE003-ROOT-CONTROL-PROGRESS-V1",assigned:[89,113],completed:to-89,next:to,reports:saved,source_admission:false,original_endpoints_read:0}),n+"RootProgress");
return{range:[from,to],passed:to-from,pin,results:report.results.map(r=>({index:r.index,name:r.name,passed:r.passed}))};
}
