async function runRegular242827Batch(limit,options){
const {u,save}=eval("("+load("r172:UtilCode")+")")(),out=[];
for(let i=0;i<limit;i++){
 const state=load("m242827:State");if(!state.missing.length)break;const move=state.missing[0],reply=move===100?104:100,num=state.attempts.length,settings={axis:1,flex:1,count:200000,maxExactProfiles:150000,...options};
 try{const r=await eval("("+load("m242827:NewDriverRaw")+")")(move,reply,settings);out.push(r);if(!r.found)break;}
 catch(e){
  const fresh=load("m242827:State");u.ok(fresh.attempts.length===num,"Stop for interrupted post-search persistence; inspect saved state");
  const base=load("m242827:Prefix")+"/attempts/",stem="attempt_"+String(num).padStart(3,"0")+"_x"+move+"_o"+reply+"_a"+settings.axis;
  const failure={format:"REGULAR242827-DIRECT-COMPLETION-SEARCH-EXCEPTION-V1",number:num,move,reply,options:settings,error:String(e.message||e),certificate_found:false,source_admission:false,ordinary_strategy_impossibility_claimed:false,original_endpoints_read:0};
  const fp=await save(base+stem+"_failure.json",u.encoded(failure),"m242827:Attempt"+num);
  fresh.attempts.push({number:num,move,reply,options:settings,result:fp,positive:null,found:false,exception:String(e.message||e)});store("m242827:State",fresh);
  const cp=await save(base+"checkpoint_"+String(fresh.attempts.length).padStart(3,"0")+".json",u.encoded(fresh),"m242827:StateLatest");out.push({number:num,move,reply,found:false,error:String(e.message||e),covered:fresh.covered.length,result:fp,checkpoint:cp});break;
 }
}
return out;
}
