function replayCompanion025HelperPort(u,git,ledgerText,baselines,current){
"use strict";const p=u.parse(ledgerText),result=[];u.ok(p.format==="COMPANION-DISCOVERY025-HELPER-PORT-V1","Port format");
u.ok(u.same(Object.keys(baselines).sort(),Object.keys(p.files).sort())&&u.same(Object.keys(current).sort(),Object.keys(p.files).sort()),"Exact six helper files");
let groups=0,replacements=0;for(const[n,f]of Object.entries(p.files)){let s=baselines[n];u.checked(u.bytes(s),f.baseline);u.ok(git.gitBlob(u.bytes(s))===f.baseline.git_blob,"Old helper Git");
for(const e of f.edits){u.ok(s.split(e.old).length-1===e.count,"Exact helper count");s=s.split(e.old).join(e.new);groups++;replacements+=e.count;}
u.ok(s===current[n],"Exact helper port");u.checked(u.bytes(s),f.target);u.ok(git.gitBlob(u.bytes(s))===f.target.git_blob,"New helper Git");result.push({file:n,groups:f.edits.length,replacements:f.edits.reduce((n,e)=>n+e.count,0),exact:true});}
u.ok(groups===49&&replacements===72,"Exact helper totals");
return{format:"COMPANION-DISCOVERY025-HELPER-PORT-RESULT-V1",groups,replacements,files:result,synthetic_fixture_execution:false,original_outputs_read:false};
}
