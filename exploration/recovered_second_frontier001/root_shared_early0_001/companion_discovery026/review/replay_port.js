function replayPrimary026Port(u, refs){
 const l=u.parse(refs.ledger),files={"worker.py":refs.oldWorker,"driver.py":refs.oldDriver,"workflow.yml":refs.oldWorkflow};
 u.ok(l.groups===46&&l.edits.length===46&&l.replacements===63,"port totals");
 let n=0;for(const e of l.edits){const count=files[e.file].split(e.before).length-1;u.ok(count===e.count,"port occurrence "+e.reason);files[e.file]=files[e.file].split(e.before).join(e.after);n+=count;}
 u.ok(n===63&&files["worker.py"]===refs.worker&&files["driver.py"]===refs.driver&&files["workflow.yml"]===refs.workflow,"complete exact replay");
 return {format:"PRIMARY026-EXACT-PORT-REPLAY-V1",pass:true,candidate_only:true,complete_source:false,groups:46,replacements:n,
   production_files:Object.fromEntries(Object.entries(files).map(([k,raw])=>[k,u.rawMeta(u.bytes(raw))]))};
}
