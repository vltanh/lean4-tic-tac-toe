async function archiveAdaptiveFiveLeanOriginal(key,namespace){
const{u,git,repo,save}=eval("("+load("r172:UtilCode")+")")(),n=namespace+":"+key,t=load(n+"LeanTransport"),r=load(n+"RecoveredReceipt"),R=load(n+"RecoveryPrefix");
u.ok(load(n+"SourceAccepted")&&r.concrete_Lean_instance===true&&load(n+"SuccessfulOriginalLogRetrievals")===1&&t.complete,"Accepted once-read Lean original");
const files=[],original=[];
for(const[path,value]of Object.entries(t.files).sort(([a],[b])=>a.localeCompare(b))){u.checked(u.bytes(value.text),value.pin,4<<20);const pin=await save(R+"original_files/"+path,value.text,null);files.push(pin);original.push({source_path:path,...pin});}
store(n+"OriginalFilePins",original);
files.push(await save(R+"original_manifest.json",t.manifest_raw,n+"OriginalManifest"),await save(R+"original_envelope.json",t.envelope_raw,n+"OriginalEnvelope"));
const bytes=u.b64decode(t.compressed_base64);u.checked(bytes,t.header.gzip,8<<20);
const z=await tools.mcp__codex_apps__github_create_blob({repository_full_name:repo,content:t.compressed_base64,encoding:"base64"});u.ok(!z.isError&&z.structuredContent.sha===git.gitBlob(bytes),"Exact original compressed blob");
const gzip={path:R+"original_envelope.json.gz",...u.rawMeta(bytes),git_blob:z.structuredContent.sha};files.push(gzip,load(n+"OriginalLogPin"),load(n+"RecoveredReceiptPin"));
store(n+"GzipPins",[gzip]);store(n+"GzipBase64Map",{[gzip.git_blob]:t.compressed_base64});
const index={format:"ADAPTIVE-FIVE-LEAN-ORIGINAL-ARCHIVE-V1",source:load(n+"Source"),source_binding:load(n+"SourceBindingPin"),preoutput:load(n+"PreoutputPin"),recovery:load(n+"RecoveredReceiptPin"),source_accepted:true,original_log_retrievals:1,original_log:load(n+"OriginalLogPin"),original_files:original,envelope:load(n+"OriginalEnvelopePin"),manifest:load(n+"OriginalManifestPin"),gzip,compiled_olean_bytes_not_exported:true,compiled_olean_pins_authenticated:true,concrete_Lean_instance:true,ordinary_opening_complete:false};
files.push(await save(R+"archive_index.json",u.encoded(index),n+"ArchiveIndex"));
const delivery={format:"ADAPTIVE-FIVE-LEAN-ARCHIVE-DELIVERY-V1",files,files_count:files.length,source:load(n+"Source"),recovery:load(n+"RecoveredReceiptPin"),original_files:original.length,scope:r.scope,concrete_Lean_instance:true,ordinary_opening_complete:false};
await save(R+"archive_delivery.json",u.encoded(delivery),n+"ArchiveDelivery");store(n+"ArchiveFiles",files);store(n+"ArchiveComplete",true);
return{key,archive:load(n+"ArchiveDeliveryPin"),files:files.length,original_files:original.length,gzip_bytes:gzip.bytes};
}