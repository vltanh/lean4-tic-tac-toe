async function testRegularH7Source002Recovery(api,refs,u,makeSHA,start,stop,preparedCache,progress){
"use strict";const P=u.parse(refs.authority).prefix,OUT=u.parse(refs.source_binding).output,fixture=preparedCache&&preparedCache.fixture||api.make(refs,u),base=preparedCache&&preparedCache.packed||api.pack(fixture,u),clone=x=>u.parse(u.encoded(x)),cases=[];
const add=(name,expect,run)=>cases.push({name,expect,run});
const consume=(packed,f=fixture)=>api.consume(packed.transport,u,f.refs,f.observed);
async function pipeline(log,f=fixture){const d=api.decode(log,u,makeSHA),p=api.manifest(d,u,f.refs,f.observed),t=await api.stream(d,p,u,makeSHA);return api.consume(t,u,f.refs,f.observed);}
function altered(name,fn){const f=clone(fixture),key=OUT+"/"+name,value=u.parse(f.files[key]),before=f.files[key];fn(value);f.files[key]=u.encoded(value);if(f.files[key]===before)throw Error("TEST_MUTATION_NOOP");return api.pack(f,u);}
function fileChange(name,fn){const f=clone(fixture),key=OUT+"/"+name,before=f.files[key];f.files[key]=fn(before);if(f.files[key]===before)throw Error("TEST_MUTATION_NOOP");return api.pack(f,u);}
function envelope(kind,bytes,extra){const pin=u.rawMeta(bytes),b64=u.b64encode(bytes),h={format:"REGULAR-H7-FINITE-DURABLE-LOG-V1",kind,...pin,chunks:Math.ceil(b64.length/4096),...extra};let text="REGULAR_H7_FINITE_DURABLE_BEGIN "+u.encoded(h).slice(0,-1)+"\n";for(let i=0;i<h.chunks;i++)text+="REGULAR_H7_FINITE_DURABLE_CHUNK "+i+" "+b64.slice(i*4096,(i+1)*4096)+"\n";return text+"REGULAR_H7_FINITE_DURABLE_END "+pin.sha256+"\n";}
add("complete24-file_transport_and_receipts","accept",()=>pipeline(base.log));
add("complete_all_DRAW_fixtures","accept",()=>{const f=api.make(refs,u,{allDraw:true});return consume(api.pack(f,u),f);});
add("zero_byte_phase_logs","accept",()=>{const f=api.make(refs,u,{emptyLogs:true});return pipeline(api.pack(f,u).log,f);});
add("diagnostic_no_manifest","diagnostic",()=>pipeline(base.log.slice(0,base.log.lastIndexOf("REGULAR_H7_FINITE_DURABLE_BEGIN "))));
add("diagnostic_missing_original_object","diagnostic",()=>pipeline(base.log.replace(Object.values(base.objects)[0].log,"")));
add("diagnostic_failed_original_job","diagnostic",()=>{const f=clone(fixture);f.observed.job_conclusion="failure";return consume(api.pack(f,u),f);});
add("diagnostic_partial_without_completion_files","diagnostic",()=>{const f=clone(fixture);delete f.files[OUT+"/verified.json"];delete f.files[P+"/complete.json"];return pipeline(api.pack(f,u,{complete:false}).log,f);});
add("wrong_observed_job","reject",()=>{const f=clone(fixture);f.observed.job_id++;return consume(base,f);});
add("wrong_observed_head","reject",()=>{const f=clone(fixture);f.observed.head_sha="f".repeat(40);return consume(base,f);});
add("changed_authority_raw","reject",()=>{const f=clone(fixture);f.refs.authority+=" ";return consume(base,f);});
add("changed_seed_raw","reject",()=>{const f=clone(fixture);f.refs.seed+=" ";return consume(base,f);});
add("wrong_assembled_scope","reject",()=>consume(altered("source.json",x=>x.scope.positions++)));
add("numeric_book_keys_reordered","reject",()=>consume(fileChange("finite.policies.jsonl",s=>s.trimEnd().split("\n").map(line=>u.encoded(u.parse(line))).join(""))));
add("changed_actual_policy_reply","reject",()=>consume(fileChange("finite.policies.jsonl",s=>{const lines=s.trimEnd().split("\n"),row=u.parse(lines[0]);row.reply^=1;lines[0]=u.encoded(row).trimEnd();return lines.join("\n")+"\n";})));
add("native_missing_callback","reject",()=>consume(altered("native.json",x=>x.native.callbacks--)));
add("native_inherited_matching_claim","reject",()=>consume(altered("native.json",x=>x.native.saved_matching_truth_used=true)));
add("native_wrong_root_binding","reject",()=>consume(altered("native.json",x=>x.native.roots[0].index++)));
add("public_leaf_digest_changed","reject",()=>consume(altered("public-52621.json",x=>x.actual_leaf_sha256="0".repeat(64))));
add("public_input_closure_missing","reject",()=>consume(altered("public-52621.json",x=>delete x.proof_inputs[Object.keys(x.proof_inputs)[0]])));
add("public_inherited_candidate_validity","reject",()=>consume(altered("public-52621.json",x=>x.candidate_validity_inherited=true)));
add("unbound_loaded_repository_module","reject",()=>consume(altered("public-52621.json",x=>x.loaded_repository_python.push("unbound.py"))));
add("duplicate_public_JSON_key","reject",()=>consume(fileChange("public-52621.json",s=>s.replace('"all_OWIN_leaves_actual":true,','"all_OWIN_leaves_actual":true,"all_OWIN_leaves_actual":true,'))));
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
add("default_closure_count_wrong","reject",()=>consume(altered("performance.json",x=>x.default_proof_inputs=45)));
add("driver_missing_phase","reject",()=>consume(altered("driver_report.json",x=>x.phases.pop())));
add("driver_phase_failed","reject",()=>consume(altered("driver_report.json",x=>x.phases[1].returncode=1)));
add("driver_wrong_authority_argument","reject",()=>consume(altered("driver_report.json",x=>x.phases[1].argv[5]="0".repeat(64))));
add("driver_unreaped_child","reject",()=>consume(altered("driver_report.json",x=>{x.all_managed_children_stopped_before_export=false;x.unreaped_children=[42];})));
add("unexpected_export_file","reject",()=>{const f=clone(fixture);f.files[OUT+"/unexpected.json"]="{}\n";return consume(api.pack(f,u),f);});
add("partial_manifest_retains_completion_receipt","reject",()=>pipeline(api.pack(fixture,u,{complete:false}).log));
add("bad_chunk_ordinal","reject",()=>pipeline(base.log.replace("REGULAR_H7_FINITE_DURABLE_CHUNK 0 ","REGULAR_H7_FINITE_DURABLE_CHUNK 1 ")));
add("gzip_ISIZE_mismatch_before_inflate","reject",()=>{const lines=base.log.split("\n"),h=u.parse(lines[0].slice("REGULAR_H7_FINITE_DURABLE_BEGIN ".length));h.raw.bytes++;lines[0]="REGULAR_H7_FINITE_DURABLE_BEGIN "+u.encoded(h).slice(0,-1);return pipeline(lines.join("\n"));});
add("gzip_declared_raw_allocation_over_limit","reject",()=>{const lines=base.log.split("\n"),h=u.parse(lines[0].slice("REGULAR_H7_FINITE_DURABLE_BEGIN ".length));h.raw.bytes=1048577;lines[0]="REGULAR_H7_FINITE_DURABLE_BEGIN "+u.encoded(h).slice(0,-1);return pipeline(lines.join("\n"));});
add("rehashed_manifest_raw_total_wrong","reject",()=>{const m=clone(base.manifest);m.total_raw_bytes++;const log=Object.values(base.objects).map(o=>o.log).join("")+envelope("manifest",u.bytes(u.encoded(m)),{complete_source:true,raw_files:m.raw_file_count});return pipeline(log);});
add("changed_library_raw","reject",()=>{const f=clone(fixture);f.refs.library+=" ";return consume(base,f);});
add("changed_candidates_raw","reject",()=>{const f=clone(fixture);f.refs.candidates+=" ";return consume(base,f);});
add("missing_seed_reference","reject",()=>{const f=clone(fixture);delete f.refs.seed;return consume(base,f);});
add("data_book_input_map_missing","reject",()=>consume(altered("source.json",x=>delete x.book_inputs)));
add("data_library_pin_changed","reject",()=>consume(altered("source.json",x=>x.book_inputs.library.sha256="0".repeat(64))));
add("assembly_H9_reconstruction_missing","reject",()=>consume(altered("assembly.json",x=>delete x.all_selected_H9_rows_reconstructed)));
add("aggregate_H8_reconstruction_false","reject",()=>consume(altered("verified.json",x=>x.all_adaptive_books_reconstructed=false)));
add("aggregate_H9_reconstruction_false","reject",()=>consume(altered("verified.json",x=>x.all_selected_H9_rows_reconstructed=false)));
add("changed_origin_reference_raw","reject",()=>{const f=clone(fixture);f.refs.origins+=" ";return consume(base,f);});
add("missing_origins_reference","reject",()=>{const f=clone(fixture);delete f.refs.origins;return consume(base,f);});
function badProvenance(which,change,stage){const r={...refs},value=u.parse(r[which]);change(value);r[which]=u.encoded(value);const a=u.parse(r.authority),meta=u.rawMeta(u.bytes(r[which]));if(which==="seed"||which==="library"){a.book_inputs[which]={...a.book_inputs[which],...meta};a.files[a.book_inputs[which].path]={...a.files[a.book_inputs[which].path],...meta};}else{a.origins_input={...a.origins_input,...meta};a.files[a.origins_input.path]={...a.files[a.origins_input.path],...meta};}r.authority=u.encoded(a);try{return api.reconstruct(u,r);}catch(e){if(!String(e.message||e).includes(stage))throw Error("TEST_WRONG_FAILURE_STAGE: "+String(e.message||e));throw e;}}
add("provenance_nonfirst_library_selector","reject",()=>badProvenance("seed",x=>{x.roots[0].library_selectors[0][1]++;},"first-compatible library selector"));
add("provenance_changed_forced_O8","reject",()=>badProvenance("seed",x=>{x.roots[0].O8=25;},"root address"));
add("provenance_extra_actual_row","reject",()=>badProvenance("seed",x=>{x.support_rows.push(x.support_rows[0]);},"178 actual support rows"));
add("provenance_changed_selected_mask","reject",()=>badProvenance("seed",x=>{x.support_rows[0][2][4]^=1;},"support token matches actual selected row"));
add("numeric_source_binding_required","reject",()=>{const f=clone(fixture),s=u.parse(f.refs.source_binding);s.source.run_id=String(s.source.run_id);f.refs.source_binding=u.encoded(s);return consume(base,f);});
add("diagnostic_unreferenced_object","diagnostic",()=>{const p={transport:clone(base.transport)};p.transport.unreferencedObjects=["objects/"+("f".repeat(64))+".gz"];return consume(p);});
add("complete_independent178_ordinary_reference","accept",()=>{u.ok(Array.isArray(api.referencePlays)&&api.referencePlays.length===178,"TEST_REFERENCE_SETUP");const f=api.make(refs,u,{referencePlays:api.referencePlays});return pipeline(api.pack(f,u).log,f);});
for(const label of ["explicit","no_argument"])for(const kind of ["root_replies","offhole_OWIN","forced_X8_handoffs","adaptive_X9_handoffs","pure_steps"])add("constructor_"+label+"_"+kind+"_missing_probe","reject",()=>consume(altered("performance.json",x=>x.constructor_probes[label+"_"+kind]--)));
add("assembly_donor_replay_false","reject",()=>consume(altered("assembly.json",x=>x.all_donor_selectors_fresh=false)));
add("assembly_donor_attempts_wrong","reject",()=>consume(altered("assembly.json",x=>x.fresh_donor_priority_match_attempts--)));
add("aggregate_donor_replay_false","reject",()=>consume(altered("verified.json",x=>x.all_donor_selectors_fresh=false)));
add("aggregate_donor_attempts_wrong","reject",()=>consume(altered("verified.json",x=>x.fresh_donor_priority_match_attempts--)));
add("runtime_old_finite_probe_payload_count","reject",()=>consume(altered("runtime.json",x=>x.opaque_public_payloads+=2)));
for(const[key,value]of [["job_id","990012000002"],["run_attempt","1"],["job_id",true],["run_id",9007199254740992],["run_attempt",0]])add("binding_strict_"+key+"_"+String(value)+"_"+typeof value,"reject",()=>{const f=clone(fixture),b=u.parse(f.refs.source_binding);b.source[key]=value;f.refs.source_binding=u.encoded(b);return consume(base,f);});
add("failed_aggregate_retains_completion_files","reject",()=>consume(altered("driver_report.json",x=>x.phases[x.phases.length-1].returncode=1)));
for(const key of ["all_child_payload_identities_preserved","all_source_states_issued","parent_policies_unmodified","closed_and_foreign_states_rejected","runtime_restored_after_nested_exception"])add("runtime_"+key+"_false","reject",()=>consume(altered("runtime.json",x=>x[key]=false)));
add("RSS_cap_preserved","reject",()=>consume(altered("performance.json",x=>x.rss_kib=245761)));
add("provenance_reflected_O8_must_be2","reject",()=>badProvenance("seed",x=>{x.O8[1]=24;x.roots[1].O8=24;},"literal four O8"));

function reboundResidual(change,stage){const r={...refs},value=u.parse(r.residual);change(value);r.residual=u.encoded(value);const a=u.parse(r.authority),meta=u.rawMeta(u.bytes(r.residual));a.residual_input={...a.residual_input,...meta};a.files[a.residual_input.path]={...a.files[a.residual_input.path],...meta};r.authority=u.encoded(a);try{return api.reconstruct(u,r);}catch(e){if(!String(e.message||e).includes(stage))throw Error("TEST_WRONG_FAILURE_STAGE: "+String(e.message||e));throw e;}}
function reboundAuthority(change,stage){const r={...refs},a=u.parse(r.authority);change(a);r.authority=u.encoded(a);try{return api.reconstruct(u,r);}catch(e){if(!String(e.message||e).includes(stage))throw Error("TEST_WRONG_FAILURE_STAGE: "+String(e.message||e));throw e;}}
function referenceFixture(){u.ok(Array.isArray(api.referencePlays)&&api.referencePlays.length===178,"TEST_REFERENCE_SETUP");return api.make(refs,u,{referencePlays:api.referencePlays});}
function compareReference(f){const ids=u.parse(refs.authority).scope.literal_indices;return api.compare(u,api.expectedRaw,f.files[OUT+"/runtime.json"],Object.fromEntries(ids.map(i=>[i,f.files[OUT+"/public-"+i+".json"]])));}
add("complete_all_DRAW_compressed_pipeline","accept",()=>{const f=api.make(refs,u,{allDraw:true});return pipeline(api.pack(f,u).log,f);});
add("changed_residual_reference_raw","reject",()=>{const f=clone(fixture);f.refs.residual+=" ";return consume(base,f);});
add("missing_residual_reference","reject",()=>{const f=clone(fixture);delete f.refs.residual;return consume(base,f);});
add("rebound_residual_target_count","reject",()=>reboundResidual(x=>x.target_count=158,"Residual scope counts"));
add("rebound_residual_regular_hard_split","reject",()=>reboundResidual(x=>{x.regular_query_count=69;x.hard_pair_count=74;},"Residual scope counts"));
add("rebound_residual_mask_padding","reject",()=>reboundResidual(x=>{const b=u.b64decode(x.target_mask.base64);b[b.length-1]^=128;x.target_mask.base64=u.b64encode(b);x.target_mask.sha256=u.sha(b);},"Exact byte/hash mismatch"));
add("accepted001_validity_inherited","reject",()=>reboundAuthority(x=>x.accepted001_exclusion.source_validity_inherited=true,"Frozen accepted001 exclusion"));
add("accepted001_exclusion_roster_changed","reject",()=>reboundAuthority(x=>x.accepted001_exclusion.H7.pop(),"Frozen accepted001 exclusion"));
add("accepted001_premise_identity_changed","reject",()=>reboundResidual(x=>x.accepted_sources[x.accepted_sources.length-3].git_blob="0".repeat(40),"Three accepted source premise identities"));
add("native_prior_ten_root_count","reject",()=>consume(altered("native.json",x=>x.native.root_count=10)));
add("native_prior_twenty_node_count","reject",()=>consume(altered("native.json",x=>x.native.finite_nodes=20)));
add("native_prior1090_pure_count","reject",()=>consume(altered("native.json",x=>x.native.pure_terminals=1090)));
add("native_prior1100_OWIN_count","reject",()=>consume(altered("native.json",x=>x.native.OWIN_terminals=1100)));
add("constructor_prior_ten_root_probes","reject",()=>consume(altered("performance.json",x=>{for(const k of Object.keys(x.constructor_probes))x.constructor_probes[k]=10;})));
add("receipt_residual_premise_omitted","reject",()=>consume(altered("verified.json",x=>delete x.proof_inputs[P+"/residual141.json"])));
add("complete_exact_independent_reference_comparison","accept",async()=>{const f=referenceFixture();u.ok(compareReference(f).status==="PASS_ALL_INDEPENDENT_REFERENCE_COMPARISONS","TEST_REFERENCE_COMPARISON");return pipeline(api.pack(f,u).log,f);});
add("reference_OWIN_outcome_changed","reject",()=>{const f=referenceFixture(),r=u.parse(f.files[OUT+"/runtime.json"]);r.ordinary_plays[22].ordinary_result="DRAW";f.files[OUT+"/runtime.json"]=u.encoded(r);return compareReference(f);});
add("reference_OWIN_terminal_board_changed","reject",()=>{const f=referenceFixture(),r=u.parse(f.files[OUT+"/runtime.json"]);r.ordinary_plays[50].terminal_board_sha256="0".repeat(64);f.files[OUT+"/runtime.json"]=u.encoded(r);return compareReference(f);});
add("forty_nine_file_header_over_limit","reject",()=>{const m=clone(base.manifest);m.raw_file_count=49;return pipeline(envelope("manifest",u.bytes(u.encoded(m)),{complete_source:true,raw_files:49}));});
add("overall_time_cap_unchanged","reject",()=>consume(altered("driver_report.json",x=>x.seconds=3751)));

add("accepted002_validity_inherited","reject",()=>reboundAuthority(x=>x.accepted002_exclusion.source_validity_inherited=true,"Frozen accepted002 exclusion"));
add("accepted002_exclusion_roster_changed","reject",()=>reboundAuthority(x=>x.accepted002_exclusion.H8.pop(),"Frozen accepted002 exclusion"));
add("accepted002_premise_identity_changed","reject",()=>reboundResidual(x=>x.accepted_sources[x.accepted_sources.length-2].git_blob="0".repeat(40),"Three accepted source premise identities"));
add("seed_accepted002_exclusion_changed","reject",()=>badProvenance("seed",x=>{x.accepted002_exclusion.H7.pop();},"Seed accepted002 exclusion"));
add("canonical_literal_triple_hard_pair_substitution","reject",()=>badProvenance("seed",x=>{x.roots[0].variables=[20,24,100];},"root address"));
add("reflected_literal_triple_changed","reject",()=>badProvenance("seed",x=>{x.roots[1].variables=[7,99,104];},"root address"));
add("canonical_O8_must_be2","reject",()=>badProvenance("seed",x=>{x.O8[0]=24;x.roots[0].O8=24;},"literal four O8"));
add("both_O8_replies_must_be2","reject",()=>badProvenance("seed",x=>{x.O8=[24,104];x.roots[0].O8=24;x.roots[1].O8=104;},"literal four O8"));
add("old170_donor_count_rejected","reject",()=>badProvenance("seed",x=>{x.library_row_count=170;},"Frozen seed scope and provenance"));
add("old45120_priority_attempt_count_rejected","reject",()=>badProvenance("seed",x=>{x.first_fit_checks=45120;},"Frozen seed scope and provenance"));
add("discovery_seed_provenance_changed","reject",()=>badProvenance("seed",x=>{x.compact_seed_git_blob="0".repeat(40);},"Frozen discovery provenance"));
add("exact_root_census_not_full_H6","reject",()=>consume(altered("verified.json",x=>x.whole_H6_router_complete=true)));

add("accepted_regular001_validity_inherited","reject",()=>reboundAuthority(x=>x.accepted_regular001_exclusion.source_validity_inherited=true,"Frozen accepted regular001 exclusion"));
add("accepted_regular001_exclusion_roster_changed","reject",()=>reboundAuthority(x=>x.accepted_regular001_exclusion.H7.pop(),"Frozen accepted regular001 exclusion"));
add("accepted_regular001_premise_identity_changed","reject",()=>reboundResidual(x=>x.accepted_sources[x.accepted_sources.length-1].git_blob="0".repeat(40),"Three accepted source premise identities"));
add("seed_accepted_regular001_exclusion_changed","reject",()=>badProvenance("seed",x=>{x.accepted_regular001_exclusion.H8.pop();},"Seed accepted regular001 exclusion"));
add("prior_two_root_census_rejected","reject",()=>consume(altered("native.json",x=>x.native.root_count=2)));
add("third_root_literal_triple_changed","reject",()=>badProvenance("seed",x=>{x.roots[2].variables=[20,24,27];},"root address"));
add("fourth_public_leaf_digest_changed","reject",()=>consume(altered("public-244563.json",x=>x.actual_leaf_sha256="0".repeat(64))));

const out=[];start=start===undefined?0:start;stop=stop===undefined?cases.length:stop;
for(let i=start;i<Math.min(stop,cases.length);i++){const test=cases[i];let value,error=null;try{value=await test.run();}catch(e){error=String(e.message||e);}u.ok(!(error&&error.startsWith("TEST_")),"Invalid test setup/stage: "+test.name+"; "+error);const pass=test.expect==="reject"?error!==null:!error&&value.sourceCompletionAccepted===(test.expect==="accept")&&(test.expect!=="diagnostic"||value.status==="RECOVERED_DIAGNOSTICS_ONLY");u.ok(pass,"Synthetic case failed: "+test.name+"; "+(error||JSON.stringify(value)));const row={index:i,name:test.name,expected:test.expect,passed:true,status:value?value.status:null,error};out.push(row);if(progress)await progress(row);}
return{format:"REGULAR-H7-FINITE-SYNTHETIC-TESTS-V1",total_cases:cases.length,catalog:cases.map((c,index)=>({index,name:c.name,expected:c.expect})),range:[start,Math.min(stop,cases.length)],results:out,all_passed:true,synthetic_only:true,original_producer_outputs_read:false,python_or_native_execution:false};
}
