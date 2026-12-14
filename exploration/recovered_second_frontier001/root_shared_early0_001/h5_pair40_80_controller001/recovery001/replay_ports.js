function replayH5Pair4080RecoveryPorts(u,git,refs){
"use strict";
const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
function one(base,proposed,entry){
 u.ok(u.same(pin(base),entry.baseline)&&u.same(pin(proposed),entry.proposed),"Exact port endpoints");
 let value=base;
 for(const e of entry.edits){u.ok(typeof e.before==="string"&&e.before.length>0&&typeof e.after==="string"&&Number.isSafeInteger(e.count)&&e.count>0,"Bounded literal edit");u.ok(value.split(e.before).length-1===e.count,"Exact literal multiplicity");value=value.split(e.before).join(e.after);}
 u.ok(value===proposed,"Every proposed byte reproduced");return{groups:entry.edits.length,replacements:entry.edits.reduce((n,e)=>n+e.count,0)};
}
const ledger=u.parse(refs.receiver_ledger),fixture=u.parse(refs.fixture_ledger),binding=u.parse(refs.binding_ledger),outputs={};let groups=0,replacements=0;
u.ok(ledger.baseline_receiver==="59b980a669055d25b3af6c7091fe432a73fc0ef9","Exact accepted receiver lineage");
for(const name of ["decode_log.js","check_manifest.js","stream_files.js","check_receipts.js"]){const r=one(refs.baseline[name],refs.proposed[name],ledger.files[name]);outputs[name]=pin(refs.proposed[name]);groups+=r.groups;replacements+=r.replacements;}
u.ok(groups===96&&replacements===170&&groups===ledger.groups&&replacements===ledger.replacements,"96 groups and170 production replacements");
const f=one(refs.fixture_baseline,refs.fixture_proposed,fixture),b=one(refs.binding_baseline,refs.binding_proposed,binding);
u.ok(f.groups===32&&f.replacements===47&&b.groups===7&&b.replacements===7,"Exact fixture and binding helper ports");
return{format:"H5-PAIR40-80-RECEIVER-PORT-REPLAY-V1",status:"PASS",production:{files:4,groups,replacements,outputs},fixture:{...f,output:pin(refs.fixture_proposed),packer_namespace_only:true},binding_helper:{...b,output:pin(refs.binding_proposed)},all_bytes_exact:true,source_outputs_read:false,source_or_native_execution:false};
}