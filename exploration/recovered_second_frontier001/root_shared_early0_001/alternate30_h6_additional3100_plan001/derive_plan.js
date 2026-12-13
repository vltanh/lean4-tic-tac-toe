function deriveH6Additional3100Plan(u,refs){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),part=p=>({bytes:p.bytes,sha256:p.sha256}),pins={"geometry":{"bytes":8140,"sha256":"06fd4af80fa36a71e70e209adda799d95a6fc82c83fa2432f4f9745b286b74c1","git_blob":"172fab2d565fcc25c3f3e8592b99c398f7626ffb"},"roots":{"bytes":91114,"sha256":"3008b460d3c6727128bcc4cbb71064fb5d5c24ddad861c4d4191663dd37cdd77","git_blob":"f8d2ac4a6e2a449ddc15763334c707de7732819a"},"partition":{"bytes":273672,"sha256":"45d3b9945f5d9c79d7b31dba2354e24d324d4051f361fda0c4c3283b601270ca","git_blob":"14f2649d8b43f82c378acccabf9da7384d446ed6"},"interfaces":{"bytes":24316,"sha256":"5bf9b32d6cea715a8953dc708ba3de59842a145a0362b7c4244e3a294e67b2a8","git_blob":"4b824b3cc2631bb83d5e9b9b7d5d72d83cb2691e"},"old_authority":{"bytes":161759,"sha256":"ae826e5f1c458bbee23b27e98794eabdebb6e64f915c376ccce375d70b7c7547","git_blob":"18df6ef9c819c223b9ad42bece03f4bd4f4143ae"},"new_authority":{"bytes":25942,"sha256":"931943ab8d388ffa41d082b667bb4624da7e6ef45252415cec09ec0a77e3a35c","git_blob":"53eab40b37959c920e3818cfc84c389fa4f0bbfc"},"new_phase_plan":{"bytes":5429,"sha256":"8330142c232ad0b1829a63da450dfcb74b284aaccd1cbf201a4577b8b232ee48","git_blob":"f39bc1788bd67ff65810aa95b182b4ede1e3c180"},"accepted2552_receipt":{"bytes":166061,"sha256":"4bb6bda6404595aa51cb53e0785877717449740e81c0ef845c4a24e0df29c2ae","git_blob":"6ff3c88a25eaae83b258326a9d00a21b4fa8f028"},"accepted2552_default":{"bytes":385,"sha256":"53fd26393ca8137d7d086c147a13aa3056f0c8716f3ab179c131b463f84a889d","git_blob":"1191eb1524fbd4e7ba76ce314d2fe9ce917392e6"},"hard24_receipt":{"bytes":71377,"sha256":"78df07bfb4a2066afc4446a8c49b18416f15c1d1f5131c24f5ea9c704c98887f","git_blob":"bf10aa0679eef9722f3473a713a2cdd88a3b8d70"},"hard24_default":{"bytes":379,"sha256":"64a7e7cb8c3e0f7b75553de93f6b88d5c9f2319626e974242a1a324b0045e08a","git_blob":"b10fc917b0e4a32e45b14691b3a4c2d5d8b74382"},"dependency_direct":{"bytes":9213,"sha256":"d557283ee2b762dec5b006b8db76bee21debdf1212e10a7a36c6c8546d53d2ec","git_blob":"8513c0729ca9b93b198349e3dae475cfea5e16b1"},"dependency_primary":{"bytes":21726,"sha256":"265c0d57abb91a3378c13be8687cdeef1cab1be5537b9d97ab06f8acfce083b7","git_blob":"9ab636da142d3e72bc2bad76249da6ff349b0648"},"dependency_alternate":{"bytes":8406,"sha256":"b60c543fc7bc1c622366f572f0635f40859e2cb85999e7dc4dc38fbcc2c0d919","git_blob":"3b0ab3668e3bd8d69b1a9a38e59945f886d97d76"},"dependency_finite26":{"bytes":13867,"sha256":"32d3ac68bf06d974e32a0752b9839966eac9d0178ae6b15c401d47d939602ebd","git_blob":"062705bd3e56ad42df0b6e7290ccd734047b5d6b"},"dependency_finite22":{"bytes":13420,"sha256":"58f9a6936b05f86bb8f9ed650c55893549058040300bd6258c4712f8f78e2dac","git_blob":"844ec3f02af70bfb7f7a58dfb613c8cc86fcd8fb"},"dependency_finite4":{"bytes":10434,"sha256":"79b31ff5f29f292d2c8d5baeff50e0dcc8c8382898d08c7a422ea6747fa00fd3","git_blob":"cc1c53be4c8f24c8c2d7310380365d0bb1e4d606"},"dependency_narrow":{"bytes":9491,"sha256":"950611e14e2aba98b87cb66f74860c2fa331612a8b6904ce9f8f7df28edb3282","git_blob":"d4234d54a6eacea7e916827bd0fa39b377bbe370"}};
eq(Object.keys(refs).sort(),Object.keys(pins).sort(),"Exact planning input roster");
const v={};for(const[k,p]of Object.entries(pins)){u.checked(u.bytes(refs[k]),p,1<<20);v[k]=u.parse(refs[k]);}
const roles=["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002"],old=v.old_authority,na=v.new_authority,gr=v.geometry,ir=v.interfaces;
ok(gr.runtime_H6_starts===3100&&gr.runtime_X7_interfaces===350300&&ir.runtime_H6_starts===3100&&ir.runtime_X7_interfaces===350300,"Exact additional scope");
eq(gr.role_handoffs,ir.role_handoffs,"Two independent interface traversals");
ok(gr.interface_transcript_sha256===ir.interface_sha256&&ir.reachable_finite_entries.length===34&&ir.fixture_count===82,"Exact gate obligations");
const deps={},union={};function add(target,map){for(const[p,pin]of Object.entries(map)){if(target[p])eq(target[p],part(pin),"Identical shared bytes "+p);else target[p]=part(pin);}}
for(const role of roles.slice(0,-1)){const d=v["dependency_"+role];ok(d.role===role&&d.accepted_completed_source===true,"Old exact completed dependency");deps[role]=d;eq(part(old.providers[role].dependency),part(pins["dependency_"+role]),"Old authority binds dependency bytes");add(union,d.proof_inputs);}
ok(Object.keys(union).length===296,"Accepted child input union");
eq(Object.fromEntries(Object.entries(deps).map(([r,d])=>[r,Object.keys(d.proof_inputs).length])),{direct:45,primary:99,alternate:41,finite26:65,finite22:63,finite4:50,narrow:47},"Accepted boundary counts");
eq(v.accepted2552_receipt.completed_child_inputs,Object.fromEntries(Object.entries(deps).map(([r,d])=>[r,d.proof_inputs])),"Actual accepted H62552 child closures");
const ar=v.accepted2552_receipt,ad=v.accepted2552_default;
ok(ar.complete_source===true&&ar.complete_local_H6_controller===true&&ar.runtime_H6_starts===2552&&ar.runtime_X7_interfaces===288376&&Object.keys(ar.proof_inputs).length===335,"Accepted old H6 scope");
eq(ad.verified,part(pins.accepted2552_receipt),"Old actual descriptor binds receipt");eq(ad.authority,part(pins.old_authority),"Old descriptor authority");
const oldDefault={...ar.proof_inputs};oldDefault[ad.root+"/verified.json"]=part(pins.accepted2552_receipt);oldDefault[old.prefix+"/complete.json"]=part(pins.accepted2552_default);ok(Object.keys(oldDefault).length===337,"Actual accepted default337");
const ha=v.hard24_receipt,hd=v.hard24_default;ok(ha.complete_source===true&&ha.complete_local_H6_controller===true&&ha.runtime_H6_starts===1&&ha.runtime_H7_interfaces===113&&ha.scope.H6_index===131268&&ha.scope.reply_O6===24&&ha.max_start_remaining===113&&ha.rank_semantics==="actual_free_cells"&&Object.keys(ha.proof_inputs).length===41,"Distinct accepted hard24 scope/rank");
eq(hd.verified,part(pins.hard24_receipt),"Hard24 descriptor binds receipt");
const hardDefault={...ha.proof_inputs};hardDefault[hd.root+"/verified.json"]=part(pins.hard24_receipt);hardDefault[hd.root.split("/runs/")[0]+"/complete.json"]=part(pins.hard24_default);ok(Object.keys(hardDefault).length===43,"Actual accepted hard24 default43");
ok(!v.partition.combined_roots.some(row=>row[0]===131268)&&v.partition.blocked_roots.find(row=>row[0]===131268)?.[3]===100,"Hard24 remains outside O30 roster");
const shared=Object.keys(na.files).filter(p=>union[p]);for(const p of shared)eq(part(na.files[p]),union[p],"Shared pending source static pin");
ok(Object.keys(na.files).length===33&&shared.length===20&&na.expected_closures.default===69,"Exact pending69 boundary");
const prefix=na.prefix,run=prefix+"/runs/<accepted-run>",pending={};add(pending,na.files);
pending[prefix+"/authority.json"]=part(pins.new_authority);
for(const p of ["source.json","index.json","policies.jsonl","source.txt"])pending[run+"/"+p]={pending_actual_output:true};
for(const p of v.new_phase_plan.required_results)pending[run+"/"+p]={pending_actual_output:true};
pending[run+"/verified.json"]={pending_actual_output:true};pending[prefix+"/complete.json"]={pending_actual_output:true};
ok(Object.keys(pending).length===69&&v.new_phase_plan.required_results.length===29,"Complete future path roster");
const projectedPaths=new Set([...Object.keys(union),...Object.keys(pending)]);ok(projectedPaths.size===345,"Exact projected child union");
const active=roles.filter(r=>ir.role_handoffs[r]>0);eq(active,["direct","primary","alternate","finite26","finite22","finite4","primary002"],"Exact reachable roles; narrow kept authenticated only");
const batchSize=160,batches=Math.ceil(3100/batchSize),phaseNames=["geometry",...Array.from({length:batches},(_,i)=>"runtime-"+String(i).padStart(3,"0")),"fixtures","guards","aggregate"];
const results=["geometry.json",...Array.from({length:batches},(_,i)=>"runtime-"+String(i).padStart(3,"0")+".json"),"fixtures.json","guards.json"];
const overhead={executable_files:7,dependency_files:8,scope_files:5};
const staticCount=345+7+8+5,initial=staticCount+1,receipt=initial+results.length;
const exports=results.length+phaseNames.length+6;
ok(batches===20&&phaseNames.length===24&&results.length===23&&exports===53,"Exact projected process/export census");
const expectedCounts={runtime_H6_starts:3100,runtime_X7_interfaces:350300,runtime_batches:20,
forced_counter_handoffs:ir.forced_counter_handoffs,actual_counter_OWIN_samples:ir.actual_counter_OWIN_samples,
reachable_finite_entries:34,finite_nodes:ir.finite_nodes,finite_callbacks:ir.finite_callbacks,finite_pure_terminals:ir.finite_pure_terminals,
finite_OWIN_terminals:ir.finite_OWIN_terminals,finite_terminals:ir.finite_terminals,ordinary_fixture_count:82,
mutation_rejection_count:5*active.length,max_start_remaining:3};
const plan={format:"O30-H6-ADDITIONAL3100-COLD-COMPOSITION-PLAN-V1",candidate_geometry_only:true,implementation_written:false,
source002_accepted:false,complete_controller:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
proposed_prefix:"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional3100_controller001",
unchanged_accepted_branch:{H6_starts:2552,X7_interfaces:288376,prefix:old.prefix,default_inputs:337,receipt:pins.accepted2552_receipt,descriptor:pins.accepted2552_default},
new_branch:{H6_starts:3100,X7_interfaces:350300,O6:30,roots:pins.roots,geometry:pins.geometry,interfaces:pins.interfaces,
accepted_branch_disjoint:true,exact_pending_dependency:"primary002"},
conditional_O30_union:{H6_starts:5652,X7_interfaces:638676,blocked_H6_starts:903,pair_frame:6555},
hard24_branch:{H6_index:131268,H6_starts:1,X7_interfaces:113,O6:24,max_start_remaining:113,rank_semantics:"actual_free_cells",
descriptor:pins.hard24_default,receipt:pins.hard24_receipt,default_inputs:43,excluded_from_new_O30_scope:true,
composition:"Dispatch at actual H6 start, retain the selected provider and exact issued state throughout; preserve its own rank rather than converting it to the O30 shallow remaining count.",
other_200_predecessors_of_hard_triples_remain_unresolved_by_this_singleton:true},
minimal_port:{baseline_producer:"5a5009e07c0304b7e7a022161194bc11169ebbd0",roles,
runtime_algorithms:"Keep inherited reply/step identities, descendant seals, actual X-before-O and OWIN/DRAW guards, deferred constructors and authenticated public hooks.",
new_role:"primary002 uses the exact primary001 counter API with distinct prefix, literal6188 domain, expected2894 supports and accepted69-input default.",
ordinary_finite_roster:"Replace old9 reachable finite entries with exact34; finite4 is now active and narrow has no new handoffs.",
guards:"Update five mutation probes per reachable role, all stale/foreign/closed/terminal probes, cache restoration and strict default checks.",
data:"Replace root/routing/geometry/interface/fixture pins only; preserve old seven role codes and append primary002 as code8.",
default_boundary:"No constructor or complete export may accept a candidate authority or projected dependency; bind the exact accepted002 receipt, descriptor and69-file map first."},
dependency_projection:{accepted_child_union:296,accepted_boundary_counts:Object.fromEntries(Object.entries(deps).map(([r,d])=>[r,Object.keys(d.proof_inputs).length])),
pending_primary002_default:69,identical_shared_inputs:20,shared_paths:shared,projected_child_union:345,
retained_unused_narrow_boundary:true,reason:"Preserve the reviewed seven-role loader/bridge structure; pruning unused narrow would be a separate optional change."},
gate_plan:{...expectedCounts,active_roles:active,role_handoffs:ir.role_handoffs,reply_remaining_counts:ir.reply_remaining_counts,
roots_per_runtime_batch:160,last_runtime_batch_roots:60,managed_phases:phaseNames,gate_outputs:results,
own_static_overhead:overhead,projected_closures:{static:staticCount,initial,receipt,explicit:receipt+1,default:receipt+2},
complete_export_files:exports,cache_scope:"Authenticated verifier cache only inside bounded runtime/fixture phases; original hooks and all input/loaded-module checks at both boundaries.",
actual_public_counter_calls:"Two selected X8 branches per inherited counter handoff: forced pure continuation plus one actual OWIN sample.",
all110_counter_deviations_replayed_here:false,child_certificates_replayed:false,
inherited_native_counter_deviation_contract_required:true,
internal_phase_seconds:600,managed_phase_seconds:630,overall_seconds:7200,process_group_rss_kib:245760,
export_limits:{max_file_bytes:8388608,max_files:64,max_gzip_bytes:8388608,max_objects:96,max_raw_bytes:16777216,max_stdout_bytes:12582912},
runtime_cost_assessment:"These are fail-closed inherited caps, not an elapsed-time prediction. First handoffs rise1.21x, counter probes3.11x, finite callbacks2.15x and fullplay fixtures2.73x versus accepted2552; per-runtime-batch root cap is unchanged."},
scope_limit:"This adds a local H6 continuation domain only. Separate existing main60/narrow90/retiming branches and all earlier-move/opening or concrete Lean obligations remain distinct.",
input_pins:pins};
return{plan:u.encoded(plan),dependencies:u.encoded({format:"O30-H6-ADDITIONAL3100-PROJECTED-DEPENDENCIES-V1",candidate_only:true,complete_controller:false,accepted:deps,
pending_primary002:{authority:pins.new_authority,prefix,expected_default_inputs:69,static_files:na.files,
symbolic_path_roster:Object.keys(pending).sort(),actual_receipt_descriptor_and_output_hashes_required:true},
projected_child_union:345,shared_paths:shared,existing_union:union,ordinary_opening_complete:false,concrete_Lean_instance:false})};
}