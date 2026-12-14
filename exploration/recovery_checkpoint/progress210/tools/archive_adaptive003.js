async function archiveAdaptiveFive003Original(key,namespace){
const {u,git,repo,save}=eval("("+load("r172:UtilCode")+")")(),n=namespace+":"+key,t=load(n+"Transport"),d=load(n+"Decoded"),r=load(n+"RecoveredReceipt"),prefix=load(n+"Prefix"),out=load(n+"Output"),rp=prefix+"/recovery001/";
u.ok(load(n+"LaunchSpec").kind==="adaptivefive003"&&r.sourceCompletionAccepted===true&&load(n+"ActualReferencesPassed")===true&&load(n+"SuccessfulOriginalLogRetrievals")===1,"Accepted once-read five-root adaptive source");
u.ok(r.status==="ACCEPT_COMPLETE_PRODUCER_ADAPTIVE_H7_SOURCE"&&r.original_files===26&&r.default_input_count===47,"Exact frozen source dimensions");
u.ok(Object.keys(t.binaryBase64||{}).length===0&&Object.keys(t.captured).length===26&&Object.keys(d.objects).length===26,"Exact text/gzip export counts");
const files=[],original=[];
for(const[path,raw]of Object.entries(t.captured).sort(([a],[b])=>a<b?-1:1)){
 u.ok(typeof raw==="string","Captured text");u.checked(u.bytes(raw),t.filePins[path],32<<20);
 const pin=await save(path,raw,null);files.push(pin);original.push(pin);
}
store(n+"OriginalFilePins",original);
const gzips=[],b64map={};
for(const[name,obj]of Object.entries(d.objects).sort(([a],[b])=>a<b?-1:1)){
 const base=obj.compressedBase64,bytes=base===""?new Uint8Array(0):u.b64decode(base);u.checked(bytes,obj.gzip,32<<20);
 const z=await tools.mcp__codex_apps__github_create_blob({repository_full_name:repo,content:base,encoding:"base64"});
 u.ok(!z.isError&&z.structuredContent.sha===git.gitBlob(bytes),"Original compressed blob");
 const p={path:rp+"original_gzip/"+name,...u.rawMeta(bytes),git_blob:z.structuredContent.sha};
 gzips.push(p);files.push(p);b64map[p.git_blob]=base;
}
store(n+"GzipPins",gzips);store(n+"GzipBase64Map",b64map);
const manifestPin=await save(rp+"original_manifest.json",d.manifest.rawText,n+"OriginalManifest");
files.push(manifestPin,load(n+"OriginalLogPin"),load(n+"RecoveredReceiptPin"));
const verified=u.parse(t.captured[out+"/verified.json"]),perf=u.parse(t.captured[out+"/performance.json"]),defaults={...verified.proof_inputs};
u.ok(Object.keys(defaults).length===45&&perf.proof_inputs===45&&perf.explicit_proof_inputs===46&&perf.default_proof_inputs===47&&perf.fresh_explicit_and_no_argument_defaults_passed===true,"Actual completed constructor cardinalities");
for(const path of [out+"/verified.json",prefix+"/complete.json"]){
 u.ok(!defaults[path],"New exact completion boundary");defaults[path]=u.rawMeta(u.bytes(t.captured[path]));
}
u.ok(u.same(defaults,r.default_inputs)&&Object.keys(defaults).length===47,"Independent receiver exact default map");
const bp=await save(rp+"default_proof_inputs.json",u.encoded(defaults),n+"DefaultBoundary");files.push(bp);
const ip=original.find(p=>p.path===out+"/verified.json"),ep=original.find(p=>p.path===out+"/performance.json"),cp=original.find(p=>p.path===prefix+"/complete.json");
u.ok(ip&&ep&&cp&&files.every(Boolean)&&files.length===56&&new Set(files.map(p=>p.path)).size===56,"Exact archive file pins");
store(n+"InternalReceiptPin",ip);store(n+"DefaultEvidencePin",ep);store(n+"CompleteDescriptorPin",cp);
const index={format:"ROOT-COMPLETE-ADAPTIVE003-ORIGINAL-ARCHIVE-INDEX-V1",source:load(n+"Source"),binding:load(n+"SourceBindingPin"),preoutput:load(n+"PreoutputPin"),status:r.status,source_completion_accepted:true,ordinary_opening_complete:false,original_log_retrievals:1,original_files:26,original_gzip_objects:26,original_gzip_bytes:gzips.reduce((s,p)=>s+p.bytes,0),gzip_staged_readback_pending:true,default_proof_inputs:bp,default_map_provenance:{source:"independent receiver reconstruction",verified_45_input_map:ip,completed_descriptor:cp,completed_constructor_evidence:ep,standalone_producer_default_contract_emitted:false},independent_reference_comparison:load(n+"IndependentReferenceComparisonPin"),files};
const ix=await save(rp+"archive_index.json",u.encoded(index),n+"ArchiveIndex");files.push(ix);
const delivery={format:"ROOT-COMPLETE-ADAPTIVE003-ORIGINAL-ARCHIVE-DELIVERY-V1",source:load(n+"Source"),status:r.status,source_completion_accepted:true,original_log_retrievals:1,original_file_count:26,original_gzip_objects:26,original_gzip_bytes:index.original_gzip_bytes,original_gzip_staged_readback_pending:true,all_text_readbacks_exact:true,files};
const dp=await save(rp+"archive_delivery.json",u.encoded(delivery),n+"ArchiveDelivery");store(n+"ArchiveFiles",files);store(n+"ArchiveComplete",true);
return{key,delivery:dp,files:files.length,original_files:26,gzip_objects:26,gzip_bytes:index.original_gzip_bytes,bare_default:bp,internal:ip,default_evidence:ep};
}