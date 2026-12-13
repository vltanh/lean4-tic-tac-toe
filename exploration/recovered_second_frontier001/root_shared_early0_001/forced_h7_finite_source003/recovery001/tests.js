async function testForcedH7FiniteRecovery(api,refs,u,makeSHA,start,stop){
"use strict";const P=u.parse(refs.authority).prefix,OUT=u.parse(refs.source_binding).output,fixture=api.make(refs,u,api.deriveData,api.deriveObligations),base=api.pack(fixture,u),clone=x=>u.parse(u.encoded(x)),cases=[];
const add=(name,expect,run)=>cases.push({name,expect,run});
const consume=(packed,f=fixture)=>api.consume(packed.transport,u,f.refs,f.observed);
async function pipeline(log,f=fixture){const d=api.decode(log,u,makeSHA),p=api.manifest(d,u,f.refs,f.observed),t=await api.stream(d,p,u,makeSHA);return api.consume(t,u,f.refs,f.observed);}
function altered(name,fn){const f=clone(fixture),key=OUT+"/"+name,value=u.parse(f.files[key]),before=f.files[key];fn(value);f.files[key]=u.encoded(value);if(f.files[key]===before)throw Error("TEST_MUTATION_NOOP");return api.pack(f,u);}
function fileChange(name,fn){const f=clone(fixture),key=OUT+"/"+name,before=f.files[key];f.files[key]=fn(before);if(f.files[key]===before)throw Error("TEST_MUTATION_NOOP");return api.pack(f,u);}
function envelope(kind,bytes,extra){const pin=u.rawMeta(bytes),b64=u.b64encode(bytes),h={format:"FORCED-H7-FINITE-DURABLE-LOG-V1",kind,...pin,chunks:Math.ceil(b64.length/4096),...extra};let text="FORCED_H7_FINITE_DURABLE_BEGIN "+u.encoded(h).slice(0,-1)+"\n";for(let i=0;i<h.chunks;i++)text+="FORCED_H7_FINITE_DURABLE_CHUNK "+i+" "+b64.slice(i*4096,(i+1)*4096)+"\n";return text+"FORCED_H7_FINITE_DURABLE_END "+pin.sha256+"\n";}
add("complete24-file_transport_and_receipts","accept",()=>pipeline(base.log));
add("complete_all_DRAW_fixtures","accept",()=>{const f=api.make(refs,u,api.deriveData,api.deriveObligations,{allDraw:true});return consume(api.pack(f,u),f);});
add("zero_byte_phase_logs","accept",()=>{const f=api.make(refs,u,api.deriveData,api.deriveObligations,{emptyLogs:true});return pipeline(api.pack(f,u).log,f);});
add("diagnostic_no_manifest","diagnostic",()=>pipeline(base.log.slice(0,base.log.lastIndexOf("FORCED_H7_FINITE_DURABLE_BEGIN "))));
add("diagnostic_missing_original_object","diagnostic",()=>pipeline(base.log.replace(Object.values(base.objects)[0].log,"")));
add("diagnostic_failed_original_job","diagnostic",()=>{const f=clone(fixture);f.observed.job_conclusion="failure";return consume(api.pack(f,u),f);});
add("diagnostic_partial_without_completion_files","diagnostic",()=>{const f=clone(fixture);delete f.files[OUT+"/verified.json"];delete f.files[P+"/complete.json"];return pipeline(api.pack(f,u,{complete:false}).log,f);});
add("wrong_observed_job","reject",()=>{const f=clone(fixture);f.observed.job_id++;return consume(base,f);});
add("wrong_observed_head","reject",()=>{const f=clone(fixture);f.observed.head_sha="f".repeat(40);return consume(base,f);});
add("changed_authority_raw","reject",()=>{const f=clone(fixture);f.refs.authority+=" ";return consume(base,f);});
add("changed_retained_H8_raw","reject",()=>{const f=clone(fixture);f.refs.retained+=" ";return consume(base,f);});
add("wrong_assembled_scope","reject",()=>consume(altered("source.json",x=>x.scope.positions++)));
add("numeric_book_keys_reordered","reject",()=>consume(fileChange("finite.policies.jsonl",s=>s.trimEnd().split("\n").map(line=>u.encoded(u.parse(line))).join(""))));
add("changed_actual_policy_reply","reject",()=>consume(fileChange("finite.policies.jsonl",s=>{const lines=s.trimEnd().split("\n"),row=u.parse(lines[0]);row.reply^=1;lines[0]=u.encoded(row).trimEnd();return lines.join("\n")+"\n";})));
add("native_missing_callback","reject",()=>consume(altered("native.json",x=>x.native.callbacks--)));
add("native_inherited_matching_claim","reject",()=>consume(altered("native.json",x=>x.native.saved_matching_truth_used=true)));
add("native_wrong_root_binding","reject",()=>consume(altered("native.json",x=>x.native.roots[0].index++)));
add("public_leaf_digest_changed","reject",()=>consume(altered("public-39460.json",x=>x.actual_leaf_sha256="0".repeat(64))));
add("public_input_closure_missing","reject",()=>consume(altered("public-39460.json",x=>delete x.proof_inputs[Object.keys(x.proof_inputs)[0]])));
add("public_inherited_candidate_validity","reject",()=>consume(altered("public-39460.json",x=>x.candidate_validity_inherited=true)));
add("unbound_loaded_repository_module","reject",()=>consume(altered("public-39460.json",x=>x.loaded_repository_python.push("unbound.py"))));
add("duplicate_public_JSON_key","reject",()=>consume(fileChange("public-39460.json",s=>s.replace('"all_OWIN_leaves_actual":true,','"all_OWIN_leaves_actual":true,"all_OWIN_leaves_actual":true,'))));
add("runtime_callback_digest_changed","reject",()=>consume(altered("runtime.json",x=>x.callback_sha256="0".repeat(64))));
add("runtime_payload_mutation_guard_missing","reject",()=>consume(altered("runtime.json",x=>x.issued_state_mutations_rejected=false)));
add("runtime_opaque_payload_count_off_by_one","reject",()=>consume(altered("runtime.json",x=>x.opaque_public_payloads--)));
add("runtime_wrong_fixture_handoff","reject",()=>consume(altered("runtime.json",x=>x.ordinary_plays[0].finite_path[0]++)));
add("premature_DRAW_fixture","reject",()=>consume(altered("runtime.json",x=>{x.ordinary_plays[0].ordinary_result="DRAW";x.ordinary_plays[0].ordinary_steps=1;})));
add("OWIN_after_full_board_X_move","reject",()=>consume(altered("runtime.json",x=>{const p=x.ordinary_plays[0];p.ordinary_result="OWIN";p.ordinary_steps=63-p.initial_X_marks;})));
add("unobserved_terminal_kind","reject",()=>consume(altered("runtime.json",x=>x.ordinary_terminal_kinds=["DRAW","OWIN","XWIN"])));
add("aggregate_broad_scope_overclaim","reject",()=>consume(altered("verified.json",x=>x.complete_broad_H7_source=true)));
add("aggregate_proof_input_omitted","reject",()=>consume(altered("verified.json",x=>delete x.proof_inputs[Object.keys(x.proof_inputs)[0]])));
add("default_descriptor_wrong_root","reject",()=>{const f=clone(fixture),d=u.parse(f.files[P+"/complete.json"]);d.root+="-wrong";f.files[P+"/complete.json"]=u.encoded(d);return consume(api.pack(f,u),f);});
add("default_construction_not_checked","reject",()=>consume(altered("performance.json",x=>x.fresh_explicit_and_no_argument_defaults_passed=false)));
add("default_closure_count_wrong","reject",()=>consume(altered("performance.json",x=>x.default_proof_inputs=49)));
add("driver_missing_phase","reject",()=>consume(altered("driver_report.json",x=>x.phases.pop())));
add("driver_phase_failed","reject",()=>consume(altered("driver_report.json",x=>x.phases[1].returncode=1)));
add("driver_wrong_authority_argument","reject",()=>consume(altered("driver_report.json",x=>x.phases[1].argv[5]="0".repeat(64))));
add("driver_unreaped_child","reject",()=>consume(altered("driver_report.json",x=>{x.all_managed_children_stopped_before_export=false;x.unreaped_children=[42];})));
add("unexpected_export_file","reject",()=>{const f=clone(fixture);f.files[OUT+"/unexpected.json"]="{}\n";return consume(api.pack(f,u),f);});
add("partial_manifest_retains_completion_receipt","reject",()=>pipeline(api.pack(fixture,u,{complete:false}).log));
add("bad_chunk_ordinal","reject",()=>pipeline(base.log.replace("FORCED_H7_FINITE_DURABLE_CHUNK 0 ","FORCED_H7_FINITE_DURABLE_CHUNK 1 ")));
add("gzip_ISIZE_mismatch_before_inflate","reject",()=>{const lines=base.log.split("\n"),h=u.parse(lines[0].slice("FORCED_H7_FINITE_DURABLE_BEGIN ".length));h.raw.bytes++;lines[0]="FORCED_H7_FINITE_DURABLE_BEGIN "+u.encoded(h).slice(0,-1);return pipeline(lines.join("\n"));});
add("gzip_declared_raw_allocation_over_limit","reject",()=>{const lines=base.log.split("\n"),h=u.parse(lines[0].slice("FORCED_H7_FINITE_DURABLE_BEGIN ".length));h.raw.bytes=1048577;lines[0]="FORCED_H7_FINITE_DURABLE_BEGIN "+u.encoded(h).slice(0,-1);return pipeline(lines.join("\n"));});
add("rehashed_manifest_raw_total_wrong","reject",()=>{const m=clone(base.manifest);m.total_raw_bytes++;const log=Object.values(base.objects).map(o=>o.log).join("")+envelope("manifest",u.bytes(u.encoded(m)),{complete_source:true,raw_files:m.raw_file_count});return pipeline(log);});
add("changed_pool012_raw","reject",()=>{const f=clone(fixture);f.refs.pool012+=" ";return consume(base,f);});
add("changed_pool016_raw","reject",()=>{const f=clone(fixture);f.refs.pool016+=" ";return consume(base,f);});
add("missing_pool016_reference","reject",()=>{const f=clone(fixture);delete f.refs.pool016;return consume(base,f);});
add("data_original_input_map_missing","reject",()=>consume(altered("source.json",x=>delete x.origin_inputs)));
add("data_pool016_pin_changed","reject",()=>consume(altered("source.json",x=>x.origin_inputs.pool016.sha256="0".repeat(64))));
add("assembly_H9_reconstruction_missing","reject",()=>consume(altered("assembly.json",x=>delete x.all_H9_rows_reconstructed)));
add("aggregate_H8_reconstruction_false","reject",()=>consume(altered("verified.json",x=>x.all_original_H8_rows_reconstructed=false)));
add("aggregate_H9_reconstruction_false","reject",()=>consume(altered("verified.json",x=>x.all_H9_rows_reconstructed=false)));
add("changed_origin_reference_raw","reject",()=>{const f=clone(fixture);f.refs.origins+=" ";return consume(base,f);});
add("missing_original_H8_reference","reject",()=>{const f=clone(fixture);delete f.refs.original39460;return consume(base,f);});
function badProvenance(which,change){const r={...refs},value=u.parse(r[which]);change(value);r[which]=u.encoded(value);if(which==="retained"){const o=u.parse(r.origins);o.H8_retained_origins=value.entries.map(f=>({H7_index:f.H7_index,origins:f.origins}));r.origins=u.encoded(o);}return api.reconstruct(u,r);}
add("provenance_wrong_original_row_index","reject",()=>badProvenance("retained",x=>{x.entries[0].origins[0].row_index=999999;}));
add("provenance_changed_historical_X8","reject",()=>badProvenance("origins",x=>{x.H9_continuations[0].historical_X8^=1;}));
add("provenance_more_than_two_repair_cells","reject",()=>badProvenance("origins",x=>{x.H9_continuations[0].origin.added_support_cells=[2,3,5];}));
add("provenance_changed_repaired_mask","reject",()=>badProvenance("origins",x=>{x.H9_continuations[0].row[2][0]^=1;}));
add("numeric_source_binding_required","reject",()=>{const f=clone(fixture),s=u.parse(f.refs.source_binding);s.source.run_id=String(s.source.run_id);f.refs.source_binding=u.encoded(s);return consume(base,f);});
add("diagnostic_unreferenced_object","diagnostic",()=>{const p={transport:clone(base.transport)};p.transport.unreferencedObjects=["objects/"+("f".repeat(64))+".gz"];return consume(p);});
const out=[];start=start===undefined?0:start;stop=stop===undefined?cases.length:stop;
for(let i=start;i<Math.min(stop,cases.length);i++){const test=cases[i];let value,error=null;try{value=await test.run();}catch(e){error=String(e.message||e);}u.ok(error!=="TEST_MUTATION_NOOP","No-op synthetic mutation: "+test.name);const pass=test.expect==="reject"?error!==null:!error&&value.sourceCompletionAccepted===(test.expect==="accept")&&(test.expect!=="diagnostic"||value.status==="RECOVERED_DIAGNOSTICS_ONLY");u.ok(pass,"Synthetic case failed: "+test.name+"; "+(error||JSON.stringify(value)));out.push({index:i,name:test.name,expected:test.expect,passed:true,status:value?value.status:null,error});}
return{format:"FORCED-H7-FINITE-SYNTHETIC-TESTS-V1",total_cases:cases.length,range:[start,Math.min(stop,cases.length)],results:out,all_passed:true,synthetic_only:true,original_producer_outputs_read:false,python_or_native_execution:false};
}
