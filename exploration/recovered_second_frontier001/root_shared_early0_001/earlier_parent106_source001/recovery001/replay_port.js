function replayParent106ReceiverPort(u,git,refs){
const l=JSON.parse(refs.ledger);u.ok(l.format==="EARLIER-PARENT106-EARLY104-RECEIVER-PORT-V1"&&l.source_outputs_read===false,"Exact receiver port scope");
const names=["check_manifest.js","check_receipts.js","decode_log.js","stream_files.js"];
u.ok(u.same(Object.keys(l.files).sort(),names)&&u.same(Object.keys(refs.baselines).sort(),names)&&u.same(Object.keys(refs.outputs).sort(),names),"Four production modules");
const pin=raw=>({git_blob:git.gitBlob(raw),...u.rawMeta(u.bytes(raw))});let groups=0,replacements=0;const files={};
for(const n of names){const f=l.files[n];u.ok(u.same(pin(refs.baselines[n]),f.baseline),"Exact baseline "+n);let raw=refs.baselines[n];
for(const e of f.edits){u.ok(typeof e.from==="string"&&e.from.length>0&&typeof e.to==="string"&&Number.isSafeInteger(e.count)&&e.count>0,"Literal edit");u.ok(raw.split(e.from).length-1===e.count,"Exact occurrence count "+n);raw=raw.split(e.from).join(e.to);groups++;replacements+=e.count;}
u.ok(raw===refs.outputs[n]&&u.same(pin(raw),f.result),"Exact changed production bytes "+n);files[n]=f.result;}
u.ok(groups===54&&replacements===101&&groups===l.literal_groups&&replacements===l.literal_replacements,"54 groups/101 replacements");
return u.encoded({format:"EARLIER-PARENT106-EARLY104-RECEIVER-PORT-REPLAY-V1",PASS:true,files,literal_groups:groups,literal_replacements:replacements,source_outputs_read:false,Python_or_native_execution:false});}
