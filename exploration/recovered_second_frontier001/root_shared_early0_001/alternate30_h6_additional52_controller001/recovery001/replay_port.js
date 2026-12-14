function replayH652RecoveryPort(u,git,ledger,baseline,current){
"use strict";const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),rows=[];let groups=0,replacements=0;
u.ok(ledger.format==="O30-H652-EXACT-RECOVERY-PORT-V1","Port format");
for(const[name,record]of Object.entries(ledger.files)){
u.ok(typeof baseline[name]==="string"&&typeof current[name]==="string","Exact raw modules");
u.ok(u.same(pin(baseline[name]),record.baseline)&&u.same(pin(current[name]),record.current),"All raw byte/SHA/Git identities");
let text=baseline[name];
for(const edit of record.edits){u.ok(typeof edit.from==="string"&&edit.from.length>0&&typeof edit.to==="string","Literal port edit");const n=text.split(edit.from).length-1;u.ok(n===edit.count&&n>0,"Exact literal occurrence count");text=text.split(edit.from).join(edit.to);groups++;replacements+=n;}
u.ok(text===current[name],"Exact final bytes "+name);
u.ok(record.groups===record.edits.length&&record.replacements===record.edits.reduce((n,e)=>n+e.count,0),"Per-module ledger totals");
rows.push({name,baseline:record.baseline,current:record.current,groups:record.groups,replacements:record.replacements});
}
u.ok(groups===ledger.groups&&replacements===ledger.replacements,"Full ledger totals");
return u.encoded({format:"O30-H652-EXACT-RECOVERY-PORT-REPLAY-V1",status:"PASS",files:rows,groups,replacements,source_outputs_read:false,Python_or_native_execution:false});
}