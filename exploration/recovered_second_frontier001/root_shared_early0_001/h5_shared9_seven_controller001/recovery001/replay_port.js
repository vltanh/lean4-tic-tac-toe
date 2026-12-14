function replayH5Shared9SevenPort(u,git,baseline,ledger,expected){
"use strict";
u.ok(ledger.format==="H5-SHARED9-SEVEN-RECEIVER-EXACT-PORT-V1"&&ledger.source_outputs_read===false&&ledger.matched_tests_run===false,"Frozen pre-output ledger");
const names=["decode_log.js","check_manifest.js","check_receipts.js","stream_files.js"],files={};
u.ok(u.same(Object.keys(ledger.files).sort(),names.slice().sort()),"Exact production file set");
for(const name of names){const raw=baseline[name];u.ok(typeof raw==="string","Baseline raw file");u.checked(u.bytes(raw),ledger.files[name].before,1<<20);u.ok(git.gitBlob(raw)===ledger.files[name].before.git_blob,"Baseline git identity");files[name]=raw;}
let replacements=0;
for(const edit of ledger.edits){
 u.ok(names.includes(edit.file)&&typeof edit.from==="string"&&edit.from.length>0&&typeof edit.to==="string"&&edit.from!==edit.to&&Number.isSafeInteger(edit.count)&&edit.count>0,"Exact bounded replacement");
 const pieces=files[edit.file].split(edit.from);u.ok(pieces.length-1===edit.count,"Exact replacement cardinality "+edit.reason);files[edit.file]=pieces.join(edit.to);replacements+=edit.count;
}
u.ok(ledger.edits.length===ledger.production_groups&&replacements===ledger.production_replacements,"Exact port totals");
for(const name of names){u.checked(u.bytes(files[name]),ledger.files[name].after,1<<20);u.ok(git.gitBlob(files[name])===ledger.files[name].after.git_blob,"Final production git identity");if(expected)u.ok(files[name]===expected[name],"Final complete source bytes");u.ok(typeof eval("("+files[name]+")")==="function","Production syntax");}
return{files,result:{format:"H5-SHARED9-SEVEN-RECEIVER-PORT-REPLAY-V1",status:"PASS_EXACT_BYTE_PORT",production_files:names.length,groups:ledger.production_groups,replacements,source_outputs_read:false,matched_tests_run:false,Python_or_native_execution:false,source_completion_claimed:false}};
}