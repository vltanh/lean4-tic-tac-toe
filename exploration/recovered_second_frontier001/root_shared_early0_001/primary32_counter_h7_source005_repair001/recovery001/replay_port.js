function replayPrimary005RepairReceiverPort(u,git,refs){
"use strict";const p=u.parse(refs.port),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});let groups=0,replacements=0;
u.ok(u.same(Object.keys(p.files).sort(),Object.keys(refs.files).sort())&&u.same(Object.keys(p.files).sort(),Object.keys(refs.old_files).sort()),"Exact four modules");
for(const[n,e]of Object.entries(p.files)){u.ok(u.same(pin(refs.old_files[n]),e.baseline),"Baseline "+n);let raw=refs.old_files[n];for(const x of e.edits){u.ok(raw.split(x.old).length-1===x.count,"Literal edit multiplicity");raw=raw.split(x.old).join(x.new);groups++;replacements+=x.count;}u.ok(raw===refs.files[n]&&u.same(pin(raw),e.target),"Entire target "+n);}
u.ok(groups===5&&replacements===7&&p.total_groups===groups&&p.total_replacements===replacements,"Exact pin-only5/7");return{format:"PRIMARY32-SOURCE005-REPAIR001-RECEIVER-PORT-RESULT-V1",files:4,groups,replacements,semantics_unchanged:true,passed:true};
}