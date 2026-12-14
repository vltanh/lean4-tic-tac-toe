function buildPrimary008(u,git,old,input){
"use strict";
const ok=u.ok,pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
const ROOT="exploration/recovered_second_frontier001/root_shared_early0_001/",op=ROOT+"primary32_counter_h7_source007",np=ROOT+"primary32_counter_h7_source008",basis="bee456226944ccfe2b39057863aa108c1a04ff0b",basis_tree="5318fe4e8729ac114456854f54ebfebb896a8c9b";
const oldAuthority=u.parse(old[op+"/authority.json"]),domain=u.parse(input.domain),audit=u.parse(input.audit),candidate=u.parse(input.candidates),cp=pin(input.candidates),dp=pin(input.domain),files={},ports={};
ok(domain.selected_positions===34&&candidate.supports.length===34&&audit.accepted_total===60191&&audit.used_tokens===34,"Frozen34/34 input");
function edit(name,pairs,oldPath){const path=oldPath||op+"/"+name;let raw=old[path];ok(typeof raw==="string","Baseline "+path);const edits=[];for(const[before,after]of pairs){if(before===after)continue;const count=raw.split(before).length-1;ok(count>0,"Exact edit anchor "+name+" "+before);raw=raw.split(before).join(after);edits.push({before,after,count});}files[name]=raw;ports[name]={baseline_path:path,baseline:pin(old[path]),edits,target:pin(raw)};}
for(const n of ["__init__.py","assemble.py","policy.py"])edit(n,[]);
const oldDomainPin=pin(old[op+"/selected_domain.json"]);
edit("domains.py",[
 ["SELECTED=36","SELECTED=34"],["CANDIDATE_SUPPORTS=28","CANDIDATE_SUPPORTS=34"],["SUPPORTS=28","SUPPORTS=34"],
 ["DOMAIN_BYTES="+oldDomainPin.bytes,"DOMAIN_BYTES="+dp.bytes],['DOMAIN_SHA256="'+oldDomainPin.sha256+'"','DOMAIN_SHA256="'+dp.sha256+'"'],
 ["PRIMARY32-36-COUNTER-DOMAIN-V1","PRIMARY32-34-COUNTER-DOMAIN-V1"],["[0,0,10,26,0]","[0,0,16,18,0]"]]);
edit("common.py",[["primary024_fresh_union001","primary025_fresh_union001"],["PRIMARY024-ADDITIVE-COLD-PROPOSALS-V1","PRIMARY025-ADDITIVE-COLD-PROPOSALS-V1"]]);
edit("source.py",[["36-board","34-board"]]);
edit("verify.py",[["[0,0,10,26,0]","[0,0,16,18,0]"]]);
edit("source_check.cpp",[
 ["selected_total=36,candidate_supports=28,retained_supports=28","selected_total=34,candidate_supports=34,retained_supports=34"],
 ["callbacks==3996&&owins==3960&&forced==36","callbacks==3774&&owins==3740&&forced==34"],
 ["std::array<int,5>{0,0,10,26,0}","std::array<int,5>{0,0,16,18,0}"],["checked+missing==36","checked+missing==34"],
 ['\\"selected_positions\\":36,\\"excluded_positions\\":246869','\\"selected_positions\\":34,\\"excluded_positions\\":246871'],
 ['\\"actual_X8_callbacks\\":3996,\\"actual_OWIN_deviations\\":3960,\\"forced_pure_handoffs\\":36','\\"actual_X8_callbacks\\":3774,\\"actual_OWIN_deviations\\":3740,\\"forced_pure_handoffs\\":34'],
 ["[0,0,10,26,0]","[0,0,16,18,0]"]]);
edit("driver.py",[
 ["36-start","34-start"],['receipt["runtime_counter_callbacks"]==72 and receipt["runtime_pure_handoffs"]==36','receipt["runtime_counter_callbacks"]==68 and receipt["runtime_pure_handoffs"]==34'],
 ['receipt["runtime_actual_OWIN_samples"]==36','receipt["runtime_actual_OWIN_samples"]==34'],
 ['receipt["native_counter_callbacks"]==3996 and receipt["native_actual_OWIN_deviations"]==3960','receipt["native_counter_callbacks"]==3774 and receipt["native_actual_OWIN_deviations"]==3740'],
 ['receipt["selected_supports"]==receipt["public_certificate_witnesses"]==28','receipt["selected_supports"]==receipt["public_certificate_witnesses"]==34']]);
edit("delivery.py",[
 ["36-start","34-start"],['receipt["selected_supports"]==receipt["public_certificate_witnesses"]==28','receipt["selected_supports"]==receipt["public_certificate_witnesses"]==34'],
 ['receipt["runtime_source_replies"]==receipt["runtime_pure_handoffs"]==36','receipt["runtime_source_replies"]==receipt["runtime_pure_handoffs"]==34'],
 ['receipt["runtime_counter_callbacks"]==72 and receipt["runtime_actual_OWIN_samples"]==36','receipt["runtime_counter_callbacks"]==68 and receipt["runtime_actual_OWIN_samples"]==34'],
 ['receipt["native_counter_callbacks"]==3996 and receipt["native_actual_OWIN_deviations"]==3960','receipt["native_counter_callbacks"]==3774 and receipt["native_actual_OWIN_deviations"]==3740']]);
const mask=u.b64decode(domain.H8_mask.base64),lines=[];u.checked(mask,domain.H8_mask,29267);
for(let i=0;i<mask.length;i+=32)lines.push([...mask.slice(i,i+32)].map(b=>"0x"+b.toString(16).padStart(2,"0")).join(",")+(i+32<mask.length?",":""));
files["selected_mask.hpp"]="// Exact selected H8 LSB0 colex mask. SHA256 "+domain.H8_mask.sha256+"\n#pragma once\nstatic constexpr unsigned char selected_h8_mask[29267]={\n"+lines.join("\n")+"\n};\n";
const own=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","selected_mask.hpp","verify.py","driver.py","delivery.py"];
const a=u.parse(u.encoded(oldAuthority)),maskpin=m=>Object.fromEntries(["encoding","universe","bytes","sha256"].map(k=>[k,m[k]]));
a.basis=basis;a.basis_tree=basis_tree;a.prefix=np;
a.scope={frame:domain.frame,raw_positions:246905,selected_positions:34,selected_H7_mask:maskpin(domain.H7_mask),child_frame:domain.child_frame,selected_H8_mask:maskpin(domain.H8_mask),counter_O7:32,forced_X8:34,max_reply_remaining:1};
a.statistics={roots:34,callbacks:3774,counter_nodes:34,actual_OWIN_deviations:3740,pure_handoffs:34,max_remaining:1};
a.selected_positions=34;a.expected_candidate_rows=34;a.expected_retained_supports=34;
a.candidate_input={path:ROOT+"primary025_fresh_union001/candidates.json",...cp};a.domain_input={path:np+"/selected_domain.json",...dp};
a.candidate_origin={fresh_union_delivery:"eb001effc50c88c91bdbda56ff4768c3d8a430fc",fresh_matching_audit:pin(input.audit),candidate_pool:cp,original025:audit.input_pins.candidate025,original025_recovery:audit.input_pins.receipt025,original025_binding:audit.input_pins.binding025,prior_target:audit.input_pins.target,accepted_domains_not_validity_premises:[53262,6188,525,30,150,36],already_accepted_positions_excluded:60191,new025_positions:34,semantics:"Only the34 disjoint original025 candidate positions. All34 original row values remain proposals. Every retained local game, actual native matching, public certificate witness and ordinary runtime handoff must be freshly checked. Earlier accepted domains establish disjointness only; they supply no validity to this source."};
a.code=Object.fromEntries(own.map(n=>[np+"/"+n,pin(files[n])]));
a.new_files={...a.code,[a.candidate_input.path]:cp,[a.domain_input.path]:dp};a.files={...a.existing_files,...a.new_files};ok(Object.keys(a.files).length===33&&Object.keys(a.existing_files).length===20,"Static33/20");
files["selected_domain.json"]=input.domain;files["authority.json"]=u.encoded(a);
const ap=pin(files["authority.json"]),oldAp=pin(old[op+"/authority.json"]),bindings=u.encoded(audit.bindings);files["preoutput/candidate_bindings.json"]=bindings;
function oldDataPin(key){const raw=old[op+"/preoutput/derive_data.js"];const match=raw.match(new RegExp(key+":\\{bytes:([0-9]+),sha256:\"([0-9a-f]{64})\"\\}"));ok(match,"Old data pin "+key);return key+':{bytes:'+match[1]+',sha256:"'+match[2]+'"}';}
function newDataPin(key,p){return key+':{bytes:'+p.bytes+',sha256:"'+p.sha256+'"}';}
edit("preoutput/derive_data.js",[
 [oldDataPin("candidates"),newDataPin("candidates",cp)],
 [oldDataPin("domain"),newDataPin("domain",dp)],
 [oldDataPin("candidate_bindings"),newDataPin("candidate_bindings",pin(bindings))],
 [oldDataPin("authority"),newDataPin("authority",ap)],
 ["PRIMARY024-ADDITIVE-COLD-PROPOSALS-V1","PRIMARY025-ADDITIVE-COLD-PROPOSALS-V1"],
 ["===28","===34"],["<=28","<=34"],[",28)",",34)"],[":28",":34"],
 ["===36","===34"],[",36)",",34)"],[":36",":34"],
 [":3996",":3774"],[":3960",":3740"],["[0,0,10,26,0]","[0,0,16,18,0]"]]);
edit("workflow.yml",[
 ["36-start","34-start"],["primary32_counter_h7_source007","primary32_counter_h7_source008"],["primary32-counter-h7-source007","primary32-counter-h7-source008"],
 [oldAp.sha256,ap.sha256],[oldAuthority.basis,basis],
 ['spec["selected_positions"]==36 and spec["expected_candidate_rows"]==28','spec["selected_positions"]==34 and spec["expected_candidate_rows"]==34'],
 ['spec["expected_retained_supports"]==28','spec["expected_retained_supports"]==34'],
 ["primary024_fresh_union001","primary025_fresh_union001"],
 ['"selected_H7_roots":36','"selected_H7_roots":34']
],".github/workflows/primary32_counter_h7_source007.yml");
const plan=u.parse(old[op+"/review/phase_plan.json"]);plan.authority=ap;plan.scope=a.scope;plan.statistics=a.statistics;plan.native_callbacks=3774;plan.native_actual_OWIN=3740;plan.Python_callbacks=68;plan.Python_forced_handoffs=34;plan.Python_actual_OWIN_samples=34;plan.public_fixture_count=34;plan.public_batches.last=plan.public_batches.total_supports=34;plan.runtime_batches.last=plan.runtime_batches.total_roots=34;plan.global_outputs=[np+"/complete.json"];files["review/phase_plan.json"]=u.encoded(plan);
files["review/check_batch_contract.js"]=old[op+"/review/check_batch_contract.js"];
const batch=eval("("+files["review/check_batch_contract.js"]+")")(u,files,files["authority.json"],files["review/phase_plan.json"]);files["review/batch_contract.json"]=u.encoded(batch);
const groups=Object.values(ports).reduce((n,p)=>n+p.edits.length,0),replacements=Object.values(ports).reduce((n,p)=>n+p.edits.reduce((n,e)=>n+e.count,0),0);
const ledger={format:"PRIMARY32-SOURCE008-EXACT-PORT-V1",baseline_producer:"35120eb3c17eeb2bcd3223c424537212ea447ead",baseline_authority:oldAp,authority:ap,files:ports,exact_edit_groups:groups,exact_replacements:replacements,code_files_unchanged:["__init__.py","assemble.py","policy.py"],derived_header:{algorithm:"Literal H8 LSB0 bytes,32 hexadecimal bytes per line.",source:dp,source_H8_mask:domain.H8_mask.sha256,target:pin(files["selected_mask.hpp"])},ordinary_policy_and_cache_semantics_changed:false,declared_batch_postconditions_retained:true,ordered_run_export_streams_retained:true,Python_or_native_execution:false};
files["review/changes_from007.json"]=u.encoded(ledger);
return{prefix:np,basis,basis_tree,files,ledger,authority:a,authority_pin:ap,code_roster:own};
}
