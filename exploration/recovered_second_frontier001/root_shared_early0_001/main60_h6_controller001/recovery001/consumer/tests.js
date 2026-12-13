function runMain60H6ReceiptTests(check,u,refs,geometry,makeFixtureTools,selection) {
 const f=makeFixtureTools(u,refs,geometry),P=f.P,OUT=f.OUT,tests=[];
 const add=(name,edit,mode,expected,editRefs)=>tests.push({name,edit,mode,expected,editRefs});
 add("synthetic_complete_accept",()=>{},"status","ACCEPT_COMPLETE_PRODUCER_H6_CONTROLLER");
 add("no_manifest_is_diagnostic",(s,v)=>{if(s==="transport")v.manifest=null;},"status","DIAGNOSTIC_NO_MANIFEST");
 add("incomplete_stream_is_diagnostic",(s,v)=>{if(s==="transport")v.allFilesHashChecked=false;},"status","DIAGNOSTIC_INCOMPLETE_TRANSPORT");
 add("partial_export_is_diagnostic",(s,v)=>{if(s==="manifest"){v.complete_local_H6_controller=false;v.validation_error="synthetic partial";delete v.files[P+"/verified.json"];}if(s==="transport"){delete v.filePins[P+"/verified.json"];delete v.captured[P+"/verified.json"];}},"status","DIAGNOSTIC_PARTIAL_PRODUCER");
 add("wrong_source_job",(s,v)=>{if(s==="observed")v.job_id="150938674264";},"reject","observed source job_id");
 add("failed_source_cannot_complete",(s,v)=>{if(s==="observed")v.job_conclusion="failure";},"reject","completed successful observed source job");
 add("reference_byte_change",()=>{},"reject","frozen reference authority",r=>({...r,authority:r.authority+" "}));
 add("opening_scope_inflation",(s,v)=>{if(s==="manifest")v.ordinary_opening_complete=true;},"reject","manifest scope");
 add("orphan_transport_object",(s,v)=>{if(s==="transport")v.unreferencedObjects=["objects/unused.gz"];},"reject","no orphan objects");
 add("missing_transport_file",(s,v)=>{if(s==="transport")v.missingFiles=[OUT+"/runtime.json"];},"reject","no missing files");
 add("misnumbered_part",(s,v)=>{if(s==="manifest")Object.values(v.files)[0].parts[0].number=1;},"reject","part ordinal");
 add("shifted_part_offset",(s,v)=>{if(s==="manifest")Object.values(v.files)[0].parts[0].offset=1;},"reject","part offset");
 add("flags_census_change",(s,v)=>{if(s==="transport")v.binarySummaries[OUT+"/h6_flags.bin"].counts[1]--;},"reject","exact binary census");
 add("flags_zero_index_change",(s,v)=>{if(s==="transport")v.binarySummaries[OUT+"/h6_flags.bin"].zero_indices[0]++;},"reject","exact binary census");
 add("retimed_flag_index_change",(s,v)=>{if(s==="transport")v.binarySummaries[OUT+"/h6_flags.bin"].three_indices[0]++;},"reject","exact independently derived three indices");
 add("multiplicity_three_index_change",(s,v)=>{if(s==="transport")v.binarySummaries[OUT+"/x7_multiplicity.bin"].three_indices[0]--;},"reject","exact independently derived three indices");
 add("multiplicity_interface_sum_change",(s,v)=>{if(s==="transport")v.binarySummaries[OUT+"/x7_multiplicity.bin"].sum++;},"reject","exact binary census");
 add("native_interface_census_change",(s,v)=>{if(s==="receipts")v.geometry.native.legal_X7_interfaces--;},"reject","exact native census");
 add("admission_digest_change",(s,v)=>{if(s==="receipts")v.geometry.admission_sha256="0".repeat(64);},"reject","independent admission transcript");
 add("geometry_premise_omitted",(s,v)=>{if(s==="receipts")delete v.geometry.proof_inputs[Object.keys(v.geometry.proof_inputs)[0]];},"reject","geometry1149 inputs");
 add("runtime_handoff_count_change",(s,v)=>{if(s==="receipts")v.runtime.runtime_handoffs_checked--;},"reject","runtime exact counts");
 add("finite_remaining_count_change",(s,v)=>{if(s==="receipts")v.runtime.remaining_counts["1"]--;},"reject","finite handoffs");
 add("payload_identity_flag_missing",(s,v)=>{if(s==="receipts")v.runtime.all_payload_identities_preserved=false;},"reject","all_payload_identities_preserved");
 add("unbound_loaded_module",(s,v)=>{if(s==="receipts"){v.runtime.loaded_repository_python.push("unbound/proposal.py");v.runtime.loaded_repository_python.sort();}},"reject","bound loaded Python module");
 add("virtual_OWIN_treated_as_draw",(s,v)=>{if(s==="receipts"){const a=v.runtime.ordinary_fixtures[0];a.result="DRAW";a.steps=57;}},"reject","ordinary stopping of virtual fixture");
 add("premature_DRAW",(s,v)=>{if(s==="receipts")v.runtime.ordinary_fixtures.at(-1).steps=56;},"reject","full-board draw steps");
 add("completed_child_input_omitted",(s,v)=>{if(s==="aggregate")delete v.report.completed_child_inputs[Object.keys(v.report.completed_child_inputs)[0]];},"reject","completed exact child inputs");
 add("aggregate_input_omitted",(s,v)=>{if(s==="aggregate")delete v.report.proof_inputs[Object.keys(v.report.proof_inputs)[0]];},"reject","exact1153 receipt closure");
 add("child_archive_replay_claim",(s,v)=>{if(s==="aggregate")v.report.child_archive_replayed=true;},"reject","no child archive replay");
 add("default_receipt_byte_difference",(s,v)=>{if(s==="captured")v[P+"/verified.json"]+=" ";},"reject","byte-identical default and run receipt");
 add("default_constructor_failed",(s,v)=>{if(s==="receipts")v.performance.fresh_no_argument_default_passed=false;},"reject","real no-argument default passed");
 add("failed_driver",(s,v)=>{if(s==="driver")v.driver.failed=true;},"reject","successful driver");
 add("phase_nonzero_exit",(s,v)=>{if(s==="driver")v.driver.phases[1].returncode=1;},"reject","successful phase exit");
 add("different_verifier_command",(s,v)=>{if(s==="driver")v.driver.phases[1].argv[3]+=".changed";},"reject","exact verify command");
 add("wrong_child_restore_count",(s,v)=>{if(s==="receipts")v.restoreLog[0].restored_files--;},"reject","completed child restoration log");
 add("wrong_completion_log",(s,v)=>{if(s==="receipts")v.verifyLog.at(-1).runtime_handoffs--;},"reject","completion log");
 add("termination_probe_failed",(s,v)=>{if(s==="receipts")v.preflight.wait=false;},"reject","real-signal preflight receipt");
 const chosen=selection===undefined?tests.map((_,i)=>i):selection;const results=[];
 for(const index of chosen){const t=tests[index];u.ok(!!t,"test index");let result,error=null;
  try{const fixture=f.build(t.edit);result=check(fixture.transport,u,t.editRefs?t.editRefs(refs):refs,fixture.observed);}
  catch(e){error=String(e.message||e);}
  const passed=t.mode==="reject"?!!error&&error.includes(t.expected):!error&&result.status===t.expected&&(t.mode!=="status"||t.expected!=="ACCEPT_COMPLETE_PRODUCER_H6_CONTROLLER"||Object.keys(result.default_inputs).length===1154);
  results.push({index,name:t.name,passed,expected:t.expected,actual:error||(result&&result.status)});
 }
 return{format:"MAIN60-H6-RECEIPT-CONSUMER-SYNTHETIC-TESTS-V1",test_count:tests.length,selected:chosen,passed:results.filter(r=>r.passed).length,results,
 actual_H6_output_used:false,python_or_native_executed:false,scope:"Malformed receipt bodies are rebuilt with matching file/manifest pins, so semantic checks are exercised rather than only stale hashes. Gzip bytes are fabricated trusted-transport placeholders; transport correctness is tested separately."};
}
