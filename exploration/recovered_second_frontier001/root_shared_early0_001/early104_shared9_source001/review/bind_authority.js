function bindShared9Authority(u,git,deriveStatic,refs){
 const pin=raw=>({git_blob:git.gitBlob(u.bytes(raw)),...u.rawMeta(u.bytes(raw))});
 u.ok(pin(refs.baseline_authority).git_blob==="ca5ca39352bda08bc3537ade006f42d924d6de23","Accepted Parent94 authority");
 u.ok(pin(refs.candidates).git_blob==="f101461528e2bc687bacf0cbbb0b512b1506b43d","Exact540 original proposals");
 const baseline=JSON.parse(refs.baseline_authority),g=eval("("+refs.geometry+")")(),c=JSON.parse(refs.candidates);
 const shape=deriveStatic(u,g,c),prefix="exploration/recovered_second_frontier001/root_shared_early0_001/early104_shared9_source001";
 const names=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","verify.py","driver.py","delivery.py"];
 u.ok(u.same(Object.keys(refs.code).sort(),names.slice().sort()),"Ten production files");
 const code=Object.fromEntries(names.map(name=>[prefix+"/"+name,pin(refs.code[name])]));
 const existing=baseline.existing_files.slice().sort(),existingPins={};
 for(const path of existing){u.ok(typeof refs.existing[path]==="string"&&u.same(pin(refs.existing[path]),baseline.files[path]),"Inherited pin "+path);existingPins[path]=baseline.files[path];}
 const archive=JSON.parse(refs.original_archive),delivery=JSON.parse(refs.rederivation_delivery);
 const candidateInput={path:prefix+"/seeds/candidates.json",...pin(refs.candidates)};
 const files={...existingPins,...code,[candidateInput.path]:pin(refs.candidates)};
 const phases=["assemble","native",...Array.from({length:5},(_,i)=>"public"+String(i).padStart(3,"0")),...Array.from({length:9},(_,i)=>"runtime"+String(i).padStart(3,"0")),"guards","aggregate"];
 u.ok(Object.keys(files).length===32&&existing.length===21,"Exact static closure");
 const origin={format:"SHARED44-ORIGINAL540-PROPOSALS-V1",all_old_rows_are_proposals_only:true,candidate_audit_supplies_no_validity:true,
  original_source:archive.source,original_source_binding:archive.source_binding,
  original_recovery_receipt:archive.files.find(p=>p.path.endsWith("/recovered_receipt.json")),
  original_pool_blobs:archive.files.filter(p=>p.path.endsWith("/candidates.json")).map(p=>p.git_blob),
  original_archive:pin(refs.original_archive),fresh_rederivation:pin(refs.rederivation_delivery),
  compact_candidates:pin(refs.candidates),selected_family_values:shape.scope.family_values};
 u.ok(origin.original_pool_blobs.length===3&&delivery.candidate_only===true&&delivery.ordinary_source_accepted===false,"Candidate provenance only");
 const authority={format:"EARLY104-SHARED9-AUTHORITY-V1",prefix,basis:"316c27e9ad33adb65ef068ed9e412e444236b8b4",
  code,runtime_inputs:baseline.runtime_inputs,native_inputs:baseline.native_inputs,theorem_input:baseline.theorem_input,
  candidate_input:candidateInput,candidate_origin:origin,files,existing_files:existing,new_files:Object.keys(code).concat(candidateInput.path).sort(),
  absent_initializers:baseline.absent_initializers,scope:shape.scope,statistics:shape.statistics,expected_candidate_rows:540,
  expected_closures:{static:32,initial:33,prepared:37,receipt:53,explicit:54,default:55},public_batches:5,runtime_batches:9,phase_names:phases,complete_export_files:46,
  candidate_inputs_supply_no_validity:true,generic_theorem_is_not_a_concrete_LocalBook_instance:true,
  whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
 return u.encoded(authority);
}