function replayH63100ReceiverPort(u,git,refs){
"use strict";
const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),l=u.parse(refs.ledger);
u.ok(l.format==="O30-H63100-EXACT-BLIND-RECEIVER-PORT-V1"&&l.baseline_delivery==="344034519f48f1ebbc8790eb3e046d6fa7a66230","Accepted2552 receiver baseline");
u.ok(l.actual_binding_helper_baseline==="78b47d78d87c27e60e531a418443c227e535bbe7","Accepted Parent106 binding helper baseline");
let groups=0,replacements=0;
for(const[name,p]of Object.entries(l.baselines)){
 u.ok(u.same(pin(refs.baseline[name]),p)&&u.same(pin(refs.current[name]),l.current[name]),"Exact port input "+name);
 let raw=refs.baseline[name];
 for(const e of l.edits.filter(e=>e.file===name)){u.ok(raw.split(e.before).length-1===e.count&&e.count>0,"Exact replacement occurrence");raw=raw.split(e.before).join(e.after);groups++;replacements+=e.count;}
 u.ok(raw===refs.current[name],"Exact reconstructed receiver "+name);
}
u.ok(groups===99&&replacements===157&&groups===l.groups&&replacements===l.replacements,"Exact port totals");
return u.encoded({format:"O30-H63100-EXACT-BLIND-RECEIVER-PORT-AUDIT-V1",files:Object.keys(l.baselines).length,groups,replacements,production_groups:59,production_replacements:95,source_outputs_read:false,source_or_native_execution:false,source_completion_claimed:false});
}