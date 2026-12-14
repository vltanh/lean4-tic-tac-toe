function runRegularTwoLeanSyntheticTests(u,makeSHA,decode,check,makeFixture,makePacket,gzip,refs,staticSources,selected,prepared){
"use strict";
const clone=x=>JSON.parse(JSON.stringify(x)),P=u.parse(refs.authority).prefix,G="ordinary-5x5x5/FiveCube/RegularTwoH7",OUT=u.parse(refs.source_binding).output;
const fixture=prepared?.fixture||makeFixture(u,refs,staticSources),packet=prepared?.packet||makePacket(fixture,u,refs,gzip),t=prepared?.transport||decode(packet.log,u,makeSHA),observed=fixture.observed;
const rows=[];let ordinal=0;function test(name,fn,want){const index=ordinal++;if(selected&&!selected.includes(index))return;let value,error;try{value=fn();}catch(e){error=String(e.message||e);}
 if(error&&error.includes("Effective semantic-source fixture mutation"))throw Error("Invalid synthetic mutation: "+name);
 const pass=want==="reject"?!!error:!error&&(typeof want==="function"?want(value):value.status===want);
 rows.push({index,name,passed:pass,expectation:typeof want==="function"?"predicate":want,...(error?{error}:{} )});u.ok(pass,"Synthetic case failed: "+name+" "+(error||JSON.stringify(value)));}
const run=(x=t,o=observed,r=refs)=>check(x,u,r,o);
function update(x,path,text){x.files[path]={text,pin:u.rawMeta(u.bytes(text))};x.header.files[path]=x.files[path].pin;
 x.header.raw_file_count=Object.keys(x.files).length;x.header.total_raw_bytes=Object.values(x.files).reduce((n,f)=>n+f.pin.bytes,0);}
function receipt(fn){const x=clone(t),r=u.parse(x.files[OUT+"/run_receipt.json"].text);fn(r,x);update(x,OUT+"/run_receipt.json",JSON.stringify(r)+"\n");return run(x);}
function generation(fn){return receipt((r,x)=>{const g=u.parse(x.files[G+"/generation.json"].text);fn(g,x);update(x,G+"/generation.json",JSON.stringify(g)+"\n");r.generation=x.files[G+"/generation.json"].pin;});}
function source(path,fn){return generation((g,x)=>{update(x,path,fn(x.files[path].text));g.files[path]=x.files[path].pin;
 g.total_bytes=Object.values(g.files).reduce((n,p)=>n+p.bytes,0);const r=u.parse(x.files[OUT+"/run_receipt.json"].text);r.generated_source_bytes=g.total_bytes;update(x,OUT+"/run_receipt.json",JSON.stringify(r)+"\n");});}
function semanticSource(path,fn){const x=clone(t),g=u.parse(x.files[G+"/generation.json"].text),r=u.parse(x.files[OUT+"/run_receipt.json"].text);
 const before=x.files[path].text,after=fn(before);u.ok(after!==before,"Effective semantic-source fixture mutation");update(x,path,after);g.files[path]=x.files[path].pin;g.total_bytes=Object.values(g.files).reduce((n,p)=>n+p.bytes,0);
 update(x,G+"/generation.json",JSON.stringify(g)+"\n");r.generation=x.files[G+"/generation.json"].pin;r.generated_source_bytes=g.total_bytes;
 update(x,OUT+"/run_receipt.json",JSON.stringify(r)+"\n");return run(x);}
function frame(header,payload){const lines=["REGULAR_TWO_LEAN_EVIDENCE_BEGIN "+JSON.stringify(header)];for(let i=0;i<header.chunks;i++)lines.push("REGULAR_TWO_LEAN_EVIDENCE_CHUNK "+i+" "+payload.slice(i*4096,(i+1)*4096));lines.push("REGULAR_TWO_LEAN_EVIDENCE_END "+header.gzip.sha256);return lines.join("\n")+"\n";}
test("complete_real_compression_pipeline",()=>run(),"ACCEPT_COMPILED_REGULAR_TWO_LEAN_FAMILY");
test("timestamped_original_lines",()=>run(decode(packet.log.trimEnd().split("\n").map(s=>"2026-12-13T00:00:00.0000000Z "+s).join("\n")+"\n",u,makeSHA)),"ACCEPT_COMPILED_REGULAR_TWO_LEAN_FAMILY");
for(const k of["run_id","job_id","run_attempt","head_sha","workflow_path"])test("wrong_observed_"+k,()=>{const o=clone(observed);o[k]=typeof o[k]==="number"?o[k]+1:"invalid";return run(t,o);},"reject");
test("bound_output_mismatch",()=>{const r={...refs},b=u.parse(r.source_binding);b.output+="x";r.source_binding=JSON.stringify(b);return run(t,observed,r);},"reject");
test("post_output_binding_flag",()=>{const r={...refs},b=u.parse(r.source_binding);b.source_outputs_read=true;r.source_binding=JSON.stringify(b);return run(t,observed,r);},"reject");
test("authority_raw_pin",()=>run(t,observed,{...refs,authority:refs.authority+" "}),"reject");
test("bindings_raw_pin",()=>run(t,observed,{...refs,bindings:refs.bindings+" "}),"reject");
test("manifest_run",()=>{const x=clone(t);x.header.source_run="123";return run(x);},"reject");
test("removed_build_premise",()=>receipt(r=>{delete r.proof_inputs[Object.keys(r.proof_inputs)[0]];}),"reject");
test("expanded_H7_scope",()=>receipt(r=>{r.scope.H7_positions=3;}),"reject");
test("opening_overclaim",()=>receipt(r=>{r.ordinary_opening_complete=true;}),"reject");
test("native_decide_overclaim",()=>receipt(r=>{r.native_decide_used=true;}),"reject");
test("extra_allowed_axiom",()=>receipt(r=>{r.allowed_axioms.push("sorryAx");}),"reject");
test("missing_required_goal",()=>receipt(r=>{r.required_theorems.pop();}),"reject");
test("missing_phase",()=>receipt(r=>{r.phases.pop();}),"reject");
test("phase_order",()=>receipt(r=>{[r.phases[0],r.phases[1]]=[r.phases[1],r.phases[0]];}),"reject");
test("nonzero_compiler",()=>receipt(r=>{r.phases[2].returncode=1;}),"reject");
test("capture_overflow",()=>receipt(r=>{r.phases[2].log_overflow=true;}),"reject");
test("capture_incomplete",()=>receipt(r=>{r.phases[2].captured_log_complete=false;}),"reject");
test("wrong_build_target",()=>receipt(r=>{r.phases[2].argv[2]="FiveCube.Positions";}),"reject");
test("wrong_audit_command",()=>receipt(r=>{r.phases[3].argv[5]="scripts/Other.lean";}),"reject");
test("wrong_generator_authority",()=>receipt(r=>{r.phases[1].argv[4]="0".repeat(64);}),"reject");
test("wrong_version_log",()=>receipt((r,x)=>{update(x,OUT+"/toolchain.log","Lean (version 4.35.0, synthetic)\n");r.phases[0].log=x.files[OUT+"/toolchain.log"].pin;r.toolchain_version=x.files[OUT+"/toolchain.log"].text.trim();}),"reject");
for(const [name,raw]of[["missing_audit_marker","no marker\n"],["missing_audited_goal","REGULAR_TWO_AXIOM_AUDIT_OK declarations=777 required=4\n"],["duplicate_audit_marker","REGULAR_TWO_AXIOM_AUDIT_OK declarations=777 required=8\nREGULAR_TWO_AXIOM_AUDIT_OK declarations=777 required=8\n"]])
 test(name,()=>receipt((r,x)=>{update(x,OUT+"/axioms.log",raw);r.phases[3].log=x.files[OUT+"/axioms.log"].pin;}),"reject");
test("wrong_audited_declarations",()=>receipt(r=>{r.audit_checked_declarations=778;}),"reject");
test("positions_changed_with_rehashed_closure",()=>semanticSource(G+"/Positions.lean",s=>s.replace("reply7 : Fin 125 := 32","reply7 : Fin 125 := 30")),"reject");
test("leaf_board_changed_with_rehashed_closure",()=>semanticSource(G+"/Leaves0.lean",s=>s.replace("x7_2251 (34 : Fin 125)","x7_2251 (33 : Fin 125)")),"reject");
test("local_gap_with_rehashed_closure",()=>semanticSource(G+"/Local1.lean",s=>s.replace("defense112","defense113")),"reject");
test("leaf_gap_with_rehashed_closure",()=>semanticSource(G+"/Leaves0.lean",s=>s.replace("theorem response9","theorem response32")),"reject");
test("hidden_proof_comment",()=>semanticSource(G+"/Local0.lean",s=>s.replace("split_pair","split_pair -- hidden")),"reject");
test("placeholder_proof",()=>semanticSource(G+"/Local0.lean",s=>s.replace("split_pair","sorry")),"reject");
test("unsafe_declaration",()=>semanticSource(G+"/Local0.lean",s=>s.replace("theorem defense0","unsafe theorem defense0")),"reject");
test("missing_final_theorem",()=>semanticSource(G+"/Strategy.lean",s=>s.replace("theorem family_before_O7","theorem another_goal")),"reject");
test("changed_component_count",()=>generation(g=>{g.component_uses--;}),"reject");
test("changed_crossing_count",()=>generation(g=>{g.crossing_pairs--;}),"reject");
test("removed_emitted_component",()=>semanticSource(G+"/Leaves0.lean",s=>s.replace("⟨[0, 1], [3]⟩","synthetic_part")),"reject");
test("missing_generated_module",()=>{const x=clone(t);delete x.files[G+"/Local1.lean"];return run(x);},"reject");
test("unreferenced_complete_member",()=>{const x=clone(t);update(x,OUT+"/extra.txt","extra");return run(x);},"reject");
test("unbound_current_bytes",()=>{const x=clone(t);x.files[G+"/Local0.lean"].text+=" ";return run(x);},"reject");
test("missing_compiled_module",()=>receipt(r=>{delete r.compiled_oleans[Object.keys(r.compiled_oleans)[0]];}),"reject");
test("extra_compiled_module",()=>receipt(r=>{r.compiled_oleans.extra={bytes:1,sha256:"0".repeat(64)};}),"reject");
test("empty_compiled_module",()=>receipt(r=>{r.compiled_oleans[Object.keys(r.compiled_oleans)[0]].bytes=0;}),"reject");
test("old_small_virtual_limit",()=>receipt(r=>{r.phases[0].address_space_limit_bytes=512*1024*1024;}),"reject");
test("missing_thread_environment",()=>receipt(r=>{delete r.phases[0].thread_environment;}),"reject");
test("changed_thread_environment",()=>receipt(r=>{r.phases[2].thread_environment.LEAN_STACK_SIZE_KB="1048576";}),"reject");
test("missing_virtual_observation",()=>receipt(r=>{delete r.phases[2].peak_group_virtual_bytes;}),"reject");
test("virtual_observation_below_resident",()=>receipt(r=>{r.phases[2].peak_group_virtual_bytes=0;}),"reject");
test("resident_watchdog_exceeded",()=>receipt(r=>{r.phases[2].peak_group_rss_bytes=4294967297;}),"reject");
test("unreaped_child",()=>receipt(r=>{r.unreaped_children=[1];}),"reject");
test("completed_job_failure_is_diagnostic",()=>run(t,{...observed,job_conclusion:"failure"}),"RECOVERED_LEAN_DIAGNOSTICS_ONLY");
test("missing_END_is_diagnostic",()=>run(decode(packet.log.slice(0,packet.log.lastIndexOf("REGULAR_TWO_LEAN_EVIDENCE_END")),u,makeSHA)),"NO_COMPLETE_LEAN_EVIDENCE");
test("no_envelope_is_diagnostic",()=>run(decode("ordinary output\n",u,makeSHA)),"NO_COMPLETE_LEAN_EVIDENCE");
test("interrupted_envelope_is_diagnostic",()=>run(decode(packet.log.replace("REGULAR_TWO_LEAN_EVIDENCE_CHUNK 1 ","interruption\nREGULAR_TWO_LEAN_EVIDENCE_CHUNK 1 "),u,makeSHA)),"NO_COMPLETE_LEAN_EVIDENCE");
test("old_traceback_before_chunk0_remains_diagnostic",()=>run(decode(packet.log.replace("REGULAR_TWO_LEAN_EVIDENCE_CHUNK 0 ","Traceback (most recent call last):\nREGULAR_TWO_LEAN_EVIDENCE_CHUNK 0 "),u,makeSHA),{...observed,job_conclusion:"failure"}),"NO_COMPLETE_LEAN_EVIDENCE");
test("ordered_stdout_failure_after_END_is_diagnostic",()=>run(decode(packet.log+'REGULAR_TWO_LEAN_RUNNER_FAILURE {"concrete_Lean_instance":false,"traceback_tail":"synthetic"}\n',u,makeSHA),{...observed,job_conclusion:"failure"}),"RECOVERED_LEAN_DIAGNOSTICS_ONLY");
test("changed_exact_scope_size",()=>semanticSource(G+"/Positions.lean",s=>s.replace("admitted.length = 2","admitted.length = 3")),"reject");
test("changed_literal_selected_index",()=>semanticSource(G+"/Positions.lean",s=>s.replace("(2251, x7_2251)","(2252, x7_2251)")),"reject");
test("old_virtual_terminal_safety_shortcut_rejected",()=>receipt((r,x)=>{const path="ordinary-5x5x5/FiveCube/OneEndpointDefense.lean";update(x,path,x.files[path].text.replace("((book.to_book.play 1).2 p virtualFree).1","book.to_book.play 0"));r.auxiliary_source[path]=x.files[path].pin;}),"reject");
test("changed_book_own_reply_safety_rejected",()=>receipt((r,x)=>{const path="ordinary-5x5x5/FiveCube/OneEndpointDefense.lean";update(x,path,x.files[path].text.replace("(safeQ : ¬HasLine (put x q))","(safeQ : ¬HasLine x)"));r.auxiliary_source[path]=x.files[path].pin;}),"reject");
test("duplicate_envelope",()=>decode(packet.log+packet.log,u,makeSHA),"reject");
test("wrong_chunk_order",()=>decode(packet.log.replace("REGULAR_TWO_LEAN_EVIDENCE_CHUNK 0 ","REGULAR_TWO_LEAN_EVIDENCE_CHUNK 1 "),u,makeSHA),"reject");
test("wrong_END_hash",()=>decode(packet.log.replace("REGULAR_TWO_LEAN_EVIDENCE_END "+packet.header.gzip.sha256,"REGULAR_TWO_LEAN_EVIDENCE_END "+"0".repeat(64)),u,makeSHA),"reject");
test("oversize_gzip_before_decode",()=>{const h=clone(packet.header);h.gzip.bytes=8388609;return decode(frame(h,packet.compressed_base64),u,makeSHA);},"reject");
test("oversize_member_before_decode",()=>{const h=clone(packet.header);h.files[Object.keys(h.files)[0]].bytes=4194305;return decode(frame(h,packet.compressed_base64),u,makeSHA);},"reject");
test("unsafe_member_path",()=>{const h=clone(packet.header);h.files["../escape"]=h.files[Object.keys(h.files)[0]];h.raw_file_count++;return decode(frame(h,packet.compressed_base64),u,makeSHA);},"reject");
test("ISIZE_before_inflate",()=>{const h=clone(packet.header),b=u.b64decode(packet.compressed_base64);b[b.length-4]^=1;h.gzip=u.rawMeta(b);return decode(frame(h,u.b64encode(b)),u,makeSHA);},"reject");
test("member_hash_after_inflate",()=>{const h=clone(packet.header);h.files[Object.keys(h.files)[0]].sha256="0".repeat(64);return decode(frame(h,packet.compressed_base64),u,makeSHA);},"reject");
const partial=clone(fixture),r=u.parse(partial.files[OUT+"/run_receipt.json"]);
r.concrete_Lean_instance=false;r.complete_exact_H7_domain_nonloss=false;r.failed=true;r.phases=r.phases.slice(0,2);r.phases[1].failed=true;r.phases[1].returncode=1;
partial.files[OUT+"/run_receipt.json"]=JSON.stringify(r)+"\n";partial.files[OUT+"/failure.txt"]="Synthetic generator failure.\n";
const partialPacket=prepared?.partialPacket||makePacket(partial,u,refs,gzip);
test("partial_failed_phase_preserved",()=>run(decode(partialPacket.log,u,makeSHA),{...observed,job_conclusion:"failure"}),"RECOVERED_LEAN_DIAGNOSTICS_ONLY");
test("wrong_public_basis",()=>receipt(r=>{r.basis="06e6697e6983b882b9b4d0309efbdb5a06979e0b";}),"reject");
test("missing_isolated_workspace_claim",()=>receipt(r=>{delete r.isolated_public_workspace;}),"reject");
test("changed_public_foundation_pin",()=>receipt(r=>{r.public_foundations["TicTacToe/Common/Misere.lean"].sha256="0".repeat(64);}),"reject");
test("changed_expected_strategy_pin",()=>receipt(r=>{r.expected_generated[G+"/Strategy.lean"].sha256="0".repeat(64);}),"reject");
test("generator_outside_bound_workspace",()=>receipt(r=>{r.phases[1].argv[2]="/synthetic/"+P+"/generate_certificate.py";}),"reject");
test("missing_static_lemma_source",()=>{const x=clone(t);delete x.files["ordinary-5x5x5/FiveCube/OneEndpointDefense.lean"];return run(x);},"reject");
test("missing_static_lemma_olean",()=>receipt(r=>{delete r.compiled_oleans["ordinary-5x5x5/.lake/build/lib/lean/FiveCube/OneEndpointDefense.olean"];}),"reject");
test("stale_hard24_used_support_count",()=>generation(g=>{g.used_supports=96;}),"reject");
test("wrong_H7_mask",()=>generation(g=>{g.scope_H7_mask_sha256="0".repeat(64);}),"reject");
test("wrong_H8_mask",()=>generation(g=>{g.scope_H8_mask_sha256="0".repeat(64);}),"reject");
test("omitted_selected_index",()=>generation(g=>{g.indices.pop();}),"reject");
const minimal=clone(partial),minimalR=u.parse(minimal.files[OUT+"/run_receipt.json"]);
minimalR.phases=minimalR.phases.slice(0,1);delete minimalR.generation;delete minimalR.compiled_oleans;
minimal.files[OUT+"/run_receipt.json"]=JSON.stringify(minimalR)+"\n";
for(const name of Object.keys(minimal.files))if(![OUT+"/run_receipt.json",OUT+"/toolchain.log",OUT+"/failure.txt","ordinary-5x5x5/FiveCube/OneEndpointDefense.lean"].includes(name))delete minimal.files[name];
const minimalPacket=prepared?.minimalPacket||makePacket(minimal,u,refs,gzip);
test("pre_generation_failure_preserves_static_lemma",()=>run(decode(minimalPacket.log,u,makeSHA),{...observed,job_conclusion:"failure"}),"RECOVERED_LEAN_DIAGNOSTICS_ONLY");

test("wrong_adaptive_book_count",()=>generation(g=>{g.adaptive_move_books=4;}),"reject");
test("missing_adaptive_reply_count",()=>generation(g=>{delete g.adaptive_replies_per_book;}),"reject");
test("wrong_counter_timing_count",()=>generation(g=>{g.counter_timing_checks=550;}),"reject");
test("changed_frozen_selector_claim",()=>generation(g=>{g.frozen_218_selectors_preserved=false;}),"reject");
test("missing_Books_module",()=>{const x=clone(t);delete x.files[G+"/Books.lean"];return run(x);},"reject");
test("changed_Books_proof_reference",()=>semanticSource(G+"/Books.lean",s=>s.replace("response217","response216")),"reject");
test("changed_Books_move_table",()=>semanticSource(G+"/Books.lean",s=>s.replace("def moves_2251","def moves_2252")),"reject");
test("last_leaf_board_changed",()=>semanticSource(G+"/Leaves6.lean",s=>s.replace("x7_142514 (34 : Fin 125)","x7_142514 (33 : Fin 125)")),"reject");
test("extra_local_import_rejected",()=>semanticSource(G+"/Local0.lean",s=>s.replace("import FiveCube.BitboardDefense","import FiveCube.BitboardDefense\nimport FiveCube.Positions")),"reject");
test("extra_leaf_import_rejected",()=>semanticSource(G+"/Leaves0.lean",s=>s.replace("import FiveCube.RegularTwoH7.Positions","import FiveCube.RegularTwoH7.Positions\nimport FiveCube.Pairing")),"reject");
test("local_cell_bound18_rejected",()=>generation(g=>{g.maximum_local_cells=18;}),"reject");
test("local_DAG_bound10001_rejected",()=>generation(g=>{g.local_proofs=10001;}),"reject");
test("zero_local_DAG_rejected",()=>generation(g=>{g.local_proofs=0;}),"reject");
for(const n of [1,112,225,10000])test("dynamic_local_DAG_"+n,()=>{
 const f=makeFixture(u,refs,staticSources,{local_proofs:n}),p=makePacket(f,u,refs,gzip);
 return run(decode(p.log,u,makeSHA),f.observed);
},"ACCEPT_COMPILED_REGULAR_TWO_LEAN_FAMILY");

test("two_root_rejects_five_root_generation",()=>generation(g=>{g.H7_positions=5;}),"reject");
test("two_root_rejects545_leaf_count",()=>generation(g=>{g.pure_leaf_bindings=545;}),"reject");
test("two_root_rejects101_support_count",()=>generation(g=>{g.used_supports=101;}),"reject");
test("launch_basis_cannot_replace_public_proof_basis",()=>receipt(r=>{r.basis=u.parse(refs.authority).launch_basis;}),"reject");
test("extra_Leaves7_rejected",()=>{const x=clone(t);update(x,G+"/Leaves7.lean",x.files[G+"/Leaves6.lean"].text);return run(x);},"reject");
test("extra_Local90_rejected",()=>{const x=clone(t);update(x,G+"/Local90.lean",x.files[G+"/Local0.lean"].text);return run(x);},"reject");
test("maximum109_member_failure_preserved",()=>{const f=makeFixture(u,refs,staticSources,{local_proofs:10000});const r=u.parse(f.files[OUT+"/run_receipt.json"]);r.concrete_Lean_instance=false;r.complete_exact_H7_domain_nonloss=false;r.failed=true;r.phases=r.phases.slice(0,2);r.phases[1].failed=true;r.phases[1].returncode=1;f.files[OUT+"/run_receipt.json"]=JSON.stringify(r)+"\n";f.files[OUT+"/failure.txt"]="Synthetic bounded generation failure.\n";const p=makePacket(f,u,refs,gzip);return run(decode(p.log,u,makeSHA),{...f.observed,job_conclusion:"failure"});},r=>r.status==="RECOVERED_LEAN_DIAGNOSTICS_ONLY"&&r.original_files===109);

test("stale16_local_cell_report_rejected",()=>generation(g=>{g.maximum_local_cells=16;}),"reject");
test("missing_local_cell_report_rejected",()=>generation(g=>{delete g.maximum_local_cells;}),"reject");
test("local_declaration18_rejected",()=>semanticSource(G+"/Local0.lean",s=>s.replace("Defense 17 [3]","Defense 18 [3]")),"reject");

return{format:"REGULAR-TWO-LEAN-RECOVERY-SYNTHETIC-TESTS-V1",synthetic_only:true,actual_source_outputs_read:false,Lean_executed:false,
 passed:rows.length,total:rows.length,available:ordinal,selected:selected||null,tests:rows,positive_fixture:{files:Object.keys(fixture.files).length,source_files:fixture.source_count,
 envelope:packet.header.envelope,gzip:packet.header.gzip,original_log:u.rawMeta(u.bytes(packet.log))},
 scope:"One full compressed positive plus partial full pipeline; semantic negatives use authenticated-metadata fixtures and never claim kernel execution."};
}