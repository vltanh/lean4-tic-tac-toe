async function bindDiscovery026ActualSource(key,namespace,run,job,env){
"use strict";
const COMMON={"bytes":8324,"sha256":"590275868af702a0915ea9551b9941e52d98c484c1f7b87f2e440a750b8d6dca","git_blob":"4b6b58cfa0239be927888ea8c3846a5b7650a60d"};
const io=env||{...eval("("+load("r172:UtilCode")+")")(),load,store},commonRaw=io.load(namespace+":Discovery026IntakeCommonRaw");
io.u.checked(io.u.bytes(commonRaw),COMMON,16384);io.u.ok(io.git.gitBlob(io.u.bytes(commonRaw))===COMMON.git_blob,"Frozen intake common");
const c=eval("("+commonRaw+")")(key,namespace,io),{u,L,S,n,P,R,ok,eq}=c;
c.ordinaryFalse();
ok(!L(n+"OriginalLogReadAttempted")&&!L(n+"OriginalOutputsRead")&&!L(n+"PreoutputReady")&&(L(n+"SuccessfulOriginalLogRetrievals")||0)===0,"Unbound unread candidate source required");
ok(L(n+"ProducerDeliveryGit")==="80f3e898905f972f1b7d6ea9d4c437792707c19d"&&L(n+"ReceiverDeliveryGit")==="930ca8869fa621a98feff56a41adc462a1f0b309","Frozen Discovery026 packages");
u.pinShape(L(n+"RootReviewPin"),1<<20);
const template=c.binding(L(n+"RawRefs"));
for(const v of [run?.id,job?.id,run?.run_attempt,job?.run_id,job?.run_attempt])ok(Number.isSafeInteger(v)&&v>0,"Numeric metadata identity");
ok(run.id===job.run_id&&run.head_sha===L(namespace+":FinalHead")&&run.path===c.WF&&run.run_attempt===1&&job.run_attempt===1&&job.name==="discover","Exact actual candidate workflow/head/job");
const source=c.source({run_id:run.id,job_id:job.id,run_attempt:1,head_sha:run.head_sha,workflow_path:run.path}),binding={format:template.format,inputs:c.INPUT,output:P+"/runs/actions-"+run.id+"-1",source},raw=u.encoded(binding),refs={...L(n+"RawRefs"),source_binding:raw};c.binding(refs);
const modules=c.modules(["decode.js","consume.js","synthetic_fixture.js","synthetic_framing.js","actual_binding_tests.js"]);
S(n+"Source",source);S(n+"Prefix",P);S(n+"RecoveryPrefix",R);S(n+"Output",binding.output);S(n+"ActualRefs",refs);S(n+"RunMetadata",run);S(n+"JobMetadata",job);
const rp=await c.text(R+"original_run_metadata_before_output.json",u.encoded(run),"RunMetadataBefore"),jp=await c.text(R+"original_job_metadata_before_output.json",u.encoded(job),"JobMetadataBefore"),bp=await c.text(R+"actual_source_binding.json",raw,"SourceBinding");
const tested=modules["actual_binding_tests.js"](modules["synthetic_fixture.js"],modules["decode.js"],modules["consume.js"],modules["synthetic_framing.js"],u,refs,c.part(bp));
ok(tested.passed===3&&tested.total===3&&tested.source_completion_accepted===false&&tested.native_or_public_certificate_replay===false&&tested.original026_source_outputs_read===false,"Three candidate-only actual-bound identity cases");
eq(tested.source,source,"Identity cases retain actual source");
const tp=await c.text(R+"actual_binding_tests_result.json",u.encoded(tested),"ActualTests");
const record={format:"DISCOVERY026-FROZEN-ACTUAL-PREOUTPUT-V1",candidate_only:true,complete_source:false,source_completion_accepted:false,source,producer:L(n+"ProducerDeliveryGit"),receiver:L(n+"ReceiverDeliveryGit"),launch_spec:c.spec,root_review:L(n+"RootReviewPin"),source_binding:bp,actual_binding_tests:tp,run_metadata:rp,job_metadata:jp,original_outputs_read:false,original_log_retrievals:0,immediate_log_journal_branch:"research/five-cube-intake-journal",root_journal_reader:"0fa0807932bc322d098d284605df479ffabc5316",synthetic_tests_are_not_source_execution:true};
const pp=await c.text(R+"preoutput_review.json",u.encoded(record),"Preoutput");
S(n+"PreoutputFiles",[rp,jp,bp,tp,pp]);S(n+"PreoutputReady",true);S(n+"OriginalLogReadAttempted",false);S(n+"OriginalOutputsRead",false);S(n+"SuccessfulOriginalLogRetrievals",0);S(n+"CandidateRecoveryComplete",false);S(n+"CandidateArchiveComplete",false);S(n+"SourceAccepted",false);
return{key,source,preoutput:pp,source_binding:bp,actual_binding_tests:tp,candidate_only:true,source_accepted:false,source_completion_accepted:false,original_outputs_read:false};
}
