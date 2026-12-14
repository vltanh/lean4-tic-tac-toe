function replayH53090Pair2ReceiverPort(u,git,ledgerText,baselines,current){
"use strict";
const l=u.parse(ledgerText),ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),names=Object.keys(l.files).sort();
eq(Object.keys(baselines).sort(),names,"Exact baseline file set");eq(Object.keys(current).sort(),names,"Exact output file set");
const state={...baselines};let replacements=0;
for(const n of names){const p=l.files[n].baseline;u.checked(u.bytes(state[n]),p,1<<20);ok(git.gitBlob(u.bytes(state[n]))===p.git_blob,"Baseline Git "+n);}
for(const g of l.edits){
 ok(Object.hasOwn(state,g.file)&&Number.isSafeInteger(g.count)&&g.count>0&&typeof g.to==="string","Exact port group");
 let count;
 if(g.kind==="regex"){ok(/^\\b[0-9]+\\b$/.test(g.pattern),"Only exact numeric token ports");const re=new RegExp(g.pattern,"g");count=(state[g.file].match(re)||[]).length;ok(count===g.count,"Exact regex occurrence count");state[g.file]=state[g.file].replace(re,g.to);}
 else{ok(typeof g.from==="string"&&g.from.length>0,"Literal port group");count=state[g.file].split(g.from).length-1;ok(count===g.count,"Exact literal occurrence count");state[g.file]=state[g.file].split(g.from).join(g.to);}
 replacements+=count;
}
for(const n of names){eq(state[n],current[n],"Exact reconstructed source "+n);const p=l.files[n].output;u.checked(u.bytes(state[n]),p,1<<20);ok(git.gitBlob(u.bytes(state[n]))===p.git_blob,"Output Git "+n);}
return{format:"H5-30-90-PAIR2-RECEIVER-PORT-REPLAY-V1",files:names.length,groups:l.edits.length,replacements,all_exact:true,source_outputs_read:false,source_completion_claimed:false};
}