async function bindMemoryDiagnosticActual(key,namespace,run,job){
 const {u,save}=eval("("+load("r172:UtilCode")+")")(),n=namespace+":"+key,spec=load(n+"LaunchSpec"),p=load(n+"Production");
 u.ok(spec?.diagnostic_only===true&&spec.source_admission===false&&!load(n+"PreoutputReady")&&!load(n+"OriginalLogReadAttempted"),"Unbound diagnostic only");
 for(const v of [run.id,job.id,run.run_attempt])u.ok(Number.isSafeInteger(v)&&v>0,"Numeric diagnostic identity");
 u.ok(run.id===job.run_id&&run.head_sha===load(namespace+":FinalHead")&&run.path===spec.workflow_path&&run.run_attempt===1&&job.run_attempt===1&&job.name===spec.job_name,"Exact diagnostic run/job/head");
 const source={run_id:run.id,job_id:job.id,run_attempt:1,head_sha:run.head_sha,workflow_path:run.path},R=spec.prefix+"/recovery001/";
 store(n+"Source",source);store(n+"Prefix",spec.prefix);store(n+"RecoveryPrefix",R);store(n+"RunMetadata",run);store(n+"JobMetadata",job);store(n+"SourceAccepted",false);
 const rp=await save(R+"original_run_metadata_before_output.json",u.encoded(run),n+"RunMetadataBefore");
 const jp=await save(R+"original_job_metadata_before_output.json",u.encoded(job),n+"JobMetadataBefore");
 const inputs=u.parse(p["inputs.json"]),binding={format:"EIGHT-H5-MEMORY-DIAGNOSTIC-SOURCE-BINDING-V1",source,diagnostic_only:true,source_admission:false,inputs:u.rawMeta(u.bytes(p["inputs.json"])),script:u.rawMeta(u.bytes(p["trace_aggregate.py"])),workflow:u.rawMeta(u.bytes(p["h5_eight20_memory_diagnostic001.yml"])),original_failed_source_output:inputs.source_output,source_outputs_read:false};
 const bp=await save(R+"source_binding.json",u.encoded(binding),n+"SourceBinding");
 const record={format:"EIGHT-H5-MEMORY-DIAGNOSTIC-PREOUTPUT-V1",source,diagnostic_only:true,source_admission_possible:false,delivery:load(n+"DeliveryGit"),root_review:load(n+"RootReviewPin"),decoder:load(namespace+":DiagnosticDecoderPin"),launch_spec:spec,source_binding:bp,run_metadata:rp,job_metadata:jp,original_outputs_read:false,original_log_retrievals:0,journal_immediately_before_interpretation:true,successful_job_is_not_source_acceptance:true};
 const pp=await save(R+"preoutput_review.json",u.encoded(record),n+"Preoutput");store(n+"PreoutputReady",true);store(n+"OriginalLogReadAttempted",false);
 return{key,source,preoutput:pp,diagnostic_only:true,source_admission:false,original_outputs_read:false};
}
