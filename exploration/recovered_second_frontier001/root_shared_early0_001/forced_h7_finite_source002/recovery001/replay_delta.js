function replayForcedH7Finite002Receiver(old,current,u){
"use strict";
const ledger=u.parse(current["from001_edits.json"]),names=["decode_log.js","check_manifest.js","stream_files.js","derive_obligations.js","fixture_tools.js","tests.js"],work={};
u.ok(ledger.format==="FORCED-H7-FINITE002-RECEIVER-EDITS-V1"&&ledger.edits.length===52,"Exact52 receiver edits");
const oldrefs=u.parse(old["references.json"]);
for(const name of [...names,"check_receipts.js"]){u.checked(u.bytes(old[name]),oldrefs.modules[name],1<<20);}
for(const name of names)work[name]=old[name];
const cut=old["check_receipts.js"].indexOf("\nfunction deriveForcedH7FiniteData(");u.ok(cut>0,"Old helper boundary");
work["check_receipts.js:top"]=old["check_receipts.js"].slice(0,cut);
for(const e of ledger.edits){
 u.ok(Object.hasOwn(work,e.file),"Known edited file");let raw=work[e.file];
 if(e.regex){u.ok(e.regex==="\\b"+e.before+"\\b"&&/^[0-9]+$/.test(e.before),"Exact numeric token edit");const re=new RegExp(e.regex,"g");u.ok([...raw.matchAll(re)].length===e.count,"Numeric occurrence count");raw=raw.replace(re,e.after);}
 else{u.ok(raw.split(e.before).length-1===e.count,"Literal occurrence count");raw=raw.split(e.before).join(e.after);}
 work[e.file]=raw;
}
u.checked(u.bytes(current["derive_data.js"]),{bytes:4355,sha256:"27093ffc2bce9b78021fc4b9b8eddbd162e618e749336a4614b384ae985bf5e5"},1<<20);
u.checked(u.bytes(current["build_candidates.js"]),{bytes:4680,sha256:"56de51f2f81372a7d84898a730d0cb88d6ff2287cb8d1abc509a4b587701cbc5"},1<<20);
const recipe=ledger.receipt_reconstruction;
u.ok(recipe.initial_separator==="\n\n"&&recipe.separator==="\n"&&recipe.closing==="\n}","Literal LF separators");
u.ok(u.same(recipe.append,["derive_data.js","derive_obligations.js","build_candidates.js"]),"Exact embedded helper order");
work["check_receipts.js"]=work["check_receipts.js:top"]+recipe.initial_separator+recipe.append.map(n=>current[n]).join(recipe.separator)+recipe.closing;
delete work["check_receipts.js:top"];
const files=[];
for(const[name,raw]of Object.entries(work)){u.ok(raw===current[name],"Exact receiver reconstruction "+name);files.push({name,before:u.rawMeta(u.bytes(old[name])),after:u.rawMeta(u.bytes(raw))});}
u.ok(current["decode_log.js"]===old["decode_log.js"]&&current["stream_files.js"]===old["stream_files.js"],"Transport unchanged");
return{format:"FORCED-H7-FINITE002-RECEIVER-DELTA-REPLAY-V1",exact_edits:52,exact_files:7,files,embedded_helpers_checked:true,decoder_stream_unchanged:true,original_producer_outputs_read:false,python_native_executed:false};
}
