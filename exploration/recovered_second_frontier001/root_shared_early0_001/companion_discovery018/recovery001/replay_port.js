function replayCompanion018ReceiverPort(u,g,ledgerText,baselines,current){
"use strict";const L=u.parse(ledgerText),names=["actual_binding_tests.js","check_candidates.js","decode.js","synthetic_binding.json","synthetic_fixture.js","synthetic_framing.js","synthetic_tests.js"];
u.ok(L.format==="COMPANION-DISCOVERY018-EXACT-RECEIVER-PORT-V1"&&L.original018_outputs_read===false&&L.source_completion_accepted===false,"Port ledger scope");
for(const files of[baselines,current,L.baselines,L.current])u.ok(u.object(files)&&u.same(Object.keys(files).sort(),names),"Exact port file set");
const output={};
for(const n of names){for(const[raw,pin]of[[baselines[n],L.baselines[n]],[current[n],L.current[n]]]){u.ok(typeof raw==="string","Raw port input");u.checked(u.bytes(raw),pin,65536);u.ok(g.gitBlob(u.bytes(raw))===pin.git_blob,"Port Git identity "+n);}output[n]=baselines[n];}
u.ok(Array.isArray(L.edits)&&L.edits.length<=100,"Bounded exact edits");
for(const e of L.edits){u.ok(names.includes(e.file)&&typeof e.old==="string"&&e.old.length>0&&typeof e.new==="string"&&e.new!==e.old&&Number.isInteger(e.occurrences)&&e.occurrences>0,"Port edit shape");const count=output[e.file].split(e.old).length-1;u.ok(count===e.occurrences,"Exact edit occurrence "+e.file);output[e.file]=output[e.file].split(e.old).join(e.new);}
for(const n of names){u.ok(output[n]===current[n],"Exact reconstructed receiver "+n);if(n.endsWith(".js"))u.ok(typeof eval("("+current[n]+")")==="function","Receiver syntax");else u.parse(current[n]);}
return{format:"COMPANION-DISCOVERY018-EXACT-RECEIVER-PORT-RESULT-V1",passed:true,files:names.length,edits:L.edits.length,all_original_017_bytes_pinned:true,all_018_bytes_reconstructed:true,original018_outputs_read:false,source_completion_accepted:false};
}