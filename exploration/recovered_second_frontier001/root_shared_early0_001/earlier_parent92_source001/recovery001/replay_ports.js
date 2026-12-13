function replayParent92RecoveryPort(u,git,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m);
const p=u.parse(refs.production_ledger),h=u.parse(refs.helper_ledger),counts={production:{groups:0,replacements:0},helpers:{groups:0,replacements:0}};
function checked(raw,pin,label){u.ok(typeof raw==="string",label+" raw");u.checked(u.bytes(raw),pin,1<<20);u.ok(git.gitBlob(u.bytes(raw))===pin.git_blob,label+" Git");}
for(const [name,pin]of Object.entries(p.baseline)){
 let raw=refs.baseline_production[name];checked(raw,pin,"Baseline "+name);
 for(const e of p.edits[name]){eq(raw.split(e.before).length-1,e.count,"Production exact occurrence "+name);raw=raw.split(e.before).join(e.after);counts.production.groups++;counts.production.replacements+=e.count;}
 eq(raw,refs.current_production[name],"Byte-exact production "+name);checked(raw,p.final[name],"Final "+name);
}
for(const [name,record]of Object.entries(h.files)){
 let raw=refs.baseline_helpers[name];checked(raw,record.baseline,"Helper baseline "+name);
 for(const e of record.edits){eq(raw.split(e.from).length-1,e.count,"Helper exact occurrence "+name);raw=raw.split(e.from).join(e.to);counts.helpers.groups++;counts.helpers.replacements+=e.count;}
 eq(raw,refs.current_helpers[name],"Byte-exact helper "+name);checked(raw,record.current,"Helper final "+name);
}
eq(counts,{production:{groups:36,replacements:94},helpers:{groups:31,replacements:72}},"Frozen exact port totals");
return u.encoded({format:"EARLIER-PARENT92-RECOVERY-PORT-REPLAY-V1",pass:true,...counts,production_files:4,helper_files:4,production_limits_changed:false,source_execution_or_output_access:false});
}
