function extraCheck(bundle,checked,batch){
 const c=eval(load("m24fan_recovery_gzip")),p=eval(load("m24fan_recovery_helpers")),spec=load("m24fan_auth");
 const normalize=v=>v&&typeof v==="object"?Array.isArray(v)?v.map(normalize):Object.fromEntries(Object.entries(v).sort(([a],[b])=>a.localeCompare(b)).map(([k,x])=>[k,normalize(x)])):v;
 const eq=(a,b)=>JSON.stringify(normalize(a))===JSON.stringify(normalize(b)),assert=(ok,s)=>{if(!ok)throw Error(s);};
 const plain=n=>p.decodeUtf8(p.base64Bytes(bundle.value.files[n].content)),read=n=>JSON.parse(plain(n)),pin=v=>({bytes:v.bytes,sha256:v.sha256});
 const prefix="exploration/recovered_second_frontier001/winning_attack/main24_outside_fours001/";
 const expectedInputs=Object.fromEntries(Object.entries({...spec.files,...spec.generated}).map(([n,v])=>[n,pin(v)]));
 expectedInputs[prefix+"authority.json"]={bytes:21612,sha256:"0174988b004f4478c9d31f605e60d4277fa4e10ecc41117014e161c0066e1dbf"};
 const v=bundle.value;
 assert(v.source_run==="48991559481"&&v.source_attempt==="1"&&v.source_head==="0dafe7a2944d64965cf4f9e714ec5324f9a4fd6c"&&v.output===prefix+"runs/actions-48991559481-1-batch"+batch,"Run/head/output");
 assert(eq(v.inputs,expectedInputs)&&eq(v.authority,expectedInputs[prefix+"authority.json"]),"Export authority inputs");
 const names=["all_zero_fours.json","materialized/candidate.json","materialized/inputs.json","materialized/positive.jsonl","materialized/report.json","materialized/verification_performance.json","materialized/verified.json","preflight.json","preparation_manifest.json","reconstruction.json","targets.json"];
 assert(eq(Object.keys(v.files).sort(),names.sort()),"Exact original member list");
 const pre=read("preflight.json"),mf=read("preparation_manifest.json"),rc=read("reconstruction.json"),ca=read("materialized/candidate.json"),lease=read("materialized/inputs.json"),report=read("materialized/report.json"),receipt=read("materialized/verified.json"),targets=read("targets.json"),zeros=read("all_zero_fours.json");
 for(const item of [pre,mf,rc])assert(eq(item.inputs,expectedInputs),"Exact repeated input pins");
 const materializedInputs={...expectedInputs,...Object.fromEntries(Object.entries(mf.files).map(([n,q])=>[v.output+"/"+n,q]))};materializedInputs[v.output+"/preparation_manifest.json"]=pin(v.files["preparation_manifest.json"]);
 for(const item of [lease,report])assert(eq(item.inputs,materializedInputs),"Materialized input closure");
 for(const[n,q]of Object.entries(mf.files))assert(eq(q,v.files[n]?pin(v.files[n]):v.artifact_only_reproducible_preparation_files[n]),"Preparation output pin");
 assert(eq(zeros.known64_zero_intersection,spec.completed64_indices),"All original64 zero members");
 assert(rc.covered===7075726&&rc.retained_originals===36207&&eq(rc.remaining_by_flag,spec.expected_reconstruction.remaining_by_flag)&&rc.fresh_original_only_native_reconstruction===true&&rc.saved_selectors_used===false&&rc.old_local_games_replayed===false,"Fresh reconstruction declaration");
 assert(pre.all_native_python_flags_match===true&&pre.runtime_restored===true&&pre.loaded_repository_python_inputs_bound===true&&rc.runtime_restored===true&&rc.loaded_repository_python_inputs_bound===true,"Preflight/restoration");
 assert(eq(ca.base_x,[1,91,93])&&eq(ca.before_o6,[0,24,31,33,62,124])&&ca.candidate_only===true&&ca.complete_source===false,"Candidate scope");
 assert(eq(lease.target_indices,ca.target_indices)&&report.lease_sha256===v.files["materialized/inputs.json"].sha256&&eq(report.journal,pin(v.files["materialized/positive.jsonl"])),"Lease/journal bytes");
 assert(report.statistics.native_game_queries===0&&report.runtime_restored===true,"No-query restored run");
 const bound=new Set();
 const journal=plain("materialized/positive.jsonl");
 for(const line of journal.trimEnd().split("\n")){const row=JSON.parse(line);for(const[i,xp]of row.bindings){const key=i+":"+xp;assert(!bound.has(key),"Duplicate journal binding");bound.add(key);}}
 let n=0;for(const[i,e]of Object.entries(ca.entries))for(const xp of Object.keys(e.node.book)){assert(bound.has(i+":"+xp),"Unjournalled candidate leaf");n++;}
 assert(bound.size===n&&n===checked.actual_H8_bindings,"Exact journal/candidate bijection");
 assert(receipt.fresh_every_actual_terminal===true&&receipt.all_legal_X_children_checked===true&&receipt.loaded_repository_python_inputs_bound===true&&receipt.no_virtual_OWIN_shortcut===true&&receipt.new_opening_claimed===false&&receipt.full_main24_gate_still_required===true,"Cold receipt scope");
 assert(eq(receipt.complete_indices,v.cold_checked_indices)&&v.candidate_complete_roots===checked.cold_roots&&bundle.header.cold_checked_roots===checked.cold_roots&&bundle.header.candidate_complete_roots===checked.cold_roots,"Cold export binding");
 for(const name of receipt.loaded_repository_python)assert(!!receipt.proof_inputs[name],"Loaded receipt input");
 return {all_original_member_hashes_verified:true,full_journal_candidate_bijection:true,authority_input_count:Object.keys(expectedInputs).length,source_run:48991559481,source_head:v.source_head,run_attempt:1,batch,selected_indices:ca.target_indices,complete_indices:receipt.complete_indices,partial_roots:checked.roots-checked.cold_roots,unknown_H8_bindings:checked.unknown_H8_bindings,cold_proof_inputs:checked.cold_proof_inputs,terminal_signature_sha256:checked.cold_terminal_digest,remaining:receipt.max_reply_remaining,materialization_seconds:report.seconds,materialization_budget_stopped:report.budget_stopped,actual_game_checks_not_replayed_during_recovery:true,whole_main24_complete:false};
}
