function replayForcedFourReceiverPort(u,git,refs){
"use strict";const ledger=u.parse(refs.ledger),eq=(a,b,m)=>u.ok(u.same(a,b),m);let operations=0;const results=[];
u.ok(ledger.format==="FORCED-H7-FINITE003-RECEIVER-EXACT-PORT-V1"&&ledger.edit_operations===78,"Frozen port");
eq(Object.keys(ledger.files).sort(),["check_manifest.js","check_receipts.js","decode_log.js","derive_data.js","derive_obligations.js","fixture_tools.js","stream_files.js","tests.js"],"Eight baseline modules");
for(const[name,record]of Object.entries(ledger.files)){
 let raw=refs.baselines[name];const current=refs.current[name];
 for(const[p,text]of [[record.baseline,raw],[record.current,current]]){eq(u.rawMeta(u.bytes(text)),{bytes:p.bytes,sha256:p.sha256},"Exact raw "+name);u.ok(git.gitBlob(u.bytes(text))===p.git_blob,"Exact Git "+name);}
 for(const e of record.edits){u.ok(typeof e.old==="string"&&e.old.length>0&&typeof e.new==="string"&&Number.isSafeInteger(e.count)&&e.count>0,"Literal edit shape");u.ok(raw.split(e.old).length-1===e.count,"Literal occurrence count "+name);raw=raw.split(e.old).join(e.new);operations++;}
 eq(raw,current,"Exact port replay "+name);results.push({file:name,edits:record.edits.length,byte_identical_replay:true});
}
u.ok(operations===78,"Exact edit total");
const helper=refs.reconstruct;eq(u.rawMeta(u.bytes(helper)),{bytes:ledger.new_provenance_helper.bytes,sha256:ledger.new_provenance_helper.sha256},"Provenance helper pin");u.ok(git.gitBlob(u.bytes(helper))===ledger.new_provenance_helper.git_blob,"Provenance helper Git");
for(const text of [refs.current["derive_data.js"],refs.current["derive_obligations.js"],helper])u.ok(refs.current["check_receipts.js"].includes(text),"Exact embedded standalone helper");
return{format:"FORCED-H7-FINITE003-RECEIVER-PORT-REPLAY-V1",files:results,edit_operations:operations,new_provenance_helper_exact:true,all_embedded_helpers_exact:true,codec_and_streaming_hash_helpers_unchanged:true,original_producer_outputs_read:false,source_execution_claimed:false};
}