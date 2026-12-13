function runHard24LeanSyntheticTests(u,makeSHA,decode,check,makeFixture,makePacket,gzip,refs,auditRaw){
"use strict";
const clone=x=>JSON.parse(JSON.stringify(x)),P=u.parse(refs.authority).prefix,G="ordinary-5x5x5/FiveCube/Hard131268Early24",OUT=u.parse(refs.source_binding).output;
const fixture=makeFixture(u,refs,auditRaw),packet=makePacket(fixture,u,refs,gzip),t=decode(packet.log,u,makeSHA),observed=fixture.observed;
const rows=[];function test(name,fn,want){let value,error;try{value=fn();}catch(e){error=String(e.message||e);}
 const pass=want==="reject"?!!error:!error&&(typeof want==="function"?want(value):value.status===want);
 rows.push({name,passed:pass,expectation:typeof want==="function"?"predicate":want,...(error?{error}:{} )});u.ok(pass,"Synthetic case failed: "+name+" "+(error||JSON.stringify(value)));}
const run=(x=t,o=observed,r=refs)=>check(x,u,r,o);
function update(x,path,text){x.files[path]={text,pin:u.rawMeta(u.bytes(text))};x.header.files[path]=x.files[path].pin;
 x.header.raw_file_count=Object.keys(x.files).length;x.header.total_raw_bytes=Object.values(x.files).reduce((n,f)=>n+f.pin.bytes,0);}
function receipt(fn){const x=clone(t),r=u.parse(x.files[OUT+"/run_receipt.json"].text);fn(r,x);update(x,OUT+"/run_receipt.json",JSON.stringify(r)+"\n");return run(x);}
function generation(fn){return receipt((r,x)=>{const g=u.parse(x.files[G+"/generation.json"].text);fn(g,x);update(x,G+"/generation.json",JSON.stringify(g)+"\n");r.generation=x.files[G+"/generation.json"].pin;});}
function source(path,fn){return generation((g,x)=>{update(x,path,fn(x.files[path].text));g.files[path]=x.files[path].pin;
 g.total_bytes=Object.values(g.files).reduce((n,p)=>n+p.bytes,0);const r=u.parse(x.files[OUT+"/run_receipt.json"].text);r.generated_source_bytes=g.total_bytes;update(x,OUT+"/run_receipt.json",JSON.stringify(r)+"\n");});}
function semanticSource(path,fn){const x=clone(t),g=u.parse(x.files[G+"/generation.json"].text),r=u.parse(x.files[OUT+"/run_receipt.json"].text);
 update(x,path,fn(x.files[path].text));g.files[path]=x.files[path].pin;g.total_bytes=Object.values(g.files).reduce((n,p)=>n+p.bytes,0);
 update(x,G+"/generation.json",JSON.stringify(g)+"\n");r.generation=x.files[G+"/generation.json"].pin;r.generated_source_bytes=g.total_bytes;
 update(x,OUT+"/run_receipt.json",JSON.stringify(r)+"\n");return run(x);}
function frame(header,payload){const lines=["HARD24_LEAN_EVIDENCE_BEGIN "+JSON.stringify(header)];for(let i=0;i<header.chunks;i++)lines.push("HARD24_LEAN_EVIDENCE_CHUNK "+i+" "+payload.slice(i*4096,(i+1)*4096));lines.push("HARD24_LEAN_EVIDENCE_END "+header.gzip.sha256);return lines.join("\n")+"\n";}
test("complete_real_compression_pipeline",()=>run(),"ACCEPT_COMPILED_HARD24_LEAN_INSTANCE");
test("timestamped_original_lines",()=>run(decode(packet.log.trimEnd().split("\n").map(s=>"2026-12-13T00:00:00.0000000Z "+s).join("\n")+"\n",u,makeSHA)),"ACCEPT_COMPILED_HARD24_LEAN_INSTANCE");
for(const k of["run_id","job_id","run_attempt","head_sha","workflow_path"])test("wrong_observed_"+k,()=>{const o=clone(observed);o[k]=typeof o[k]==="number"?o[k]+1:"invalid";return run(t,o);},"reject");
test("bound_output_mismatch",()=>{const r={...refs},b=u.parse(r.source_binding);b.output+="x";r.source_binding=JSON.stringify(b);return run(t,observed,r);},"reject");
test("post_output_binding_flag",()=>{const r={...refs},b=u.parse(r.source_binding);b.source_outputs_read=true;r.source_binding=JSON.stringify(b);return run(t,observed,r);},"reject");
test("authority_raw_pin",()=>run(t,observed,{...refs,authority:refs.authority+" "}),"reject");
test("bindings_raw_pin",()=>run(t,observed,{...refs,bindings:refs.bindings+" "}),"reject");
test("manifest_run",()=>{const x=clone(t);x.header.source_run="123";return run(x);},"reject");
test("removed_build_premise",()=>receipt(r=>{delete r.proof_inputs[Object.keys(r.proof_inputs)[0]];}),"reject");
test("expanded_H6_scope",()=>receipt(r=>{r.scope.H6_roots=2;}),"reject");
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
for(const [name,raw]of[["missing_audit_marker","no marker\n"],["missing_audited_goal","HARD24_AXIOM_AUDIT_OK declarations=777 required=4\n"],["duplicate_audit_marker","HARD24_AXIOM_AUDIT_OK declarations=777 required=5\nHARD24_AXIOM_AUDIT_OK declarations=777 required=5\n"]])
 test(name,()=>receipt((r,x)=>{update(x,OUT+"/axioms.log",raw);r.phases[3].log=x.files[OUT+"/axioms.log"].pin;}),"reject");
test("wrong_audited_declarations",()=>receipt(r=>{r.audit_checked_declarations=778;}),"reject");
test("positions_changed_with_rehashed_closure",()=>semanticSource(G+"/Positions.lean",s=>s.replace("reply6 : Fin 125 := 24","reply6 : Fin 125 := 23")),"reject");
test("leaf_board_changed_with_rehashed_closure",()=>semanticSource(G+"/Leaves0.lean",s=>s.replace("base_x0 (2 : Fin 125)","base_x0 (3 : Fin 125)")),"reject");
test("local_gap_with_rehashed_closure",()=>semanticSource(G+"/Local1.lean",s=>s.replace("defense112","defense113")),"reject");
test("leaf_gap_with_rehashed_closure",()=>semanticSource(G+"/Leaves20.lean",s=>s.replace("theorem response329","theorem response330")),"reject");
test("hidden_proof_comment",()=>semanticSource(G+"/Local0.lean",s=>s.replace("split_pair","split_pair -- hidden")),"reject");
test("placeholder_proof",()=>semanticSource(G+"/Local0.lean",s=>s.replace("split_pair","sorry")),"reject");
test("unsafe_declaration",()=>semanticSource(G+"/Local0.lean",s=>s.replace("theorem defense0","unsafe theorem defense0")),"reject");
test("missing_final_theorem",()=>semanticSource(G+"/Strategy.lean",s=>s.replace("theorem nonloss_before_O6","theorem another_goal")),"reject");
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
test("missing_END_is_diagnostic",()=>run(decode(packet.log.slice(0,packet.log.lastIndexOf("HARD24_LEAN_EVIDENCE_END")),u,makeSHA)),"NO_COMPLETE_LEAN_EVIDENCE");
test("no_envelope_is_diagnostic",()=>run(decode("ordinary output\n",u,makeSHA)),"NO_COMPLETE_LEAN_EVIDENCE");
test("interrupted_envelope_is_diagnostic",()=>run(decode(packet.log.replace("HARD24_LEAN_EVIDENCE_CHUNK 1 ","interruption\nHARD24_LEAN_EVIDENCE_CHUNK 1 "),u,makeSHA)),"NO_COMPLETE_LEAN_EVIDENCE");
test("old_traceback_before_chunk0_remains_diagnostic",()=>run(decode(packet.log.replace("HARD24_LEAN_EVIDENCE_CHUNK 0 ","Traceback (most recent call last):\nHARD24_LEAN_EVIDENCE_CHUNK 0 "),u,makeSHA),{...observed,job_conclusion:"failure"}),"NO_COMPLETE_LEAN_EVIDENCE");
test("ordered_stdout_failure_after_END_is_diagnostic",()=>run(decode(packet.log+'HARD24_LEAN_RUNNER_FAILURE {"concrete_Lean_instance":false,"traceback_tail":"synthetic"}\n',u,makeSHA),{...observed,job_conclusion:"failure"}),"RECOVERED_LEAN_DIAGNOSTICS_ONLY");
test("missing_theorem_local_synthesis_budget",()=>source(G+"/Positions.lean",s=>s.replace("set_option synthInstance.maxSize 2048 in\n","")),"reject");
test("changed_theorem_local_synthesis_budget",()=>source(G+"/Positions.lean",s=>s.replace("synthInstance.maxSize 2048","synthInstance.maxSize 4096")),"reject");
test("old_zero_fuel_wrapper_rejected",()=>source(G+"/Strategy.lean",s=>s.replace("simpa only [XWins, BitboardDefense.marks_put] using later","simpa only [BitboardDefense.marks_put] using later")),"reject");
test("changed_zero_fuel_wrapper_rejected",()=>source(G+"/Strategy.lean",s=>s.replace("exact direct_reply_2 0 (by simpa only [XWins,","exact direct_reply_2 1 (by simpa only [XWins,")),"reject");
test("duplicate_envelope",()=>decode(packet.log+packet.log,u,makeSHA),"reject");
test("wrong_chunk_order",()=>decode(packet.log.replace("HARD24_LEAN_EVIDENCE_CHUNK 0 ","HARD24_LEAN_EVIDENCE_CHUNK 1 "),u,makeSHA),"reject");
test("wrong_END_hash",()=>decode(packet.log.replace("HARD24_LEAN_EVIDENCE_END "+packet.header.gzip.sha256,"HARD24_LEAN_EVIDENCE_END "+"0".repeat(64)),u,makeSHA),"reject");
test("oversize_gzip_before_decode",()=>{const h=clone(packet.header);h.gzip.bytes=8388609;return decode(frame(h,packet.compressed_base64),u,makeSHA);},"reject");
test("oversize_member_before_decode",()=>{const h=clone(packet.header);h.files[Object.keys(h.files)[0]].bytes=4194305;return decode(frame(h,packet.compressed_base64),u,makeSHA);},"reject");
test("unsafe_member_path",()=>{const h=clone(packet.header);h.files["../escape"]=h.files[Object.keys(h.files)[0]];h.raw_file_count++;return decode(frame(h,packet.compressed_base64),u,makeSHA);},"reject");
test("ISIZE_before_inflate",()=>{const h=clone(packet.header),b=u.b64decode(packet.compressed_base64);b[b.length-4]^=1;h.gzip=u.rawMeta(b);return decode(frame(h,u.b64encode(b)),u,makeSHA);},"reject");
test("member_hash_after_inflate",()=>{const h=clone(packet.header);h.files[Object.keys(h.files)[0]].sha256="0".repeat(64);return decode(frame(h,packet.compressed_base64),u,makeSHA);},"reject");
const partial=clone(fixture),r=u.parse(partial.files[OUT+"/run_receipt.json"]);
r.concrete_Lean_instance=false;r.complete_singleton_H6_nonloss=false;r.failed=true;r.phases=r.phases.slice(0,2);r.phases[1].failed=true;r.phases[1].returncode=1;
partial.files[OUT+"/run_receipt.json"]=JSON.stringify(r)+"\n";partial.files[OUT+"/failure.txt"]="Synthetic generator failure.\n";
const partialPacket=makePacket(partial,u,refs,gzip);
test("partial_failed_phase_preserved",()=>run(decode(partialPacket.log,u,makeSHA),{...observed,job_conclusion:"failure"}),"RECOVERED_LEAN_DIAGNOSTICS_ONLY");
return{format:"HARD24-LEAN-RECOVERY-SYNTHETIC-TESTS-V1",synthetic_only:true,actual_source_outputs_read:false,Lean_executed:false,
 passed:rows.length,total:rows.length,tests:rows,positive_fixture:{files:Object.keys(fixture.files).length,source_files:fixture.source_count,
 envelope:packet.header.envelope,gzip:packet.header.gzip,original_log:u.rawMeta(u.bytes(packet.log))},
 scope:"One full compressed positive plus partial full pipeline; semantic negatives use authenticated-metadata fixtures and never claim kernel execution."};
}