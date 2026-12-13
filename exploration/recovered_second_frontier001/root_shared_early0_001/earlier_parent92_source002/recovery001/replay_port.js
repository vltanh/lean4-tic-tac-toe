function replayParent92Source002RecoveryPort(u,git,refs){
"use strict";const eq=(x,y,m)=>u.ok(u.same(x,y),m),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),l=u.parse(refs.port);let groups=0,replacements=0;
u.ok(l.format==="EARLIER-PARENT92-SOURCE002-RECEIVER-PORT-V1"&&l.groups===6&&l.replacements===8,"Fixed port scope");
for(const[n,p]of Object.entries(l.files)){eq(pin(refs.baseline[n]),p.baseline,"Baseline module "+n);eq(pin(refs.current[n]),p.target,"Current module "+n);let raw=refs.baseline[n];for(const e of p.edits){const count=raw.split(e.from).length-1;u.ok(count===e.count&&count>0,"Exact literal "+n);raw=raw.split(e.from).join(e.to);groups++;replacements+=count;}u.ok(raw===refs.current[n],"Complete byte replay "+n);}
for(const[n,p]of Object.entries(l.unchanged_helpers))eq(pin(refs.helpers[n]),p,"Byte-identical helper "+n);
eq(pin(refs.old_binding),l.synthetic_binding.baseline,"Old synthetic metadata");eq(pin(refs.binding),l.synthetic_binding.target,"New synthetic metadata");
const b=u.parse(refs.old_binding),v=l.synthetic_binding.fields;b.authority=v.authority;b.output=v.output;b.source=v.source;u.ok(u.encoded(b)===refs.binding,"Exact synthetic metadata transform");
u.ok(groups===6&&replacements===8&&l.scope_unchanged===true&&l.receipt_shape_unchanged===true,"No scope/receipt change");
return u.encoded({format:"EARLIER-PARENT92-SOURCE002-RECEIVER-REPLAY-V1",groups,replacements,production_files:4,unchanged_helpers:3,exact:true,original_source002_outputs_read:false,Python_or_native_execution:false});
}