function replayCompanion015RecoveryDelta(raws,ledgerRaw,u){
"use strict";
u.ok(typeof ledgerRaw==="string"&&u.bytes(ledgerRaw).length<=1048576,"Delta ledger bound");
const L=u.parse(ledgerRaw),names=["decode.js","consume.js","synthetic_fixture.js","test_receiver.js"];
u.ok(L.format==="COMPANION-DISCOVERY015-RECOVERY-EXACT-EDITS-V1"&&Array.isArray(L.edits),"Exact delta schema");
u.ok(u.same(Object.keys(L.baselines).sort(),names.slice().sort())&&u.same(Object.keys(L.current).sort(),names.slice().sort()),"Exact four sources");
const current={};for(const name of names){u.ok(typeof raws[name]==="string","Baseline text");u.checked(u.bytes(raws[name]),L.baselines[name],65536);current[name]=raws[name];}
for(const e of L.edits){u.ok(names.includes(e.file)&&typeof e.old==="string"&&e.old.length>0&&typeof e.new==="string"&&Number.isInteger(e.occurrences)&&e.occurrences>0,"Literal edit");u.ok(current[e.file].split(e.old).length-1===e.occurrences,"Exact old occurrence count");current[e.file]=current[e.file].split(e.old).join(e.new);}
for(const name of names)u.checked(u.bytes(current[name]),L.current[name],65536);
return{format:"COMPANION-DISCOVERY015-RECOVERY-DELTA-REPLAY-V1",files:names.length,edits:L.edits.length,all_exact:true,producer_outputs_read:false,current:L.current};
}
