function replayCompanion020ReceiverPort(u,g,ledgerText,baselines,current){
"use strict";const l=u.parse(ledgerText);u.ok(l.format==="COMPANION-DISCOVERY020-EXACT-RECEIVER-PORT-V1","ledger format");
u.ok(u.same(Object.keys(baselines).sort(),Object.keys(l.files).sort())&&u.same(Object.keys(current).sort(),Object.keys(l.files).sort()),"exact port file set");
const result={};let replacements=0;
for(const[name,edits]of Object.entries(l.files)){
 const before=baselines[name],after=current[name];u.ok(typeof before==="string"&&typeof after==="string","raw port files");
 u.checked(u.bytes(before),l.baselines[name]);u.ok(g.gitBlob(u.bytes(before))===l.baselines[name].git_blob,"baseline Git");
 let rebuilt=before;for(const e of edits){u.ok(typeof e.from==="string"&&e.from.length>0&&typeof e.to==="string"&&Number.isSafeInteger(e.count)&&e.count>0,"edit shape");u.ok(rebuilt.split(e.from).length-1===e.count,"exact replacement count "+name);rebuilt=rebuilt.split(e.from).join(e.to);replacements+=e.count;}
 u.ok(rebuilt===after,"exact current bytes "+name);u.checked(u.bytes(after),l.current[name]);u.ok(g.gitBlob(u.bytes(after))===l.current[name].git_blob,"current Git");result[name]=u.rawMeta(u.bytes(after));
}
return u.encoded({format:"COMPANION-DISCOVERY020-RECEIVER-PORT-REPLAY-V1",exact:true,files:result,replacements,original020_outputs_read:false,source_completion_accepted:false});
}
