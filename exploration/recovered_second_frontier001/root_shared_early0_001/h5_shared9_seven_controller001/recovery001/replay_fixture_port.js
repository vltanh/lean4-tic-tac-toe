function replayH5Shared9SevenFixturePort(u,git,before,ledger,after,gzip){
"use strict";
u.ok(ledger.format==="H5-SHARED9-SEVEN-FIXTURE-EXACT-PORT-V1"&&ledger.synthetic_only===true&&ledger.source_outputs_read===false&&ledger.production_files_unchanged===true,"Frozen helper port scope");
u.checked(u.bytes(before),ledger.baseline_fixture,1<<20);u.ok(git.gitBlob(before)===ledger.baseline_fixture.git_blob,"Baseline fixture git");
u.checked(u.bytes(gzip),ledger.gzip_helper,1<<20);u.ok(git.gitBlob(gzip)===ledger.gzip_helper.git_blob,"Pinned synthetic compressor git");
let result=before,replacements=0;
for(const edit of ledger.edits){u.ok(edit.file==="synthetic_fixture.js"&&edit.from!==edit.to&&edit.count>0,"Substantive helper replacement");const parts=result.split(edit.from);u.ok(parts.length-1===edit.count,"Exact helper replacement count "+edit.reason);result=parts.join(edit.to);replacements+=edit.count;}
u.ok(result===after,"Exact complete helper bytes");u.checked(u.bytes(result),ledger.after,1<<20);u.ok(git.gitBlob(result)===ledger.after.git_blob,"Final helper git");
u.ok(ledger.groups===ledger.edits.length&&ledger.replacements===replacements,"Helper port totals");
return{format:"H5-SHARED9-SEVEN-FIXTURE-PORT-REPLAY-V1",status:"PASS_EXACT_BYTE_PORT",groups:ledger.groups,replacements,production_files_unchanged:true,source_outputs_read:false,synthetic_metadata_only:true,Python_or_native_execution:false};
}