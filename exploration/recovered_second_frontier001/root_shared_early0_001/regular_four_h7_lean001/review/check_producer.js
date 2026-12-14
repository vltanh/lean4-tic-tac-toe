function makeRegularFourLeanProducerReview(u,git){
"use strict";const ok=u.ok,same=(a,b,m)=>ok(u.same(a,b),m),parse=u.parse,meta=p=>({bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob});
const prefix="exploration/recovered_second_frontier001/root_shared_early0_001/regular_four_h7_lean001";
const expected={H7_positions:4,reply_O7:32,forced_X8:34,pure_leaf_bindings:436,candidate_rows:178,used_supports:178,component_uses:11772,crossing_pairs:9592,adaptive_move_books:4,adaptive_replies_per_book:109,counter_X8_timing_checks:444,max_local_cells:17};
function checkAuthority(a,c){
 const base=c.base;
 ok(a.format==="REGULAR-FOUR-H7-LEAN-AUTHORITY-V1"&&a.prefix===prefix&&a.module==="FiveCube.RegularFourH7","authority family");
 ok(a.basis==="e3202c88679b3ebacc2d52d37fa192ae7fa8f71d"&&a.launch_basis==="775646bdd7e2f4684775b44975f4ea6f7c3f5e50","separate immutable public and launch bases");
 ok(a.toolchain===base.toolchain&&a.pynauty_version===base.pynauty_version&&a.lean_action_commit===base.lean_action_commit,"exact toolchain canonicalizer action pins");
 same(a.expected,expected,"exact family census including17");same(a.scope_indices,[52621,142524,240757,244563],"literal H7 scope");
 same(a.selected_mask_sha256,{H7:"0775938b51bf0529da0f311e78e1f4d8d24a077aaffb7f87d78adab5495798b9",H8:"5a353c168b2d194ef3e390ebf4f9d12bc6ea08e0e82821c3f9ba4513092a09a3"},"exact selected masks");
 same(a.foundation_files,base.foundation_files,"all23 foundational pins unchanged");same(a.foundation_import_graph,base.foundation_import_graph,"all foundational proof terms and imports unchanged");same(a.external_imports,base.external_imports,"external imports unchanged");
 same(a.existing_files,base.existing_files.slice().sort(),"exact30 existing public inputs");
 same(a.new_files,Object.keys(c.newFiles).sort(),"exact6 isolated new inputs");same(a.modified_files,{},"no premise modifications");
 same(a.files,{...Object.fromEntries(base.existing_files.map(p=>[p,base.files[p]])),...c.newFiles},"exact36 file map");
 const own={};for(const n of ["generate_certificate.py","runner.py","AuditRegularFourH7.lean"])own[prefix+"/"+n]=c.newFiles[prefix+"/"+n];own[base.auxiliary_source]=base.files[base.auxiliary_source];
 same(a.code,own,"exact isolated code and unchanged auxiliary");ok(a.auxiliary_source===base.auxiliary_source,"auxiliary source unchanged");same(a.renderer,base.renderer,"generic Lean renderer unchanged");
 for(const[n,file]of [["candidate","candidates"],["bindings","bindings"],["domain","domain"]]){ok(a[n].path===prefix+"/seeds/"+file+".json","seed path "+n);same(meta(a[n]),c.newFiles[a[n].path],"seed pin "+n);}
 same(a.expected_generated,c.expectedGenerated,"three exact expected generated templates");
 const resource=JSON.parse(JSON.stringify(base.resource_plan));
 resource.adaptive_leaf_file_count=14;resource.audit_argv=["lake","env","lean","-j1","-s65536","scripts/AuditRegularFourH7.lean"];
 resource.generated_lean_files_exact_formula="ceil(local_proofs/112)+18";resource.generated_lean_files_upper_bound=108;resource.complete_export_members_upper_bound=115;resource.diagnostic_export_members_upper_bound=116;
 same(a.resource_plan,resource,"exact resource plan; only enumerated family census changes");same(a.limits,base.limits,"all six transport caps unchanged");
 const required=base.required_theorems.map(n=>n.replaceAll("RegularTwoH7","RegularFourH7"));same(a.required_theorems,required,"eight exact required kernel declarations");ok(a.formal_entry_theorem==="FiveCube.RegularFourH7.family_before_O7","concrete entry theorem");
 const trust={...base.proof_trust};delete trust.all_218_selected_bindings_explicit;trust.all_436_selected_bindings_explicit=true;same(a.proof_trust,trust,"unchanged proof trust and standard axioms");
 const d=a.local_dimension_census;ok(d.max_local_cells===17&&d.prior_family_upper_bound===17&&d.changed_family_expectation===false&&d.not_a_resource_limit===true&&d.initial_local_games===194&&d.initial_17_cell_games===44,"explicit unchanged family dimension census");
 ok(a.preflight.actual_pynauty_proof_count===null&&a.preflight.actual_generator_execution_pending===true&&a.preflight.Lean_kernel_compilation_pending===true,"actual proof search and compilation pending");
 ok(a.preflight.candidate_translation_review.git_blob===c.candidateReviewPin.git_blob&&a.preflight.source_acceptance_binding.git_blob===c.bindingPin.git_blob,"review and accepted output binding pinned");
 const p=a.source_provenance,b=c.binding;
 ok(p.accepted_archive===b.archive.git_blob&&p.accepted_record===b.accepted_record.git_blob&&p.accepted_recovery===b.recovery.git_blob&&p.accepted_reference_comparison===b.mandatory_reference_comparison.git_blob&&p.accepted_original_gzip_readback===b.original_gzip_readback.git_blob,"entire accepted source chain");
 ok(p.regular_producer_delivery===b.native_producer.git_blob&&p.regular_producer_freeze===b.native_freeze.git_blob&&p.native_frozen_basis==="3781fcdd53eb8654cbde47d6ff0d6b63fa22600d","native frozen input chain");
 same(p.actual_native_source,b.source,"actual accepted source identity");ok(p.native_source_previously_accepted===true&&p.exact_actual_output_binding.git_blob===c.bindingPin.git_blob&&p.seed_selection_fixed===true&&p.untrusted_seed_git_blob===a.candidate.git_blob&&p.source_admission_claimed_by_Lean_package===false&&p.source_receipts_are_not_Lean_premises===true,"accepted source provenance is not a Lean premise");
 const w=a.workspace;ok(w.isolated_minimal_public_basis===true&&w.public_basis===a.basis&&w.no_cached_project_oleans===true&&w.only_new_family_compiled_in_isolated_workspace===true&&w.final_public_aggregate_CI_separate===true&&w.source_files_copied_after_exact_hash_checks===true&&w.research_foundations_modified===false,"isolated exact public workspace");
 ok(w.public_basis_readbacks.git_blob===c.publicBasisPin.git_blob&&w.launch_basis_foundation_differences.git_blob===c.launchDifferencesPin.git_blob,"public/launch readback records");
 same(w.previous_accepted_Lean_files,c.priorFiles,"all113 prior adaptive and regular sources preserved");ok(w.prior_accepted_generated_files===113&&w.previous_public_Lean_position_count===177&&w.previous_accepted_Lean_results_preserved===true&&w.prior_accepted_public_basis===a.basis,"prior public formal scope");
 for(const k of ["concrete_Lean_instance","ordinary_opening_complete","whole_H6_router_complete","whole_H7_frame_complete"])ok(a[k]===false,"no premature proof claim "+k);
 return{expected,resource_plan:resource,limits:base.limits,required_theorems:required,new_files:6,existing_files:30,foundation_files:23,prior_generated_sources:113};
}
function audit(raws,refs,external){
 same(Object.keys(raws).sort(),Object.keys(refs).sort(),"exact producer review inputs");
 for(const[k,p]of Object.entries(refs)){ok(git.gitBlob(raws[k])===p.git_blob,"producer git "+k);same(u.rawMeta(u.bytes(raws[k])),{bytes:p.bytes,sha256:p.sha256},"producer metadata "+k);}
 const a=parse(raws.authority),freeze=parse(raws.freeze),base=parse(raws.baseline_authority),workflowPort=parse(raws.workflow_port);
 const candidate=eval("("+raws.candidate_checker+")")(u,git,external.candidate.raws,external.candidate.refs);
 ok(u.encoded(candidate)===raws.candidate_review,"fresh complete candidate replay");
 const binding=eval("("+raws.source_binding_checker+")")(u,git,external.binding.raws,external.binding.refs);
 ok(u.encoded(binding)===raws.source_binding,"fresh complete accepted native binding replay");
 ok(freeze.format==="REGULAR-FOUR-H7-LEAN-PRODUCTION-FREEZE-V1"&&freeze.production_frozen_before_matched_tests===true&&freeze.matched_tests_run===false&&freeze.file_count===8&&freeze.files.length===8,"production frozen before matched controls");
 const paths=freeze.files.map(p=>p.path);ok(new Set(paths).size===8,"exact frozen file roster");
 for(const p of freeze.files){const role="production:"+p.path;ok(refs[role]&&u.same(meta(refs[role]),meta(p)),"production frozen raw "+p.path);}
 ok(freeze.authority.git_blob===refs.authority.git_blob&&freeze.workflow.git_blob===refs.workflow.git_blob,"freeze authority/workflow pins");
 const newFiles=Object.fromEntries(freeze.files.filter(p=>p.path.startsWith(prefix+"/")&&!p.path.endsWith("/authority.json")).map(p=>[p.path,meta(p)]));
 ok(Object.keys(newFiles).length===6,"six frozen new source inputs");
 let workflow=raws.baseline_workflow;let replacements=0;
 for(const op of workflowPort.operations){ok(workflow.split(op.old).length-1===op.count,"exact workflow port occurrence");workflow=workflow.split(op.old).join(op.replacement);replacements+=op.count;}
 ok(workflow===raws.workflow&&workflowPort.groups===10&&replacements===28&&workflowPort.target.git_blob===refs.workflow.git_blob,"workflow exact10/28 scope namespace identity port");
 ok(raws.workflow.includes("AUTHORITY_SHA256: "+refs.authority.sha256)&&raws.workflow.includes('assert spec["launch_basis"]=="'+a.launch_basis+'"')&&raws.workflow.includes('assert spec["basis"]=="'+a.basis+'"'),"workflow exact authority and basis binding");
 const expectedGenerated={};for(const name of ["Positions","Books","Strategy"])expectedGenerated["ordinary-5x5x5/FiveCube/RegularFourH7/"+name+".lean"]=u.rawMeta(u.bytes(raws["expected:"+name]));
 const priorFiles={...base.workspace.previous_accepted_Lean_files},twoGeneration=parse(raws.prior_two_generation),twoArchive=parse(raws.prior_two_archive),twoFiles=parse(raws.public_two_mapping).filter(p=>Object.hasOwn(twoGeneration.files,p.path));ok(twoFiles.length===29,"exact accepted Two29 generated sources");for(const p of twoFiles){same({bytes:p.bytes,sha256:p.sha256},twoGeneration.files[p.path],"actual prior generation "+p.path);const archived=twoArchive.files.find(q=>q.path.endsWith("/"+p.path));ok(archived&&u.same(meta(archived),meta(p)),"actual prior archive "+p.path);priorFiles[p.path]=meta(p);}
 const publicBasis=parse(raws.public_basis),launchDifferences=parse(raws.launch_differences);
 ok(publicBasis.basis===a.basis&&Object.keys(publicBasis.files).length===30&&publicBasis.compile_inputs===30&&publicBasis.foundation_inputs===23&&publicBasis.all30_directly_read_at_exact_immutable_commit===true&&publicBasis.all_bytes_sha256_git_blobs_equal_prior_accepted_premises===true,"actual public premise readbacks");
 for(const[path,p]of Object.entries(publicBasis.files)){ok(raws["public:"+path]!==undefined&&git.gitBlob(raws["public:"+path])===p.git_blob,"public source readback "+path);same(meta(p),base.files[path],"same accepted premise "+path);}
 same(launchDifferences.differing,["TicTacToe/Common/Misere.lean","TicTacToe/Common/OrdinarySymmetry.lean","TicTacToe/Common/Pairing.lean"],"three research variations excluded");
 const context={base,newFiles,expectedGenerated,priorFiles,binding,bindingPin:refs.source_binding,candidateReviewPin:refs.candidate_review,publicBasisPin:refs.public_basis,launchDifferencesPin:refs.launch_differences};
 const checked=checkAuthority(a,context);
 same(freeze.scope,a.expected,"frozen exact scope");same(freeze.resource_plan,a.resource_plan,"frozen resource plan");same(freeze.limits,a.limits,"frozen transport plan");same(freeze.required_theorems,a.required_theorems,"frozen required declarations");
 ok(freeze.proof_premise_basis===a.basis&&freeze.launch_basis===a.launch_basis&&freeze.native_frozen_basis===a.source_provenance.native_frozen_basis&&freeze.max_local_cells===17&&freeze.dimension_census_bound_changed===false&&freeze.accepted_prior_family_upper_bound===17,"three exact bases and unchanged17 census");
 ok(freeze.native_source_acceptance_binding.git_blob===refs.source_binding.git_blob&&freeze.native_source_previously_accepted===true&&freeze.Lean_kernel_compilation===false&&freeze.concrete_Lean_instance===false,"frozen accepted input versus pending Lean gate");
 const controls=eval("("+raws.dimension_controls_checker+")")(u,raws["production:"+prefix+"/generate_certificate.py"],raws["production:"+prefix+"/runner.py"]);
 ok(u.encoded(controls)===raws.dimension_controls,"fresh targeted dimension controls");
 const report={format:"REGULAR-FOUR-H7-LEAN-PRODUCER-REVIEW-V1",status:"PASS_ACTUAL_BOUND_FROZEN_PRODUCER",production_freeze:refs.freeze,authority:refs.authority,workflow:refs.workflow,candidate_review:refs.candidate_review,accepted_source_binding:refs.source_binding,
  source_acceptance_bound:true,all8_production_files_exact:true,all36_input_files_exact:true,public_premise_sources:30,unchanged_foundations:23,prior_generated_sources_preserved:113,
  public_compile_basis:a.basis,launch_basis:a.launch_basis,native_frozen_basis:a.source_provenance.native_frozen_basis,scope:checked.expected,
  workflow_port:{groups:10,replacements:28},dimension_controls:{numeric_cases:11,source_mutants:3,expected_maximum:17,prior_family_upper_bound:17,dimension_bound_changed:false},
  all_real_resource_budgets_unchanged:true,resource_plan:checked.resource_plan,limits:checked.limits,
  existing_OneEndpointDefense_unchanged:true,generic_Lean_terms_and_standard_axioms_unchanged:true,
  actual_pynauty_proof_count:null,Python_or_native_execution_here:false,Lean_kernel_compilation:false,source_admission:false,ordinary_opening_complete:false,original_log_endpoints_read:0,production_edits:0};
 return{report,context};
}
return{checkAuthority,audit};
}