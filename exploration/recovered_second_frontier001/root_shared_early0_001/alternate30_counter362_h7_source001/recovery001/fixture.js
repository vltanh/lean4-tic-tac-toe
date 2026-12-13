function makeCounter362Fixture(u,refs,edit){
"use strict";
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_counter362_h7_source001";
const a=u.parse(refs.authority),c=u.parse(refs.candidates),e=u.parse(refs.expected_data),binding=u.parse(refs.source_binding),ID=binding.source,OUT=binding.output,S=a.scope,ST=a.statistics,AUTH=u.rawMeta(u.bytes(refs.authority));
const captured={},pins={},value={},enc=u.encoded,meta=s=>u.rawMeta(u.bytes(s)),copy=x=>u.parse(enc(x));
const apply=(name,data)=>edit?edit(name,copy(data)):data;
function put(name,data,isRaw=false){const key=name==="complete.json"?P+"/complete.json":OUT+"/"+name;const current=apply(name,data),raw=isRaw?current:enc(current);captured[key]=raw;pins[key]=meta(raw);value[name]=current;return current;}
function merge(...maps){const out={};for(const map of maps)for(const[k,v]of Object.entries(map))out[k]={bytes:v.bytes,sha256:v.sha256};return out;}
const initial=merge(a.files,{[P+"/authority.json"]:AUTH});
put("source.json",{format:"ALTERNATE30-COUNTER362-DATA-V1",candidate_only:true,complete_source:false,scope:S,proof_inputs:initial,statistics:ST});
let policies="",records=[];for(let i=0;i<70;i++){const raw=enc(c.supports[i]);records.push({token:i+1,offset:u.bytes(policies).length,...meta(raw)});policies+=raw;}
put("policies.jsonl",policies,true);
put("index.json",{format:"ALTERNATE30-COUNTER362-INDEX-V1",candidate_only:true,complete_source:false,scope:S,policies:pins[OUT+"/policies.jsonl"],rows:records,bindings:e.bindings});
const normalized=[String(70),...c.supports.map(([o,a,ms])=>[o.find(q=>!S.child_frame.before_o.includes(q)),a,...ms].join(" ")),String(362),...e.bindings.map(v=>[v.index,v.H8_index,v.token,v.reply].join(" "))].join("\n")+"\n";
put("source.txt",normalized,true);
const data=Object.fromEntries(["source.json","index.json","policies.jsonl","source.txt"].map(n=>[OUT+"/"+n,pins[OUT+"/"+n]])),prepared=merge(initial,data);
const native=select=>({format:"ALTERNATE30-COUNTER362-NATIVE-V1",candidate_selection_only:select,complete_matching_binding_gate:!select,
raw_positions:246905,selected_positions:362,excluded_positions:246543,actual_X8_callbacks:40182,actual_OWIN_deviations:39820,forced_pure_handoffs:362,
fresh_actual_matchings:362,unresolved:0,used_supports:70,H8_live_max:[0,62,292,8,0],all_selected_X7_nonwinning:true,all_actual_X8_nonwinning:true,saved_candidate_selector_used:false,bindings:e.bindings});
const selection={format:"ALTERNATE30-COUNTER362-ASSEMBLY-V1",candidate_only:true,complete_source:false,scope:S,initial_inputs:initial,raw_candidate_rows:70,locally_checked_rows:70,native_selection:native(true),saved_candidate_selector_used:false,candidate_validity_inherited:false};
put("selection.json",selection);put("assembly.json",{...selection,data,retained_supports:70,counter_positions:362,all_selected_roots_have_candidates:true});
put("native.json",{format:"ALTERNATE30-COUNTER362-NATIVE-RECEIPT-V1",scope:S,native:native(false),independent_Python:{scope:S,statistics:ST,H8_live_max:[0,62,292,8,0],all_selected_X7_nonwinning:true,all_counter_endpoints_legal:true},proof_inputs:prepared});
put("certificates.json",{format:"ALTERNATE30-COUNTER362-CERTIFICATES-COMPLETE-V1",scope:S,pure_actual_checks:362,original_local_games:70,binding_sha256:e.binding_sha256,candidate_validity_inherited:false,saved_candidate_selector_used:false,proof_inputs:prepared});
const plays=e.fixtures.map((f,i)=>({...f,virtual_result:"DRAW",ordinary_result:i%2?"OWIN":"DRAW",ordinary_pure_steps:i%2?7:55,virtual_steps_after_ordinary_terminal:i%2?48:0})),kinds=["DRAW","OWIN"],fixtureHash="a".repeat(64);
const loaded=[...Object.keys(a.runtime_inputs).filter(p=>p.endsWith(".py")),...["verify.py","assemble.py","source.py","common.py","domains.py","policy.py"].map(n=>P+"/"+n)].sort();
put("runtime.json",{format:"ALTERNATE30-COUNTER362-RUNTIME-COMPLETE-V1",scope:S,statistics:ST,source_replies:362,counter_callbacks:40182,
actual_OWIN_deviations:39820,pure_handoffs:362,outside_domain_rejections:246543,opaque_public_payloads:362,
callback_sha256:e.callback_sha256,binding_sha256:e.binding_sha256,virtual_full_board_plays:plays,fixture_step_sha256:fixtureHash,
fixture_opaque_public_payloads:70+35*55+35*7-35,ordinary_terminal_kinds:kinds,max_reply_remaining:1,
all_source_states_issued:true,all_child_payload_identities_preserved:true,closed_and_foreign_states_rejected:true,
issued_state_mutations_rejected:true,mutations_rejected_before_public_access:5,premature_DRAW_rejected:true,
authenticated_parent_hook_checked:true,runtime_restored_after_nested_exception:true,loaded_repository_python:loaded,proof_inputs:prepared});
const proof=merge(prepared,Object.fromEntries(["native.json","certificates.json","runtime.json"].map(n=>[OUT+"/"+n,pins[OUT+"/"+n]])));
put("verified.json",{format:"ALTERNATE30-COUNTER362-COMPLETE-V1",complete_source:true,complete_declared_domain:true,complete_ordinary_H7:true,
scope:S,statistics:ST,selected_supports:70,runtime_source_replies:362,runtime_counter_callbacks:40182,runtime_actual_OWIN_deviations:39820,
runtime_pure_handoffs:362,runtime_outside_domain_rejections:246543,max_reply_remaining:1,all_native_interfaces_fresh:true,
all_native_matchings_fresh:true,all_pure_bindings_public_checked:true,all_OWIN_deviations_actual:true,
all_runtime_counter_callbacks_replayed:true,all_child_payload_identities_preserved:true,ordinary_OWIN_stops:true,
full_board_DRAW_guard_checked:true,runtime_restored_after_nested_exception:true,issued_state_mutations_rejected:true,
candidate_validity_inherited:false,saved_candidate_selector_used:false,callback_sha256:e.callback_sha256,binding_sha256:e.binding_sha256,
fixture_step_sha256:fixtureHash,virtual_full_board_plays:plays,ordinary_terminal_kinds:kinds,whole_H7_frame_complete:false,
whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,proof_inputs:proof});
put("complete.json",{format:"ALTERNATE30-COUNTER362-DEFAULT-V1",root:OUT,authority:AUTH,verified:pins[OUT+"/verified.json"]});
const defaults=merge(proof,{[OUT+"/verified.json"]:pins[OUT+"/verified.json"],[P+"/complete.json"]:pins[P+"/complete.json"]});
put("default_contract.json",{format:"ALTERNATE30-COUNTER362-DEFAULT-CONTRACT-V1",scope:S,real_no_argument_constructor_passed:true,
max_reply_remaining:1,forced_pure_and_actual_OWIN_branches_checked:true,proof_inputs:defaults});
put("performance.json",{seconds:1,rss_kib:60000,fresh_no_argument_default_passed:true,default_proof_inputs:41,proof_inputs:39});
put("termination_preflight.json",{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false});
put("assemble.log",enc({counter_positions:362,retained_supports:70,complete_source:false}),true);
put("verify.log",enc({phase:"complete ordinary counter362",selected_H7:362,actual_X8_interfaces:40182,actual_OWIN_deviations:39820,pure_handoffs:362,ordinary_terminal_kinds:kinds,whole_H7_frame_complete:false,whole_H6_router_complete:false}),true);
const repo="/synthetic/check",python="/usr/bin/python3",phases=["assemble","verify"].map((name,i)=>({name,argv:[python,"-B","-u",repo+"/"+P+"/"+name+".py","--authority-sha256",AUTH.sha256,"--output",repo+"/"+OUT],limit_seconds:i?1800:240,returncode:0,seconds:1,log:pins[OUT+"/"+name+".log"]}));
put("driver_report.json",{format:"ALTERNATE30-COUNTER362-DRIVER-V1",frame:S.frame,scope:S,complete_source:true,complete_ordinary_H7:true,
whole_H7_frame_complete:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
phases,artifact_downloads:0,candidate_validity_inherited:false,failed:false,seconds:2,
all_managed_children_stopped_before_export:true,unreaped_children:[]});
return{captured,filePins:pins,values:value,source:ID,output:OUT,scope:S,initial,prepared,proof,defaults,
source_binding:u.rawMeta(u.bytes(refs.source_binding)),authority:AUTH,delivery_pin:{bytes:a.code[P+"/delivery.py"].bytes,sha256:a.code[P+"/delivery.py"].sha256}};
}