function buildH5Pair4080Fixture(u,git,base){
"use strict";
const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
u.ok(pin(base).git_blob==="ead659b058d3117545fa547036666bf3df707c6b","Exact accepted quad fixture baseline");
let s=base;const edits=[],E=(before,after,label)=>{const count=s.split(before).length-1;u.ok(count>0,"Present fixture edit "+label);s=s.split(before).join(after);edits.push({before,after,count,label});};
const block=(begin,end,after,label)=>{const i=s.indexOf(begin),j=s.indexOf(end,i+begin.length);u.ok(i>=0&&j>i,"Present fixture block "+label);E(s.slice(i,j),after,label);};
E("H5Quad39_47_59_107","H5Pair4080","Fixture API");
E("H5-QUAD39-47-59-107","H5-PAIR40-80","Fixture format");
E("H5_QUAD39_47_59_107","H5_PAIR40_80","Durable tag");
E("h5-quad39-47-59-107","h5-pair40-80","Synthetic checkout");
E('o30_184:map(u.parse(refs.o30_184_dependency).proof_inputs),narrow90:','o30_184:map(u.parse(refs.o30_184_dependency).proof_inputs),o30_52:map(u.parse(refs.o30_52_dependency).proof_inputs),narrow90:',"Six child input maps");
E("Object.keys(initial).length===600","Object.keys(initial).length===656","Initial656");
E("Object.keys(boundaries.o30_184).length===451&&Object.keys(boundaries.narrow90)","Object.keys(boundaries.o30_184).length===451&&Object.keys(boundaries.o30_52).length===475&&Object.keys(boundaries.narrow90)","Actual52 default475");
E('const SELECTED=[39,47,59,107],PHASES=["geometry","runtime",...SELECTED.map(v=>"fixtures"+v),"guards","aggregate"],RESULTS=["geometry.json","runtime.json",...SELECTED.map(v=>"fixtures"+v+".json"),"guards.json"];','const SELECTED=[40,80],BATCH_MOVES=[40,40,80,80],PHASES=["geometry","runtime","fixtures000","fixtures001","fixtures002","fixtures003","guards","aggregate"],RESULTS=["geometry.json","runtime.json","fixtures000.json","fixtures001.json","fixtures002.json","fixtures003.json","guards.json"];',"Four numbered fixture batches");
E('["o30","o30_3100","o30_362","o30_184","narrow90"]','["o30","o30_3100","o30_362","o30_184","o30_52","narrow90"]',"Six loaded children");
block(' const counter=p.counter_case!=="ordinary"',' if(mode==="DRAW"){',
' const finite=p.H7_role==="finite4",counter=!finite&&p.counter_case!=="ordinary",o7=p.H7_role==="alternate"?34:32,endpoint=p.H7_role==="alternate"?32:34;\n if(finite)for(const q of p.expected_finite_O_replies)fixedO.add(q);\n if(counter)fixedO.add(o7);\n u.ok(fixedX.size===5+p.prefix_X_moves.length&&[...fixedX].every(x=>!fixedO.has(x))&&!won(fixedX),"Pinned fixture prefix and disjoint actual O replies");\n if(p.counter_case==="finite_OWIN"){\n  u.ok(fixedX.size===9&&fixedO.size===9&&won(fixedO)&&!won(fixedX),"Exact four-callback actual finite O9 win");\n  return{final_x:sort(fixedX),final_o:sort(fixedO),X_callbacks:4,O_replies:4,result:"OWIN",opaque_child_adoptions:4};\n }\n u.ok(!won(fixedO),"Unfinished prefix has no earlier O win");\n if(p.counter_case==="OWIN"){\n  fixedO.add(endpoint);u.ok(fixedX.size===8&&fixedO.size===8&&won(fixedO)&&!won(fixedX),"Exact three-callback actual O8 win");\n  return{final_x:sort(fixedX),final_o:sort(fixedO),X_callbacks:3,O_replies:3,result:"OWIN",opaque_child_adoptions:3};\n }\n',"Actual nested finite endpoint handling");
E('return{...identity,...board,steps_sha256:','return{...identity,...board,finite_O_replies:p.expected_finite_O_replies.slice(),finite_remaining_path:p.expected_finite_rank_path.slice(),steps_sha256:',"Issued finite observations");
E("runtime_H5_starts:4","runtime_H5_starts:2","Two initial roots");
E("runtime_X6_interfaces:460","runtime_X6_interfaces:230","230 first interfaces");
E("{o30:138,o30_3100:286,o30_362:22,o30_184:10,narrow90:4}","{o30:48,o30_3100:138,o30_362:28,o30_184:4,o30_52:10,narrow90:2}","First-role census");
E("opaque_H6_payloads:460","opaque_H6_payloads:230","230 opaque payloads");
block("for(const v of SELECTED){",'put("guards.json",',
'for(let j=0;j<4;j++){\n const v=BATCH_MOVES[j],rows=plays.slice(j*23,(j+1)*23);u.ok(rows.length===23&&rows.every(p=>p.H5_move===v),"Exact23 fixture batch count");\n const hash=digest(rows);batchDigests.push(hash);\n put("fixtures"+String(j).padStart(3,"0")+".json",{format:"H5-PAIR40-80-FIXTURES-V1",frame,fixture_batch_number:j,fixture_H5_move:v,fixture_ids:rows.map(p=>p.id),ordinary_fixture_count:rows.length,ordinary_fixtures:rows,ordinary_terminal_kinds:[...new Set(rows.map(p=>p.result))].sort(),fixture_transcript_sha256:hash,all_child_payload_identities_preserved:true,all_earlier_terminals_checked:true,ordinary_terminal_timing_checked:true,full_board_DRAW_guard_checked:true,strict_public_hook_for_each_valid_callback:true,verifier_public_cache_used:false,runtime_restored:true,child_certificates_replayed:false,proof_inputs:initial,loaded_repository_python:loaded});\n}\n',"Four disjoint23-row outputs");
E("outside_start_rejections:113","outside_start_rejections:115","Outside root domain");
E("mutations_rejected_before_public_access:40","mutations_rejected_before_public_access:64","64 pre-public mutations");
E("completed_children_required_in_verifier:true,proof_inputs:initial,loaded_repository_python:loaded","completed_children_required_in_verifier:true,foreign_wait_has_no_family_reference:true,foreign_constructor_sequenced_before_active:true,proof_inputs:initial,loaded_repository_python:loaded","Sequential genuine foreign-state guard");
E('"fresh_explicit_and_default_constructors_checked"];','"fresh_explicit_and_default_constructors_checked","all_nested_finite_prefixes_checked"];',"Nested-prefix completion flag");
E("geometric_X7_interfaces:51980","geometric_X7_interfaces:25990","Geometric next census");
E("{direct:41068,primary:8728,primary002:1456,primary004:60,primary006:12,alternate:204,narrow90:452}","{direct:21468,primary:3224,primary002:940,primary004:84,primary006:8,primary007:16,alternate:20,finite4:4,narrow90:226}","Exact next roles");
E("ordinary_fixture_count:112","ordinary_fixture_count:92","92 fixtures");
E("fixture_batch_H5_moves:SELECTED","fixture_batch_H5_moves:BATCH_MOVES","Repeated root per23 batch");
E("fixture_batch_sha256:batchDigests,ordinary_fixtures:plays","fixture_batch_sha256:batchDigests,nested_finite_fixture_count:12,nested_finite_route_instances:4,nested_finite_H7_indices:[122063,124058],finite_fixture_transcript_sha256:digest(plays.filter(p=>p.H7_role===\"finite4\")),ordinary_fixtures:plays","Nested transcript summary");
E("mutation_rejection_count:40","mutation_rejection_count:64","64 receipt mutations");
for(const[a,b]of [["initial_proof_inputs:600","initial_proof_inputs:656"],["proof_inputs:607","proof_inputs:663"],["explicit_proof_inputs:608","explicit_proof_inputs:664"],["default_proof_inputs:609","default_proof_inputs:665"],["Object.keys(receiptInputs).length===607","Object.keys(receiptInputs).length===663"],["Object.keys(defaults).length===609","Object.keys(defaults).length===665"]])E(a,b,"Exact completed closure");
const packStart=s.indexOf("function packH5Pair4080Fixture");
let originalPack=base.slice(base.indexOf("function packH5Quad39_47_59_107Fixture")).split("H5Quad39_47_59_107").join("H5Pair4080").split("H5-QUAD39-47-59-107").join("H5-PAIR40-80").split("H5_QUAD39_47_59_107").join("H5_PAIR40_80");
u.ok(s.slice(packStart)===originalPack,"Packer mechanics identical except namespaces");
return{source:s,ledger:{format:"H5-PAIR40-80-SYNTHETIC-FIXTURE-PORT-V1",baseline:pin(base),proposed:pin(s),groups:edits.length,replacements:edits.reduce((n,e)=>n+e.count,0),edits,packer_only_namespace_changed:true,synthetic_only:true,source_or_native_execution:false}};
}