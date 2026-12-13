function replayH6362RecoveryPort(u,git,ledger,baseline,current){
"use strict";
const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),eq=(a,b,m)=>u.ok(u.same(a,b),m);
eq(ledger.format,"O30-H6362-RECEIVER-PORT-V1","Exact port format");eq(Object.keys(baseline).sort(),Object.keys(ledger.baseline_pins).sort(),"Baseline file roster");eq(Object.keys(current).sort(),Object.keys(ledger.current_pins).sort(),"Current file roster");
let groups=0,replacements=0;
for(const name of Object.keys(ledger.edits)){
eq(pin(baseline[name]),ledger.baseline_pins[name],"Exact baseline "+name);eq(pin(current[name]),ledger.current_pins[name],"Exact current "+name);
let raw=baseline[name];for(const e of ledger.edits[name]){u.ok(typeof e.before==="string"&&e.before.length>0&&typeof e.after==="string"&&Number.isSafeInteger(e.count)&&e.count>0,"Exact literal edit shape");eq(raw.split(e.before).length-1,e.count,"Exact replacement count "+name);raw=raw.split(e.before).join(e.after);groups++;replacements+=e.count;}
eq(raw,current[name],"Full port output "+name);
}
eq(groups,ledger.groups,"Exact group count");eq(replacements,ledger.replacements,"Exact replacement count");
return {format:"O30-H6362-RECEIVER-PORT-REPLAY-V1",files:Object.keys(current).length,groups,replacements,all_complete_bytes_exact:true,current_pins:ledger.current_pins,source_outputs_read:false,python_or_native_execution:false};
}