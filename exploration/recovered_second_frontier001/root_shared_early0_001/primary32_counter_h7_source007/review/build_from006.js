function buildPrimary007(u,git,old,input){
"use strict";
const ok=u.ok,pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
const ROOT="exploration/recovered_second_frontier001/root_shared_early0_001/",op=ROOT+"primary32_counter_h7_source006",np=ROOT+"primary32_counter_h7_source007",basis="778d7e38999185ef60e3af8cd541f9db84bc1020",basis_tree="1ad837e404854e7bef0777fc99ac87ca1312167c";
const oldAuthority=u.parse(old[op+"/authority.json"]),domain=u.parse(input.domain),audit=u.parse(input.audit),candidate=u.parse(input.candidates),cp=pin(input.candidates),dp=pin(input.domain),files={},ports={};
ok(domain.selected_positions===36&&candidate.supports.length===28&&audit.accepted_total===60155&&audit.used_tokens===28,"Frozen36/28 input");
function edit(name,pairs,oldPath){const path=oldPath||op+"/"+name;let raw=old[path];ok(typeof raw==="string","Baseline "+path);const edits=[];for(const[before,after]of pairs){const count=raw.split(before).length-1;ok(count>0,"Exact edit anchor "+name+" "+before);raw=raw.split(before).join(after);edits.push({before,after,count});}files[name]=raw;ports[name]={baseline_path:path,baseline:pin(old[path]),edits,target:pin(raw)};}
for(const n of ["__init__.py","assemble.py","policy.py"])edit(n,[]);
edit("domains.py",[
 ["SELECTED=150","SELECTED=36"],["CANDIDATE_SUPPORTS=116","CANDIDATE_SUPPORTS=28"],["SUPPORTS=116","SUPPORTS=28"],
 ["DOMAIN_BYTES=81983","DOMAIN_BYTES="+dp.bytes],['DOMAIN_SHA256="501fe980b4f31f010055ba4aa031e91667e6f18627ba7e448a1b9cfea2a91906"','DOMAIN_SHA256="'+dp.sha256+'"'],
 ["PRIMARY32-150-COUNTER-DOMAIN-V1","PRIMARY32-36-COUNTER-DOMAIN-V1"],["[0,0,74,76,0]","[0,0,10,26,0]"]]);
edit("common.py",[["primary023_fresh_union001","primary024_fresh_union001"],["PRIMARY023-ADDITIVE-COLD-PROPOSALS-V1","PRIMARY024-ADDITIVE-COLD-PROPOSALS-V1"]]);
edit("source.py",[["150-board","36-board"]]);
edit("verify.py",[["[0,0,74,76,0]","[0,0,10,26,0]"]]);
edit("source_check.cpp",[
 ["selected_total=150,candidate_supports=116,retained_supports=116","selected_total=36,candidate_supports=28,retained_supports=28"],
 ["callbacks==16650&&owins==16500&&forced==150","callbacks==3996&&owins==3960&&forced==36"],
 ["std::array<int,5>{0,0,74,76,0}","std::array<int,5>{0,0,10,26,0}"],["checked+missing==150","checked+missing==36"],
 ['\\"selected_positions\\":150,\\"excluded_positions\\":246755','\\"selected_positions\\":36,\\"excluded_positions\\":246869'],
 ['\\"actual_X8_callbacks\\":16650,\\"actual_OWIN_deviations\\":16500,\\"forced_pure_handoffs\\":150','\\"actual_X8_callbacks\\":3996,\\"actual_OWIN_deviations\\":3960,\\"forced_pure_handoffs\\":36'],
 ["[0,0,74,76,0]","[0,0,10,26,0]"]]);
edit("driver.py",[
 ["150-start","36-start"],['receipt["runtime_counter_callbacks"]==300 and receipt["runtime_pure_handoffs"]==150','receipt["runtime_counter_callbacks"]==72 and receipt["runtime_pure_handoffs"]==36'],
 ['receipt["runtime_actual_OWIN_samples"]==150','receipt["runtime_actual_OWIN_samples"]==36'],
 ['receipt["native_counter_callbacks"]==16650 and receipt["native_actual_OWIN_deviations"]==16500','receipt["native_counter_callbacks"]==3996 and receipt["native_actual_OWIN_deviations"]==3960'],
 ['receipt["selected_supports"]==receipt["public_certificate_witnesses"]==116','receipt["selected_supports"]==receipt["public_certificate_witnesses"]==28']]);
edit("delivery.py",[
 ["150-start","36-start"],['receipt["selected_supports"]==receipt["public_certificate_witnesses"]==116','receipt["selected_supports"]==receipt["public_certificate_witnesses"]==28'],
 ['receipt["runtime_source_replies"]==receipt["runtime_pure_handoffs"]==150','receipt["runtime_source_replies"]==receipt["runtime_pure_handoffs"]==36'],
 ['receipt["runtime_counter_callbacks"]==300 and receipt["runtime_actual_OWIN_samples"]==150','receipt["runtime_counter_callbacks"]==72 and receipt["runtime_actual_OWIN_samples"]==36'],
 ['receipt["native_counter_callbacks"]==16650 and receipt["native_actual_OWIN_deviations"]==16500','receipt["native_counter_callbacks"]==3996 and receipt["native_actual_OWIN_deviations"]==3960']]);
const mask=u.b64decode(domain.H8_mask.base64),lines=[];u.checked(mask,domain.H8_mask,29267);
for(let i=0;i<mask.length;i+=32)lines.push([...mask.slice(i,i+32)].map(b=>"0x"+b.toString(16).padStart(2,"0")).join(",")+(i+32<mask.length?",":""));
files["selected_mask.hpp"]="// Exact selected H8 LSB0 colex mask. SHA256 "+domain.H8_mask.sha256+"\n#pragma once\nstatic constexpr unsigned char selected_h8_mask[29267]={\n"+lines.join("\n")+"\n};\n";
const own=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","selected_mask.hpp","verify.py","driver.py","delivery.py"];
const a=u.parse(u.encoded(oldAuthority)),maskpin=m=>Object.fromEntries(["encoding","universe","bytes","sha256"].map(k=>[k,m[k]]));
a.basis=basis;a.basis_tree=basis_tree;a.prefix=np;
a.scope={frame:domain.frame,raw_positions:246905,selected_positions:36,selected_H7_mask:maskpin(domain.H7_mask),child_frame:domain.child_frame,selected_H8_mask:maskpin(domain.H8_mask),counter_O7:32,forced_X8:34,max_reply_remaining:1};
a.statistics={roots:36,callbacks:3996,counter_nodes:36,actual_OWIN_deviations:3960,pure_handoffs:36,max_remaining:1};
a.selected_positions=36;a.expected_candidate_rows=28;a.expected_retained_supports=28;
a.candidate_input={path:ROOT+"primary024_fresh_union001/candidates.json",...cp};a.domain_input={path:np+"/selected_domain.json",...dp};
a.candidate_origin={fresh_union_delivery:"9808f6d2a8feca7575ba8a27370d101f906313ff",fresh_matching_audit:pin(input.audit),candidate_pool:cp,original024:audit.input_pins.candidate024,original024_recovery:audit.input_pins.receipt024,original024_binding:audit.input_pins.binding024,prior_target:audit.input_pins.target,accepted_domains_not_validity_premises:[53262,6188,525,30,150],already_accepted_positions_excluded:60155,new024_positions:36,semantics:"Only the36 disjoint original024 candidate positions. All28 original row values remain proposals. Every retained local game, actual native matching, public certificate witness and ordinary runtime handoff must be freshly checked. Earlier accepted domains establish disjointness only; they supply no validity to this source."};
a.code=Object.fromEntries(own.map(n=>[np+"/"+n,pin(files[n])]));
a.new_files={...a.code,[a.candidate_input.path]:cp,[a.domain_input.path]:dp};a.files={...a.existing_files,...a.new_files};ok(Object.keys(a.files).length===33&&Object.keys(a.existing_files).length===20,"Static33/20");
files["selected_domain.json"]=input.domain;files["authority.json"]=u.encoded(a);
const ap=pin(files["authority.json"]),oldAp=pin(old[op+"/authority.json"]),bindings=u.encoded(audit.bindings);files["preoutput/candidate_bindings.json"]=bindings;
edit("preoutput/derive_data.js",[
 ['candidates:{bytes:15675,sha256:"31040c143023864fd01b981daf6bafd0200ecdbca0a4069721ee875acca8ec86"}',`candidates:{bytes:${cp.bytes},sha256:"${cp.sha256}"}`],
 ['domain:{bytes:81983,sha256:"501fe980b4f31f010055ba4aa031e91667e6f18627ba7e448a1b9cfea2a91906"}',`domain:{bytes:${dp.bytes},sha256:"${dp.sha256}"}`],
 ['candidate_bindings:{bytes:8457,sha256:"b2b2c012b6993a59a31caf9049f184e548d12bcd297fa15c82b42ee332cbc6e8"}',`candidate_bindings:{bytes:${pin(bindings).bytes},sha256:"${pin(bindings).sha256}"}`],
 [`authority:{bytes:${oldAp.bytes},sha256:"${oldAp.sha256}"}`,`authority:{bytes:${ap.bytes},sha256:"${ap.sha256}"}`],
 ["PRIMARY023-ADDITIVE-COLD-PROPOSALS-V1","PRIMARY024-ADDITIVE-COLD-PROPOSALS-V1"],
 ["===116","===28"],["<=116","<=28"],[",116)",",28)"],[":116",":28"],
 ["===150","===36"],[",150)",",36)"],[":150",":36"],
 [":16650",":3996"],[":16500",":3960"],["[0,0,74,76,0]","[0,0,10,26,0]"]]);
edit("workflow.yml",[
 ["150-start","36-start"],["primary32_counter_h7_source006","primary32_counter_h7_source007"],["primary32-counter-h7-source006","primary32-counter-h7-source007"],
 [oldAp.sha256,ap.sha256],[oldAuthority.basis,basis],
 ['spec["selected_positions"]==150 and spec["expected_candidate_rows"]==116','spec["selected_positions"]==36 and spec["expected_candidate_rows"]==28'],
 ['spec["expected_retained_supports"]==116','spec["expected_retained_supports"]==28'],
 ["primary023_fresh_union001","primary024_fresh_union001"],
 ['"selected_H7_roots":150','"selected_H7_roots":36']
],".github/workflows/primary32_counter_h7_source006.yml");
const plan=u.parse(old[op+"/review/phase_plan.json"]);plan.authority=ap;plan.scope=a.scope;plan.statistics=a.statistics;plan.native_callbacks=3996;plan.native_actual_OWIN=3960;plan.Python_callbacks=72;plan.Python_forced_handoffs=36;plan.Python_actual_OWIN_samples=36;plan.public_fixture_count=28;plan.public_batches.last=plan.public_batches.total_supports=28;plan.runtime_batches.last=plan.runtime_batches.total_roots=36;plan.global_outputs=[np+"/complete.json"];files["review/phase_plan.json"]=u.encoded(plan);
files["review/check_batch_contract.js"]=old[op+"/review/check_batch_contract.js"];
const batch=eval("("+files["review/check_batch_contract.js"]+")")(u,files,files["authority.json"],files["review/phase_plan.json"]);files["review/batch_contract.json"]=u.encoded(batch);
const groups=Object.values(ports).reduce((n,p)=>n+p.edits.length,0),replacements=Object.values(ports).reduce((n,p)=>n+p.edits.reduce((n,e)=>n+e.count,0),0);
const ledger={format:"PRIMARY32-SOURCE007-EXACT-PORT-V1",baseline_producer:"6db2a0c5c00e30d3996140a7d35bd2cd6b7771f1",baseline_authority:oldAp,authority:ap,files:ports,exact_edit_groups:groups,exact_replacements:replacements,code_files_unchanged:["__init__.py","assemble.py","policy.py"],derived_header:{algorithm:"Literal H8 LSB0 bytes,32 hexadecimal bytes per line.",source:dp,source_H8_mask:domain.H8_mask.sha256,target:pin(files["selected_mask.hpp"])},ordinary_policy_and_cache_semantics_changed:false,declared_batch_postconditions_retained:true,ordered_run_export_streams_retained:true,Python_or_native_execution:false};
files["review/changes_from006.json"]=u.encoded(ledger);
return{prefix:np,basis,basis_tree,files,ledger,authority:a,authority_pin:ap,code_roster:own};
}