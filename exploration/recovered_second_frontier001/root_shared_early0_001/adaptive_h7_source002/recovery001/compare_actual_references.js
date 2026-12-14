function compareAdaptiveH7Source002References(u,expectedRaw,runtimeRaw,publicRaw){
"use strict";
u.ok(u.sha(u.bytes(expectedRaw))==="ffb706cb3099e293f4123b5982c367d4219351ab14ebebd5e7f44080299b9848","Frozen preoutput reference document");
const e=u.parse(expectedRaw),r=u.parse(runtimeRaw);
for(const k of ["source_replies","finite_callbacks","finite_terminals","pure_terminals","OWIN_terminals","unique_flat_rows","opaque_public_payloads","callback_sha256","terminal_sha256"])u.ok(u.same(r[k],e.runtime[k]),"Actual source reference "+k);
u.ok(Array.isArray(r.ordinary_plays)&&r.ordinary_plays.length===142,"Actual142 ordinary plays");
u.ok(u.sha(u.bytes(u.encoded(r.ordinary_plays)))===e.runtime.ordinary_plays_sha256,"Exact independent ordinary transcripts");
u.ok(r.ordinary_plays.reduce((n,p)=>n+p.ordinary_steps,0)===4547&&r.ordinary_plays.filter(p=>p.ordinary_result==="OWIN").length===140&&r.ordinary_plays.filter(p=>p.ordinary_result==="DRAW").length===2,"Actual ordinary totals");
u.ok(u.same(Object.keys(publicRaw).sort(),e.public_roots.map(p=>String(p.index)).sort()),"Exact ten public roots");
for(const p of e.public_roots){const v=u.parse(publicRaw[p.index]);for(const k of ["index","statistics","terminal_sha256","actual_leaf_sha256","unique_flat_rows"])u.ok(u.same(v[k],p[k]),"Actual public reference "+p.index+" "+k);}
return{format:"ADAPTIVE-H7-ACTUAL-REFERENCE-COMPARISON-V1",status:"PASS_ALL_INDEPENDENT_REFERENCE_COMPARISONS",runtime_callback_sha256:r.callback_sha256,runtime_terminal_sha256:r.terminal_sha256,ordinary_plays_sha256:e.runtime.ordinary_plays_sha256,public_actual_leaf_sha256:e.public_roots.map(p=>({index:p.index,sha256:p.actual_leaf_sha256})),ordinary_OWIN:140,ordinary_DRAW:2,ordinary_steps:4547,opaque_payloads:5780,requires_separate_successful_source_recovery:true,source_admission_claimed_here:false};
}