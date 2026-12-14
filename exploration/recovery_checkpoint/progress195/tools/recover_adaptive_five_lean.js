async function recoverAdaptiveFiveLeanOriginal(key,namespace){
const{u,fn,save}=eval("("+load("r172:UtilCode")+")")(),n=namespace+":"+key,p=load(n+"ReceiverProduction");
u.ok(load(n+"PreoutputReady")&&load(n+"OriginalLogReadAttempted")&&load(n+"SuccessfulOriginalLogRetrievals")===1,"Frozen once-read original");
const t=fn(p["decode_log.js"])(load(n+"OriginalLogRaw"),u,fn(load("resume:streamSHA")));store(n+"LeanTransport",t);
const r=fn(p["consume.js"])(t,u,load(n+"ActualRefs"),load(n+"Observed"));
u.ok(u.same(r.source,load(n+"Source")),"Frozen exact source");
const accepted=r.status==="ACCEPT_COMPILED_ADAPTIVE_FIVE_LEAN_FAMILY"&&r.concrete_Lean_instance===true&&r.complete_exact_H7_domain_nonloss===true&&r.source_job_success===true;
store(n+"RecoveredReceipt",r);await save(load(n+"RecoveryPrefix")+"recovered_receipt.json",u.encoded(r),n+"RecoveredReceipt");store(n+"SourceAccepted",accepted);
return{key,status:r.status,source_accepted:accepted,source:r.source,receipt:load(n+"RecoveredReceiptPin")};
}