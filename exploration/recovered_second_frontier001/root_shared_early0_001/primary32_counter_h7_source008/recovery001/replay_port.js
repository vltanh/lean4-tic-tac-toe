function replayPrimary008RecoveryPort(u,git,ledgerText,raws){
"use strict";const ledger=u.parse(ledgerText),pin=s=>({...u.rawMeta(u.bytes(s)),git_blob:git.gitBlob(u.bytes(s))}),rows=[];let groups=0,replacements=0;
for(const[name,v]of Object.entries(ledger.files)){
const baseline=raws["baseline_"+name],proposed=raws[name];u.ok(u.same(pin(baseline),v.baseline),"Exact baseline "+name);
let s=baseline;for(const e of v.edits){const n=s.split(e.before).length-1;u.ok(n===e.count,"Exact occurrence "+name);s=s.split(e.before).join(e.after);replacements+=n;groups++;}
u.ok(s===proposed&&u.same(pin(s),v.proposed),"Exact transformed "+name);rows.push({name,baseline:v.baseline,proposed:v.proposed,groups:v.edits.length});}
for(const[name,p]of Object.entries(ledger.unchanged))u.ok(u.same(pin(raws[name]),p),"Unchanged "+name);
u.ok(groups===ledger.groups&&replacements===ledger.replacements,"Exact totals");
return{format:"PRIMARY32-SOURCE008-RECOVERY-PORT-REPLAY-V1",passed:true,groups,replacements,files:rows,decoder_and_stream_unchanged:true,original_source_outputs_read:false};}
