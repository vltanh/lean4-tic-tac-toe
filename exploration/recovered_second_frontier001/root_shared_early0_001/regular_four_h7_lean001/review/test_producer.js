function testRegularFourLeanProducer(u,git,factory,raws,refs,external){
"use strict";const ok=u.ok,clone=x=>JSON.parse(JSON.stringify(x)),api=factory(u,git),base=api.audit(raws,refs,external),authority=JSON.parse(raws.authority),cases=[];
const add=(name,change,error)=>cases.push({name,change,error});
add("exact_actual_bound_frozen_authority",a=>a,null);
add("stale16_authority_census",a=>{a.expected.max_local_cells=16;},"exact family census");
add("inflated18_authority_census",a=>{a.expected.max_local_cells=18;},"exact family census");
add("missing_authority_dimension",a=>{delete a.expected.max_local_cells;},"exact family census");
add("unchanged_dimension_mislabeled_changed",a=>{a.local_dimension_census.changed_family_expectation=true;},"explicit unchanged family dimension census");
add("wrong_literal_root",a=>{a.scope_indices[0]=52622;},"literal H7 scope");
add("extra_root_count",a=>{a.expected.H7_positions=5;},"exact family census");
add("wrong_selected_mask",a=>{a.selected_mask_sha256.H7="0".repeat(64);},"exact selected masks");
add("wrong_accepted_source_archive",a=>{a.source_provenance.accepted_archive="0".repeat(40);},"entire accepted source chain");
add("wrong_actual_native_head",a=>{a.source_provenance.actual_native_source.head_sha="0".repeat(40);},"actual accepted source identity");
add("wrong_frozen_native_basis",a=>{a.source_provenance.native_frozen_basis=a.basis;},"native frozen input chain");
add("research_basis_used_as_premise",a=>{a.basis=a.launch_basis;},"separate immutable public and launch bases");
add("wrong_launch_context",a=>{a.launch_basis=a.source_provenance.native_frozen_basis;},"separate immutable public and launch bases");
add("legacy_generated_file_cap128",a=>{a.resource_plan.generated_source_files=128;},"exact resource plan");
add("larger_generated_byte_budget",a=>{a.resource_plan.generated_source_bytes*=2;},"exact resource plan");
add("larger_generation_memory",a=>{a.resource_plan.generation_address_space_bytes*=2;},"exact resource plan");
add("larger_compiler_group_RSS",a=>{a.resource_plan.compiler_group_rss_watchdog_bytes*=2;},"exact resource plan");
add("extended_generation_deadline",a=>{a.resource_plan.generation_seconds+=1;},"exact resource plan");
add("larger_proof_node_cap",a=>{a.resource_plan.local_proof_nodes+=1;},"exact resource plan");
add("larger_transport_file_cap",a=>{a.limits.max_files+=1;},"all six transport caps unchanged");
add("multiple_Lean_threads",a=>{a.resource_plan.thread_environment.LEAN_NUM_THREADS="2";},"exact resource plan");
add("unexpected_axiom_whitelist",a=>{a.proof_trust.standard_axioms.push("sorryAx");},"unchanged proof trust and standard axioms");
add("missing_required_kernel_theorem",a=>{a.required_theorems.pop();},"eight exact required kernel declarations");
add("changed_foundational_pin",a=>{a.foundation_files["TicTacToe/Common/Pairing.lean"].sha256="0".repeat(64);},"all23 foundational pins unchanged");
add("changed_auxiliary_lemma_source",a=>{a.auxiliary_source="ordinary-5x5x5/FiveCube/Other.lean";},"auxiliary source unchanged");
add("missing_prior_Two_generated_source",a=>{delete a.workspace.previous_accepted_Lean_files["ordinary-5x5x5/FiveCube/RegularTwoH7/Books.lean"];},"all113 prior adaptive and regular sources preserved");
add("declared_foundation_modification",a=>{a.modified_files["TicTacToe/Common/Pairing.lean"]={};},"no premise modifications");
add("unexpected_isolated_input",a=>{a.files["extra.lean"]={bytes:0,sha256:"0".repeat(64),git_blob:"0".repeat(40)};},"exact36 file map");
add("wrong_expected_Books_bytes",a=>{a.expected_generated["ordinary-5x5x5/FiveCube/RegularFourH7/Books.lean"].bytes+=1;},"three exact expected generated templates");
add("canonicalizer_version_drift",a=>{a.pynauty_version="2.8.8.2";},"exact toolchain canonicalizer action pins");
add("premature_Lean_admission",a=>{a.concrete_Lean_instance=true;},"no premature proof claim");
add("unaccepted_source_claim",a=>{a.source_provenance.native_source_previously_accepted=false;},"accepted source provenance is not a Lean premise");
add("wrong_generator_source_pin",a=>{a.code[a.prefix+"/generate_certificate.py"].sha256="0".repeat(64);},"exact isolated code and unchanged auxiliary");
add("wrong_counter_reply",a=>{a.expected.reply_O7=33;},"exact family census");
add("missing_leaf_binding",a=>{a.expected.pure_leaf_bindings=435;},"exact family census");
add("stale_Two_inventory_formula",a=>{a.resource_plan.generated_lean_files_exact_formula="ceil(local_proofs/112)+11";},"exact resource plan");
const results=cases.map((test,index)=>{
 const a=clone(authority);test.change(a);let error=null,accepted=false;
 try{api.checkAuthority(a,base.context);accepted=true;}catch(e){error=String(e.message);}
 ok(test.error===null?accepted:!accepted&&error.includes(test.error),"matched authority control "+test.name);
 return{index,name:test.name,layer:"semantic_authority",expected:test.error===null?"accept":"reject",accepted,error,passed:true};
});
const prefix=authority.prefix,byteCases=[
 ["changed_frozen_authority","authority",s=>s+" "],
 ["changed_generator_node_budget","production:"+prefix+"/generate_certificate.py",s=>s.replace("MAX_NODES=10000","MAX_NODES=10001")],
 ["changed_runner_log_budget","production:"+prefix+"/runner.py",s=>s.replace("LOG_CAP=2<<20","LOG_CAP=4<<20")],
 ["changed_workflow_authority_hash","workflow",s=>s.replace(refs.authority.sha256,"0".repeat(64))],
 ["changed_expected_book_proof","expected:Books",s=>s+"\n"]
];
for(const[name,role,mutate]of byteCases){const input={...raws,[role]:mutate(raws[role])};ok(input[role]!==raws[role],"effective byte mutation "+name);let error=null;
 try{api.audit(input,refs,external);}catch(e){error=String(e.message);}
 ok(error&&error.includes("producer git "+role),"frozen producer bytes rejected "+name);results.push({index:results.length,name,layer:"frozen_byte_binding",expected:"reject",accepted:false,error,passed:true});
}
const dimension=eval("("+raws.dimension_controls_checker+")")(u,raws["production:"+prefix+"/generate_certificate.py"],raws["production:"+prefix+"/runner.py"]);
ok(u.encoded(dimension)===raws.dimension_controls,"matched frozen dimension controls");
return{format:"REGULAR-FOUR-H7-LEAN-PRODUCER-CONTROLS-V1",status:"PASS",production_freeze:refs.freeze,auditor:{path:prefix+"/review/check_producer.js",...u.rawMeta(u.bytes(factory.toString())),git_blob:git.gitBlob(factory.toString())},production_frozen_before_matched_tests:true,
 semantic_authority_cases:cases.length,frozen_byte_cases:byteCases.length,dimension_report_authority_cases:dimension.cases.length,dimension_source_mutants:dimension.source_mutations.length,
 total:results.length+dimension.cases.length+dimension.source_mutations.length,passed:results.length+dimension.cases.length+dimension.source_mutations.length,
 results,dimension_controls:dimension,complete_positive_audit:base.report.status,
 production_edits:0,synthetic_only:true,method:"Exact frozen producer audit, independent semantic authority rejection tests, frozen-byte mutations, and source-predicate dimension controls.",
 Python_or_pynauty_execution:false,Lean_kernel_compilation:false,source_admission:false,original_Lean_outputs_read:false,original_log_endpoints_read:0};
}