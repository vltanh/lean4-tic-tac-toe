function checkAdaptiveFiveLeanCompatibility(u,git,r){
"use strict";const ok=(x,s)=>{if(!x)throw Error(s)},same=(a,b)=>u.encoded(a)===u.encoded(b),meta=s=>u.rawMeta(u.bytes(s)),A=u.parse(r.authority),F=u.parse(r.receiver_freeze);
ok(git.gitBlob(r.authority)==="3caeb88dbe75dfffbbd930d702bd370ea3d1611c","frozen producer authority");
ok(git.gitBlob(r.generator)==="7681903f177cfb651ddba62bb02f2885e45cb67b"&&git.gitBlob(r.runner)==="c1442cac036c65474527053311c36a66d0f510e1","frozen producer code");
ok(git.gitBlob(r.receiver_freeze)==="fd452086831cf3013769114c0ee90d2f82803a86","frozen receiver identity");
for(const[name,raw]of [["consume.js",r.consumer],["decode_log.js",r.decoder]]){const p=F.files.find(x=>x.path.endsWith("/"+name));ok(p&&git.gitBlob(raw)===p.git_blob&&same(meta(raw),{bytes:p.bytes,sha256:p.sha256}),"frozen receiver "+name);}
const at=r.consumer.indexOf("function deriveAdaptiveFiveLeanSources("),end=r.consumer.indexOf("\nfor(const[name,raw]",at);ok(at>=0&&end>at,"embedded independent source emitter");
const expected=eval("("+r.consumer.slice(at,end)+")")(u,r.bindings);
ok(same(expected.metadata,A.expected_generated),"all three generated fixed modules");
ok(same(expected.required_theorems,A.required_theorems)&&expected.required_theorems.length===8,"eight exact declarations");
ok(expected.pure_leaf_bindings===545&&expected.counter_timing_checks===555&&expected.complete_books===5&&expected.adaptive_replies_per_book===109,"finite timings and exhaustive move tables");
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
["545 leaf index range",'for offset in range(0,len(leaves),32)','Array.from({length:18}'],
["part count",'sum(len(row[4]) for row in leaves)==14665','eq(parts,14665'],
["crossing count",'crossing_count==11940','eq(generation.crossing_pairs,11940'],
["fixed Books output",'save("Books",books)','suffix==="Books.lean"'],
["leaf phase children",'len(report["files"])==local_count+22<=112','eq(sourcePaths.length,localFiles+22'],
["exact root order",'[123213,124583,124905,125507,219932]','const roots=[123213,124583,124905,125507,219932]'],
["v92 canonical O8",'[24,104,24,104,24]','q8s=[24,104,24,104,24]'],
["safe-X-at-O8",'CounterDefense.no_line_of_bitboard_check','CounterDefense.no_line_of_bitboard_check'],
["all545 explicit entries",'"frozen_545_selectors_preserved":True','generation.frozen_545_selectors_preserved===true']
];
for(const[name,a,b]of checks)ok((r.generator.includes(a)||r.runner.includes(a))&&r.consumer.includes(b),"schema match "+name);
ok(r.runner.includes('audit_required_theorems=8')&&r.consumer.includes('eq(receipt.audit_required_theorems,8'),"required audit count");
ok(r.runner.includes('ADAPTIVE_FIVE_AXIOM_AUDIT_OK declarations=(\\d+) required=(\\d+)')&&r.consumer.includes('ADAPTIVE_FIVE_AXIOM_AUDIT_OK declarations=(\\d+) required=(\\d+)'),"actual audit marker");
ok(r.runner.includes('TAG="ADAPTIVE_FIVE_LEAN_EVIDENCE"')&&r.decoder.includes('ADAPTIVE_FIVE_LEAN_EVIDENCE'),"durable envelope identity");
ok(r.consumer.includes('a.basis,"fd47cbeec25f5da128af810bcade5753e4b17ed9"')&&r.consumer.includes('all_eight_required_declarations_audited:true'),"basis and completion scope");
ok(r.consumer.includes('source_binding')&&r.consumer.includes('Numeric source identity')&&r.consumer.includes('observed.job_status==="completed"&&observed.job_conclusion==="success"'),"strict observed numeric identity");
ok(r.consumer.includes('generation.local_proofs,1,10000')&&r.consumer.includes('generation.maximum_local_cells,1,16')&&r.consumer.includes('generation.total_bytes,1,16*M'),"unchanged bounded generation");
ok(r.consumer.includes('4*1024*M')&&r.consumer.includes('768*1024')&&r.consumer.includes('oleanBytes<=512*M'),"compiler generation and olean memory bounds");
return{format:"ADAPTIVE-FIVE-LEAN-COMPATIBILITY-V1",status:"PASS_READ_ONLY_EMITTED_FIELD_COMPARISON",producer_freeze:"b77e334b42c11049ec124147fb1c668553a2ac9f",receiver_freeze:"fd452086831cf3013769114c0ee90d2f82803a86",authority:meta(r.authority),consumer:meta(r.consumer),decoder:meta(r.decoder),emitted_schemas:{generation,run_initial:run,run_completion:runFinal,phase_initial:phase,phase_completion:phaseFinal,manifest},fixed_sources:expected.metadata,checked_counts:{roots:5,leaves:545,books:5,replies_per_book:109,counter_timings:555,component_uses:14665,crossing_pairs:11940,required_theorems:8},inventory:"ceil(local_proofs/112)+22 generated sources;18 fixed Leaves;1..90 contiguous Local modules",maximum_success_exports:119,all_emitted_fields_found_in_receiver:true,constructor_or_native_source_execution:false,synthetic_receiver_tests_run_here:false,Lean_kernel_compilation:false,original_outputs_read:false,source_admission:false};
}