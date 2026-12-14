function replayPrimary008HelperPort(u,git,portText,raws){
"use strict";const p=u.parse(portText),pin=s=>({...u.rawMeta(u.bytes(s)),git_blob:git.gitBlob(u.bytes(s))}),files=[];let groups=0,replacements=0;
for(const[name,v]of Object.entries(p.files)){let s=raws["baseline:"+name];u.ok(u.same(pin(s),v.baseline),"Helper baseline "+name);
for(const e of v.edits){const n=s.split(e.before).length-1;u.ok(n===e.count,"Helper occurrence "+name);s=s.split(e.before).join(e.after);groups++;replacements+=n;}
u.ok(s===raws[name]&&u.same(pin(s),v.current),"Helper exact bytes "+name);files.push({name,groups:v.edits.length,unchanged:v.edits.length===0});}
u.ok(groups===p.groups&&replacements===p.replacements,"Helper port totals");
return{format:"PRIMARY32-SOURCE008-HELPER-PORT-REPLAY-V1",passed:true,groups,replacements,files,synthetic_only:true,original_source_outputs_read:false};
}
