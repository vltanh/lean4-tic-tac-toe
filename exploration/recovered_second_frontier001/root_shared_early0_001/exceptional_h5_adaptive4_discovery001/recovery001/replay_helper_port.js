function replayExceptionalAdaptive4Helpers(u,git,ledgerRaw,baseline,final){
"use strict";const L=u.parse(ledgerRaw);u.ok(L.format==="EXCEPTIONAL-H5-ADAPTIVE4-HELPER-PORT-V1"&&L.synthetic_only===true,"Helper ledger scope");
let groups=0,replacements=0;const pin=s=>({...u.rawMeta(u.bytes(s)),git_blob:git.gitBlob(u.bytes(s))});
for(const f of L.files){u.ok(u.same(pin(baseline[f.name]),f.baseline)&&u.same(pin(final[f.name]),f.final),"Exact helper pins "+f.name);let raw=baseline[f.name];for(const e of f.edits){u.ok(raw.split(e.before).length-1===e.occurrences,"Exact helper occurrence");raw=raw.split(e.before).join(e.after);groups++;replacements+=e.occurrences;}u.ok(raw===final[f.name],"Exact helper transformation "+f.name);eval("("+raw+")");}
for(const f of L.unchanged)u.ok(baseline[f.name]===final[f.name]&&u.same(pin(final[f.name]),{bytes:f.bytes,sha256:f.sha256,git_blob:f.git_blob}),"Unchanged helper");
u.ok(groups===L.groups&&replacements===L.replacements,"Exact helper counts");
const f=L.new_independent_tests;u.ok(u.same(pin(final[f.name]),{bytes:f.bytes,sha256:f.sha256,git_blob:f.git_blob}),"Independent focused helper pin");eval("("+final[f.name]+")");
return{format:"EXCEPTIONAL-H5-ADAPTIVE4-HELPER-PORT-REPLAY-V1",exact:true,groups,replacements,unchanged_modules:L.unchanged.length,new_independent_test_catalog:f.catalog_count,synthetic_only:true,production_execution:false};
}
