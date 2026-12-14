async function recoverBoundOriginal(key,namespace){
 const{u,fn,save}=eval("("+load("r172:UtilCode")+")")(),n=namespace+":"+key,p=load(n+"ReceiverProduction"),spec=load(n+"LaunchSpec"),refs=load(n+"ActualRefs"),observed=load(n+"Observed");
 u.ok(load(n+"PreoutputReady")&&load(n+"OriginalLogReadAttempted")&&load(n+"SuccessfulOriginalLogRetrievals")===1,"Frozen once-read original");
 const names=spec.kind==="primary32"?["decode.js","manifest.js","stream.js","check_receipt.js"]:spec.kind==="family44"?["decode.js","manifest.js","stream.js","receipts.js"]:spec.kind==="h54080"?["decode_log.js","check_manifest.js","stream_files.js","check_receipts.js"]:null;
 u.ok(names&&load(n+"OriginalLogRaw")&&refs&&observed,"Bound original and receiver");
 const makeSHA=fn(load("resume:streamSHA")),decoded=fn(p[names[0]])(load(n+"OriginalLogRaw"),u,makeSHA);store(n+"Decoded",decoded);
 const plan=fn(p[names[1]])(decoded,u,refs,observed);store(n+"RecoveryPlan",plan);
 const transport=await fn(p[names[2]])(decoded,plan,u,makeSHA);store(n+"Transport",transport);
 let receipt=fn(p[names[3]])(transport,u,refs,observed);if(typeof receipt==="string")receipt=u.parse(receipt);
 store(n+"RecoveredReceipt",receipt);store(n+"SourceAccepted",receipt.sourceCompletionAccepted===true);
 const pin=await save(load(n+"RecoveryPrefix")+"recovery_receipt.json",u.encoded(receipt),n+"RecoveredReceipt");
 return{key,receipt:pin,status:receipt.status,source_accepted:receipt.sourceCompletionAccepted===true,source:load(n+"Source"),original_log_retrievals:1};
}