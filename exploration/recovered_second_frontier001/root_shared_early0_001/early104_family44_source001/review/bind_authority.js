function bindFamily44Authority(u,git,deriveStatic,refs){
 const pin=raw=>({git_blob:git.gitBlob(u.bytes(raw)),...u.rawMeta(u.bytes(raw))});
 u.ok(pin(refs.baseline_authority).git_blob==="20a1685193ec86e36f1133951fe7626463e7c9ad","Corrected Shared9 code basis only");
 u.ok(pin(refs.candidates).git_blob==="657510cb70e5a6176875f211bb93755cc29d5408","Exact119 retained proposal bytes");
 u.ok(pin(refs.original_archive).git_blob==="5e28467fb1ce563a1ac4bb06498b50a69d338484","Current-only Shared44 archive");
 u.ok(pin(refs.positive_delivery).git_blob==="bd26218f0c1f2d0c65a042c907ba2275d44234d5","Missing-leaf provenance packet");
 u.ok(pin(refs.positive_audit).git_blob==="b4666eddac4982fe2d9eb75cea830c80c993ba36","Missing-leaf local/matching replay");
 u.ok(pin(refs.rederivation_delivery).git_blob==="8393ded542843bdeb4a02264085bdc466ef942ee","Independent family44 candidate packet");
 const baseline=JSON.parse(refs.baseline_authority),g=eval("("+refs.geometry+")")(),c=JSON.parse(refs.candidates);
 const shape=deriveStatic(u,g,c),prefix="exploration/recovered_second_frontier001/root_shared_early0_001/early104_family44_source001";
 const names=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","verify.py","driver.py","delivery.py"];
 u.ok(u.same(Object.keys(refs.code).sort(),names.slice().sort()),"Ten production files");
 const code=Object.fromEntries(names.map(name=>[prefix+"/"+name,pin(refs.code[name])]));
 const existing=baseline.existing_files.slice().sort(),existingPins={};
 for(const path of existing){u.ok(typeof refs.existing[path]==="string"&&u.same(pin(refs.existing[path]),baseline.files[path]),"Inherited pin "+path);existingPins[path]=baseline.files[path];}
 const archive=JSON.parse(refs.original_archive),delivery=JSON.parse(refs.rederivation_delivery);
 const candidateInput={path:prefix+"/seeds/candidates.json",...pin(refs.candidates)};
 const files={...existingPins,...code,[candidateInput.path]:pin(refs.candidates)};
 const phases=["assemble","native","public000","runtime000","guards","aggregate"];
 u.ok(Object.keys(files).length===32&&existing.length===21,"Exact static closure");
 const origin={format:"SHARED44-FAMILY44-119-PROPOSALS-V1",
  all_old_rows_are_proposals_only:true,new_missing_leaf_is_proposal_only:true,candidate_audit_supplies_no_validity:true,
  original_source:archive.source,original_source_binding:archive.source_binding,
  original_recovery_receipt:archive.files.find(p=>p.path.endsWith("/recovered_receipt.json")),
  original_pool_blobs:archive.files.filter(p=>p.path.endsWith("/candidates.json")).map(p=>p.git_blob),
  original_archive:pin(refs.original_archive),new_missing_leaf_delivery:pin(refs.positive_delivery),
  new_missing_leaf_audit:pin(refs.positive_audit),fresh_rederivation:pin(refs.rederivation_delivery),
  compact_candidates:pin(refs.candidates),selected_family_values:[44],
  original_pool_rows_retained:118,new_missing_leaf_rows_retained:1,
  before_O6_roots:[26993,132824],chosen_O6_replies:[104,24],fixed_O6_30_expansion:false};
 u.ok(origin.original_pool_blobs.length===3&&delivery.candidate_only===true&&delivery.ordinary_source_accepted===false,"Candidate provenance only");
 const authority={format:"EARLY104-FAMILY44-AUTHORITY-V1",prefix,basis:"6f5587e3258457ea1b713ae50fbbb7908cba6bdb",
  code,runtime_inputs:baseline.runtime_inputs,native_inputs:baseline.native_inputs,theorem_input:baseline.theorem_input,
  candidate_input:candidateInput,candidate_origin:origin,files,existing_files:existing,new_files:Object.keys(code).concat(candidateInput.path).sort(),
  absent_initializers:baseline.absent_initializers,scope:shape.scope,statistics:shape.statistics,expected_candidate_rows:119,
  expected_closures:{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43},
  public_batches:1,runtime_batches:1,phase_names:phases,complete_export_files:22,
  candidate_inputs_supply_no_validity:true,generic_theorem_is_not_a_concrete_LocalBook_instance:true,
  whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
 return u.encoded(authority);
}