(function(){return function(source,log,authority,c,g){
const recover=eval(source),tests=[];const test=(name,fn,pass)=>{let okay=false;try{fn();okay=true}catch{}if(okay!==pass)throw Error(name);tests.push({name,accepted:okay})};
test("actual authenticated source log",()=>{if(recover(log,authority,c,g).result.q87_rows!==357)throw Error()},true);
test("two byte-identical envelopes",()=>{if(recover(log+"\n"+log,authority,c,g).result.envelopes!==2)throw Error()},true);
test("bad chunk ordinal",()=>recover(log.replace("MAIN24_Q87_CHUNK 0 ","MAIN24_Q87_CHUNK 1 "),authority,c,g),false);
test("missing envelope end",()=>recover(log.split("\n").filter(l=>!l.includes("MAIN24_Q87_END ")).join("\n"),authority,c,g),false);
test("changed envelope digest",()=>recover(log.replace("MAIN24_Q87_END d6d7","MAIN24_Q87_END 0000"),authority,c,g),false);
test("changed authority bytes",()=>recover(log,authority+" ",c,g),false);
test("complete flag cannot be weakened",()=>recover(log.replace('"complete_catalog":true,"complete_source":false,"format":"MAIN24-Q87-CATALOG-ENVELOPE-V1"','"complete_catalog":false,"complete_source":false,"format":"MAIN24-Q87-CATALOG-ENVELOPE-V1"'),authority,c,g),false);
return{format:"MAIN24-Q87-CONSUMER-REGRESSION-V1",tests,passed:tests.length,native_or_certificate_execution:false};
};})()
