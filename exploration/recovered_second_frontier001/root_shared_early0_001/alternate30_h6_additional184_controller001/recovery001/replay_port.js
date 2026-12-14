function replayH6184RecoveryPort(u,git,ledger,baseline,current){
const p=u.parse(ledger),eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=s=>({...u.rawMeta(u.bytes(s)),git_blob:git.gitBlob(u.bytes(s))});let groups=0,replacements=0;
eq(Object.keys(baseline).sort(),Object.keys(p.files).sort(),"Exact baseline set");eq(Object.keys(current).sort(),Object.keys(p.files).sort(),"Exact current set");
for(const[name,f]of Object.entries(p.files)){eq(pin(baseline[name]),f.baseline,"Exact baseline "+name);eq(pin(current[name]),f.current,"Exact current "+name);let raw=baseline[name];
for(const e of f.edits){u.ok(e.before!==e.after&&raw.split(e.before).length-1===e.count,"Exact edit count "+name);raw=raw.split(e.before).join(e.after);groups++;replacements+=e.count;}u.ok(raw===current[name],"Exact transformed bytes "+name);}
eq(groups,p.groups,"Exact groups");eq(replacements,p.replacements,"Exact replacement count");
return{format:"O30-H6-184-RECEIVER-PORT-REPLAY-V1",files:Object.keys(p.files).length,groups,replacements,production_groups:p.production_groups,production_replacements:p.production_replacements,all_bytes_exact:true,original_outputs_read:false};}