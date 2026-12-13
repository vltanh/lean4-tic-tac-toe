function auditPrimary002Inputs(u,git,g,refs){
"use strict";
const {ok,parse,encoded,bytes,rawMeta}=u,eq=(a,b,m)=>ok(u.same(a,b),m);
function part(p){return{bytes:p.bytes,sha256:p.sha256};}
function checked(raw,p,label){eq(rawMeta(bytes(raw)),part(p),label+" bytes");if(p.git_blob)ok(git.gitBlob(bytes(raw))===p.git_blob,label+" Git");return parse(raw);}
const spec=checked(refs.authority,{bytes:25942,sha256:"931943ab8d388ffa41d082b667bb4624da7e6ef45252415cec09ec0a77e3a35c",git_blob:"53eab40b37959c920e3818cfc84c389fa4f0bbfc"},"Authority");
const old=checked(refs.baseline_authority,{bytes:25809,sha256:"20626cc739b156bbb8e52de190c8899bd98a97c55e004cf1a186a963287df28d",git_blob:"eecbf23b450ee431727cadc1d997674d83639541"},"Accepted baseline authority");
const codeLedger=checked(refs.code_ledger,{bytes:8851,sha256:"a846c0a840621ed99fefc77d0751040bc58d1a2e956dd44ce08a8f60b3a56e09",git_blob:"6124a8a2087c3e7903fc51b83796d36b9749e2b9"},"Code port");
const launch=checked(refs.launch_ledger,{bytes:4997,sha256:"0e468995fa9e0fe26a0abdc56b76286097b34a43b9f1d4cc2cacebd501b6b152",git_blob:"01910da352c243aff07f54340c28f98afe133635"},"Launch port");
const prefix="exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source002";
ok(spec.prefix===prefix&&spec.basis==="c3e48f46684480f9415d5e4a3a321e44b41273d4"&&spec.basis_tree==="dc62dcee730ed18ba4ac89f24a4e4316897503e9","Exact immutable basis");
const own=["__init__.py","domains.py","common.py","policy.py","source.py","assemble.py","source_check.cpp","selected_mask.hpp","verify.py","driver.py","delivery.py"].sort();
eq(Object.keys(refs.baseline_code).sort(),own,"Baseline code roster");eq(Object.keys(refs.current_code).sort(),own,"Current code roster");
let replacements=0;
for(const name of own){
 const before=refs.baseline_code[name],after=refs.current_code[name],op=old.code[old.prefix+"/"+name],np=spec.code[prefix+"/"+name];
 eq(rawMeta(bytes(before)),part(op),"Baseline code "+name);ok(git.gitBlob(bytes(before))===op.git_blob,"Baseline code Git "+name);
 eq(rawMeta(bytes(after)),part(np),"Current code "+name);ok(git.gitBlob(bytes(after))===np.git_blob,"Current code Git "+name);
 eq(np,codeLedger.new_files[name],"Ledger current pin");
 if(name==="selected_mask.hpp")continue;
 let transformed=before;for(const e of codeLedger.edits.filter(e=>e.file===name)){
  const count=transformed.split(e.old).length-1;ok(count===e.count&&count>0,"Exact replacement count "+name);
  transformed=transformed.split(e.old).join(e.replacement);replacements+=count;
 }
 ok(transformed===after,"Entire exact port "+name);
}
ok(codeLedger.edits.length===47&&replacements===59,"Exact 47/59 code port");
function port(name,before,after,bpin,apin){
 eq(rawMeta(bytes(before)),part(bpin),"Port baseline "+name);ok(git.gitBlob(bytes(before))===bpin.git_blob,"Port baseline Git "+name);
 eq(rawMeta(bytes(after)),part(apin),"Port current "+name);ok(git.gitBlob(bytes(after))===apin.git_blob,"Port current Git "+name);
 let value=before,count=0;for(const e of launch.edits.filter(e=>e.file===name)){const n=value.split(e.old).length-1;ok(n===e.count&&n>0,"Launch replacement "+name);value=value.split(e.old).join(e.replacement);count++;}
 ok(value===after,"Whole launch port "+name);return count;
}
ok(port("workflow",refs.baseline_workflow,refs.workflow,launch.baseline_workflow,launch.workflow)===12,"Workflow 12-edit port");
ok(port("derive_data.js",refs.baseline_derive,refs.derive,launch.baseline_derive,launch.derive)===15,"Data helper 15-edit port");
eq(spec.runtime_inputs,old.runtime_inputs,"Same 18 public-runtime inputs");eq(spec.native_inputs,old.native_inputs,"Same 2 native inputs");eq(spec.absent_initializers,old.absent_initializers,"Same absent initializers");
const inherited={...spec.runtime_inputs,...spec.native_inputs};
ok(Object.keys(inherited).length===20,"20 inherited inputs");eq(spec.existing_files,inherited,"Existing exact runtime/native union");
eq(Object.keys(refs.basis).sort(),Object.keys(inherited).sort(),"Basis read roster");
for(const[path,pin]of Object.entries(inherited)){const raw=refs.basis[path];eq(rawMeta(bytes(raw)),part(pin),"Exact basis input "+path);ok(git.gitBlob(bytes(raw))===pin.git_blob,"Exact basis Git "+path);}
const domain=checked(refs.domain,spec.domain_input,"New literal domain"),beforeDomain=checked(refs.baseline_domain,old.domain_input,"Accepted literal domain"),candidates=checked(refs.candidates,spec.candidate_input,"Candidate rows");
ok(spec.candidate_input.path==="exploration/recovered_second_frontier001/root_shared_early0_001/primary019_fresh_union001/candidates.json","Candidate path");
eq(spec.new_files,{...spec.code,[spec.domain_input.path]:codeLedger.new_files["selected_domain.json"],[spec.candidate_input.path]:Object.fromEntries(Object.entries(spec.candidate_input).filter(([k])=>k!=="path"))},"13 new input pins");
eq(spec.files,{...inherited,...spec.new_files},"Exact 33 static union");
ok(Object.keys(spec.code).length===11&&Object.keys(spec.new_files).length===13&&Object.keys(spec.files).length===33,"Exact static counts");
eq(spec.expected_closures,{static:33,initial:34,prepared:38,receipt:67,explicit:68,default:69},"Exact closure plan");
eq(spec.resource_plan,{...old.resource_plan,managed_phases:31,public_batches:23,runtime_batches:4},"Only phase counts change resources");
ok(spec.expected_candidate_rows===2904&&spec.expected_retained_supports===2894&&spec.selected_positions===6188&&spec.complete_export_files===72,"Counts");
ok(spec.candidate_inputs_supply_no_validity===true&&spec.candidate_origin.accepted_source001_not_a_validity_premise===true,"No inherited validity");
for(const f of["whole_H7_frame_complete","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(spec[f]===false,"Scoped source "+f);
const mask=u.b64decode(domain.H8_mask.base64),prior=u.b64decode(beforeDomain.H8_mask.base64);
u.checked(mask,domain.H8_mask,29267);u.checked(prior,beforeDomain.H8_mask,29267);ok(mask.length===prior.length&&mask[mask.length-1]>>>0===mask[mask.length-1],"Mask shape");
let count=0;for(let i=0;i<mask.length;i++){ok(!(mask[i]&prior[i]),"Additive mask disjointness");for(let k=0;k<8;k++)count+=(mask[i]>>k)&1;}ok(count===6188,"New mask count");
let header="// Exact selected H8 LSB0 colex mask. SHA256 "+u.sha(mask)+"\n#pragma once\nstatic constexpr unsigned char selected_h8_mask[29267]={\n";
for(let i=0;i<mask.length;i+=32)header+=Array.from(mask.slice(i,i+32),b=>"0x"+b.toString(16).padStart(2,"0")).join(",")+(i+32<mask.length?",":"")+"\n";header+="};\n";
ok(header===refs.current_code["selected_mask.hpp"],"Literal native header from mask");
const expected=checked(refs.expected,launch.expected,"Expected metadata"),plan=checked(refs.phase_plan,launch.phase_plan,"Phase/output plan");
const fn=eval("("+refs.derive+")"),derived=fn(u,g,{authority:refs.authority,candidates:refs.candidates,domain:refs.domain,candidate_bindings:refs.candidate_bindings});
const slim={...derived};delete slim.files;delete slim.bindings;ok(encoded(slim)===refs.expected,"Fresh 6188-binding expected metadata");
const names=(kind,n)=>Array.from({length:n},(_,i)=>kind+"-"+String(i).padStart(3,"0")),pub=names("public",23),runtime=names("runtime",4);
const phases=["assemble","native",...pub,...runtime,"guards","aggregate"],results=["native.json",...pub.map(x=>x+".json"),...runtime.map(x=>x+".json"),"guards.json"];
const outputs=[...new Set(["source.json","index.json","policies.jsonl","source.txt",...results,...phases.map(x=>x+".log"),"verified.json","performance.json","driver_report.json","termination_preflight.json","selection.json","assembly.json","default_contract.json"])].sort();
eq(plan.phase_names,phases,"Phase roster");eq(plan.required_results,results,"Result roster");eq(plan.run_outputs,outputs,"Output roster");
ok(phases.length===31&&results.length===29&&outputs.length===71&&plan.complete_export_files===72,"31 phases / 72 exports");
eq(plan.global_outputs,[prefix+"/complete.json"],"Single default descriptor");eq(plan.proof_input_counts,spec.expected_closures,"Plan closures");
eq(plan.scope,spec.scope,"Plan scope");eq(plan.statistics,spec.statistics,"Plan statistics");
eq(plan.public_batches,{count:23,last:78,size:128,total_supports:2894},"Public batches");eq(plan.runtime_batches,{count:4,last:44,size:2048,total_roots:6188},"Runtime batches");
eq(plan.export_limits,{max_files:160,max_file_bytes:16777216,max_raw_bytes:33554432,max_objects:192,max_gzip_bytes:8388608,max_stdout_bytes:12582912},"Unchanged export caps");
ok(plan.native_callbacks===686868&&plan.native_actual_OWIN===680680&&plan.Python_callbacks===12376&&plan.Python_forced_handoffs===6188&&plan.Python_actual_OWIN_samples===6188,"Honest full/native versus sampled/Python counts");
ok(plan.production_public_hook_unchanged===true&&plan.all_runtime_callback_strict_rehash_claimed===false,"Cache scope");
eq(plan.cached_phases,["public","runtime"],"Cached phases");eq(plan.strict_phases,["guards","aggregate"],"Strict phases");
return{format:"PRIMARY32-SOURCE002-INPUT-AUDIT-V1",candidate_only:true,complete_source:false,basis:spec.basis,basis_tree:spec.basis_tree,
 exact_code_edit_groups:47,exact_code_replacements:59,workflow_edits:12,data_helper_edits:15,unchanged_code:["__init__.py","policy.py","assemble.py"],
 exact_inherited_input_files:20,exact_new_input_files:13,static_inputs:33,scope:spec.scope,statistics:spec.statistics,closures:spec.expected_closures,
 raw_candidate_rows:2904,retained_supports:2894,unused_candidate_rows:10,selected_matchings_freshly_rechecked:6188,
 additive_mask_disjoint_from_accepted53262:true,prior_source_validity_adopted:false,binding_sha256:derived.binding_sha256,data:derived.data,
 public_batches:23,runtime_batches:4,public_fixture_count:2894,phase_count:31,complete_export_files:72,
 native_callbacks_required:686868,Python_counter_callbacks_required:12376,Python_actual_OWIN_samples_required:6188,
 production_public_hook_changed:false,public_cache_and_state_guards_changed:false,resource_caps_changed:false,
 Python_or_native_execution:false,local_games_or_public_runtime_executed:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}