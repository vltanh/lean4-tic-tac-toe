function checkExceptional3ExactPort(u,git,ledgerRaw,baselineRaw,targetRaw){
"use strict";const ledger=u.parse(ledgerRaw);u.ok(ledger.format==="EXCEPTIONAL3-EXACT-PRODUCTION-TRANSFORM-V1","Port format");
u.ok(Object.keys(baselineRaw).length===11&&Object.keys(targetRaw).length===11&&ledger.entries.length===11,"Exact source roster");
let groups=0,added=0,removed=0;const results=[];
for(const e of ledger.entries){const old=baselineRaw[e.baseline.path],actual=targetRaw[e.target.path];u.ok(typeof old==="string"&&typeof actual==="string","Named source");
u.checked(u.bytes(old),e.baseline,1<<20);u.checked(u.bytes(actual),e.target,1<<20);u.ok(git.gitBlob(old)===e.baseline.git_blob&&git.gitBlob(actual)===e.target.git_blob,"Both Git blobs");
const lines=old.split("\n"),out=[];let cursor=0;for(const h of e.groups){u.ok(Number.isInteger(h.old_line_zero_based)&&h.old_line_zero_based>=cursor&&h.old_line_zero_based<=lines.length,"Ordered exact hunk");u.ok(u.same(lines.slice(h.old_line_zero_based,h.old_line_zero_based+h.before.length),h.before),"Exact removed bytes");out.push(...lines.slice(cursor,h.old_line_zero_based),...h.after);cursor=h.old_line_zero_based+h.before.length;groups++;added+=h.after.length;removed+=h.before.length;}out.push(...lines.slice(cursor));u.ok(out.join("\n")===actual,"Exact resulting source");results.push({path:e.target.path,git_blob:e.target.git_blob,groups:e.groups.length,exact:true});}
return{format:"EXCEPTIONAL3-EXACT-PORT-AUDIT-V1",files:11,groups,added_lines:added,removed_lines:removed,all_exact:true,source_execution_claimed:false,independent_source_review_still_required:true,results};
}
