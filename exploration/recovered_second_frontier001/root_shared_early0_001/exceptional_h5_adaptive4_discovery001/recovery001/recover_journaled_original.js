async function recoverExceptionalJournaledOriginal(){
"use strict";
const {u,fn,git,save}=eval("("+load("r172:UtilCode")+")")(),n="r178:Exceptional",
 modules={"decode.js":{"bytes":4795,"git_blob":"59523499fbb3d01ef8219ecc19e6629bfe2c363f","path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001/recovery001/decode.js","sha256":"98c1b2eedde1e22e4d15029319b12488adb0ca6b7df6d658adab2d81daec7c1e"},"consume.js":{"bytes":26398,"git_blob":"e718c119a335ad8786602b8479508a994783e2e2","path":"exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001/recovery001/consume.js","sha256":"7f57be7ab5db48a37d2d61f7deeab4d8d91e7162e4e171607755ef51026af01e"}};
u.ok(load(n+"PreoutputReady")&&load(n+"OriginalLogReadAttempted")&&load(n+"SuccessfulOriginalLogRetrievals")===1,"Exactly one journaled original required");
const source=load(n+"Source"),old=load(n+"Observed"),raw=load(n+"OriginalLogRaw"),binding=load(n+"SourceBindingRaw"),refs=load(n+"ActualRefs"),production=load(n+"ReceiverProduction");
u.ok(u.object(source)&&u.object(old)&&["run_id","job_id","run_attempt","head_sha","workflow_path"].every(k=>old[k]===source[k]),"Journaled observed identity");
const status=old.status===undefined?old.job_status:old.status,conclusion=old.conclusion===undefined?old.job_conclusion:old.conclusion;
if(old.job_status!==undefined)u.ok(old.job_status===status,"Consistent job status");if(old.job_conclusion!==undefined)u.ok(old.job_conclusion===conclusion,"Consistent job conclusion");
const observed={...source,status,conclusion};
u.ok(typeof raw==="string"&&typeof binding==="string","Preserved original and frozen binding");
u.checked(u.bytes(raw),load(n+"OriginalLogPin"),16<<20);u.checked(u.bytes(binding),load(n+"SourceBindingPin"),4096);
for(const[name,p]of Object.entries(modules)){u.checked(u.bytes(production[name]),p,1<<20);u.ok(git.gitBlob(production[name])===p.git_blob,"Frozen production module");}
const decoded=fn(production["decode.js"])(raw,u,observed,binding),receipt=fn(production["consume.js"])(decoded,observed,refs,u);
u.ok(decoded.source_completion_accepted===false&&receipt.candidate_only===true&&receipt.complete_source===false&&receipt.ordinary_opening_complete===false&&receipt.concrete_Lean_instance===false,"Candidate-only recovery");
const pin=await save(load(n+"RecoveryPrefix")+"recovered_receipt.json",u.encoded(receipt),n+"RecoveredReceipt");
store(n+"Observed",observed);store(n+"Decoded",decoded);store(n+"RecoveredReceipt",receipt);store(n+"RecoveredReceiptPin",pin);
return{key:"Exceptional",receipt:pin,status:receipt.status,shared_candidate_covered:receipt.shared_candidate_covered,shared_unknown:receipt.shared_unknown,callback_candidate_covered:receipt.callback_candidate_covered,callback_unknown:receipt.callback_unknown,complete_candidate_books:receipt.complete_candidate_books,source_completion_accepted:false};
}
