function checkAdaptiveH7ExactPort(u,git,port,before,after,components){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),names=Object.keys(port.files).sort();
eq(Object.keys(before).sort(),names,"exact baseline modules");eq(Object.keys(after).sort(),names,"exact result modules");eq(Object.keys(port.baseline).sort(),names,"exact baseline pins");
let replacements=0;const text={...before};
for(const n of names)for(const[raw,pin]of[[before[n],port.baseline[n]],[after[n],port.files[n]]]){u.checked(u.bytes(raw),pin,1<<20);eq(git.gitBlob(raw),pin.git_blob,"exact module Git");}
for(const e of port.edits){ok(names.includes(e.file)&&typeof e.before==="string"&&e.before.length>0&&typeof e.after==="string"&&Number.isSafeInteger(e.occurrences)&&e.occurrences>0,"exact edit group");eq(text[e.file].split(e.before).length-1,e.occurrences,"exact literal occurrence count");text[e.file]=text[e.file].split(e.before).join(e.after);replacements+=e.occurrences;}
for(const n of names)eq(text[n],after[n],"every output byte derived");
const embedded=port.embedded_helpers||port.embedded_derivations||{},used=port.embedded_helpers?Object.keys(embedded):["derive_data.js","derive_obligations.js"].filter(n=>embedded[n]),container=port.embedded_helpers?"check_receipts.js":"fixture_tools.js";
for(const n of used){u.checked(u.bytes(components[n]),embedded[n],1<<20);eq(git.gitBlob(components[n]),embedded[n].git_blob,"embedded component Git");eq(after[container].split(components[n]).length-1,1,"one exact embedded helper");}
return{format:"ADAPTIVE-H7-EXACT-PORT-REPLAY-V1",passed:true,groups:port.edits.length,replacements,files:port.files,embedded_helpers_checked:used.sort(),source_or_native_execution:false,original_outputs_read:false};
}