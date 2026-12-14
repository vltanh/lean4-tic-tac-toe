async function recoverBoundOriginal(key,namespace){
 const{u,fn,save}=eval("("+load("r172:UtilCode")+")")(),n=namespace+":"+key,p=load(n+"ReceiverProduction"),spec=load(n+"LaunchSpec"),refs=load(n+"ActualRefs"),observed=load(n+"Observed");
 u.ok(load(n+"PreoutputReady")&&load(n+"OriginalLogReadAttempted")&&load(n+"SuccessfulOriginalLogRetrievals")===1,"Frozen once-read original");
 const names=["primary32","primary32ref"].includes(spec.kind)?["decode.js","manifest.js","stream.js","check_receipt.js"]:spec.kind==="family44"?["decode.js","manifest.js","stream.js","receipts.js"]:["h54080","seven","exceptional3","exceptional4","exceptional5","exceptional6","h634","h53090","h53090p2","h54484","h620","h5eight20","h5eight20lazy","h5pair49109","h64","adaptivefive","adaptiveten","regularh7","regularh7four","adaptivefive003"].includes(spec.kind)?["decode_log.js","check_manifest.js","stream_files.js","check_receipts.js"]:null;
 u.ok(names&&load(n+"OriginalLogRaw")&&refs&&observed,"Bound original and receiver");
 const makeSHA=fn(load("resume:streamSHA")),decoded=fn(p[names[0]])(load(n+"OriginalLogRaw"),u,makeSHA);store(n+"Decoded",decoded);
 const plan=fn(p[names[1]])(decoded,u,refs,observed);store(n+"RecoveryPlan",plan);
 const transport=await fn(p[names[2]])(decoded,plan,u,makeSHA);store(n+"Transport",transport);
 let receipt=fn(p[names[3]])(transport,u,refs,observed);if(typeof receipt==="string")receipt=u.parse(receipt);
 if(["adaptivefive","adaptiveten","regularh7","regularh7four","adaptivefive003"].includes(spec.kind)&&receipt.sourceCompletionAccepted===true){
  u.ok(receipt.status===(["regularh7","regularh7four"].includes(spec.kind)?"ACCEPT_COMPLETE_PRODUCER_REGULAR_H7_SOURCE":"ACCEPT_COMPLETE_PRODUCER_ADAPTIVE_H7_SOURCE"),"Exact adaptive receiver acceptance");
  const producer=load(n+"ProducerProduction"),expectedRaw=producer["expected_data.json"],expected=u.parse(expectedRaw),out=load(n+"Output");
  const runtimeRaw=transport.captured[out+"/runtime.json"],publicRaw=Object.fromEntries(expected.public_roots.map(p=>[String(p.index),transport.captured[out+"/public-"+p.index+".json"]]));
  const comparison=fn(producer["compare_actual_references.js"])(u,expectedRaw,runtimeRaw,publicRaw);
  await save(load(n+"RecoveryPrefix")+"independent_reference_comparison.json",u.encoded({...comparison,source:load(n+"Source"),expected:u.rawMeta(u.bytes(expectedRaw)),actual_runtime:u.rawMeta(u.bytes(runtimeRaw)),actual_publics:Object.fromEntries(Object.entries(publicRaw).map(([k,v])=>[k,u.rawMeta(u.bytes(v))]))}),n+"IndependentReferenceComparison");
  store(n+"ActualReferencesPassed",true);
 }
 if(["exceptional3","exceptional4","exceptional5","exceptional6","primary32ref"].includes(spec.kind)&&receipt.sourceCompletionAccepted===true){
  const expected=load(n+"ExpectedTranscripts"),count=spec.kind==="exceptional3"?3:4;u.ok(expected&&Object.keys(expected).length===count,"Frozen independently checked transcript hashes");
  const actualTranscripts=spec.kind==="primary32ref"?fn(load(namespace+":PrimaryHashSelectorRaw"))(transport,u,refs,receipt):receipt;
  for(const[k,v]of Object.entries(expected))u.ok(actualTranscripts[k]===v,"Independent peer runtime transcript "+k);
  await save(load(n+"RecoveryPrefix")+"peer_transcripts_comparison.json",u.encoded({format:(spec.kind==="primary32ref"?"PRIMARY32":spec.kind==="exceptional6"?"EXCEPTIONAL6":spec.kind==="exceptional5"?"EXCEPTIONAL5":spec.kind==="exceptional4"?"EXCEPTIONAL4":"EXCEPTIONAL3")+"-ORIGINAL-PEER-TRANSCRIPTS-COMPARISON-V1",source:load(n+"Source"),expected,actual:Object.fromEntries(Object.keys(expected).map(k=>[k,actualTranscripts[k]])),all_expected_equal:true,expected_count:count,reference_is_V8:true,actual_is_original_source:true}),n+"PeerTranscriptsComparison");
 }
 store(n+"RecoveredReceipt",receipt);store(n+"SourceAccepted",receipt.sourceCompletionAccepted===true);
 const pin=await save(load(n+"RecoveryPrefix")+"recovery_receipt.json",u.encoded(receipt),n+"RecoveredReceipt");
 return{key,receipt:pin,status:receipt.status,source_accepted:receipt.sourceCompletionAccepted===true,source:load(n+"Source"),original_log_retrievals:1};
}