async function runLeanFourRootControls(from,to){
"use strict";const{u,git,fn,save}=eval("("+load("r172:UtilCode")+")")(),n="r212:LeanFour",P="exploration/recovery_checkpoint/progress212/review/lean_four_receiver_root";
u.ok(load(n+"RootNext")===from&&from>=85&&to<=113&&to>from&&to-from<=5&&!load(n+"RootInProgress"),"Assigned untouched root range");
const mods=load(n+"Modules"),refs=load(n+"Refs"),statics=load(n+"Statics"),pins=load(n+"InputPins");
function hashAll(){let count=0;for(const[ps,raws]of[[pins.modules,mods],[pins.refs,refs],[pins.statics,statics]])for(const[name,pin]of Object.entries(ps)){const bytes=u.bytes(raws[name]);u.ok(bytes.length===pin.bytes&&u.sha(bytes)===pin.sha256&&git.gitBlob(bytes)===pin.git_blob,"Exact original hash "+name);count++;}u.ok(count===19,"All19 original inputs");}
hashAll();const api=fn(mods["instantiate_tests.js"])(u,mods),selected=Array.from({length:to-from},(_,i)=>from+i);store(n+"RootInProgress",{from,to});
const report=api.test(u,api.makeSHA,api.decode,api.check,api.make,api.pack,api.gzip,refs,statics,selected,load(n+"Prepared"));
u.ok(report.available===113&&report.total===to-from&&report.tests.every((r,i)=>r.index===selected[i]&&r.passed===true),"Exact passing root range");hashAll();
const pin=await save(P+"/controls_"+from+"_"+to+".json",u.encoded(report),null);notify({range:[from,to],original_report:pin});
const singles=[];for(const row of report.tests)singles.push(await save(P+"/case_"+String(row.index).padStart(3,"0")+".json",u.encoded(row),null));
const reports=load(n+"RootReports")||[];reports.push({from,to,pin,singletons:singles});store(n+"RootReports",reports);store(n+"RootNext",to);store(n+"RootInProgress",null);
const progress=await save(P+"/progress_"+to+".json",u.encoded({format:"LEAN-FOUR-ROOT-CONTROL-PROGRESS-V1",assigned:[85,113],next:to,completed:to-85,reports,root_calculations_once:true,other_owners_interruption_preserved:true,original_endpoints_read:0,Lean_executed:false,source_admission:false}),n+"RootProgress");
return{range:[from,to],passed:to-from,progress,tests:report.tests.map(r=>({index:r.index,name:r.name,passed:r.passed}))};
}
