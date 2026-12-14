async function runAdaptive002ReceiverChunk(start,stop){
const {u,git,save}=eval("("+load("r172:UtilCode")+")")();
u.ok(Number.isInteger(start)&&Number.isInteger(stop)&&0<=start&&stop<=109&&0<stop-start&&stop-start<=5,"Bounded receiver test range");
u.ok(!(start<89&&stop>58),"Producer-owned range");
const raw=load("ad002rx:testRaws"),pins={...load("ad002rx:modulePins"),...load("ad002rx:helperPins")};
for(const [n,p] of Object.entries(pins)){u.checked(u.bytes(raw[n]),p);u.ok(git.gitBlob(raw[n])===p.git_blob,"Frozen module before test");}
const api=eval("("+load("ad002rx:loaderRaw")+")")(u,raw);
let result;
try{result=await api.test(api,load("ad002rx:refs"),u,api.makeSHA,start,stop,{fixture:load("ad002rx:fixture"),packed:load("ad002rx:packed")},row=>{const all=load("ad002rx:testResults");u.ok(!Object.hasOwn(all,row.index),"No duplicate local test");all[row.index]=row;store("ad002rx:testResults",all);});}
catch(e){const error={format:"ADAPTIVE002-RECEIVER-TEST-STOP-V1",range:[start,stop],message:String(e.message||e),completed:Object.keys(load("ad002rx:testResults")).map(Number).sort((a,b)=>a-b),production_freeze:load("ad002rx:productionFreezePin"),helper_freeze:load("ad002rx:helperFreezePin")};const pin=await save(load("ad002rx:prefix")+"/tests/stop_"+start+"_"+stop+".json",u.encoded(error),"ad002rx:lastTestStop");return{error,pin};}
u.ok(result.total_cases===109,"Exact frozen catalog count");
const name="cases_"+String(start).padStart(3,"0")+"_"+String(stop).padStart(3,"0"),pin=await save(load("ad002rx:prefix")+"/tests/"+name+".json",u.encoded(result),"ad002rx:"+name);
const chunks=load("ad002rx:testChunks");chunks.push({range:result.range,pin});store("ad002rx:testChunks",chunks);
return{range:result.range,passed:result.results.length,pin,completed:Object.keys(load("ad002rx:testResults")).length};
}