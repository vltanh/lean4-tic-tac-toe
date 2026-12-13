function runForce30FreeO7ReceiptTests(check,u,refs,derive,makeFixtureTools,range) {
 const f=makeFixtureTools(u,refs,derive),tests=[],meta=s=>u.rawMeta(u.bytes(s));
 const add=(name,edit,mode,expected,editRefs)=>tests.push({name,edit,mode,expected,editRefs});
 add("complete_synthetic_receipt",()=>{},"status","ACCEPT_COMPLETE_PRODUCER_FREE_O7_SOURCE_AND_H6");
 add("no_manifest_is_diagnostic",(s,v)=>{if(s==="transport"){v.manifest=null;v.hasManifest=false;}},"status","DIAGNOSTIC_NO_MANIFEST");
 add("incomplete_transport_is_diagnostic",(s,v)=>{if(s==="transport"){v.allFilesHashChecked=false;v.missingFiles=[f.OUT+"/runtime.json"];}},"status","DIAGNOSTIC_INCOMPLETE_TRANSPORT");
 add("partial_producer_is_diagnostic",(s,v)=>{if(s==="transport")v.manifestClaimsComplete=false;},"status","DIAGNOSTIC_PARTIAL_PRODUCER");
 add("wrong_observed_job",(s,v)=>{if(s==="observed")v.job_id++;},"reject","Observed source job_id");
 add("failed_original_cannot_complete",(s,v)=>{if(s==="observed")v.job_conclusion="failure";if(s==="transport")v.sourceJobSuccess=false;},"reject","Completed successful original producer");
 add("authority_reference_byte_change",()=>{},"reject","Exact frozen reference authority",r=>({...r,authority:r.authority+" "}));
 add("finite_reference_byte_change",()=>{},"reject","Exact frozen reference finite",r=>({...r,finite:r.finite+" "}));
 add("transport_binding_changed",(s,v)=>{if(s==="transport")v.sourceBinding.sha256="0".repeat(64);},"reject","Transport launch binding");
 add("orphan_object_rejected",(s,v)=>{if(s==="transport")v.unreferencedObjects=["objects/orphan.gz"];},"reject","No orphan objects");
 add("opening_scope_inflation",(s,v)=>{if(s==="manifest")v.ordinary_opening_complete=true;},"reject","ordinary_opening_complete");
 add("wrong_manifest_completion",(s,v)=>{if(s==="manifest")v.complete_local_H6_controller=false;},"reject","Completed source manifest");
 add("wrong_restoration_module_pin",(s,v)=>{if(s==="manifest")v.restore_recipe.module_pin.sha256="0".repeat(64);},"reject","Frozen permanent restoration recipe");
 add("extra_export_file",(s,v)=>{if(s==="captured")v[f.OUT+"/extra.json"]="{}\n";},"reject","Exact20 export files");
 add("binary_geometry_byte_change",(s,v)=>{if(s==="binary")v.flags[0]=1;},"reject","Exact flags and multiplicity");
 add("binary_multiplicity_change",(s,v)=>{if(s==="binary")v.mult[0]=1;},"reject","Exact flags and multiplicity");
 add("binary_summary_changed",(s,v)=>{if(s==="transport")v.binarySummaries[f.OUT+"/flags.bin"].sum=1;},"reject","Flags summary");
 add("selector_illegal_token",(s,v)=>{if(s==="binary"){v.coverage[0]=255;v.coverage[1]=255;}},"reject","Selector token");
 add("selector_omits_direct_root",(s,v)=>{if(s==="binary")for(let i=0;i<4;i++)v.coverage[i]=0;},"reject","Exact direct/finite partition");
 add("finite_index_offset_shift",(s,v)=>{if(s==="data")v.index.entries[0].offset=1;},"reject","Exact indexed finite bytes");
 add("finite_index_input_changed",(s,v)=>{if(s==="data")v.index.entries[0].input="other.json";},"reject","Exact finite candidate input");
 add("finite_stats_claim_changed",(s,v)=>{if(s==="data")v.index.statistics.callbacks--;},"reject","Finite statistics and terminal signature");
 add("numeric_book_order_regression",(s,v)=>{if(s==="data"){v.policy=u.encoded(u.parse(v.policy));const p=meta(v.policy);v.index.policies=p;Object.assign(v.index.entries[0],p);}},"reject","Canonical finite entry");
 add("finite_missing_legal_child",(s,v)=>{if(s==="data"){const entry=u.parse(v.policy);delete entry.node.book["2"];v.policy=f.encoded(entry);const p=meta(v.policy);v.index.policies=p;Object.assign(v.index.entries[0],p);}},"reject","Exact finite child keys");
 add("finite_false_OWIN_edge",(s,v)=>{if(s==="data"){const entry=u.parse(v.policy);entry.node.book["2"]=[3,"OWIN"];v.policy=f.encoded(entry);const p=meta(v.policy);v.index.policies=p;Object.assign(v.index.entries[0],p);}},"reject","Actual ordinary OWIN");
 add("assembly_unresolved_root",(s,v)=>{if(s==="reports")v.selection.unresolved_indices=[4022];},"reject","No unresolved assembly roots");
 add("native_matching_count_changed",(s,v)=>{if(s==="reports")v.native.native.fresh_actual_matchings--;},"reject","Fresh native matching gate");
 add("native_selection_claims_validity",(s,v)=>{if(s==="reports")v.selection.native_selection.complete_matching_binding_gate=true;},"reject","Fresh native selection report");
 add("public_terminal_digest_changed",(s,v)=>{if(s==="reports")v.certificates.terminal_sha256="0".repeat(64);},"reject","Fresh public certificate report");
 add("runtime_pure_leaf_omitted",(s,v)=>{if(s==="reports")v.runtime.public_pure_leaf_checks--;},"reject","Exact source runtime census");
 add("runtime_payload_identity_claim_removed",(s,v)=>{if(s==="reports")v.runtime.all_finite_callback_payloads_preserved=false;},"reject","all_finite_callback_payloads_preserved");
 add("runtime_39input_closure_changed",(s,v)=>{if(s==="reports")delete v.runtime.proof_inputs[f.P+"/authority.json"];},"reject","Runtime39 prepared inputs");
 add("loaded_unbound_module",(s,v)=>{if(s==="reports")v.runtime.loaded_repository_python.push("zz_unknown.py");},"reject","Loaded Python module has exact input pin");
 add("H6_interface_digest_changed",(s,v)=>{if(s==="reports")v.h6.handoff_sha256="0".repeat(64);},"reject","Independent full12882-interface transcript");
 add("H6_ordinary_win_count_changed",(s,v)=>{if(s==="reports")v.h6.actual_OWIN_leaves--;},"reject","Exact H6 runtime census");
 add("H6_opaque_payload_count_too_small",(s,v)=>{if(s==="reports")v.h6.child_opaque_public_payloads=12880;},"reject","Bounded genuine child payload allocations");
 add("premature_DRAW_check_omitted",(s,v)=>{if(s==="reports")v.h6.premature_DRAW_rejected=false;},"reject","Premature DRAW guard exercised");
 add("fixture_path_changed",(s,v)=>{if(s==="reports")v.h6.virtual_full_board_plays[v.h6.virtual_full_board_plays.length-1].finite_path=[34,3];},"reject","Exact fixture source/path/virtual transcript");
 add("ordinary_terminal_kind_invented",(s,v)=>{if(s==="reports")v.h6.ordinary_terminal_kinds=["DRAW","OWIN"];},"reject","Only observed ordinary terminal kinds");
 add("receipt_45input_closure_changed",(s,v)=>{if(s==="verified")delete v.proof_inputs[f.OUT+"/runtime.json"];},"reject","Exact completed45-input joint receipt");
 add("receipt_parent_scope_inflated",(s,v)=>{if(s==="verified")v.whole_H6_router_complete=true;},"reject","Exact completed45-input joint receipt");
 add("default_verified_pin_changed",(s,v)=>{if(s==="default")v.verified.sha256="0".repeat(64);},"reject","Exact original default descriptor");
 add("both_defaults_not_tested",(s,v)=>{if(s==="performance")v.fresh_no_argument_source_and_H6_defaults_passed=false;},"reject","Both real no-argument defaults");
 add("default_closure_count_changed",(s,v)=>{if(s==="performance")v.default_proof_inputs=46;},"reject","Default and receipt closure counts");
 add("driver_child_unreaped",(s,v)=>{if(s==="driver")v.unreaped_children=[123];},"reject","All managed children reaped");
 add("driver_phase_input_changed",(s,v)=>{if(s==="driver")v.phases[0].argv[5]="0".repeat(64);},"reject","Exact phase authority and output");
 add("driver_phase_exit_failed",(s,v)=>{if(s==="driver")v.phases[1].returncode=1;},"reject","Successful phase exit");
 add("last_verifier_log_changed",(s,v)=>{if(s==="captured"){v[f.OUT+"/verify.log"]='{"wrong":true}\n';const d=u.parse(v[f.OUT+"/driver_report.json"]);d.phases[1].log=meta(v[f.OUT+"/verify.log"]);v[f.OUT+"/driver_report.json"]=f.encoded(d);}},"reject","Actual verifier final log");
 const chosen=range?tests.slice(range[0],range[1]):tests,results=[];
 for(const t of chosen){let actual,error=null,result=null;try{const fixture=f.build(t.edit),r=t.editRefs?t.editRefs(fixture.refs):fixture.refs;result=check(fixture.transport,u,r,fixture.observed);actual=result.status;}catch(e){error=e.message;}
  const passed=t.mode==="reject"?error!==null&&error.includes(t.expected):error===null&&actual===t.expected;
  results.push({name:t.name,passed,expected:t.expected,actual:error?"rejected: "+error:actual});
 }
 return{format:"FORCE30-FREE-O7-RECEIPT-SYNTHETIC-TESTS-V1",total_cases:tests.length,selected_cases:results.length,passed:results.filter(r=>r.passed).length,results,synthetic:true,original_source_outputs_used:false,fixture_matching_or_local_game_validity_asserted:false,fixture_supports:f.K,fixture_finite_signature:f.binding.finite_policy_terminal_sha256};
}

