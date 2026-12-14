function replayExceptionalAdaptive4ReceiverPort(u,git,ledgerRaw,baseline,final){
"use strict";const L=u.parse(ledgerRaw);u.ok(L.format==="EXCEPTIONAL-H5-ADAPTIVE4-RECEIVER-PORT-V1"&&L.original_outputs_read===false,"Port scope");
const source={...baseline};for(const[name,p]of Object.entries(L.modules)){u.checked(u.bytes(source[name]),p.baseline,1<<20);u.ok(git.gitBlob(source[name])===p.baseline.git_blob,"Baseline Git bytes");}
u.ok(L.edits.length===L.edit_groups,"Bounded edit groups");let replacements=0;
for(const e of L.edits){u.ok(Object.hasOwn(source,e.file)&&e.old.length>0&&Number.isSafeInteger(e.count)&&e.count>0,"Literal edit");const a=source[e.file].split(e.old);u.ok(a.length-1===e.count,"Exact edit occurrence "+e.label);source[e.file]=a.join(e.new);replacements+=e.count;}
u.ok(replacements===L.literal_replacements,"Bounded replacement count");
for(const[name,p]of Object.entries(L.modules)){u.ok(source[name]===final[name],"Exact module replay");u.checked(u.bytes(source[name]),p.final,1<<20);u.ok(git.gitBlob(source[name])===p.final.git_blob,"Final Git bytes");}
return{format:"EXCEPTIONAL-H5-ADAPTIVE4-RECEIVER-PORT-REPLAY-V1",passed:true,edit_groups:L.edit_groups,literal_replacements:replacements,exact_modules:Object.keys(L.modules),original_outputs_read:false};
}
