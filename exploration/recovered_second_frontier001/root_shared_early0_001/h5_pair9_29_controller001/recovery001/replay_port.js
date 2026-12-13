function replayH5Pair9_29ReceiverPort(u,git,ledger,base,current,fixturePort,oldFixture,newFixture){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),work={};
eq(Object.keys(ledger.baseline).sort(),Object.keys(ledger.current).sort(),"Same six port files");
for(const[n,p]of Object.entries(ledger.baseline)){eq(pin(base[n]),p,"Exact baseline "+n);work[n]=base[n];}
let replacements=0,productionGroups=0,productionReplacements=0;
for(const e of ledger.edits){u.ok(Object.hasOwn(work,e.file)&&e.from!==e.to&&e.from.length>0,"Bounded literal edit");eq(work[e.file].split(e.from).length-1,e.count,"Exact literal multiplicity "+e.file);work[e.file]=work[e.file].split(e.from).join(e.to);replacements+=e.count;if(["decode_log.js","check_manifest.js","stream_files.js","check_receipts.js"].includes(e.file)){productionGroups++;productionReplacements+=e.count;}}
for(const[n,p]of Object.entries(ledger.current)){eq(work[n],current[n],"Exact output "+n);eq(pin(current[n]),p,"Exact output pin "+n);}
eq([ledger.edits.length,replacements,productionGroups,productionReplacements],[89,138,68,113],"Exact scoped receiver port");
eq(pin(oldFixture),fixturePort.old,"Exact old fixture");eq(pin(newFixture),fixturePort.new,"Exact new fixture");let f=oldFixture,k=0;
for(const e of fixturePort.edits){eq(f.split(e.before).length-1,e.count,"Fixture literal multiplicity");f=f.split(e.before).join(e.after);k+=e.count;}
eq(f,newFixture,"Exact fixture port");eq([fixturePort.edits.length,k],[15,27],"Exact fixture port scope");
return{format:"H5-PAIR9-29-RECEIVER-PORT-REPLAY-V1",files:6,groups:89,replacements:138,production_groups:68,production_replacements:113,fixture_groups:15,fixture_replacements:27,all_exact:true,current:ledger.current,source_outputs_read:false,Python_or_native_execution:false};
}