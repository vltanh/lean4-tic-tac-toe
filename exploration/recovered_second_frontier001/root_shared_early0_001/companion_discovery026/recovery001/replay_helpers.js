function replayDiscovery026Helpers(u,git,ledgerText,baselines,current){
const d=u.parse(ledgerText),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),eq=(a,b,m)=>u.ok(u.same(a,b),m);
eq(Object.keys(baselines).sort(),Object.keys(d.baseline).sort(),"Exact baseline helper roster");eq(Object.keys(current).sort(),Object.keys(d.current).sort(),"Exact current helper roster");
const out={...baselines};for(const[n,p]of Object.entries(d.baseline))eq(pin(out[n]),p,"Baseline helper identity");
let count=0;for(const e of d.edits){u.ok(out[e.file].split(e.old).length-1===e.count,"Exact helper occurrence");out[e.file]=out[e.file].split(e.old).join(e.new);count+=e.count;}
for(const[n,s]of Object.entries(out)){eq(s,current[n],"Exact helper output");eq(pin(s),d.current[n],"Exact helper output pin");}
u.ok(count===d.replacements&&d.groups===d.edits.length,"Exact helper group totals");return{format:"COMPANION-DISCOVERY026-HELPER-PORT-REPLAY-V1",status:"PASS_EXACT_HELPER_PORT",files:3,groups:d.groups,replacements:count,synthetic_only:true,source_outputs_read:false};
}