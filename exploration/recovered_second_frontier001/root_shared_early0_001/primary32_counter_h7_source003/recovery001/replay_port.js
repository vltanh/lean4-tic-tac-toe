function replayPrimary003RecoveryPort(u,git,refs){
"use strict";const v=u.parse(refs.port),eq=(a,b,m)=>u.ok(u.same(a,b),m),meta=s=>({...u.rawMeta(u.bytes(s)),git_blob:git.gitBlob(u.bytes(s))});
u.ok(v.format==="PRIMARY32-SOURCE003-BLIND-EXACT-PORT-V1","Port format");
eq(Object.keys(refs.before).sort(),Object.keys(v.before).sort(),"Exact baseline files");eq(Object.keys(refs.after).sort(),Object.keys(v.after).sort(),"Exact current files");
const r={...refs.before};for(const[k,p]of Object.entries(v.before))eq(meta(r[k]),p,"Baseline pin "+k);
for(const e of v.edits){u.ok(typeof r[e.file]==="string"&&r[e.file].split(e.before).length-1===e.count,"Exact port count "+e.file);r[e.file]=r[e.file].split(e.before).join(e.after);}
for(const[k,raw]of Object.entries(r))eq(refs.after[k],raw,"Exact port bytes "+k);
for(const[k,p]of Object.entries(v.after))eq(meta(refs.after[k]),p,"Current pin "+k);
eq(Object.keys(refs.after).filter(k=>!(k in r)).sort(),v.new_files.slice().sort(),"Only new focused repair helper");
const production=v.edits.filter(e=>v.production_files.includes(e.file));
return{format:"PRIMARY32-SOURCE003-BLIND-PORT-REPLAY-V1",exact:true,groups:v.edits.length,literal_replacements:v.edits.reduce((a,e)=>a+e.count,0),production_groups:production.length,production_literal_replacements:production.reduce((a,e)=>a+e.count,0),unchanged_production:["decode.js","stream.js"],added_focused_helper:"repair_tests.js",source003_outputs_read:false};
}