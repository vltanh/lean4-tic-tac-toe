function replayPrimary025UnionPort(u,baseline,ledgerRaw,expected){
"use strict";
const L=u.parse(ledgerRaw);u.checked(u.bytes(baseline),L.baseline,1<<20);u.checked(u.bytes(expected),L.result,1<<20);
u.ok(L.format==="PRIMARY025-UNION-EXACT-PORT-V1","Ledger identity");let s=baseline,n=0;
for(const e of L.edits){
 if(e.regex!==undefined){u.ok(e.regex.startsWith(String.fromCharCode(92)+"b")&&e.regex.endsWith(String.fromCharCode(92)+"b")&&/^[0-9]+$/.test(e.regex.slice(2,-2)),"Bounded numeric regex only");const rx=new RegExp(e.regex,"g"),hits=[...s.matchAll(rx)];u.ok(hits.length===e.occurrences&&hits.length>0,"Exact numeric edit count");s=s.replace(rx,()=>e.after);n+=hits.length;}
 else{u.ok(typeof e.before==="string"&&e.before.length>0&&typeof e.after==="string","Literal edit shape");const hits=s.split(e.before).length-1;u.ok(hits===e.occurrences&&hits>0,"Exact literal edit count");s=s.split(e.before).join(e.after);n+=hits;}
}
u.ok(s===expected&&L.groups===L.edits.length&&L.replacements===n,"Exact source transformation");
return {format:"PRIMARY025-UNION-PORT-REPLAY-V1",status:"PASS",groups:L.groups,replacements:n,baseline:u.rawMeta(u.bytes(baseline)),result:u.rawMeta(u.bytes(expected)),local_matching_timing_checks_retained:true,Python_native_public_or_Lean_execution:false};
}
