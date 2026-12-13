function replayPrimary005FixturePort(u,git,refs){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),p=u.parse(refs.port);let groups=0,replacements=0;
ok(p.format==="PRIMARY32-SOURCE005-SYNTHETIC-HELPER-PORT-V1"&&p.synthetic_only===true&&p.production_changes===false,"Port format and scope");
for(const[n,v]of Object.entries(p.files)){const old=refs.old_files[v.baseline_name];eq(pin(old),v.baseline,"Old helper "+n);let raw=old;for(const e of v.edits){const count=raw.split(e.old).length-1;ok(count===e.count&&count>0,"Literal helper occurrence "+n);raw=raw.split(e.old).join(e.new);groups++;replacements+=count;}ok(raw===refs.files[n],"Whole helper "+n);eq(pin(raw),v.target,"New helper "+n);}
eq(pin(refs.binding),p.synthetic_binding.pin,"Independent synthetic binding");const b=u.parse(refs.binding);
eq(b.source,p.synthetic_binding.source,"Synthetic original IDs");eq(b.authority,p.synthetic_binding.authority,"Synthetic authority");
ok(b.format==="PRIMARY32-COUNTER-SOURCE-BINDING-V1"&&b.source_outputs_read===false&&b.output==="exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source005/runs/actions-"+b.source.run_id+"-"+b.source.run_attempt,"Synthetic namespace");
ok(groups===p.groups&&replacements===p.replacements,"Port totals");
return{format:"PRIMARY32-SOURCE005-SYNTHETIC-HELPER-REPLAY-V1",exact:true,groups,replacements,files:Object.keys(p.files).length,production_executed:false,original_outputs_read:false};
}