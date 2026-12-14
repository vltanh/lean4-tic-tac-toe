function checkAdaptiveTenLeanCompatibility(u,git,r){
"use strict";const ok=(x,s)=>{if(!x)throw Error(s)},same=(a,b)=>u.encoded(a)===u.encoded(b),meta=s=>u.rawMeta(u.bytes(s)),A=u.parse(r.authority),F=u.parse(r.receiver_freeze);
ok(git.gitBlob(r.authority)==="868ade9b79925580502e6fed77416892323262f2","frozen producer authority");
ok(git.gitBlob(r.generator)==="25f7d26c477b5d9e62a4f1b9b913431571de6e18"&&git.gitBlob(r.runner)==="816bc9e80f8ac4cfa63c14b8c8c4480ee26054fa","frozen producer code");
ok(git.gitBlob(r.receiver_freeze)==="342fec96666b85576e5ae9f2ebf2997ce0fb3054","frozen receiver identity");
for(const[name,raw]of [["consume.js",r.consumer],["decode_log.js",r.decoder]]){const p=F.files.find(x=>x.path.endsWith("/"+name));ok(p&&git.gitBlob(raw)===p.git_blob&&same(meta(raw),{bytes:p.bytes,sha256:p.sha256}),"frozen receiver "+name);}
const at=r.consumer.indexOf("function deriveAdaptiveTenLeanSources("),end=r.consumer.indexOf("\nfor(const[name,raw]",at);ok(at>=0&&end>at,"embedded independent source emitter");
const expected=eval("("+r.consumer.slice(at,end)+")")(u,r.bindings);
ok(same(expected.metadata,A.expected_generated),"all three generated fixed modules");
ok(same(expected.required_theorems,A.required_theorems)&&expected.required_theorems.length===8,"eight exact declarations");
ok(expected.pure_leaf_bindings===1090&&expected.counter_timing_checks===1110&&expected.complete_books===10&&expected.adaptive_replies_per_book===109,"finite timings and exhaustive move tables");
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
["1090 leaf index range",'for offset in range(0,len(leaves),32)','Array.from({length:35}'],
["part count",'sum(len(row[4]) for row in leaves)==29292','eq(parts,29292'],
["crossing count",'crossing_count==23842','eq(generation.crossing_pairs,23842'],
["fixed Books output",'save("Books",books)','suffix==="Books.lean"'],
["leaf phase children",'len(report["files"])==local_count+39<=129','eq(sourcePaths.length,localFiles+39'],
["exact root order",'[121692,121998,122168,122828,122987,123272,124277,124662,124988,138156]','const roots=[121692,121998,122168,122828,122987,123272,124277,124662,124988,138156]'],
["fixed v63/v93 canonical O8",'[24,24,24,104,24,104,104,24,24,104]','q8s=[24,24,24,104,24,104,104,24,24,104]'],
["safe-X-at-O8",'CounterDefense.no_line_of_bitboard_check','CounterDefense.no_line_of_bitboard_check'],
["all1090 explicit entries",'"frozen_1090_selectors_preserved":True','generation.frozen_1090_selectors_preserved===true']
];
for(const[name,a,b]of checks)ok((r.generator.includes(a)||r.runner.includes(a))&&r.consumer.includes(b),"schema match "+name);
ok(r.runner.includes('audit_required_theorems=8')&&r.consumer.includes('eq(receipt.audit_required_theorems,8'),"required audit count");
ok(r.runner.includes('ADAPTIVE_TEN_AXIOM_AUDIT_OK declarations=(\\d+) required=(\\d+)')&&r.consumer.includes('ADAPTIVE_TEN_AXIOM_AUDIT_OK declarations=(\\d+) required=(\\d+)'),"actual audit marker");
ok(r.runner.includes('TAG="ADAPTIVE_TEN_LEAN_EVIDENCE"')&&r.decoder.includes('ADAPTIVE_TEN_LEAN_EVIDENCE'),"durable envelope identity");
ok(r.consumer.includes('a.basis,"78e61077415feb6cdcbc80a04d3dcd526d3af6f6"')&&r.consumer.includes('all_eight_required_declarations_audited:true'),"basis and completion scope");
ok(r.consumer.includes('source_binding')&&r.consumer.includes('Numeric source identity')&&r.consumer.includes('observed.job_status==="completed"&&observed.job_conclusion==="success"'),"strict observed numeric identity");
ok(r.consumer.includes('generation.local_proofs,1,10000')&&r.consumer.includes('generation.maximum_local_cells,1,16')&&r.consumer.includes('generation.total_bytes,1,16*M'),"unchanged bounded generation");
ok(r.consumer.includes('4*1024*M')&&r.consumer.includes('768*1024')&&r.consumer.includes('oleanBytes<=512*M'),"compiler generation and olean memory bounds");
ok(A.launch_basis==="4f253c780fc5115ec57b3fabec84c098a8f9562f"&&A.basis==="78e61077415feb6cdcbc80a04d3dcd526d3af6f6","separate exact launch and public premise bases");
ok(Object.keys(A.foundation_files).length===23&&Object.keys(A.existing_files).length===30,"exact inherited foundation/input count");
ok(F.generated_source_count==="ceil(local_proofs/112)+39"&&F.maximum_generated_source_files===129&&F.maximum_success_export_files===136&&F.maximum_failure_export_files===137,"coherent receiver inventory");
ok(A.resource_plan.generated_source_files===129&&A.resource_plan.generated_lean_files_upper_bound===129&&A.resource_plan.complete_export_members_upper_bound===136&&A.resource_plan.diagnostic_export_members_upper_bound===137,"coherent producer inventory");
ok(r.generator.includes("MAX_FILES=129")&&r.runner.includes("local_count+39<=129"),"enforced generated inventory");
ok(r.consumer.includes('eq(Object.keys(t.files).sort(),expectedPaths.sort()')&&r.consumer.includes('const expectedPaths=[...sourcePaths,AUX,G+"/generation.json",...phases.map(n=>OUT+"/"+n+".log"),OUT+"/run_receipt.json"]'),"complete success inventory");
ok(r.consumer.includes('const data=')||r.consumer.includes('data=parse(refs.bindings)'),"frozen binding table loaded");
ok(r.consumer.includes('const b=data[j]')&&r.consumer.includes('once(raw,signature,"Exact leaf board/reply signature")'),"each exact frozen leaf signature checked");
ok(r.consumer.includes('receipt.public_foundations,a.foundation_files')&&r.consumer.includes('receipt.proof_inputs,a.files'),"all proof premises bound");
ok(r.consumer.includes('receipt.all_managed_children_stopped_before_export===true')&&r.consumer.includes('same(receipt.unreaped_children,[])'),"successful child cleanup bound");
ok(r.consumer.includes('if(!h.concrete_Lean_instance)')&&r.consumer.includes('status:success?"ACCEPT_COMPILED_ADAPTIVE_TEN_LEAN_FAMILY":"RECOVERED_LEAN_DIAGNOSTICS_ONLY"'),"diagnostics stay unadmitted");
return{format:"ADAPTIVE-TEN-LEAN-COMPATIBILITY-V1",status:"PASS_READ_ONLY_EMITTED_FIELD_COMPARISON",producer_freeze:"1f2196903fa7e33abd178be3db3c0296d45869c2",receiver_freeze:"342fec96666b85576e5ae9f2ebf2997ce0fb3054",authority:meta(r.authority),consumer:meta(r.consumer),decoder:meta(r.decoder),emitted_schemas:{generation,run_initial:run,run_completion:runFinal,phase_initial:phase,phase_completion:phaseFinal,manifest},fixed_sources:expected.metadata,checked_counts:{roots:10,leaves:1090,books:10,replies_per_book:109,counter_timings:1110,component_uses:29292,crossing_pairs:23842,required_theorems:8},inventory:"ceil(local_proofs/112)+39 generated sources;35 fixed Leaves;1..90 contiguous Local modules",maximum_success_exports:136,launch_basis:"4f253c780fc5115ec57b3fabec84c098a8f9562f",proof_premise_basis:"78e61077415feb6cdcbc80a04d3dcd526d3af6f6",maximum_generated_files:129,maximum_diagnostic_exports:137,unchanged_foundations:23,exact_frozen_leaf_signatures:1090,unreaped_child_completion_rejected:true,all_emitted_fields_found_in_receiver:true,constructor_or_native_source_execution:false,synthetic_receiver_tests_run_here:false,Lean_kernel_compilation:false,original_outputs_read:false,source_admission:false};
}