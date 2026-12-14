async function searchHard61DirectCompletion(move,reply,options){
const {u,fn,save}=eval("("+load("r172:UtilCode")+")")(),state=load("hard61:State"),g=fn(load("hard:GeometryRaw"))(),settings={axis:0,flex:1,count:200000,maxExactProfiles:150000,...options},num=state.attempts.length;
u.ok(state.missing.includes(move),"Search an uncovered direct branch");
u.ok(!state.attempts.some(a=>a.move===move&&a.reply===reply&&u.same(a.options,settings)),"No duplicate exact search attempt");
const base=load("hard61:Prefix")+"/attempts/",stem="attempt_"+String(num).padStart(3,"0")+"_x"+move+"_o"+reply+"_a"+settings.axis;
const intent={format:"HARD61-BOUNDED-SEARCH-INTENT-V1",number:num,move,reply,options:settings,frame:state.frame,inputs:state.inputs,candidate_only:true,source_admission:false,native_source_execution:false};
const ip=await save(base+stem+"_intent.json",u.encoded(intent));
let result=null,leaf=null,fallback=null,error=null;
try {
result=fn(load("hard:SynthesisRaw"))(u,g,fn(load("hard:PoolBuilderRaw")),fn(load("hard:LocalRaw")),fn(load("hard61:AuditRaw")),fn(load("src2tail:LiteralRaw")),fn(load("hard:SearchRaw")),u.parse(load("hard:HintsRaw")),u.parse(load("hard:PriorRaw")).state,state.frame,move,reply,u.parse(load("hard:ExpandedRaw")).layers[0].wins,settings);
leaf=result.leaf;
if(!leaf&&!result.pool.budget_stopped&&result.pool.pools[settings.flex].length){fallback=fn(load("hard:SearchRaw"))(u,g,result.pool,result.pool.pools[settings.flex],{start:0,count:settings.count,maxMillis:20000,maxExactProfiles:settings.maxExactProfiles,flex:settings.flex,seed:17});if(fallback.found)leaf=fn(load("hard61:AuditRaw"))(u,g,fn(load("src2tail:LiteralRaw")),state.frame,move,fallback.found.row);}
}catch(e){error={name:e.name,message:e.message};}
const record={format:"HARD61-DIRECT-COMPLETION-SEARCH-V1",number:num,intent:ip,move,reply,options:settings,expanded_result:result,fresh_128_pool_fallback:fallback,selected_leaf:leaf,error,candidate_only:true,source_admission:false,native_source_execution:false,original_endpoints_read:0};
const rp=await save(base+stem+".json",u.encoded(record));let pp=null;if(leaf){pp=await save(base+stem+"_positive.json",u.encoded(leaf));state.direct_leaves.push(leaf);}
state.covered=[...new Set(state.direct_leaves.flatMap(x=>x.covered_X9))].sort((a,b)=>a-b);state.missing=state.domain.filter(p=>!state.covered.includes(p));state.attempts.push({number:num,move,reply,options:settings,intent:ip,result:rp,positive:pp,found:!!leaf,error});store("hard61:State",state);
const cp=await save(base+"checkpoint_"+String(state.attempts.length).padStart(3,"0")+".json",u.encoded(state),"hard61:StateLatest");
return{number:num,move,reply,found:!!leaf,error,covered:state.covered.length,remaining:state.missing,result:rp,positive:pp,checkpoint:cp,search:result?.search?{stop:result.search.stop,next:result.search.next,profiles:result.search.exactProfiles}:null,fallback:fallback?{stop:fallback.stop,next:fallback.next,profiles:fallback.exactProfiles}:null};
}