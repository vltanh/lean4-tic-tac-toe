function runMain60ReceiptRegressions(check,u,refs,makeFixture,mutate){
 const tests=[],partial=makeFixture(u,refs,"partial");
 function accept(name,f,expected){const r=check(f.transport,u,f.refs,f.observed);if(r.status!==expected||r.sourceCompletionAccepted!==(expected==="ACCEPT_COMPLETE_PRODUCER_SOURCE"))throw Error("Regression positive "+name);tests.push({name,status:r.status,sourceCompletionAccepted:r.sourceCompletionAccepted,synthetic_transport_assumed:true});}
 function reject(name,f,pattern,rehash=false){let reason=null;try{check(f.transport,u,f.refs,f.observed);}catch(e){reason=String(e);}if(!reason||!pattern.test(reason))throw Error("Regression negative "+name+": "+reason);tests.push({name,rejected:true,reason,rehashed_mutation:rehash});}
 const clone=x=>JSON.parse(JSON.stringify(x));
 accept("valid_partial_omitted_bootstrap",partial,"PARTIAL_DIAGNOSTIC_ONLY");
 const noManifest=clone(partial);Object.assign(noManifest.transport,{manifest:null,hasManifest:false,filePins:{},captured:{},allFilesHashChecked:false});accept("no_manifest",noManifest,"PARTIAL_TRANSPORT_ONLY");
 const missing=clone(partial);Object.assign(missing.transport,{missingFiles:["synthetic-missing.bin"],allFilesHashChecked:false});accept("missing_object_file",missing,"PARTIAL_TRANSPORT_ONLY");
 const wrongJob=clone(partial);wrongJob.observed.job_id=1;reject("wrong_source_job",wrongJob,/observed job_id/);
 const wrongAuthority=clone(partial);wrongAuthority.refs.authority+=" ";reject("wrong_authority_bytes",wrongAuthority,/Exact byte\/hash mismatch/);
 const wrongHead=clone(partial);wrongHead.observed.head_sha="0".repeat(40);reject("wrong_observed_head",wrongHead,/observed head_sha/);
 const promoted=clone(partial);promoted.transport.manifest.value.complete_source=true;promoted.transport.manifest.value.validation_error=null;promoted.transport.manifest.rawText=u.encoded(promoted.transport.manifest.value);promoted.transport.manifest.pin=u.rawMeta(u.bytes(promoted.transport.manifest.rawText));reject("partial_promoted_by_manifest_bit",promoted,/complete bootstrap/);
 const full=makeFixture(u,refs,"complete");accept("valid_complete_metadata",full,"ACCEPT_COMPLETE_PRODUCER_SOURCE");
 const P="exploration/recovered_second_frontier001/winning_attack/main60_whole_source001";
 for(const [name,file,edit,pattern]of [
  ["invalid_finite_remaining","index.json",v=>{v.entries[0].remaining=3;},/index remaining/],
  ["finite_phase_terminal_count_mismatch","checks/finite-legacy31.json",v=>{v.result.statistics.terminals++;},/finite statistics/],
  ["extra_phase_input","checks/native.json",v=>{v.proof_inputs["unexpected.py"]={bytes:0,sha256:"0".repeat(64)};},/phase input closure keys/],
  ["aggregate_opening_claim","verified.json",v=>{v.ordinary_opening_complete=true;},/exact aggregate receipt/],
  ["wrong_default_output_namespace",P+"/complete.json",v=>{v.root+="-wrong";},/default descriptor/],
  ["altered_forcing_restoration_transcript","bootstrap.json",v=>{v.forcing.bundles[0].gzip.sha256="f".repeat(64);},/exact24 restored forcing transport pins/]
 ])reject(name,mutate(full,u,file,edit),pattern,true);
 const failed=clone(full);failed.observed.job_conclusion="failure";failed.transport.sourceJobSuccess=false;reject("failed_API_job_cannot_complete",failed,/completed manifest requires successful source job/);
 const orphan=clone(full);orphan.transport.unreferencedObjects=["orphan.gz"];reject("unreferenced_object_cannot_complete",orphan,/no unreferenced durable objects/);
 return {format:"MAIN60-WHOLE-RECEIPT-CONSUMER-REGRESSIONS-V1",synthetic_only:true,native_or_terminal_evidence:false,transport_authentication_assumed_for_fixture:true,tests,count:tests.length,complete_synthetic_metadata_accepted:true,partial_transports_never_promoted:true};
}
