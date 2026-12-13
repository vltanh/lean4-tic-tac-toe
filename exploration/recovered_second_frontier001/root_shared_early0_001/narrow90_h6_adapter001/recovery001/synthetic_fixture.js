function narrow90SyntheticFixture(u,inputRefs,geometry){
"use strict";
const P="exploration/recovered_second_frontier001/root_shared_early0_001/narrow90_h6_adapter001",W=".github/workflows/narrow90_h6_adapter001.yml",O=P+"/runs/actions-1-1";
const refs={...inputRefs},pin=raw=>u.rawMeta(u.bytes(raw)),A=u.parse(refs.authority),L=u.parse(refs.launch),D=u.parse(refs.dependency),part=p=>({bytes:p.bytes,sha256:p.sha256});
const source={run_id:1,job_id:2,head_sha:"1".repeat(40),run_attempt:1,workflow_path:W};
const binding={format:"NARROW90-H6-SOURCE-BINDING-V1",source,output:O,authority:pin(refs.authority),launch:pin(refs.launch),source_outputs_read:false};
refs.source_binding=u.encoded(binding);
const initial={...Object.fromEntries(Object.entries(A.files).map(([n,p])=>[n,part(p)])),...D.proof_inputs,[P+"/authority.json"]:pin(refs.authority)};
const G=geometry(u),frame=A.frame,sourceRecord={format:"NARROW90-H6-SOURCE-RUN-V1",run_id:1,run_attempt:1,head_sha:source.head_sha,workflow_path:W,output:O,authority:binding.authority,launch:binding.launch,frame,completed_child_required:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
const g={format:"NARROW90-H6-GEOMETRY-COMPLETE-V1",frame,admission:G.admission,interfaces:G.interfaces,multiplicity:G.multiplicity,all_after_O6_and_X7_nonwinning:true,all_starts_have_unique_winning_hole90:true,all_X7_quiet:true,excluded_X6_win:[0,1,30,60,90,120],finite_child_index:14,finite_parent_interfaces:[[26590,8,14],[26591,7,14]],independent_endpoint_lines_match:true,proof_inputs:initial};
const plans=[],B=Array.from({length:125},(_,i)=>i),after=[4,31,33,62,90,91];
for(let ordinal=0;ordinal<30;ordinal++){const [index,x]=G.roots[Math.floor(ordinal*114/30)],reverse=!!(ordinal%2),free=B.filter(p=>!x.includes(p)&&!after.includes(p));plans.push({H6_index:index,first_X7:reverse?free[free.length-1]:free[0],reverse,calls:2,result:"OWIN"});}
plans.push({H6_index:26590,first_X7:8,reverse:false,calls:3,result:"OWIN"},{H6_index:26591,first_X7:7,reverse:true,calls:3,result:"OWIN"});
const counts={runtime_H6_starts:114,runtime_X7_interfaces:12882,direct_interfaces:12880,finite_interfaces:2,finite_callbacks_checked:222,max_start_remaining:2,first_interface_OWIN:0,finite_interface_OWIN:0};
const guards={all_child_payload_identities_preserved:true,ordinary_terminal_timing_checked:true,closed_foreign_and_fabricated_states_rejected:true,mutated_legacy_payload_rejected:true,runtime_restored_after_nested_exception:true};
const digests={handoff_sha256:"fe064a142a7c8c5093a69dfd85d5ba0505fb148dfef33c7e0d19d05b82c64869",finite_callback_sha256:"778ec8fb79112248cdcdf2b058ea2b974ae4cdd5afc8bbeed50f0878ef5332d7"};
const loaded=["domains.py","common.py","source.py","verify.py"].map(n=>P+"/"+n).concat(D.provider_prefix+"/source.py",D.provider_prefix+"/domains.py").sort();
const runtime={format:"NARROW90-ORDINARY-H6-RUNTIME-V1",frame,...counts,...guards,...digests,ordinary_fixtures:plans,premature_DRAW_rejected:true,loaded_repository_python:loaded,proof_inputs:initial};
const rawFiles={[O+"/geometry.json"]:u.encoded(g),[O+"/runtime.json"]:u.encoded(runtime)};
const outputPins=Object.fromEntries(Object.entries(rawFiles).map(([n,r])=>[n,pin(r)]));
const receiptInputs={...initial,...outputPins};
const report={format:"NARROW90-ORDINARY-H6-COMPLETE-V1",frame,complete_local_H6_controller:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,...counts,...guards,...digests,completed_child_inputs:D.proof_inputs,completed_child_required_in_verifier:true,child_validity_inherited_from_completed_receipt:true,child_certificates_replayed:false,ordinary_fixtures:plans,gate_outputs:outputPins,proof_inputs:receiptInputs};
rawFiles[P+"/verified.json"]=rawFiles[O+"/verified.json"]=u.encoded(report);
const finalInputs={...receiptInputs,[P+"/verified.json"]:pin(rawFiles[P+"/verified.json"])};
rawFiles[O+"/default_contract.json"]=u.encoded({format:"NARROW90-ORDINARY-DEFAULT-CHECK-V1",actual_no_argument_constructor_checked:true,starts_checked:114,receipt:pin(rawFiles[P+"/verified.json"]),proof_inputs:finalInputs,ordinary_opening_complete:false,concrete_Lean_instance:false});
rawFiles[O+"/source.json"]=u.encoded(sourceRecord);
rawFiles[O+"/verify.log"]=u.encoded({format:report.format,runtime_X7_interfaces:12882,complete_local_H6_controller:true,ordinary_opening_complete:false});
rawFiles[O+"/termination_preflight.json"]=u.encoded({registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
const phase={name:"verify",wall_cap_seconds:600,rss_cap_kib:245760,address_cap_bytes:512*1024*1024,log_cap_bytes:512*1024,returncode:0,stop_reason:null,all_children_stopped:true,peak_process_group_rss_kib:50000,seconds:2,log:pin(rawFiles[O+"/verify.log"])};
rawFiles[O+"/driver_report.json"]=u.encoded({format:"NARROW90-H6-DRIVER-V1",source:sourceRecord,frame,phases:[phase],failed:false,complete_local_H6_controller:true,artifact_downloads:0,child_archives_replayed:false,whole_H6_router_complete:false,ordinary_opening_complete:false,seconds:3,all_managed_children_stopped_before_export:true,unreaped_children:[]});
function pack(members=rawFiles,complete=true,error=null){
 const filePins=Object.fromEntries(Object.entries(members).map(([n,r])=>[n,pin(r)])),memberBytes=Object.values(filePins).reduce((n,p)=>n+p.bytes,0);
 const manifest={format:"NARROW90-H6-EXPORT-MANIFEST-V1",source:sourceRecord,authority:binding.authority,launch:binding.launch,output:O,files:filePins,member_bytes:memberBytes,complete_local_H6_controller:complete,validation_error:error,initial_inputs:34,receipt_inputs:36,default_inputs:37,export_limits:L.export_limits,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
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
