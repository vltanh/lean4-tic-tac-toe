function checkThird163124AllocatorDiagnostic(u,raw,source,run,job,contract){
"use strict";const ok=u.ok,same=(a,b,m)=>ok(u.same(a,b),m);
ok(u.bytes(raw).length>0&&u.bytes(raw).length<=1048576,"Bounded original diagnostic log");
ok(contract.format==="THIRD163124-MEMORY-DIAGNOSTIC-OUTPUT-CONTRACT-V1","Frozen diagnostic contract");
ok(run.id===source.run_id&&run.head_sha===source.head_sha&&run.run_attempt===source.run_attempt&&run.path===source.workflow_path&&run.event==="push","Exact workflow identity");
ok(job.id===source.job_id&&job.run_id===source.run_id&&job.head_sha===source.head_sha&&job.run_attempt===source.run_attempt&&job.name==="Fresh third163124 gate - third163124","Exact job identity");
ok(run.status==="completed"&&run.conclusion==="success"&&job.status==="completed"&&job.conclusion==="success","Completed successful diagnostic");
const step=job.steps.filter(x=>x.name==="Replay full gate and byte-compare its canonical receipt");ok(step.length===1&&step[0].status==="completed"&&step[0].conclusion==="success","Successful unchanged full gate step");
ok(raw.includes("MALLOC_MMAP_THRESHOLD_: 131072")&&raw.includes(contract.proof_checkout_commit),"Fixed allocator setting and proof checkout in original log");
const lines=raw.split(/\r?\n/).map(x=>x.replace(/^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(?:\.\d+)?Z /,""));
ok(!lines.some(x=>/^Traceback \(most recent call last\):|^##\[error\]|^AssertionError:/.test(x)),"No reported gate failure");
const records=lines.filter(x=>x.startsWith("{")).map(x=>u.parse(x));
ok(records.length===8,"Exactly six progress rows, one performance and one CI marker");
const req=contract.success_requirements,expected=[req.binding_progress,...req.fixture_progress,req.completion_progress];
for(let i=0;i<6;i++){const p=records[i],{rss_kib,...rest}=p;ok(Number.isInteger(rss_kib)&&rss_kib>0&&rss_kib<=393216,"Current RSS within unchanged cap "+i);same(rest,expected[i],"Exact ordered progress "+i);}
const performance=records[6];same(Object.keys(performance).sort(),req.performance_required_keys.slice().sort(),"Exact performance fields");
ok(performance.missing_default_checked===false&&performance.sha256===req.ci_success_marker.receipt_sha256,"Exact full receipt performance");
ok(Number.isInteger(performance.peak_rss_kib)&&performance.peak_rss_kib>=Math.max(...records.slice(0,6).map(x=>x.rss_kib))&&performance.peak_rss_kib<=393216,"Lifetime peak RSS within unchanged cap");
ok(Number.isFinite(performance.seconds)&&performance.seconds>=0&&performance.seconds<=2700,"Unchanged child time bound");
ok(typeof performance.report==="string"&&performance.report.startsWith("/home/runner/work/lean4-tic-tac-toe/lean4-tic-tac-toe/")&&!performance.report.split("/").includes("..")&&new RegExp(req.performance.report.required_suffix_pattern).test(performance.report),"Report inside exact checkout");
same(records[7],req.ci_success_marker,"Byte-identical CI receipt marker");
return {format:"ROOT-THIRD163124-ALLOCATOR-DIAGNOSTIC-RESULT-V1",status:"PASS_UNCHANGED_FULL_GATE_WITH_FIXED_ALLOCATOR_THRESHOLD",source,proof_checkout:contract.proof_checkout_commit,allocator_environment:contract.allocator_environment,progress:records.slice(0,6),performance,ci_success_marker:records[7],proof_input_count:1429,receipt_byte_identical:true,current_and_peak_RSS_cap_KiB:393216,observed_peak_headroom_KiB:393216-performance.peak_rss_kib,source_admission:false,coverage_advance:false,public_workflow_promoted:false,baseline_failures_preserved:true};
}
