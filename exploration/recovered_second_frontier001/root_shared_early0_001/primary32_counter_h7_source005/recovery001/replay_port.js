function replayPrimary005ReceiverPort(u,git,refs){
"use strict";
const p=u.parse(refs.port),checked=[];
u.ok(p.edit_groups===52&&p.literal_replacements===63,"Exact production port size");
for(const [name,pin]of Object.entries(p.baseline)){
 const raw=refs.old_files[name];u.ok(typeof raw==="string"&&git.gitBlob(u.bytes(raw))===pin.git_blob&&u.same(u.rawMeta(u.bytes(raw)),{bytes:pin.bytes,sha256:pin.sha256}),"Exact baseline "+name);
 let current=raw;for(const e of p.edits.filter(x=>x.file===name)){u.ok(current.split(e.before).length-1===e.count,"Exact edit occurrence "+e.label);current=current.split(e.before).join(e.after);}
 const target=refs.files[name],q=p.final[name];u.ok(current===target&&git.gitBlob(u.bytes(target))===q.git_blob&&u.same(u.rawMeta(u.bytes(target)),{bytes:q.bytes,sha256:q.sha256}),"Exact final "+name);checked.push(name);
}
return{format:"PRIMARY32-SOURCE005-RECEIVER-PORT-REPLAY-V1",files:checked.sort(),groups:p.edit_groups,literal_replacements:p.literal_replacements,all_exact:true,source_outputs_read:false};
}
