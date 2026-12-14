async function recoverRegular002Unreturned(from,to){
 const{u,git,repo,fn,save}=eval("("+load("r172:UtilCode")+")")();
 u.ok(from===load("r205:Regular002OrdinaryRootNext")&&from>=134&&to<=154&&to>from&&to-from<=5,"Only interrupted unreturned reference range");
 const out=[];
 for(let ordinal=from;ordinal<to;ordinal++){
  const api=fn(load("r205:Regular002OrdinaryfactoryRaw"))(u,u.parse(load("r205:Regular002OrdinarymodelRaw")),fn(load("r205:Regular002OrdinaryengineRaw")),fn(load("r205:Regular002OrdinaryliteralRaw")),{maxNodes:80000000,maxMillis:45000});
  const result=api.run(ordinal,ordinal+1),raw=u.encoded(result),pin={path:"exploration/recovery_checkpoint/progress205/review/regular002_ordinary_root/case_"+String(ordinal).padStart(3,"0")+".json",...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)};
  u.ok(result.from===ordinal&&result.to===ordinal+1&&result.plays.length===1&&result.plays[0].ordinal===ordinal,"Exact recovered singleton");
  const existing=await tools.mcp__codex_apps__github_fetch_blob({repository_full_name:repo,blob_sha:pin.git_blob});let preexisting;
  if(!existing.isError&&typeof existing.structuredContent?.content==="string"){u.ok(existing.structuredContent.content===raw,"Previously written singleton bytes exact");preexisting=true;}
  else{u.ok(existing.isError&&JSON.stringify(existing).includes("404"),"Existing singleton lookup is absent, not another error");preexisting=false;const saved=await save(pin.path,raw,null);u.ok(u.same(saved,pin),"Exact new recovered singleton");}
  store("r205:Regular002OrdinaryRootPins",[...load("r205:Regular002OrdinaryRootPins"),pin]);store("r205:Regular002OrdinaryRootNext",ordinal+1);
  store("r206:OrdinaryRecoveredAttempts",[...(load("r206:OrdinaryRecoveredAttempts")||[]),{ordinal,preexisting_blob:preexisting,pin,previous_execution_completion_unknown:true}]);
  const progress={format:"REGULAR002-ROOT-ORDINARY-RECOVERED-PROGRESS-V1",assigned_range:[89,154],next:ordinal+1,completed:load("r205:Regular002OrdinaryRootPins").length,singleton_reports:load("r205:Regular002OrdinaryRootPins"),interruption:load("r205:Regular002OrdinaryRootInterruptionPin"),recovered_attempts:load("r206:OrdinaryRecoveredAttempts"),factory:load("r205:Regular002OrdinaryRequirements").factory,model:load("r205:Regular002OrdinaryRequirements").model,source_admission:false};
  const pp=await save("exploration/recovery_checkpoint/progress206/research/regular002_ordinary_root/progress_"+(ordinal+1)+".json",u.encoded(progress),"r206:OrdinaryRootProgress");
  notify({ordinal,preexisting_blob:preexisting,result:result.plays[0].producer_play.ordinary_result,steps:result.steps.length,progress:pp});
  out.push({ordinal,preexisting_blob:preexisting,result:result.plays[0].producer_play.ordinary_result,steps:result.steps.length,pin});
 }
 return{from,to,out};
}
