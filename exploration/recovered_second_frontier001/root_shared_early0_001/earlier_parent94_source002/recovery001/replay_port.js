function replayParent94Source002Receiver(u,git,refs){
const eq=(a,b,m)=>u.ok(u.same(a,b),m),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),l=u.parse(refs.ledger);let groups=0,replacements=0;
u.ok(l.format==="EARLIER-PARENT94-SOURCE002-RECEIVER-PORT-V1"&&l.groups===6&&l.replacements===8,"Exact pin-only port");
eq(Object.keys(refs.baseline).sort(),Object.keys(l.baseline).sort(),"Exact baseline modules");eq(Object.keys(refs.current).sort(),Object.keys(l.current).sort(),"Exact current modules");
for(const name of Object.keys(l.current)){let raw=refs.baseline[name];eq(pin(raw),l.baseline[name],"Baseline "+name);
for(const e of l.edits.filter(e=>e.file===name)){u.ok(e.from.length>0&&raw.split(e.from).length===e.count+1,"Exact replacement "+name);raw=raw.split(e.from).join(e.to);groups++;replacements+=e.count;}
u.ok(raw===refs.current[name],"Exact final module "+name);eq(pin(raw),l.current[name],"Current "+name);}
u.ok(groups===6&&replacements===8,"Full port census");return{format:"EARLIER-PARENT94-SOURCE002-RECEIVER-PORT-REPLAY-V1",groups,replacements,all_exact:true,semantic_changes:false,production:l.current};
}