function replayPrimary004FixturePort(u,git,refs){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),p=u.parse(refs.port);let groups=0,replacements=0;
ok(p.format==="PRIMARY32-SOURCE004-SYNTHETIC-HELPER-PORT-V1","Port format");
for(const[n,v]of Object.entries(p.files)){const old=refs.old_files[v.baseline_name];eq(pin(old),v.baseline,"Old helper "+n);let raw=old;for(const e of v.edits){const count=raw.split(e.old).length-1;ok(count===e.count&&count>0,"Literal helper occurrence "+n);raw=raw.split(e.old).join(e.new);groups++;replacements+=count;}ok(raw===refs.files[n],"Whole helper "+n);eq(pin(raw),v.target,"New helper "+n);}
const old=refs.old_binding,current=refs.binding;eq(pin(old),p.synthetic_binding.baseline,"Old fake binding");eq(pin(current),p.synthetic_binding.target,"New fake binding");
const b=u.parse(old);b.authority={bytes:p.synthetic_binding.authority.bytes,sha256:p.synthetic_binding.authority.sha256};b.output=b.output.replace("source003","source004");b.source.workflow_path=b.source.workflow_path.replace("source003","source004");ok(u.encoded(b)===current,"Fake binding exact port");
ok(groups===p.groups&&replacements===p.replacements,"Port totals");
return{format:"PRIMARY32-SOURCE004-SYNTHETIC-HELPER-REPLAY-V1",exact:true,groups,replacements,files:Object.keys(p.files).length,production_executed:false,original_outputs_read:false};
}