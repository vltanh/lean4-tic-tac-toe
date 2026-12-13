function replayPrimary002RecoveryPort(u,git,ledgerRaw,baseline,current){
"use strict";
const ledger=u.parse(ledgerRaw),eq=(a,b,m)=>u.ok(u.same(a,b),m);
u.ok(ledger.format==="PRIMARY32-SOURCE002-BLIND-EXACT-PORT-V1","Port format");
eq(Object.keys(baseline).sort(),Object.keys(ledger.baseline).sort(),"Baseline roster");
eq(Object.keys(current).sort(),Object.keys(ledger.current).sort(),"Current roster");
const edits=[...ledger.production_edits,...ledger.synthetic_edits],result=[];let replacements=0;
for(const name of Object.keys(baseline).sort()){
 for(const[raw,pin,kind]of[[baseline[name],ledger.baseline[name],"baseline"],[current[name],ledger.current[name],"current"]]){
  eq(u.rawMeta(u.bytes(raw)),{bytes:pin.bytes,sha256:pin.sha256},kind+" bytes "+name);
  u.ok(git.gitBlob(u.bytes(raw))===pin.git_blob,kind+" Git "+name);
 }
 let raw=baseline[name],count=0;
 for(const e of edits.filter(e=>e.file===name)){const n=raw.split(e.old).length-1;u.ok(n===e.count&&n>0,"Exact replacement "+name);raw=raw.split(e.old).join(e.replacement);count++;replacements+=n;}
 u.ok(raw===current[name],"Entire exact port "+name);result.push({name,edit_groups:count,unchanged:baseline[name]===current[name],pin:ledger.current[name]});
}
u.ok(ledger.production_edits.length===40&&ledger.synthetic_edits.length===26,"40 production and26 synthetic groups");
return{format:"PRIMARY32-SOURCE002-BLIND-PORT-REPLAY-V1",baseline_delivery:ledger.baseline_delivery,production_edit_groups:40,synthetic_edit_groups:26,replacements,files:result,all_exact:true,original_outputs_read:false,Python_or_native_execution:false};
}