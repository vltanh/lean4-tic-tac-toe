function replayPrimary005Repair002ReceiverPort(u,git,refs){
"use strict";
const p=u.parse(refs.port),counts={production:{groups:0,replacements:0},helper:{groups:0,replacements:0}};
u.ok(p.format==="PRIMARY32-REPAIR002-RECEIVER-EXACT-PORT-V1","Fixed exact port format");
function check(raw,w,label){const b=u.bytes(raw);u.ok(git.gitBlob(b)===w.git_blob&&u.same(u.rawMeta(b),{bytes:w.bytes,sha256:w.sha256}),label);}
for(const e of p.files){let s=refs.old_files[e.name];check(s,e.baseline,"Baseline "+e.name);for(const x of e.changes){u.ok(x.before!==x.after&&s.split(x.before).length-1===x.count,"Exact occurrence "+e.name);s=s.split(x.before).join(x.after);counts[e.kind].groups++;counts[e.kind].replacements+=x.count;}u.ok(s===refs.files[e.name],"Exact output "+e.name);check(s,e.output,"Output "+e.name);}
u.ok(u.same(counts,{production:{groups:5,replacements:7},helper:{groups:4,replacements:5}}),"Fixed port totals");
return{format:"PRIMARY32-REPAIR002-RECEIVER-PORT-REPLAY-V1",files:p.files.length,production:counts.production,helpers:counts.helper,all_exact:true,original_outputs_read:false};
}