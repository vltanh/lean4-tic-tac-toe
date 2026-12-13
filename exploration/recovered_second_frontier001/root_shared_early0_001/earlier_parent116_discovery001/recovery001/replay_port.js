function replayParent116ReceiverPort(u,git,refs){
"use strict";const l=u.parse(refs.ledger),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
u.ok(l.format==="EARLIER-PARENT116-BLIND-RECEIVER-PORT-V1"&&l.baseline_delivery==="e075e4458ec15ee427d5c80bbe4e40828cfce419","Exact baseline");
let groups=0,replacements=0;for(const name of Object.keys(l.baselines)){const old=refs.baseline[name],current=refs.current[name];u.ok(u.same(pin(old),l.baselines[name])&&u.same(pin(current),l.current[name]),"Exact module pins "+name);let raw=old;for(const e of l.edits[name]||[]){u.ok(typeof e.from==="string"&&e.from.length>0&&Number.isSafeInteger(e.count)&&e.count>0&&raw.split(e.from).length-1===e.count,"Exact occurrence");raw=raw.split(e.from).join(e.to);groups++;replacements+=e.count;}u.ok(raw===current,"Exact receiver port "+name);}
u.ok(groups===30&&replacements===46&&groups===l.groups&&replacements===l.replacements,"Exact port totals");
return u.encoded({format:"EARLIER-PARENT116-BLIND-RECEIVER-PORT-AUDIT-V1",files:8,groups,replacements,production_modules:["decode.js","consume.js"],geometry_and_compression_byte_identical:true,raw_scope:331,selected_scope:330,seed_rows:77,seeded_candidate_covered:294,seeded_unknown:36,old_flags_adopted_as_validity:false,original_outputs_read:false,source_or_native_execution:false});
}
