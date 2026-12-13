function additional341SyntheticFixture(u,inputRefs,geometry){
"use strict";
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_direct341_h6_adapter001",W=".github/workflows/alternate30_direct341_h6_adapter001.yml";
const refs={...inputRefs},pin=raw=>u.rawMeta(u.bytes(raw)),A=u.parse(refs.authority),L=u.parse(refs.launch),D=u.parse(refs.dependency),part=p=>({bytes:p.bytes,sha256:p.sha256});
const binding=u.parse(refs.source_binding),source=binding.source,O=binding.output;
u.ok(binding.source_outputs_read===false&&source.workflow_path===W,"Actual pre-output metadata only");
const initial={...Object.fromEntries(Object.entries(A.files).map(([n,p])=>[n,part(p)])),...D.proof_inputs,[P+"/authority.json"]:pin(refs.authority)};
const G=geometry(u,refs.mask_document),frame=A.frame;
const sourceRecord={format:"ALTERNATE30-DIRECT341-H6-SOURCE-RUN-V1",run_id:source.run_id,run_attempt:source.run_attempt,head_sha:source.head_sha,workflow_path:W,output:O,authority:binding.authority,launch:binding.launch,frame,completed_child_required:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
const g={format:"ALTERNATE30-DIRECT341-H6-GEOMETRY-V1",frame,admitted_indices:G.admitted_indices,
raw_guard_positions:6555,admitted_positions:341,outside_guard_domain:6214,X7_interfaces:38533,
actual_X6_wins:0,actual_X7_wins:0,actual_prior_O_wins:0,all_O6_replies_legal:true,
all_H6_initial_X_threats_empty:true,all_X7_children_selected:true,forced_X7_interfaces:G.forced_interfaces.length,
child_multiplicity:G.child_multiplicity,interface_transcript:G.interface_transcript,
independent_endpoint_lines_match:true,proof_inputs:initial};
const plans=[],B=Array.from({length:125},(_,i)=>i),after=[4,30,31,33,62,91];
for(let ordinal=0;ordinal<32;ordinal++){
 const[index,x]=G.roots[Math.floor(ordinal*341/32)],reverse=!!(ordinal%2),free=B.filter(p=>!x.includes(p)&&!after.includes(p));
 const draw=ordinal%4===0;
 plans.push({H6_index:index,first_X7:reverse?free[free.length-1]:free[0],reverse,calls:draw?57:2+(ordinal%7),result:draw?"DRAW":"OWIN"});
}
const counts={runtime_H6_starts:341,runtime_X7_interfaces:38533,direct_interfaces:38533,runtime_outside_domain_rejections:6214,max_start_remaining:1,first_interface_OWIN:0};
const guards={all_child_payload_identities_preserved:true,ordinary_terminal_timing_checked:true,premature_DRAW_rejected:true,actual_X_win_rejected_before_child_reply:true,mutated_payload_rejected:true,closed_foreign_and_fabricated_states_rejected:true,authenticated_parent_bridge_checked:true,runtime_restored_after_nested_exception:true};
const digests={geometry_transcript:G.interface_transcript,handoff_sha256:"b909303ee9b17434cc37a4e6db3d0664f0fb3ee2f9ea1cc04914e0830ed0cb88",fixture_step_sha256:"a".repeat(64)};
const loaded=["domains.py","common.py","source.py","verify.py"].map(n=>P+"/"+n).concat(["ordinary.py","source.py","common.py","domains.py"].map(n=>D.provider_prefix+"/"+n)).sort();
const runtime={format:"ALTERNATE30-DIRECT341-H6-RUNTIME-V1",frame,...counts,...guards,...digests,
source_opaque_public_payloads:38533,fixture_opaque_public_payloads:plans.reduce((n,f)=>n+f.calls-(f.result==="DRAW"?1:0),0),
forced_interfaces:G.forced_interfaces,ordinary_fixtures:plans,loaded_repository_python:loaded,proof_inputs:initial};
const rawFiles={[O+"/geometry.json"]:u.encoded(g),[O+"/runtime.json"]:u.encoded(runtime)};
const outputPins=Object.fromEntries(Object.entries(rawFiles).map(([n,r])=>[n,pin(r)])),receiptInputs={...initial,...outputPins};
const report={format:"ALTERNATE30-DIRECT341-H6-COMPLETE-V1",frame,complete_local_H6_controller:true,
whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
...counts,...guards,...digests,completed_child_inputs:D.proof_inputs,completed_child_required_in_verifier:true,
child_validity_inherited_from_completed_receipt:true,child_certificates_replayed:false,
ordinary_fixtures:plans,gate_outputs:outputPins,proof_inputs:receiptInputs};
rawFiles[P+"/verified.json"]=rawFiles[O+"/verified.json"]=u.encoded(report);
const finalInputs={...receiptInputs,[P+"/verified.json"]:pin(rawFiles[P+"/verified.json"])};
rawFiles[O+"/default_contract.json"]=u.encoded({format:"ALTERNATE30-DIRECT341-H6-DEFAULT-CHECK-V1",
actual_no_argument_constructor_checked:true,starts_checked:341,handoffs_checked:1,receipt:pin(rawFiles[P+"/verified.json"]),
proof_inputs:finalInputs,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false});
rawFiles[O+"/source.json"]=u.encoded(sourceRecord);
rawFiles[O+"/verify.log"]=u.encoded({format:report.format,runtime_H6_starts:341,runtime_X7_interfaces:38533,
complete_local_H6_controller:true,whole_H6_router_complete:false,ordinary_opening_complete:false});
rawFiles[O+"/termination_preflight.json"]=u.encoded({registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
const phase={name:"verify",wall_cap_seconds:1860,rss_cap_kib:245760,address_cap_bytes:512*1024*1024,log_cap_bytes:512*1024,returncode:0,stop_reason:null,all_children_stopped:true,peak_process_group_rss_kib:50000,seconds:2,log:pin(rawFiles[O+"/verify.log"])};
rawFiles[O+"/driver_report.json"]=u.encoded({format:"ALTERNATE30-DIRECT341-H6-DRIVER-V1",source:sourceRecord,frame,phases:[phase],failed:false,complete_local_H6_controller:true,artifact_downloads:0,child_archives_replayed:false,whole_H6_router_complete:false,ordinary_opening_complete:false,seconds:3,all_managed_children_stopped_before_export:true,unreaped_children:[]});
function pack(members=rawFiles,complete=true,error=null){
 const filePins=Object.fromEntries(Object.entries(members).map(([n,r])=>[n,pin(r)])),memberBytes=Object.values(filePins).reduce((n,p)=>n+p.bytes,0);
 const manifest={format:"ALTERNATE30-DIRECT341-H6-EXPORT-MANIFEST-V1",source:sourceRecord,authority:binding.authority,launch:binding.launch,output:O,files:filePins,member_bytes:memberBytes,complete_local_H6_controller:complete,validation_error:error,initial_inputs:52,receipt_inputs:54,default_inputs:55,export_limits:L.export_limits,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
 const text=u.encoded(manifest);
 return {source,sourceBinding:pin(refs.source_binding),sourceJobSuccess:true,original_log:pin("SYNTHETIC ONLY\n"),sourceCompletionAccepted:false,hasManifest:true,manifest:{value:manifest,rawText:text,pin:pin(text)},filePins,captured:{...members},missingFiles:[],allFilesHashChecked:true,manifestClaimsComplete:complete,invalidUtf8:[],unreferencedObjects:[],objectSummary:{envelopes:1,members:Object.keys(members).length,raw_member_bytes:memberBytes}};
}
function rebind(members){
 const m={...members},report=u.parse(m[P+"/verified.json"]);
 report.gate_outputs=Object.fromEntries(["geometry.json","runtime.json"].map(n=>[O+"/"+n,pin(m[O+"/"+n])]));
 report.proof_inputs={...initial,...report.gate_outputs};
 m[P+"/verified.json"]=m[O+"/verified.json"]=u.encoded(report);
 const def=u.parse(m[O+"/default_contract.json"]);
 def.receipt=pin(m[P+"/verified.json"]);def.proof_inputs={...report.proof_inputs,[P+"/verified.json"]:def.receipt};
 m[O+"/default_contract.json"]=u.encoded(def);
 const driver=u.parse(m[O+"/driver_report.json"]);driver.phases[0].log=pin(m[O+"/verify.log"]);m[O+"/driver_report.json"]=u.encoded(driver);
 return m;
}
return {refs,observed:{...source,job_status:"completed",job_conclusion:"success"},P,O,rawFiles,pack,rebind,transport:pack()};
}
