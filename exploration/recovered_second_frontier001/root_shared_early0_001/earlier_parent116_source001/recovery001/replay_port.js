function replayParent116ReceiverPort(u,git,refs){
"use strict";
const l=u.parse(refs.ledger),names=["check_manifest.js","check_receipts.js","decode_log.js","stream_files.js"],eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=raw=>({git_blob:git.gitBlob(u.bytes(raw)),...u.rawMeta(u.bytes(raw))});
u.ok(l.format==="EARLIER-PARENT116-EARLY104-RECOVERY-PORT-V1"&&l.source_outputs_read===false&&l.production_only===true,"Exact receiver port scope");
eq(Object.keys(l.baseline).sort(),names,"Four baseline pins");eq(Object.keys(l.current).sort(),names,"Four current pins");eq(Object.keys(refs.baselines).sort(),names,"Four raw baselines");eq(Object.keys(refs.outputs).sort(),names,"Four raw outputs");
let groups=0,replacements=0;const files={};
for(const n of names){eq(pin(refs.baselines[n]),l.baseline[n],"Exact baseline "+n);let raw=refs.baselines[n];
for(const e of l.edits.filter(e=>e.file===n)){u.ok(typeof e.from==="string"&&e.from.length>0&&typeof e.to==="string"&&Number.isSafeInteger(e.count)&&e.count>0,"Literal edit");u.ok(raw.split(e.from).length-1===e.count,"Exact occurrence count "+n);raw=raw.split(e.from).join(e.to);groups++;replacements+=e.count;}
u.ok(raw===refs.outputs[n],"Exact output bytes "+n);eq(pin(raw),l.current[n],"Exact output pin "+n);files[n]=l.current[n];}
u.ok(groups===30&&replacements===73&&groups===l.groups&&replacements===l.replacements&&l.edits.length===groups,"30 groups/73 replacements");
return u.encoded({format:"EARLIER-PARENT116-EARLY104-RECEIVER-PORT-REPLAY-V1",PASS:true,files,literal_groups:groups,literal_replacements:replacements,source_outputs_read:false,Python_or_native_execution:false});
}
