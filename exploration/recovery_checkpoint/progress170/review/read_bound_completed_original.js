async function readBoundCompletedOriginal(key,namespace){
const repo="vltanh/lean4-tic-tac-toe",c=eval(load("resume:codec")),h=eval(load("resume:helpers")),u=eval("("+load("resume:common")+")")(c,h),git=eval(load("resume:git")),save=eval("("+load("r167:saveCode")+")"),ns=namespace+":"+key,source=load(ns+"Source"),P=load(ns+"Prefix");
u.ok(load(ns+"PreoutputReady")&&!load(ns+"OriginalLogReadAttempted"),"original read gate");
const rr=await Promise.allSettled([
 tools.mcp__codex_apps__github_fetch({url:"https://api.github.com/repos/"+repo+"/actions/runs/"+source.run_id}),
 tools.mcp__codex_apps__github_fetch({url:"https://api.github.com/repos/"+repo+"/actions/runs/"+source.run_id+"/jobs?per_page=100"})
]);for(const x of rr)u.ok(x.status==="fulfilled"&&!x.value.isError,"complete metadata");
const run=u.parse(rr[0].value.structuredContent.content),job=u.parse(rr[1].value.structuredContent.content).jobs.find(j=>j.id===source.job_id);
u.ok(run.id===source.run_id&&run.run_attempt===source.run_attempt&&run.head_sha===source.head_sha&&run.path===source.workflow_path&&run.status==="completed"&&typeof run.conclusion==="string","complete run binding");
u.ok(job&&job.run_id===source.run_id&&job.head_sha===source.head_sha&&job.status==="completed"&&typeof job.conclusion==="string","complete job binding");
store(ns+"CompletedRunMetadata",run);store(ns+"CompletedJobMetadata",job);store(ns+"Observed",{...source,job_status:job.status,job_conclusion:job.conclusion});
await save(P+"/recovery001/original_run_metadata_completed.json",u.encoded(run),ns+"CompletedRun");
await save(P+"/recovery001/original_job_metadata_completed.json",u.encoded(job),ns+"CompletedJob");
const attempt={format:"ROOT-ORIGINAL-READ-ATTEMPT-V1",attempt:1,original_log_retrievals_before_attempt:0,preoutput:load(ns+"PreoutputPin"),source,completed_run:load(ns+"CompletedRunPin"),completed_job:load(ns+"CompletedJobPin"),job_conclusion:job.conclusion,acceptance_requires_frozen_receiver_success:true};
await save(P+"/recovery001/original_read_attempt.json",u.encoded(attempt),ns+"ReadAttempt");
store(ns+"OriginalLogReadAttempted",true);
const log=await tools.mcp__codex_apps__github_fetch_workflow_job_logs({repo_full_name:repo,job_id:source.job_id});store(ns+"OriginalLogToolResponse",log);
u.ok(!log.isError&&typeof log.structuredContent?.content==="string","original log response");
const raw=log.structuredContent.content;store(ns+"OriginalLogRaw",raw);store(ns+"OriginalOutputsRead",true);store(ns+"SuccessfulOriginalLogRetrievals",1);
await save(P+"/recovery001/original_job.log",raw,ns+"OriginalLog");
return{key,conclusion:job.conclusion,source,original_log_retrievals:1,bytes:load(ns+"OriginalLogPin").bytes,git_blob:load(ns+"OriginalLogPin").git_blob,original_endpoint_must_not_be_refetched:true};
}
