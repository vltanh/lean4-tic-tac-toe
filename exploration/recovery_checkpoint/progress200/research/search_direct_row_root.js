async function searchRegular2251DirectRoot(move,reply,options){
const{u,fn,save}=eval("("+load("r172:UtilCode")+")")(),frame={x:[0,1,20,24,27,34,60,120],o:[2,4,30,31,32,33,62,91]},g=fn(load("r200:GeometryCodeRaw"))(),settings={axis:1,flex:1,count:200000,maxExactProfiles:150000,...options};
const result=fn(load("r200:EndpointSynthesisRaw"))(u,g,fn(load("r200:EndpointPoolBuilderRaw")),fn(load("r200:EndpointLocalRaw")),fn(load("r200:EndpointAuditRaw")),fn(load("r200:LiteralCodeRaw")),fn(load("r200:EndpointSearchRaw")),u.parse(load("r200:EndpointHintsRaw")),u.parse(load("r200:EndpointPriorRaw")).state,frame,move,reply,u.parse(load("r200:EndpointExpandedRaw")).layers[0].wins,settings);
const key="r200:RegularDirectO2X"+move+"O"+reply+"A"+settings.axis,stem="exploration/recovery_checkpoint/progress200/research/regular2251_direct_o2_x"+move+"_o"+reply+"_a"+settings.axis;
store(key+"Result",result);const pin=await save(stem+".json",u.encoded(result),key);let positive=null;if(result.leaf)positive=await save(stem+"_positive.json",u.encoded(result.leaf),key+"Positive");
return{pin,positive,found:!!result.leaf,slots:result.slots,maxima:result.maxima,pool_stopped:result.pool.budget_stopped,search:result.search?{completed:result.search.completed,stop:result.search.stop,total:result.search.total}:null,covered:result.covered_X9};
}
