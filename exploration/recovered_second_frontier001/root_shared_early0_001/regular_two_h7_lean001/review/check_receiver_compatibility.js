function checkRegularTwoLeanCompatibility(u,git,r){
"use strict";const ok=(x,s)=>{if(!x)throw Error(s)},same=(a,b)=>u.encoded(a)===u.encoded(b),meta=s=>u.rawMeta(u.bytes(s)),A=u.parse(r.authority),F=u.parse(r.receiver_freeze);
ok(git.gitBlob(r.authority)==="911ab92307d7bc626f4fdac43ba39f69b86b03ef","frozen producer authority");
ok(git.gitBlob(r.generator)==="53a158afc1efb6bbc003c3d5dc5d22eeb79018ca"&&git.gitBlob(r.runner)==="74e8d5933a9a983736437cd83c6490a8a0206b68","frozen producer code");
ok(git.gitBlob(r.receiver_freeze)==="8bb5bc2f7e9c3f523dd888227c6a02676cc621c7","frozen receiver identity");
for(const[name,raw]of [["consume.js",r.consumer],["decode_log.js",r.decoder]]){const p=F.files.find(x=>x.path.endsWith("/"+name));ok(p&&git.gitBlob(raw)===p.git_blob&&same(meta(raw),{bytes:p.bytes,sha256:p.sha256}),"frozen receiver "+name);}
const at=r.consumer.indexOf("function deriveRegularTwoLeanSources("),end=r.consumer.indexOf("\nfor(const[name,raw]",at);ok(at>=0&&end>at,"embedded independent source emitter");
const expected=eval("("+r.consumer.slice(at,end)+")")(u,r.bindings);
ok(same(expected.metadata,A.expected_generated),"all three generated fixed modules");
ok(same(expected.required_theorems,A.required_theorems)&&expected.required_theorems.length===8,"eight exact declarations");
ok(expected.pure_leaf_bindings===218&&expected.counter_timing_checks===222&&expected.complete_books===2&&expected.adaptive_replies_per_book===109,"finite timings and exhaustive move tables");
function dictKeys(raw,anchor){const begin=raw.indexOf(anchor);ok(begin>=0,"dictionary anchor");let i=raw.indexOf("{",begin),depth=0,round=0,square=0,keys=[];
 for(;i<raw.length;i++){const c=raw[i];if(c==='"'||c==="'"){const quote=c,start=i++;for(;i<raw.length;i++){if(raw[i]==="\\"){i++;continue;}if(raw[i]===quote)break;}let j=i+1;while(/\s/.test(raw[j]||"")&&j<raw.length)j++;if(depth===1&&round===0&&square===0&&raw[j]===":")keys.push(raw.slice(start+1,i));continue;}if(c==="{")depth++;if(c==="}"&&--depth===0)break;if(c==="(")round++;if(c===")")round--;if(c==="[")square++;if(c==="]")square--;}
 return keys;
}
const generation=dictKeys(r.generator,'report={"format":'),run=dictKeys(r.runner,'receipt={"format":'),phase=dictKeys(r.runner,'record={"name":'),manifest=dictKeys(r.runner,'manifest={"format":');
for(const key of generation)ok(r.consumer.includes("generation."+key),"generation emitted field "+key);
for(const key of run)ok(r.consumer.includes("receipt."+key),"run emitted field "+key);
for(const key of phase)ok(r.consumer.includes("p."+key)||key==="name","phase emitted field "+key);
for(const key of manifest)ok(r.consumer.includes("h."+key)||r.decoder.includes("h."+key),"manifest emitted field "+key);
const runFinal=["toolchain_version","compiled_oleans","generation","generated_file_count","generated_source_bytes","local_proofs","audit_checked_declarations","audit_required_theorems","seconds","all_managed_children_stopped_before_export","unreaped_children"],phaseFinal=["returncode","failed","log_overflow","seconds","peak_group_rss_bytes","peak_group_virtual_bytes","log"];
for(const key of runFinal)ok(r.consumer.includes("receipt."+key),"run completion field "+key);
for(const key of phaseFinal)ok(r.consumer.includes("p."+key),"phase completion field "+key);
const checks=[
["218 leaf index range",'for offset in range(0,len(leaves),32)','Array.from({length:7}'],
["part count",'sum(len(row[4]) for row in leaves)==5886','eq(parts,5886'],
["crossing count",'crossing_count==4796','eq(generation.crossing_pairs,4796'],
["fixed Books output",'save("Books",books)','suffix==="Books.lean"'],
["leaf phase children",'len(report["files"])==local_count+11<=129','eq(sourcePaths.length,localFiles+11'],
["exact root order",'[2251,142514]','const roots=[2251,142514]'],
["fixed regular O8",'[2,2]','q8s=[2,2]'],
["safe-X-at-O8",'CounterDefense.no_line_of_bitboard_check','CounterDefense.no_line_of_bitboard_check'],
["all218 explicit entries",'"frozen_218_selectors_preserved":True','generation.frozen_218_selectors_preserved===true']
];
for(const[name,a,b]of checks)ok((r.generator.includes(a)||r.runner.includes(a))&&r.consumer.includes(b),"schema match "+name);
ok(r.runner.includes('audit_required_theorems=8')&&r.consumer.includes('eq(receipt.audit_required_theorems,8'),"required audit count");
ok(r.runner.includes('REGULAR_TWO_AXIOM_AUDIT_OK declarations=(\\d+) required=(\\d+)')&&r.consumer.includes('REGULAR_TWO_AXIOM_AUDIT_OK declarations=(\\d+) required=(\\d+)'),"actual audit marker");
ok(r.runner.includes('TAG="REGULAR_TWO_LEAN_EVIDENCE"')&&r.decoder.includes('REGULAR_TWO_LEAN_EVIDENCE'),"durable envelope identity");
ok(r.consumer.includes('a.basis,"c25e1dc94b30fa4d6bcf3ee89fa85c52475c43e2"')&&r.consumer.includes('all_eight_required_declarations_audited:true'),"basis and completion scope");
ok(r.consumer.includes('source_binding')&&r.consumer.includes('Numeric source identity')&&r.consumer.includes('observed.job_status==="completed"&&observed.job_conclusion==="success"'),"strict observed numeric identity");
ok(r.consumer.includes('generation.local_proofs,1,10000')&&r.consumer.includes('generation.maximum_local_cells,17')&&r.consumer.includes('generation.total_bytes,1,16*M'),"unchanged real budgets and explicit changed dimension");
ok(A.expected.max_local_cells===17&&F.maximum_local_cells===17&&F.local_cell_census_exact===true&&r.consumer.includes('a.expected.max_local_cells,17')&&r.consumer.includes('int(Number(m[2]),0,17')&&r.consumer.includes('eq(maxCells,generation.maximum_local_cells'),"matched exact17 authority/report/actual declaration census");
ok(r.consumer.includes('4*1024*M')&&r.consumer.includes('768*1024')&&r.consumer.includes('oleanBytes<=512*M'),"compiler generation and olean memory bounds");
ok(A.launch_basis==="3781fcdd53eb8654cbde47d6ff0d6b63fa22600d"&&A.basis==="c25e1dc94b30fa4d6bcf3ee89fa85c52475c43e2","separate exact launch and public premise bases");
ok(Object.keys(A.foundation_files).length===23&&Object.keys(A.existing_files).length===30,"exact inherited foundation/input count");
ok(F.generated_source_count==="ceil(local_proofs/112)+11"&&F.maximum_generated_source_files===129&&F.maximum_success_export_files===108&&F.maximum_failure_export_files===109,"coherent receiver inventory");
ok(A.resource_plan.generated_source_files===129&&A.resource_plan.generated_lean_files_upper_bound===101&&A.resource_plan.complete_export_members_upper_bound===108&&A.resource_plan.diagnostic_export_members_upper_bound===109,"coherent producer inventory");
ok(r.generator.includes("MAX_FILES=129")&&r.runner.includes("local_count+11<=129"),"enforced generated inventory");
ok(r.consumer.includes('eq(Object.keys(t.files).sort(),expectedPaths.sort()')&&r.consumer.includes('const expectedPaths=[...sourcePaths,AUX,G+"/generation.json",...phases.map(n=>OUT+"/"+n+".log"),OUT+"/run_receipt.json"]'),"complete success inventory");
ok(r.consumer.includes('const data=')||r.consumer.includes('data=parse(refs.bindings)'),"frozen binding table loaded");
ok(r.consumer.includes('const b=data[j]')&&r.consumer.includes('once(raw,signature,"Exact leaf board/reply signature")'),"each exact frozen leaf signature checked");
ok(r.consumer.includes('receipt.public_foundations,a.foundation_files')&&r.consumer.includes('receipt.proof_inputs,a.files'),"all proof premises bound");
ok(r.consumer.includes('receipt.all_managed_children_stopped_before_export===true')&&r.consumer.includes('same(receipt.unreaped_children,[])'),"successful child cleanup bound");
ok(r.consumer.includes('if(!h.concrete_Lean_instance)')&&r.consumer.includes('status:success?"ACCEPT_COMPILED_REGULAR_TWO_LEAN_FAMILY":"RECOVERED_LEAN_DIAGNOSTICS_ONLY"'),"diagnostics stay unadmitted");
return{format:"REGULAR-TWO-LEAN-COMPATIBILITY-V1",status:"PASS_READ_ONLY_EMITTED_FIELD_COMPARISON",producer_freeze:"4fd2bc744476f726bf7e121075587c24ff644c4a",receiver_freeze:"8bb5bc2f7e9c3f523dd888227c6a02676cc621c7",authority:meta(r.authority),consumer:meta(r.consumer),decoder:meta(r.decoder),emitted_schemas:{generation,run_initial:run,run_completion:runFinal,phase_initial:phase,phase_completion:phaseFinal,manifest},fixed_sources:expected.metadata,checked_counts:{roots:2,leaves:218,books:2,replies_per_book:109,counter_timings:222,component_uses:5886,crossing_pairs:4796,required_theorems:8},inventory:"ceil(local_proofs/112)+11 generated sources;7 fixed Leaves;1..90 contiguous Local modules",maximum_success_exports:108,launch_basis:"3781fcdd53eb8654cbde47d6ff0d6b63fa22600d",proof_premise_basis:"c25e1dc94b30fa4d6bcf3ee89fa85c52475c43e2",maximum_generated_files:129,maximum_diagnostic_exports:109,unchanged_foundations:23,exact_frozen_leaf_signatures:218,maximum_local_cells:17,prior_family_dimension_upper_bound:16,dimension_expectation_changed:true,unreaped_child_completion_rejected:true,all_emitted_fields_found_in_receiver:true,constructor_or_native_source_execution:false,synthetic_receiver_tests_run_here:false,Lean_kernel_compilation:false,original_outputs_read:false,source_admission:false};
}