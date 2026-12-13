function replayH5Pair3757ReceiverPort(u,ledger,base,current,fixturePort,oldFixture,newFixture){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m),rows=[];let groups=0,replacements=0;
u.ok(ledger.format==="H5-PAIR37-57-RECOVERY-PORT-V1","Exact receiver port format");
eq(Object.keys(base).sort(),Object.keys(ledger.edits).sort(),"Exact six baseline files");
eq(Object.keys(current).sort(),Object.keys(ledger.edits).sort(),"Exact six current files");
for(const name of Object.keys(ledger.edits).sort()){
 u.checked(u.bytes(base[name]),ledger.baseline_pins[name],1048576);let raw=base[name],fileReplacements=0;
 for(const edit of ledger.edits[name]){u.ok(typeof edit.before==="string"&&edit.before.length>0&&typeof edit.after==="string"&&Number.isSafeInteger(edit.count)&&edit.count>0,"Bounded literal edit");const n=raw.split(edit.before).length-1;u.ok(n===edit.count,"Exact replacement count "+name);raw=raw.split(edit.before).join(edit.after);groups++;replacements+=n;fileReplacements+=n;}
 u.ok(raw===current[name],"Exact replayed current bytes "+name);u.checked(u.bytes(raw),ledger.current_pins[name],1048576);
 rows.push({file:name,groups:ledger.edits[name].length,replacements:fileReplacements,pin:u.rawMeta(u.bytes(raw))});
}
eq([groups,replacements],[92,134],"Exact six-file port size");eq([ledger.groups,ledger.replacements],[groups,replacements],"Ledger totals");
u.ok(fixturePort.format==="H5-PAIR37-57-SYNTHETIC-FIXTURE-PORT-V1","Exact fixture port format");
u.checked(u.bytes(oldFixture),fixturePort.old,1048576);let f=oldFixture,fg=0,fr=0;
for(const edit of fixturePort.edits){const n=f.split(edit.before).length-1;u.ok(n===edit.count&&n>0,"Exact fixture edit");f=f.split(edit.before).join(edit.after);fg++;fr+=n;}
u.ok(f===newFixture,"Exact fixture bytes");u.checked(u.bytes(f),fixturePort.new,1048576);eq([fg,fr],[16,29],"Fixture port size");
return{format:"H5-PAIR37-57-RECEIVER-PORT-REPLAY-V1",pass:true,files:rows,groups,replacements,production_groups:73,production_replacements:111,fixture_groups:fg,fixture_replacements:fr,fixture:u.rawMeta(u.bytes(f)),original_source_outputs_read:false,source_or_native_execution:false};
}
