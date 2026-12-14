async function recoverDiscovery026Original(key,namespace,env){
"use strict";
const COMMON={"bytes":8324,"sha256":"590275868af702a0915ea9551b9941e52d98c484c1f7b87f2e440a750b8d6dca","git_blob":"4b6b58cfa0239be927888ea8c3846a5b7650a60d"};
const io=env||{...eval("("+load("r172:UtilCode")+")")(),load,store},commonRaw=io.load(namespace+":Discovery026IntakeCommonRaw");
io.u.checked(io.u.bytes(commonRaw),COMMON,16384);io.u.ok(io.git.gitBlob(io.u.bytes(commonRaw))===COMMON.git_blob,"Frozen intake common");
const c=eval("("+commonRaw+")")(key,namespace,io),{u,L,S,n,P,R,ok,eq}=c;
c.ordinaryFalse();
const j=c.journal(),modules=c.modules(["decode.js","consume.js"]);S(n+"CandidateObserved",j.observed);
if(L(n+"CandidateRecoveryComplete")){
const priorRaw=L(n+"CandidateRecoveryRecordRaw");c.pin(priorRaw,L(n+"CandidateRecoveryRecordPin"),"Existing recovery record");const prior=u.parse(priorRaw);
eq(prior.source,j.b.source,"Existing recovery source");eq(prior.original_log,j.logPin,"Existing recovery original log");eq(prior.original_journal,L(n+"OriginalLogJournalPin"),"Existing recovery original journal");eq(prior.recovery_receipt,L(n+"RecoveredReceiptPin"),"Existing recovery receipt pin");
const r=L(n+"RecoveredReceipt");c.candidateReceipt(r,j.b);c.pin(u.encoded(r),L(n+"RecoveredReceiptPin"),"Existing recovery receipt");S(n+"CandidateIntakeAccepted",r.classification==="partial_candidate_pools"&&r.clean_original_execution===true);
return{key,receipt:L(n+"RecoveredReceiptPin"),classification:r.classification,candidate_intake_accepted:L(n+"CandidateIntakeAccepted"),source_accepted:false,source_completion_accepted:false,source:j.b.source,original_log_retrievals:1,reused_existing_recovery:true};
}
const attempt={format:"DISCOVERY026-JOURNALED-RECOVERY-ATTEMPT-V1",candidate_only:true,source_completion_accepted:false,source:j.b.source,source_binding:L(n+"SourceBindingPin"),preoutput:L(n+"PreoutputPin"),original_log:L(n+"OriginalLogPin"),original_journal:L(n+"OriginalLogJournalPin"),original_log_retrievals:1};
await c.text(R+"candidate_recovery_attempt.json",u.encoded(attempt),"CandidateRecoveryAttempt");
S(n+"CandidateRecoveryAttempted",true);S(n+"Decoded",null);
let decoded=null,receipt=null,error=null;
try{decoded=modules["decode.js"](j.log,u,j.refs,j.observed);S(n+"Decoded",decoded);receipt=modules["consume.js"](decoded,u,j.refs,j.observed);c.candidateReceipt(receipt,j.b);}
catch(e){error=String(e?.message||e).slice(0,4096);receipt={format:"DISCOVERY026-INTAKE-REJECTED-V1",classification:"recovery_rejected",candidate_only:true,complete_source:false,source_completion_accepted:false,ordinary_opening_complete:false,concrete_Lean_instance:false,native_or_public_certificate_replay:false,finite_books_materialized:false,source:j.b.source,source_binding:c.meta(j.refs.source_binding),source_job_success:j.observed.conclusion==="success",clean_original_execution:false,complete_candidate_pools:false,original_log:c.part(j.logPin),decode_completed:decoded!==null,error};}
c.candidateReceipt(receipt,j.b);S(n+"RecoveredReceipt",receipt);
const rp=await c.text(R+"recovered_receipt.json",u.encoded(receipt),"RecoveredReceipt"),record={format:"DISCOVERY026-JOURNALED-RECOVERY-RECORD-V1",candidate_only:true,source_completion_accepted:false,source:j.b.source,source_binding:L(n+"SourceBindingPin"),preoutput:L(n+"PreoutputPin"),original_log:j.logPin,original_journal:L(n+"OriginalLogJournalPin"),original_log_retrievals:1,observed:j.observed,decode_completed:decoded!==null,decoded_value:decoded?c.meta(u.encoded(decoded)):null,recovery_receipt:rp,classification:receipt.classification,candidate_intake_accepted:receipt.classification==="partial_candidate_pools"&&receipt.clean_original_execution===true,error};
const recordPin=await c.text(R+"candidate_recovery_record.json",u.encoded(record),"CandidateRecoveryRecord");
S(n+"CandidateRecoveryComplete",true);S(n+"CandidateIntakeAccepted",record.candidate_intake_accepted);S(n+"SourceAccepted",false);
return{key,receipt:rp,recovery_record:recordPin,classification:receipt.classification,candidate_intake_accepted:record.candidate_intake_accepted,candidate_only:true,source_accepted:false,source_completion_accepted:false,source:j.b.source,original_log_retrievals:1,decode_completed:decoded!==null};
}
