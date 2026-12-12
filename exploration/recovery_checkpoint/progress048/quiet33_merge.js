// Merge two authenticated quiet33 candidate journals; infer no new coverage.
function mergeQuiet33(frame, a, b, sourcePins, codec) {
 const expectedCursor = frame==="main" ? 20932 : frame==="midpoint" ? 9556 : -1;
 if(expectedCursor<0)throw Error("Unknown frame");
 for(const v of [a,b]){
  if(v.format!=="QUIET33-CANDIDATE-RECOVERY-BUNDLE-V1"||v.frame!==frame||
     v.candidate_only!==true||v.complete_source!==false||v.error!==null||
     v.checkpoint!=="5279888b1570ea6da9961609257b2dcfebdc423f"||
     v.import_cursor!==expectedCursor)throw Error("Incomplete or mismatched candidate authority");
 }
 if(a.files["inputs.json"].content!==b.files["inputs.json"].content||
    JSON.stringify(a.prepared)!==JSON.stringify(b.prepared))throw Error("Input leases or prepared bytes differ");
 const pin = raw => ({bytes:codec.utf8Bytes(raw).length,sha256:codec.sha256Bytes(codec.utf8Bytes(raw))});
 const file = raw => ({encoding:"utf-8",content:raw,...pin(raw)});
 const seen=new Set(),positive=[];let inputRows=0;
 for(const v of [a,b]){
  const raw=v.files["positive.jsonl"].content;
  if(raw&&!raw.endsWith("\n"))throw Error("Partial candidate journal");
  for(const line of raw.trimEnd().split("\n").filter(Boolean)){
   const item=JSON.parse(line);
   if(item.candidate_only!==true||item.public_checked!==true)throw Error("Unadmitted row");
   const key=JSON.stringify(item.row);inputRows++;
   if(!seen.has(key)){seen.add(key);positive.push(line);}
  }
 }
 const positiveRaw=positive.length?positive.join("\n")+"\n":"";
 const attemptRaw=[a,b].map(v=>v.files["attempts.jsonl"].content).join("");
 if(attemptRaw&&!attemptRaw.endsWith("\n"))throw Error("Partial attempt journal");
 for(const line of attemptRaw.trimEnd().split("\n").filter(Boolean)){
  if(!["UNKNOWN","POSITIVE"].includes(JSON.parse(line).result))throw Error("Unknown attempt result");
 }
 const inputs=a.files["inputs.json"].content;
 const inputPin=pin(inputs);
 for(const v of [a,b]){
  const restart=JSON.parse(v.files["restart.json"].content);
  if(restart.inputs_sha256!==inputPin.sha256||restart.import_cursor!==expectedCursor)throw Error("Restart authority");
 }
 const restart={candidate_only:true,complete_source:false,format:"QUIET33-CANDIDATE-RESTART-V1",
   import_cursor:expectedCursor,inputs_sha256:inputPin.sha256,positive_prefix:pin(positiveRaw)};
 const restartRaw=JSON.stringify(restart)+"\n";
 return {format:"QUIET33-CANDIDATE-RECOVERY-BUNDLE-V1",candidate_only:true,complete_source:false,
   checkpoint:a.checkpoint,frame,job:"merged_"+frame,label:"union001",prepared:a.prepared,
   files:{"inputs.json":file(inputs),"positive.jsonl":file(positiveRaw),"attempts.jsonl":file(attemptRaw),"restart.json":file(restartRaw)},
   import_cursor:expectedCursor,covered_candidates:null,candidate_coverage_reconstruction_required:true,
   provenance:{source_run:48956353346,source_bundles:sourcePins,
     input_positive_records:inputRows,distinct_original_rows:positive.length,
     positive_record_policy:"First complete original record for each distinct allocation row; input order profile0 then profile1.",
     attempts_policy:"Concatenate exact complete attempt journals; these are search-order hints only.",
     input_leases_byte_identical:true,prepared_catalog_and_code_pins_identical:true,
     both_catalog_cursors_complete:true,saved_selectors_restored:false,
     new_actual_certificate_checks_performed_by_merge:false,source_completion_claimed:false}
 };
}
({mergeQuiet33});
