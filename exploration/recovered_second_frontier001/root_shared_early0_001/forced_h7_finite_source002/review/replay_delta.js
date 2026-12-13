function replayForcedH7Finite002(u,baselineMapRaw,currentMapRaw,ledgerRaw,oldRaws,newRaws){
"use strict";
const baseline=u.parse(baselineMapRaw),current=u.parse(currentMapRaw),ledger=u.parse(ledgerRaw);
const names=["__init__.py","domains.py","policy.py","common.py","source.py","assemble.py","source_check.cpp","verify.py","driver.py","delivery.py"],result=[];
u.ok(ledger.format==="FORCED-H7-FINITE002-FROM001-EDITS-V1"&&ledger.edits.length===41,"Exact delta grammar");
for(const name of names){
 const prior=baseline.files.find(p=>p.path==="exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source001/"+name);
 const final=current.files.find(p=>p.path==="exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source002/"+name);
 u.ok(prior&&final,"Bound before and after file");u.checked(u.bytes(oldRaws[name]),prior,1<<20);u.checked(u.bytes(newRaws[name]),final,1<<20);
 let raw=oldRaws[name],applied=0;
 for(const e of ledger.edits.filter(e=>e.file===name)){
  if(e.regex){u.ok(e.regex==="\\b"+e.before+"\\b"&&/^[0-9]+$/.test(e.before),"Only literal numeric token edits");const re=new RegExp(e.regex,"g");u.ok([...raw.matchAll(re)].length===e.count,"Numeric edit occurrences");raw=raw.replace(re,e.after);}
  else{u.ok(raw.split(e.before).length-1===e.count,"Literal edit occurrences");raw=raw.split(e.before).join(e.after);}
  applied++;
 }
 u.ok(raw===newRaws[name],"Exact reconstruction "+name);result.push({name,edits:applied,before:u.rawMeta(u.bytes(oldRaws[name])),after:u.rawMeta(u.bytes(raw))});
}
u.ok(oldRaws["policy.py"]===newRaws["policy.py"]&&oldRaws["__init__.py"]===newRaws["__init__.py"],"Policy and initializer unchanged");
return{format:"FORCED-H7-FINITE002-DELTA-REPLAY-V1",exact_files:10,exact_edits:41,files:result,python_native_executed:false};
}
