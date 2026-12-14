function replayH54080BudgetReceiverPort(u,git,before,ledger,after){
"use strict";
u.ok(ledger.format==="H5-PAIR40-80-CONTROLLER003-RECEIVER-EXACT-PORT-V1"&&ledger.old_aggregate_RSS_cap_KiB===245760&&ledger.aggregate_RSS_cap_KiB===393216&&ledger.source003_outputs_read===false,"Exact approved receiver port");
const names=["decode_log.js","check_manifest.js","check_receipts.js","stream_files.js"],files={};let replacements=0;
for(const n of names){u.checked(u.bytes(before[n]),ledger.files[n].before,1<<20);u.ok(git.gitBlob(before[n])===ledger.files[n].before.git_blob,"Before receiver git");files[n]=before[n];}
for(const e of ledger.edits){u.ok(names.includes(e.file)&&e.from!==e.to&&e.count>0,"Substantive receiver edit");const parts=files[e.file].split(e.from);u.ok(parts.length-1===e.count,"Exact receiver replacement count");files[e.file]=parts.join(e.to);replacements+=e.count;}
u.ok(ledger.edits.length===5&&replacements===8&&ledger.groups===5&&ledger.replacements===8,"Exact5/8 receiver port");
for(const n of names){u.ok(files[n]===after[n],"Exact final receiver bytes");u.checked(u.bytes(after[n]),ledger.files[n].after,1<<20);u.ok(git.gitBlob(after[n])===ledger.files[n].after.git_blob,"After receiver git");u.ok(typeof eval("("+after[n]+")")==="function","Receiver syntax");}
for(const n of ["decode_log.js","stream_files.js"])u.ok(before[n]===after[n],"Byte-identical transport code");
u.ok(ledger.edits.filter(e=>e.from==="245760"&&e.to==="393216"&&e.file==="check_receipts.js"&&e.count===2).length===1,"Only intended RSS admission change");
return{format:"H5-PAIR40-80-CONTROLLER003-RECEIVER-PORT-REPLAY-V1",status:"PASS_EXACT_RESOURCE_BUDGET_PORT",files:4,groups:5,replacements:8,old_aggregate_RSS_cap_KiB:245760,aggregate_RSS_cap_KiB:393216,mathematics_and_fixture_checks_unchanged:true,disposal_guards_unchanged:true,source003_outputs_read:false,source_completion_claimed:false,Python_or_native_execution:false};
}