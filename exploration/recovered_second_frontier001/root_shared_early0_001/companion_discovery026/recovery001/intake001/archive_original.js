async function archiveDiscovery026Original(key,namespace,env){
"use strict";
const COMMON={"bytes":8324,"sha256":"590275868af702a0915ea9551b9941e52d98c484c1f7b87f2e440a750b8d6dca","git_blob":"4b6b58cfa0239be927888ea8c3846a5b7650a60d"};
const io=env||{...eval("("+load("r172:UtilCode")+")")(),load,store},commonRaw=io.load(namespace+":Discovery026IntakeCommonRaw");
io.u.checked(io.u.bytes(commonRaw),COMMON,16384);io.u.ok(io.git.gitBlob(io.u.bytes(commonRaw))===COMMON.git_blob,"Frozen intake common");
const c=eval("("+commonRaw+")")(key,namespace,io),{u,L,S,n,P,R,ok,eq}=c;
c.ordinaryFalse();
const j=c.journal(),receipt=L(n+"RecoveredReceipt"),receiptPin=L(n+"RecoveredReceiptPin");
ok(L(n+"CandidateRecoveryComplete")===true,"Candidate recovery completed");c.candidateReceipt(receipt,j.b);c.pin(u.encoded(receipt),receiptPin,"Recovered receipt");
const recordRaw=L(n+"CandidateRecoveryRecordRaw");c.pin(recordRaw,L(n+"CandidateRecoveryRecordPin"),"Recovery record");const record=u.parse(recordRaw);
eq(record.source,j.b.source,"Recovery record source");eq(record.recovery_receipt,receiptPin,"Recovery record receipt");eq(record.original_log,j.logPin,"Recovery record original log");ok(record.source_completion_accepted===false&&record.original_log_retrievals===1,"Candidate recovery provenance");
const eligible=receipt.classification==="partial_candidate_pools"&&receipt.clean_original_execution===true;eq(record.candidate_intake_accepted,eligible,"Candidate intake classification");
if(L(n+"CandidateArchiveComplete")){
const raw=L(n+"ArchiveDeliveryRaw"),pin=L(n+"ArchiveDeliveryPin");c.pin(raw,pin,"Existing archive delivery");const d=u.parse(raw);eq(d.source,j.b.source,"Existing archive source");eq(d.recovery_receipt,receiptPin,"Existing archive receipt");ok(d.candidate_only===true&&d.complete_source===false&&d.source_completion_accepted===false,"Existing candidate archive");S(n+"CandidateIntakeAccepted",eligible);
return{key,delivery:pin,classification:receipt.classification,candidate_intake_accepted:eligible,source_accepted:false,source_completion_accepted:false,reused_existing_archive:true};
}
const decoded=L(n+"Decoded");eq(record.decoded_value,decoded?c.meta(u.encoded(decoded)):null,"Immutable recovery decoded snapshot");
const files=[],byPath=new Map(),original=[],binaryMembers=[],binaryMemberMap={},gzips=[],gzipMap={};let rawMemberBytes=0,bundlePin=null;
function add(p){ok(p&&typeof p.path==="string"&&p.path.startsWith(P+"/"),"Candidate archive path");if(byPath.has(p.path))eq(byPath.get(p.path),p,"Duplicate archive identity");else{byPath.set(p.path,p);files.push(p);}}
if(decoded){
ok(decoded.all_member_hashes_checked===true&&decoded.source_completion_accepted===false,"Verified candidate decoder");eq(decoded.source_binding,c.meta(j.refs.source_binding),"Decoded binding");eq(decoded.original_log,c.part(j.logPin),"Decoded original log");
const base64=decoded.gzip_base64,packed=u.b64decode(base64);ok(u.b64encode(packed)===base64,"Canonical original gzip");u.checked(packed,decoded.header.gzip,4*1048576);
const size=(packed[packed.length-4]|packed[packed.length-3]<<8|packed[packed.length-2]<<16|packed[packed.length-1]<<24)>>>0;ok(size===decoded.header.raw.bytes&&size<=12*1048576,"Archive inflate size bound");
const raw=u.gunzip64(base64);u.checked(raw,decoded.header.raw,12*1048576);const text=u.utf8decode(raw),bundle=u.parse(text);eq(bundle,decoded.bundle,"Exact original bundle value");ok(bundle.candidate_only===true&&bundle.complete_source===false&&bundle.output===j.b.output,"Candidate bundle archive scope");
const memberPins={};
for(const[name,p]of Object.entries(bundle.members).sort(([a],[b])=>a<b?-1:a>b?1:0)){
ok(name&&!name.startsWith("/")&&!name.includes("\\")&&!/[\x00-\x1f\x7f]/.test(name)&&name.split("/").every(s=>s&&s!=="."&&s!==".."),"Safe original member path");u.pinShape(p,2*1048576);
const bytes=p.bytes===0?new Uint8Array(0):u.b64decode(p.base64);ok(u.b64encode(bytes)===p.base64,"Canonical original member");u.checked(bytes,p,2*1048576);rawMemberBytes+=bytes.length;ok(rawMemberBytes<=8*1048576,"Original member total bound");memberPins[name]=u.rawMeta(bytes);
let rawText=null;try{rawText=u.utf8decode(bytes);}catch{}
let saved;if(rawText===null){const b=await c.binary(j.b.output+"/"+name,bytes);saved=b.pin;binaryMembers.push(saved);binaryMemberMap[saved.git_blob]=b.base64;}else saved=await c.text(j.b.output+"/"+name,rawText,null);
original.push(saved);add(saved);
}
eq(rawMemberBytes,bundle.member_bytes,"Archived member byte count");if(receipt.member_pins)eq(receipt.member_pins,memberPins,"Receipt member identities");
const gzip=await c.binary(R+"original_bundle.json.gz",packed);gzips.push(gzip.pin);gzipMap[gzip.pin.git_blob]=gzip.base64;add(gzip.pin);
bundlePin=await c.text(R+"original_bundle.json",text,"OriginalBundle");add(bundlePin);
}
for(const p of L(n+"PreoutputFiles")||[])add(p);
for(const p of [j.logPin,receiptPin,L(n+"CandidateRecoveryAttemptPin"),L(n+"CandidateRecoveryRecordPin"),L(n+"OriginalLogJournalPin")])add(p);
const gzipBytes=gzips.reduce((s,p)=>s+p.bytes,0),index={format:"DISCOVERY026-CANDIDATE-ORIGINAL-ARCHIVE-INDEX-V1",candidate_only:true,complete_source:false,source_completion_accepted:false,ordinary_opening_complete:false,source:j.b.source,source_binding:L(n+"SourceBindingPin"),preoutput:L(n+"PreoutputPin"),recovery_receipt:receiptPin,recovery_record:L(n+"CandidateRecoveryRecordPin"),classification:receipt.classification,candidate_intake_accepted:eligible,original_log_retrievals:1,original_members:original.length,original_member_bytes:rawMemberBytes,original_gzip_objects:gzips.length,original_gzip_bytes:gzipBytes,original_gzip_staged_readback_pending:gzips.length>0,original_binary_members:binaryMembers.length,original_binary_staged_readback_pending:binaryMembers.length>0,all_text_blobs_readback_exact:true,all_binary_git_identities_checked:true,files};
const ip=await c.text(R+"archive_index.json",u.encoded(index),"ArchiveIndex");add(ip);
const delivery={format:"DISCOVERY026-CANDIDATE-SOURCE-ARCHIVE-DELIVERY-V1",candidate_only:true,complete_source:false,source_completion_accepted:false,ordinary_opening_complete:false,source:j.b.source,source_binding:L(n+"SourceBindingPin"),preoutput:L(n+"PreoutputPin"),recovery_receipt:receiptPin,recovery_record:L(n+"CandidateRecoveryRecordPin"),classification:receipt.classification,candidate_intake_accepted:eligible,original_log_retrievals:1,original_members:original.length,original_member_bytes:rawMemberBytes,original_gzip_objects:gzips.length,original_gzip_bytes:gzipBytes,original_gzip_staged_readback_pending:gzips.length>0,original_binary_members:binaryMembers.length,original_binary_staged_readback_pending:binaryMembers.length>0,all_text_blobs_readback_exact:true,all_binary_git_identities_checked:true,files};
const dp=await c.text(R+"archive_delivery.json",u.encoded(delivery),"ArchiveDelivery");
S(n+"OriginalFilePins",original);S(n+"GzipPins",gzips);S(n+"GzipBase64Map",gzipMap);S(n+"OriginalBinaryMemberPins",binaryMembers);S(n+"OriginalBinaryMemberBase64Map",binaryMemberMap);S(n+"ArchiveFiles",files);S(n+"CandidateArchiveComplete",true);S(n+"ArchiveComplete",true);S(n+"CandidateIntakeAccepted",eligible);S(n+"SourceAccepted",false);
return{key,delivery:dp,classification:receipt.classification,candidate_intake_accepted:eligible,candidate_only:true,source_accepted:false,source_completion_accepted:false,original_members:original.length,gzip_objects:gzips.length,gzip_bytes:gzipBytes,binary_members:binaryMembers.length,original_log_retrievals:1};
}
