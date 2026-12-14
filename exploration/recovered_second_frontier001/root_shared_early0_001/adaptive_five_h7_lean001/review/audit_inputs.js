function auditAdaptiveFiveLeanInputs(u,git,r){
"use strict";const ok=(x,s)=>{if(!x)throw Error(s)},same=(a,b)=>u.encoded(a)===u.encoded(b),parse=s=>u.parse(s),meta=s=>u.rawMeta(u.bytes(s));
const A=parse(r.authority),F=parse(r.freeze),P=parse(r.port),B=parse(r.baseline_authority),seed=parse(r.candidate),bindings=parse(r.bindings),domain=parse(r.domain);
const knownBaseline={baseline_generator:"a580ab4bcb23617eb8c67f8053864313828a78eb",baseline_runner:"c8e087e26dda5357e76d5654bcb1831e5f5238b8",baseline_audit:"403b0ad889a5bb534cc31e991b8a73fc9c41f07e",baseline_workflow:"ad7eacdf3362895be6307d66082536e36254c9ef",baseline_authority:"d8811fc8ec1c01228a9eca4e93b152846190359b"};for(const[k,p]of Object.entries(knownBaseline))ok(git.gitBlob(r[k])===p,"accepted baseline "+k);
const prefix="exploration/recovered_second_frontier001/root_shared_early0_001/adaptive_five_h7_lean001",module="FiveCube.AdaptiveFiveH7";
function exact(raw,p,label){ok(typeof raw==="string","raw "+label);ok(same(meta(raw),{bytes:p.bytes,sha256:p.sha256})&&git.gitBlob(raw)===p.git_blob,"pin "+label);}
ok(A.format==="ADAPTIVE-FIVE-H7-LEAN-AUTHORITY-V1"&&A.prefix===prefix&&A.module===module,"authority scope");
ok(A.basis==="fd47cbeec25f5da128af810bcade5753e4b17ed9"&&A.launch_basis==="3a22f03de65d48f0d085c2e3b97b51eaba2f268e","public and launch basis");
ok(F.format==="ADAPTIVE-FIVE-H7-LEAN-PRODUCTION-FREEZE-V1"&&F.immutable_before_matched_controls===true&&F.files.length===8,"production freeze");
ok(same(F.scope_H7,[123213,124583,124905,125507,219932])&&F.pure_leaves===545&&F.adaptive_move_books===5&&F.checked_replies_per_book===109,"frozen scope");
ok(git.gitBlob(r.freeze)==="b77e334b42c11049ec124147fb1c668553a2ac9f","final frozen identity");
const own={generator:"generate_certificate.py",runner:"runner.py",audit:"AuditAdaptiveFiveH7.lean",candidate:"seeds/candidates.json",bindings:"seeds/bindings.json",domain:"seeds/domain.json",authority:"authority.json"};
for(const[k,n]of Object.entries(own)){const p=F.files.find(x=>x.path===prefix+"/"+n);ok(p,"frozen file "+n);exact(r[k],p,n);}
exact(r.workflow,F.files.find(x=>x.path===".github/workflows/adaptive_five_h7_lean001.yml"),"workflow");
ok(same(A.foundation_files,B.foundation_files)&&Object.keys(A.foundation_files).length===23,"unchanged 23 foundations");
ok(same(A.existing_files,B.existing_files)&&A.existing_files.length===30,"unchanged inherited input roster");
ok(same(Object.keys(A.files).sort(),[...A.existing_files,...A.new_files].sort())&&A.new_files.length===6&&Object.keys(A.files).length===36,"input closure");
ok(new Set([...A.existing_files,...A.new_files]).size===36&&same(A.modified_files,{}),"disjoint no modified premises");
const inherited={};for(const path of A.existing_files){const p=A.files[path];ok(same(p,B.files[path]),"immutable inherited pin "+path);exact(r["inherited:"+path],p,path);inherited[path]=p;}
for(const[k,n]of Object.entries(own)){if(k==="authority")continue;exact(r[k],A.files[prefix+"/"+n],"own authority file "+n);}
ok(same(A.candidate,{path:prefix+"/seeds/candidates.json",...A.files[prefix+"/seeds/candidates.json"]}),"candidate pin shape");
for(const n of ["bindings","domain"])ok(same(A[n],{path:prefix+"/seeds/"+n+".json",...A.files[prefix+"/seeds/"+n+".json"]}),"data pin shape "+n);
ok(A.toolchain==="leanprover/lean4:v4.36.0"&&A.pynauty_version==="2.8.8.1","pinned toolchain");
ok(same(A.limits,B.limits),"transport bounds preserved");
const changedResourceKeys=new Set(["generated_lean_files_exact_formula","generated_lean_files_upper_bound","complete_export_members_upper_bound","diagnostic_export_members_upper_bound","audit_argv","adaptive_leaf_file_count","adaptive_leaf_bindings_per_file"]);
for(const[k,v]of Object.entries(B.resource_plan))if(!changedResourceKeys.has(k))ok(same(A.resource_plan[k],v),"resource bound "+k);
ok(A.resource_plan.generated_lean_files_exact_formula==="ceil(local_proofs/112)+22"&&A.resource_plan.generated_lean_files_upper_bound===112&&A.resource_plan.complete_export_members_upper_bound===119&&A.resource_plan.diagnostic_export_members_upper_bound===120,"bounded inventory formula");
ok(A.resource_plan.adaptive_leaf_file_count===18&&A.resource_plan.adaptive_leaf_bindings_per_file===32,"leaf chunking");
ok(same(A.scope_indices,[123213,124583,124905,125507,219932]),"five literal H7 roots");
ok(A.expected.H7_positions===5&&A.expected.pure_leaf_bindings===545&&A.expected.candidate_rows===101&&A.expected.used_supports===101&&A.expected.component_uses===14665&&A.expected.crossing_pairs===11940&&A.expected.adaptive_move_books===5&&A.expected.adaptive_replies_per_book===109&&A.expected.counter_X8_timing_checks===555,"exact authority statistics");
ok(A.concrete_Lean_instance===false&&A.ordinary_opening_complete===false&&A.whole_H6_router_complete===false&&A.whole_H7_frame_complete===false,"no unproved completion claim");
ok(A.source_provenance.source_receipts_are_not_Lean_premises===true&&A.source_provenance.source_admission_claimed===false,"separate source provenance");
ok(A.workspace.research_foundations_modified===false&&A.workspace.no_cached_project_oleans===true&&A.workspace.previous_accepted_Lean_results_preserved===true,"fresh isolated public workspace");
const before={"generate_certificate.py":r.baseline_generator,"runner.py":r.baseline_runner,"AuditAdaptiveFiveH7.lean":r.baseline_audit,"workflow.yml":r.baseline_workflow},after={"generate_certificate.py":r.generator,"runner.py":r.runner,"AuditAdaptiveFiveH7.lean":r.audit,"workflow.yml":r.workflow};
ok(P.groups===49&&P.replacements===87&&P.preserved_units.length===23,"exact port totals");let groups=0,replacements=0;
for(const n of Object.keys(before)){exact(before[n],P.baseline[n],"port baseline "+n);exact(after[n],P.files[n],"port after "+n);let s=before[n];for(const e of P.edits[n]){ok(s.split(e.before).length-1===e.count&&e.count>0,"literal edit cardinality "+n);s=s.split(e.before).join(e.after);groups++;replacements+=e.count;}ok(s===after[n],"exact literal replay "+n);}
ok(groups===49&&replacements===87,"replayed port totals");
function unit(raw,name){const p=raw.indexOf("def "+name+"("),n=raw.indexOf("\ndef ",p);ok(p>=0,"function "+name);return raw.slice(p,n<0?raw.length:n);}
for(const entry of P.preserved_units){let s;if(entry.function==="nested record and visit")s=r.generator.split("    local_rows={}")[1].split("    leaves=[];")[0];else s=unit(entry.file==="runner.py"?r.runner:r.generator,entry.function);ok(same(meta(s),{bytes:entry.bytes,sha256:entry.sha256}),"preserved semantic unit "+entry.function);}
const helperPins={structure_checker:"c1a9e170987cc9f149956d4c6bff401c2d5313ea",dag_search:"81c2457ec6832b11a715a6aa4784f31831c20bda",dag_checker:"ca97a1c37fee831e5c1564bd713b34a4479b9aa4",fixed_emitter:"9f94e111b0640c373244542067d81da6a3c27ebb"};
for(const[k,p]of Object.entries(helperPins))ok(git.gitBlob(r[k])===p,"frozen independent helper "+k);
const structure=eval("("+r.structure_checker+")")(u,seed);ok(same(structure,parse(r.structure)),"fresh 545 embedding structure");
ok(same(structure.statistics,{roots:5,X8_timing_checks:555,pure_leaf_bindings:545,used_supports:101,component_uses:14665,crossing_pairs:11940,identity_normalized_initial_families:81,maximum_local_cells:16}),"independent structure statistics");
const expectedBindings=seed.roots.flatMap(root=>root.selectors.map(([p,t,q])=>({index:root.H7,H8_index:root.H8,X9:p,O8:root.O8,token:t,reply:q})));
ok(same(bindings,expectedBindings)&&bindings.length===545,"all frozen selected bindings");
ok(domain.format==="ADAPTIVE-FIVE-H7-LEAN-DOMAIN-V1"&&domain.selected_positions===5&&domain.counter_O7===32&&domain.forced_X8===34&&domain.selected_pure_leaf_bindings===545,"domain shape");
ok(same(domain.H7_indices,A.scope_indices)&&same(domain.H8_indices,[115177,116507,116821,117409,208089])&&same(domain.O8,[24,104,24,104,24]),"exact H7/H8/O8 addresses");
for(const[name,size,indices]of [["H7",246905,domain.H7_indices],["H8",234136,domain.H8_indices]]){const d=domain[name+"_mask"],a=u.b64decode(d.base64),b=new Uint8Array(Math.ceil(size/8));for(const i of indices)b[i>>3]|=1<<(i&7);ok(d.encoding==="LSB0-COLEX-BITSET-V1"&&d.universe===size&&d.set_bits===5&&d.bytes===b.length&&a.length===b.length&&a.every((x,i)=>x===b[i])&&u.sha(b)===d.sha256&&A.selected_mask_sha256[name]===d.sha256,"exact "+name+" mask");}
const fixed=eval("("+r.fixed_emitter+")")(seed);for(const[n,s]of Object.entries(fixed)){ok(r["fixed:"+n]===s,"independent fixed Lean bytes "+n);ok(same(A.expected_generated["ordinary-5x5x5/FiveCube/AdaptiveFiveH7/"+n],meta(s)),"fixed generated pin "+n);ok(!s.includes("sorry")&&!s.includes("native_decide")&&!s.includes("axiom "),"explicit kernel source "+n);}
ok(Object.keys(A.expected_generated).length===3,"fixed output set");
const required=["TicTacToe.LocalFamilies.with_moves","FiveCube.BitboardDefense.moves_book","FiveCube.CounterDefense.one_endpoint_nonloss_of_book","FiveCube.AdaptiveFiveH7.scope_size","FiveCube.AdaptiveFiveH7.scope_unique","FiveCube.AdaptiveFiveH7.positions_unique","FiveCube.AdaptiveFiveH7.family_after_O7","FiveCube.AdaptiveFiveH7.family_before_O7"];
ok(same(A.required_theorems,required)&&required.every(n=>r.audit.includes("``"+n)),"all eight required theorems");
ok(r.audit.includes('collectAxioms decl')&&r.audit.includes('unexpected.isEmpty')&&r.audit.includes('[``propext, ``Classical.choice, ``Quot.sound]'),"axiom rejection preserved");
const dag=parse(r.dag);const rebuilt=eval("("+r.dag_search+")")(u,structure.local_families_without_isomorphism,{maxMillis:45000,maxNodes:10000,maxStates:5000000});const stable=x=>Object.fromEntries(Object.entries(x).filter(([k])=>k!=="seconds"));
ok(same(stable(rebuilt),stable(dag)),"fresh bounded independent explicit proof DAG");
const da=eval("("+r.dag_checker+")")(u,dag,structure.local_families_without_isomorphism);ok(same(da,parse(r.dag_audit)),"independent complete DAG audit");
ok(r.workflow.includes("AUTHORITY_SHA256: "+meta(r.authority).sha256)&&r.workflow.includes('spec["basis"]=="'+A.basis+'"')&&r.workflow.includes('spec["launch_basis"]=="'+A.launch_basis+'"'),"workflow exact authority basis binding");
ok(r.workflow.includes("py_compile.compile")&&r.workflow.includes("use-github-cache: 'false'")&&r.workflow.includes('timeout --signal=TERM --kill-after=30s 5460s'),"bounded fresh compile workflow");
const basis=parse(r.basis_check);ok(basis.public_basis===A.basis&&basis.foundation_count===23&&basis.existing_input_count===30&&basis.checks.every(p=>same(inherited[p.path],{bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob})&&p.verified_tree_git_blob===p.git_blob),"immutable public basis check");
return{format:"ADAPTIVE-FIVE-LEAN-INPUT-AUDIT-V1",status:"PASS_READY_FOR_FRESH_KERNEL_GATE",production_freeze:git.gitBlob(r.freeze),authority:meta(r.authority),workflow:meta(r.workflow),inputs:36,foundations:23,foundation_edits:false,port_groups:groups,port_replacements:replacements,preserved_semantic_units:23,statistics:structure.statistics,scope_H7:A.scope_indices,selected_mask_sha256:A.selected_mask_sha256,all545_selected_bindings_exact:true,fixed_Lean_outputs:Object.fromEntries(Object.entries(fixed).map(([n,s])=>[n,meta(s)])),required_theorems:8,independent_identity_DAG:{proof_nodes:dag.proof_nodes,defense_memo_states:dag.defense_memo_states,local_reply_bindings:dag.local_reply_bindings,all_local_certificates_checked:true,exact_pynauty_generation_claimed:false},dynamic_pynauty_generation_required:true,python_or_pynauty_execution:false,Lean_kernel_compilation:false,source_admission:false,concrete_Lean_instance:false,ordinary_opening_complete:false,original_outputs_read:false};
}