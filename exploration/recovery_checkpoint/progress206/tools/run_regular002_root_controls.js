async function runRegular002RootControls(from,to){
 const{u,fn,save}=eval("("+load("r172:UtilCode")+")")();
 u.ok(Number.isInteger(from)&&Number.isInteger(to)&&from>=89&&to<=128&&to>from&&to-from<=5,"Assigned bounded source002 controls");
 const completed=load("r206:Regular002RootCompleted")||[];u.ok(!completed.some(i=>i>=from&&i<to),"Do not repeat returned controls");
 const modules=load("r206:Regular002ReceiverModules"),refs=load("r206:Regular002ReceiverRawRefs"),api=fn(modules["instantiate_tests.js"])(u,modules);
 let prepared=load("r206:Regular002RootPrepared");if(!prepared){const fixture=api.make(refs,u),packed=api.pack(fixture,u);prepared={fixture,packed};store("r206:Regular002RootPrepared",prepared);}
 const result=await api.test(api,refs,u,api.makeSHA,from,to,prepared),raw=typeof result==="string"?result:u.encoded(result);
 const p=await save("exploration/recovery_checkpoint/progress206/review/regular002_receiver_root/control_"+from+"_"+to+".json",raw,"r206:Regular002Root"+from+"_"+to);
 store("r206:Regular002RootCompleted",[...completed,...Array.from({length:to-from},(_,i)=>from+i)]);store("r206:Regular002RootReportPins",[...(load("r206:Regular002RootReportPins")||[]),p]);
 const progress=await save("exploration/recovery_checkpoint/progress206/review/regular002_receiver_root/progress_"+to+".json",u.encoded({format:"REGULAR002-ROOT-CONTROLS-PROGRESS-V1",assigned_range:[89,128],completed:load("r206:Regular002RootCompleted"),reports:load("r206:Regular002RootReportPins"),requirements:{git_blob:"9366dd831c877acb602a421cb9882c7dd3aae11b"},production_freeze:load("r206:Regular002ReceiverRequirements").production_freeze,helper_freeze:load("r206:Regular002ReceiverRequirements").helper_freeze,hash_implementations_original:true,production_edits:0,source_admission:false}),"r206:Regular002RootProgress");
 return{from,to,pin:p,progress,result:typeof result==="string"?u.parse(result):result};
}
