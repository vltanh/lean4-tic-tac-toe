function replayDiscovery026ReceiverPort(u,git,ledgerText,baselines,current){
const ledger=u.parse(ledgerText),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),same=(a,b,m)=>u.ok(u.same(a,b),m);
same(Object.keys(baselines).sort(),["consume.js","decode.js"],"Exact2 baseline files");same(Object.keys(current).sort(),Object.keys(baselines).sort(),"Exact2 current files");
const out={...baselines};for(const[n,p]of Object.entries(ledger.baseline))same(pin(baselines[n]),p,"Baseline raw identity");
let count=0;for(const e of ledger.edits){if(e.kind==="regex"){const re=new RegExp(e.pattern,e.flags);u.ok((out[e.file].match(re)||[]).length===e.count,"Exact regex count");out[e.file]=out[e.file].replace(re,e.new);}else{u.ok(out[e.file].split(e.old).length-1===e.count,"Exact literal count");out[e.file]=out[e.file].split(e.old).join(e.new);}count+=e.count;}
for(const[n,s]of Object.entries(out)){same(s,current[n],"Exact resulting bytes");same(pin(s),ledger.current[n],"Exact resulting pin");}
u.ok(ledger.groups===ledger.edits.length&&ledger.replacements===count,"All groups accounted");return{format:"COMPANION-DISCOVERY026-RECEIVER-PORT-REPLAY-V1",status:"PASS_EXACT_PORT",files:2,groups:ledger.groups,replacements:count,candidate_only:true,complete_source:false,source_outputs_read:false};
}