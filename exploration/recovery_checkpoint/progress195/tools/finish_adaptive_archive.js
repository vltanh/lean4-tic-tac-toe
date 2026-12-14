async function finishAdaptiveArchive(key,namespace){
const{u,git,save}=eval("("+load("r172:UtilCode")+")")(),n=namespace+":"+key,t=load(n+"Transport"),r=load(n+"RecoveredReceipt"),d=load(n+"Decoded"),prefix=load(n+"Prefix"),out=load(n+"Output"),rp=prefix+"/recovery001/",original=load(n+"OriginalFilePins"),gzips=load(n+"GzipPins"),b64=load(n+"GzipBase64Map");
u.ok(load(n+"LaunchSpec").kind==="adaptivefive"&&r.sourceCompletionAccepted===true&&load(n+"ActualReferencesPassed")===true&&load(n+"SuccessfulOriginalLogRetrievals")===1,"Accepted exact adaptive source");
u.ok(original.length===26&&gzips.length===26&&r.original_files===26&&r.default_input_count===46,"Exact frozen archive dimensions");
for(const p of original){const raw=t.captured[p.path];u.checked(u.bytes(raw),p,32<<20);u.ok(git.gitBlob(raw)===p.git_blob,"Original text Git identity");}
for(const p of gzips){const z=u.b64decode(b64[p.git_blob]);u.checked(z,p,32<<20);u.ok(git.gitBlob(z)===p.git_blob,"Original gzip Git identity");}
const verified=u.parse(t.captured[out+"/verified.json"]),perf=u.parse(t.captured[out+"/performance.json"]),defaults={...verified.proof_inputs};
u.ok(Object.keys(defaults).length===44&&perf.proof_inputs===44&&perf.explicit_proof_inputs===45&&perf.default_proof_inputs===46&&perf.fresh_explicit_and_no_argument_defaults_passed===true,"Actual completed constructor cardinalities");
for(const path of [out+"/verified.json",prefix+"/complete.json"]){u.ok(!defaults[path],"New exact completion boundary");defaults[path]=u.rawMeta(u.bytes(t.captured[path]));}
u.ok(u.same(defaults,r.default_inputs)&&Object.keys(defaults).length===46,"Independent receiver exact default map");
const bp=await save(rp+"default_proof_inputs.json",u.encoded(defaults),n+"DefaultBoundary");
const ip=original.find(p=>p.path===out+"/verified.json"),ep=original.find(p=>p.path===out+"/performance.json"),cp=original.find(p=>p.path===prefix+"/complete.json");
store(n+"InternalReceiptPin",ip);store(n+"DefaultEvidencePin",ep);store(n+"CompleteDescriptorPin",cp);
const files=[...original,...gzips,load(n+"OriginalManifestPin"),load(n+"OriginalLogPin"),load(n+"RecoveredReceiptPin"),bp];
u.ok(files.every(Boolean)&&files.length===56&&new Set(files.map(p=>p.path)).size===56,"Exact archive file pins");
const index={format:"ROOT-COMPLETE-ADAPTIVE-ORIGINAL-ARCHIVE-INDEX-V1",source:load(n+"Source"),binding:load(n+"SourceBindingPin"),preoutput:load(n+"PreoutputPin"),status:r.status,source_completion_accepted:true,ordinary_opening_complete:false,original_log_retrievals:1,original_files:26,original_gzip_objects:26,original_gzip_bytes:gzips.reduce((s,p)=>s+p.bytes,0),gzip_staged_readback_pending:true,default_proof_inputs:bp,default_map_provenance:{source:"independent receiver reconstruction",verified_44_input_map:ip,completed_descriptor:cp,completed_constructor_evidence:ep,standalone_producer_default_contract_emitted:false},independent_reference_comparison:load(n+"IndependentReferenceComparisonPin"),files};
const ix=await save(rp+"archive_index.json",u.encoded(index),n+"ArchiveIndex");files.push(ix);
const delivery={format:"ROOT-COMPLETE-ADAPTIVE-ORIGINAL-ARCHIVE-DELIVERY-V1",source:load(n+"Source"),status:r.status,source_completion_accepted:true,original_log_retrievals:1,original_file_count:26,original_gzip_objects:26,original_gzip_bytes:index.original_gzip_bytes,original_gzip_staged_readback_pending:true,all_text_readbacks_exact:true,files};
const dp=await save(rp+"archive_delivery.json",u.encoded(delivery),n+"ArchiveDelivery");store(n+"ArchiveFiles",files);store(n+"ArchiveComplete",true);return{key,delivery:dp,files:files.length,original_files:26,gzip_objects:26,gzip_bytes:index.original_gzip_bytes,bare_default:bp,internal:ip,default_evidence:ep};
}