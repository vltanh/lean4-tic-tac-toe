function auditH54484PairProducer(u,git,makeSHA,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),parse=u.parse,encode=eval("("+refs.serializer+")");
const meta=s=>u.rawMeta(u.bytes(s)),pinCheck=(s,p,m)=>{ok(typeof s==="string","Raw "+m);u.checked(u.bytes(s),p);if(p.git_blob)ok(git.gitBlob(s)===p.git_blob,"Git "+m);};
const a=parse(refs.authority),freeze=parse(refs.freeze),port=parse(refs.port),basis=parse(refs.basis_check);
const P="exploration/recovered_second_frontier001/root_shared_early0_001/h5_44_84_pair_controller001",BASIS="ec51a1df345e9f8301a7df2742696bbf4bcd1f7b";
const roles=["o30","o30_3100","narrow90","shared9","family44"],early=["shared9","family44"],boundaryCounts={o30:337,o30_3100:391,narrow90:37,shared9:55,family44:43};
const frame={base_x:[0,1,60,120],before_o4:[4,31,33,62],selected_X5:[44,84],selected_O5:91,selected_H5_roots:2,legal_X6_interfaces:230,local_H5_only:true,rank_semantics:"actual_free_cells",max_start_remaining:115};
ok(a.format==="H5-44-84-PAIR-AUTHORITY-V1"&&freeze.format==="H5-44-84-PAIR-PRODUCTION-FREEZE-V1","Exact production formats");
ok(a.prefix===P&&freeze.prefix===P&&a.basis===BASIS&&freeze.basis===BASIS&&basis.basis===BASIS,"Immutable basis and namespace");
ok(freeze.production_frozen_before_matched_tests===true&&freeze.source_execution_claimed===false&&freeze.original_endpoint_reads===0,"Pre-output freeze");
const freezeMap=new Map(freeze.files.map(p=>[p.path,p]));ok(freezeMap.size===freeze.file_count&&freeze.file_count===16,"Sixteen production pins");
pinCheck(refs.authority,freezeMap.get(P+"/authority.json"),"frozen authority");pinCheck(refs.workflow,freezeMap.get(".github/workflows/h5_44_84_pair_controller001.yml"),"frozen workflow");
pinCheck(refs.basis_check,freeze.basis_check,"frozen basis evidence");pinCheck(refs.geometry_deriver,freeze.deriver,"frozen geometry deriver");
eq(freeze.resource_plan,a.resource_plan,"Frozen resource identity");eq(freeze.closure,{child:506,static:520,initial:521,receipt:528,explicit:529,default:530},"Frozen closure identity");
eq(a.frame,frame,"Literal two-root frame");
ok(a.bound_completed_children===true&&a.all_logical_inputs_present_before_execution===true,"Completed input premises");
for(const k of["whole_H5_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(a[k]===false,"Honest parent scope "+k);
eq(Object.keys(a.providers).sort(),roles.slice().sort(),"Five exact providers");
eq(a.expected_child_boundary_counts,boundaryCounts,"Five accepted boundaries");
eq(a.expected_input_counts,{static:520,initial:521,receipt:528,explicit:529,default:530},"Parent closure counts");
const expectedPrefixes={o30:"alternate30_h6_subset2552_controller001",o30_3100:"alternate30_h6_additional3100_controller001",narrow90:"narrow90_h6_adapter001",shared9:"early104_shared9_source001",family44:"early104_family44_source001"};
const rootPrefix="exploration/recovered_second_frontier001/root_shared_early0_001/",union={},premiseMetadata={};
const receiptFormats={o30:"O30-H6-2552-COMPLETE-V1",o30_3100:"O30-H6-3100-COMPLETE-V1",narrow90:"NARROW90-ORDINARY-H6-COMPLETE-V1",shared9:"EARLY104-SHARED9-COMPLETE-V1",family44:"EARLY104-FAMILY44-COMPLETE-V1"};
const defaultFormats={o30:"O30-H6-2552-DEFAULT-V1",o30_3100:"O30-H6-3100-DEFAULT-V1",shared9:"EARLY104-SHARED9-DEFAULT-V1",family44:"EARLY104-FAMILY44-DEFAULT-V1"};
for(const role of roles){
 const item=a.providers[role],dep=parse(refs.dependencies[role]),r=parse(refs.receipts[role]),ca=parse(refs.child_authorities[role]);
 eq(Object.keys(item).sort(),["code","dependency","module","prefix"],"Provider schema");
 ok(item.prefix===rootPrefix+expectedPrefixes[role]&&item.module==="source","Exact provider path");
 pinCheck(refs.dependencies[role],item.dependency,"dependency "+role);pinCheck(refs.receipts[role],dep.receipt,"accepted receipt "+role);pinCheck(refs.child_authorities[role],dep.authority,"accepted authority "+role);
 eq(Object.keys(dep).sort(),["accepted_completed_source","authority","default_descriptor","format","module","prefix","proof_inputs","receipt","role"],"Premise schema");
 ok(dep.format==="H5-44-84-PAIR-COMPLETED-H6-PREMISE-V1"&&dep.role===role&&dep.prefix===item.prefix&&dep.module==="source"&&dep.accepted_completed_source===true,"Completed premise identity");
 ok(dep.authority.path===item.prefix+"/authority.json"&&item.dependency.path===P+"/dependencies/"+role+".json","Premise paths");
 ok(r.format===receiptFormats[role]&&r.complete_local_H6_controller===true,"Completed child receipt");
 for(const k of["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(r[k]===false,"Child local scope "+k);
 const expected={...r.proof_inputs,[dep.receipt.path]:u.pin(dep.receipt)};
 if(role==="narrow90"){ok(dep.default_descriptor===null&&dep.receipt.path===item.prefix+"/verified.json","Narrow local completion");}
 else{
  ok(r.complete_source===true,"Complete child source");
  pinCheck(refs.defaults[role],dep.default_descriptor,"default "+role);const d=parse(refs.defaults[role]);
  ok(d.format===defaultFormats[role]&&dep.default_descriptor.path===item.prefix+"/complete.json","Default identity");
  eq(d.authority,u.pin(dep.authority),"Default authority");eq(d.verified,u.pin(dep.receipt),"Default receipt");
  ok(d.root.startsWith(item.prefix+"/runs/")&&dep.receipt.path===d.root+"/verified.json","Default exact run root");
  expected[dep.default_descriptor.path]=u.pin(dep.default_descriptor);
 }
 eq(dep.proof_inputs,expected,"Complete default proof closure "+role);ok(Object.keys(expected).length===boundaryCounts[role],"Exact child boundary size");
 for(const[path,pin]of Object.entries(expected)){if(union[path])eq(union[path],u.pin(pin),"Shared union pin conflict");union[path]=u.pin(pin);}
 for(const[path,pin]of Object.entries(item.code)){eq(u.pin(pin),expected[path],"Child code in full proof closure");eq(pin,a.files[path],"Child code in parent authority");eq(u.pin(pin),u.pin(ca.code[path]),"Child authority code");}
 premiseMetadata[role]={format:r.format,inputs:Object.keys(expected).length,authority_sha256:u.pin(dep.authority).sha256,receipt_sha256:u.pin(dep.receipt).sha256};
 if(role==="o30"||role==="o30_3100"){const roots=role==="o30"?2552:3100;ok(r.runtime_H6_starts===roots&&r.runtime_X7_interfaces===113*roots&&r.max_start_remaining===3&&r.child_certificates_replayed===false,"Fixed completed domain");}
 if(role==="narrow90")ok(r.runtime_H6_starts===114&&r.runtime_X7_interfaces===12882&&r.direct_interfaces===12880&&r.finite_interfaces===2&&r.finite_callbacks_checked===222&&r.max_start_remaining===2,"Narrow completed domain");
 if(early.includes(role)){
  const f44=role==="family44",n=f44?1:9,scope=r.scope;
  ok(r.rank_semantics==="actual_free_cells"&&r.max_start_remaining===113&&r.runtime_H6_starts===2*n&&r.runtime_H7_interfaces===226*n&&r.runtime_initial_counter_interfaces===222*n,"Early actual domain");
  ok(r.canonical_H6_starts===n&&r.canonical_H7_interfaces===113*n&&r.canonical_initial_counter_interfaces===111*n,"Early canonical domain");
  eq(scope.family_values,f44?[44]:[41,61,64,79,81,84,93,121,123],"Accepted early family roster");
  ok(scope.supported_H6_roots===2*n&&scope.special_X7===90&&scope.special_O7===30&&scope.max_start_remaining===113&&scope.rank_semantics==="actual_free_cells","Early scope timing");
  eq(scope.counter_endpoints,[32,34],"Actual two-endpoint scope");
  const fam=scope.families.find(f=>f.family_value===(f44?44:84));ok(fam,"Reached early family");
  eq(fam.x6,f44?[0,1,20,44,60,120]:[0,1,20,60,84,120],"Canonical early root");
  eq(fam.XY_companion.x6,f44?[0,1,60,84,100,120]:[0,1,44,60,100,120],"XY early root");
  ok(fam.reply_O6===104&&fam.XY_companion.reply_O6===24,"Early legal replies");
  eq(fam.before_o5,[4,31,33,62,91],"Early O5");
  const scalars=f44?{pure_bindings:330,family_pure_bindings:330,mirrored_pure_bindings:330,mirrored_actual_certificate_checks:449,selected_supports:119,used_supports:119,public_batches:1,runtime_batches:1,pure_full_board_fixture_count:119,ordinary_counter_fixture_count:111,pure_fixture_steps:6508,initial_unequal_safeNext_checks:3850,pending_counter_callbacks:3815,pending_actual_OWIN:3780,pending_pure_handoffs:35}:{pure_bindings:2862,family_pure_bindings:2970,mirrored_pure_bindings:2862,mirrored_actual_certificate_checks:3402,selected_supports:540,used_supports:540,public_batches:5,runtime_batches:9,pure_full_board_fixture_count:540,ordinary_counter_fixture_count:999,pure_fixture_steps:29536,initial_unequal_safeNext_checks:46530,pending_counter_callbacks:46107,pending_actual_OWIN:45684,pending_pure_handoffs:423};
  for(const[k,v]of Object.entries(scalars))ok(r[k]===v,"Exact accepted early count "+role+"/"+k);
  eq(r.initial_counter_cases,f44?{endpoint:2,equal:74,unequal:35,full_pass:0}:{endpoint:18,equal:558,unequal:423,full_pass:0},"Early counter cases");
  for(const k of["all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh","ordinary_X_before_O_checked","virtual_O_wins_do_not_stop","equal_preview_invariant_checked","unequal_preview_safeNext_checked","full_virtual_pass_guard_checked","all_initial_interfaces_replayed","actual_free_cell_rank_checked","opaque_descendant_identity_preserved","issued_state_mutations_rejected","runtime_restored_after_nested_exception","ordinary_terminal_stops","XY_projection_checked","mirrored_native_matchings_fresh","mirrored_certificates_fresh","mirrored_initial_interfaces_replayed","mirrored_ordinary_fullplays_checked","mirrored_issued_state_guards_checked","family_identity_checked"])ok(r[k]===true,"Accepted early proof flag "+k);
  ok(r.candidate_validity_inherited===false&&r.saved_candidate_selector_used===false,"Fresh accepted early proof");
 }
}
ok(Object.keys(union).length===506,"Exact accepted child union");
eq(Object.keys(a.existing_files).sort(),Object.keys(union).sort(),"Existing union partition");
const own=["__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py"],required=new Set(Object.keys(union));
eq(Object.keys(a.code).sort(),own.map(n=>P+"/"+n).sort(),"Seven code files");
for(const n of own){const path=P+"/"+n;pinCheck(refs.production[n],a.code[path],"Own code "+n);eq(a.code[path],a.files[path],"Static own code");pinCheck(refs.production[n],freezeMap.get(path),"Frozen code "+n);required.add(path);}
for(const r of roles){const p=a.providers[r].dependency;eq(u.pin(p),u.pin(a.files[p.path]),"Static dependency pin");pinCheck(refs.dependencies[r],freezeMap.get(p.path),"Frozen dependency "+r);required.add(p.path);}
for(const[field,key]of[["expected_geometry","geometry"],["expected_fixture_plan","fixture_plan"]]){const p=a[field];pinCheck(refs[key],p,key);eq(u.pin(p),u.pin(a.files[p.path]),"Static prepared pin");pinCheck(refs[key],freezeMap.get(p.path),"Frozen "+key);required.add(p.path);}
eq([...required].sort(),Object.keys(a.files).sort(),"Exact static closure");ok(required.size===520,"Static count");
const newPaths=[...required].filter(p=>!union[p]).sort();eq(newPaths,Object.keys(a.new_files).sort(),"New static partition");ok(newPaths.length===14,"Fourteen new inputs");
for(const[p,pin]of Object.entries(a.new_files))eq(pin,a.files[p],"New exact file metadata");
for(const[p,pin]of Object.entries(union)){eq(pin,u.pin(a.files[p]),"Static child pin");eq(a.existing_files[p],a.files[p],"Existing exact file metadata");ok(!/exceptional_h5_adaptive5|h5_30_90_pair_controller/.test(p),"No pending dependency");}
ok(basis.format==="H5-44-84-PAIR-BASIS-TREE-CHECK-V1"&&basis.existing_count===506&&basis.all_Git_blob_identities_and_sizes_match===true&&basis.original_endpoint_reads===0,"Exact basis evidence");
eq(basis.rows.map(r=>r.path).sort(),Object.keys(union).sort(),"Basis exact union domain");
for(const r of basis.rows)ok(r.git_blob===a.files[r.path].git_blob&&r.bytes===a.files[r.path].bytes&&r.mode==="100644","Basis blob and mode "+r.path);
eq(a.absent_initializers,["exploration/__init__.py","exploration/recovered_second_frontier001/__init__.py","exploration/recovered_second_frontier001/root_shared_early0_001/__init__.py"],"No unbound ancestor Python initializer");
const g=parse(refs.geometry),p=parse(refs.fixture_plan),fresh=eval("("+refs.geometry_deriver+")")(u,git,makeSHA,refs.geometry_inputs);
eq(fresh.geometry,g,"Fresh independent geometry");eq(fresh.fixtures,p,"Fresh complete fixture plan");eq(g.frame,frame,"Geometry frame");eq(p.frame,frame,"Fixture frame");
ok(encode(g)===refs.geometry&&encode(p)===refs.fixture_plan,"Python-compatible prepared bytes");
ok(g.first_interfaces.length===230&&g.geometric_X7_interfaces===25990&&g.distinct_H6_children===229,"Literal complete pair geometry");
eq(g.child_roles,{o30:80,o30_3100:144,narrow90:2,shared9:2,family44:2},"First provider census");
eq(g.finite_route_instances,[],"No reachable finite routes");eq(g.finite_entries,{},"No reachable finite entries");
ok(g.shared9_acceptance_pending===false&&g.family44_acceptance_pending===false&&g.no_362_184_52_or_34_provider===true,"Accepted-only provider scope");
ok(p.ordinary_fixture_count===50&&p.rows.length===50&&p.fixture_batches.length===4&&p.fixed_OWIN_on_prefix===14&&p.DRAW_eligible===36,"Exact fullplay plan");
eq(p.scenario_counts,{ordinary:6,forced:10,OWIN:10,early_direct:4,early_endpoint32:4,early_endpoint34:4,early_equal:4,early_pending_forced:4,early_pending_OWIN:4},"Complete scenario census");
eq(p.fixture_batches.map(b=>[b.H5_move,b.ordinary_fixture_count]),[[44,20],[44,5],[84,20],[84,5]],"Bounded ordered batches");
for(const r of p.rows)ok(r.maximum_X_callbacks===58&&r.finite_entry_pin===null&&r.expected_finite_O_replies.length===0&&r.expected_finite_rank_path.length===0,"No finite fixture claim");
function apply(raw,edits){const a=raw.split("\n"),out=[];let at=0;for(const e of edits){const s=e.old_line-1;ok(Number.isInteger(s)&&s>=at,"Port order");eq(a.slice(s,s+e.old_lines.length),e.old_lines,"Exact old port lines");out.push(...a.slice(at,s),...e.new_lines);at=s+e.old_lines.length;}out.push(...a.slice(at));return out.join("\n");}
ok(port.format==="H5-44-84-PAIR-EXACT-PORT-V1"&&port.baseline_producer==="62cebf3cae8f7a9b425790961e859fffb86d3cff"&&port.baseline_source_status==="ACCEPTED_SEVEN_H5","Accepted port lineage");
pinCheck(refs.freeze,port.target_production_freeze,"Port production freeze");pinCheck(refs.baseline_authority,port.baseline_authority,"Baseline authority");
eq(Object.keys(port.changes).sort(),[...own,"workflow.yml"].sort(),"Port file domain");
const targets={...refs.production,"workflow.yml":refs.workflow};
for(const[n,item]of Object.entries(port.changes)){pinCheck(refs.baseline[n],item.baseline,"Baseline "+n);pinCheck(targets[n],item.target,"Port target "+n);ok(apply(refs.baseline[n],item.edits)===targets[n],"Exact literal port "+n);}
for(const role of["o30","o30_3100","narrow90","shared9"]){const item=port.dependency_format_ports[role];pinCheck(refs.baseline_metadata[role],item.baseline,"Prior dependency "+role);pinCheck(refs.dependencies[role],item.target,"New dependency "+role);ok(refs.baseline_metadata[role].split(item.literal_old).join(item.literal_new)===refs.dependencies[role],"Unchanged accepted premise "+role);}
pinCheck(refs.geometry_deriver,port.geometry_deriver_change.target,"New geometry deriver");pinCheck(refs.baseline_metadata["derive_geometry.js"],port.geometry_deriver_change.baseline,"Prior geometry deriver");ok(apply(refs.baseline_metadata["derive_geometry.js"],port.geometry_deriver_change.edits)===refs.geometry_deriver,"Exact deriver port");
pinCheck(refs.serializer,port.serializer,"Strict serializer");ok(encode({"2":0,"10":0})==='{"10":0,"2":0}\n',"Python lexical numeric-string ordering");
function functions(raw,indent){const lines=raw.split("\n"),out={};let name=null,start=0;for(let i=0;i<=lines.length;i++){const line=lines[i]||"",m=line.match(new RegExp("^"+" ".repeat(indent)+"def ([A-Za-z0-9_]+)\\(")),stop=i===lines.length||(name&&line.trim()&&line.length-line.trimStart().length<indent);if(m||stop){if(name)out[name]=lines.slice(start,i).join("\n").trimEnd();name=m?m[1]:null;start=i;}}return out;}
const oldSF=functions(refs.baseline["source.py"],4),newSF=functions(refs.production["source.py"],4),conserved=["__init__","_for_verifier","_public","_json_refs","_seal","_issue","_check_state","max_remaining","start","_child_result","_adopt","step","pin_check","completed_receipt","proof_inputs","close"];
eq(port.conserved_source_methods,conserved,"Sixteen unchanged source methods");eq(port.changed_source_methods,["_open","_child_value"],"Only two scoped source methods");
for(const n of conserved)ok(typeof oldSF[n]==="string"&&oldSF[n]===newSF[n],"Exact source method "+n);
ok(oldSF._open.split("H5-SHARED9-SEVEN").join("H5-44-84-PAIR").replace('report["runtime_H5_starts"]==7 and report["runtime_X6_interfaces"]==805','report["runtime_H5_starts"]==2 and report["runtime_X6_interfaces"]==230')===newSF._open,"Exact constructor scope port");
ok(oldSF._child_value.replace("child.family_value in d.SHARED_REACHED_VALUES","child.family_value in d.EARLY_REACHED_VALUES[role]")===newSF._child_value,"Exact role-specific family guard");
const oldVF=functions(refs.baseline["verify.py"],0),newVF=functions(refs.production["verify.py"],0),lifetime=["check_loaded","release_closed_family","reject_uncompleted_constructor","prepare_foreign_wait","main"];
eq(port.exact_lifetime_functions,lifetime,"Five lifetime units");for(const n of lifetime)ok(typeof oldVF[n]==="string"&&oldVF[n]===newVF[n],"Exact lifetime unit "+n);
const sc=refs.production["source.py"],vc=refs.production["verify.py"],cc=refs.production["common.py"],dc=refs.production["domains.py"],dl=refs.production["delivery.py"],dr=refs.production["driver.py"];
for(const s of['EARLY_REACHED_VALUES={"shared9":frozenset((84,)),"family44":frozenset((44,))}','EARLY_ROLES=("shared9","family44")','SELECTED=(44,84)'])ok(dc.includes(s),"Literal role-family scope");
for(const s of['assert result==b.expected_geometry(spec)','assert mutations==107','assert mutations==25','assert len(early)==4','assert len(finite)==0','assert len(draw_states)==5','other_role=next(r for r in d.EARLY_ROLES if r!=role)','other_child=next(row[2].child for row in early if row[0]==other_role and row[1]==projection)','("role",other_role),("child",other_child)','assert len(boundary)==528','len(completed.proof_inputs())==529','len(defaults)==530'])ok(vc.includes(s),"Verifier contract "+s);
const completedRoles='assert roles==sorted(("o30","o30_3100","narrow90","shared9","family44"))';ok(vc.split(completedRoles).length-1===2,"Both real completed constructors check all five roles");
const flags=cc.slice(cc.indexOf("COMPLETION_FLAGS="),cc.indexOf("\ndef encoded")).match(/"([A-Za-z0-9_]+)"/g).map(s=>JSON.parse(s));ok(flags.length===22&&new Set(flags).size===22,"Twenty-two completion flags");
for(const k of["sequential_closed_family_disposal_checked","failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"])ok(flags.includes(k),"Mandatory lifetime flag "+k);
for(const k of["failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"])ok(vc.includes('"'+k+'":True')&&dl.includes('"'+k+'":True'),"Default/export lifetime flag");
for(const role of early){const m='    if role=="'+role+'":',s=cc.indexOf(m),z=cc.indexOf("        return",s);ok(s>=0&&z>s,"Early receipt branch");const block=cc.slice(s,z),report=parse(refs.receipts[role]),scope=report.scope,mirror=report.mirrored;for(const match of block.matchAll(/(report|scope|mirror)\["([^"]+)"\]==(\d+)/g))ok(({report,scope,mirror})[match[1]][match[2]]===Number(match[3]),"Literal receipt count "+role+"/"+match[2]);}
const resource=a.resource_plan,phases=["geometry","runtime","fixtures000","fixtures001","fixtures002","fixtures003","guards","aggregate"];
eq(resource.phases,phases,"Eight complete phases");eq(resource.durable_limits,{max_files:64,max_file_bytes:4194304,max_raw_bytes:16777216,max_objects:64,max_gzip_bytes:4194304,max_stdout_bytes:8388608},"Unchanged bounded transport");
ok(resource.expected_text_exports===21&&resource.aggregate_RSS_admission_kib===245760&&resource.overall_seconds===7200&&resource.fixture_batches===4&&resource.ordinary_fixture_count===50&&resource.maximum_fixtures_per_batch===20&&resource.maximum_X_callbacks_per_fixture===58&&resource.part_bytes===1048576&&resource.native_or_child_certificate_replays===0,"Exact resource plan");
for(const phase of phases){const seconds=["runtime","guards"].includes(phase)?1200:600;ok(resource.internal_seconds[phase]===seconds&&resource.parent_watchdogs[phase]===seconds+30,"Phase watchdog");}
ok(cc.includes("assert value<=245760")&&dl.includes('0<performance["rss_kib"]<=245760')&&cc.includes("resource.getrusage(resource.RUSAGE_SELF).ru_maxrss"),"Unchanged peak RSS gates");
ok(dl.includes("assert len(PHASES)==8")&&dl.includes('assert len(OUTPUTS-{"failure.txt"})+1==21')&&dl.includes('TAG="H5_44_84_PAIR_DURABLE"')&&dr.includes("deadline=started+7200"),"Bounded driver and export");
const w=refs.workflow;ok(w.includes("AUTHORITY_SHA256: "+meta(refs.authority).sha256)&&w.includes(BASIS)&&w.includes("7380s python3")&&w.includes("timeout-minutes: 145"),"Pinned launcher");
ok(!w.includes("pull_request:")&&w.includes("branches: [research/five-cube-recovery-checkpoint]")&&w.includes("paths:\n")&&!w.includes("h5_shared9_seven_controller001"),"Fresh isolated push workflow");
eq(w.match(/uses: [^\n]+/g),refs.baseline["workflow.yml"].match(/uses: [^\n]+/g),"Unchanged pinned Actions");
const expectedPaths=[".github/workflows/h5_44_84_pair_controller001.yml",...["__init__.py","domains.py","common.py","source.py","verify.py","delivery.py","driver.py","authority.json","dependencies/**","preoutput/expected_geometry.json","preoutput/fixture_plan.json"].map(n=>P+"/"+n)];
eq([...w.matchAll(/^      - '([^']+)'$/gm)].map(m=>m[1]),expectedPaths,"Exact push path filter");
return{format:"H5-44-84-PAIR-PRODUCER-INPUT-AUDIT-V1",status:"PASS_BOUND_PRODUCER_INPUT_AUDIT",basis:BASIS,closure:{child_union:506,static:520,initial:521,receipt:528,explicit:529,default:530},premises:premiseMetadata,scope:{selected_X5:[44,84],first_interfaces:230,distinct_H6:229,geometric_next_interfaces:25990,first_roles:g.child_roles,next_roles:g.next_roles,fixtures:50,fixture_batches:4,fixed_OWIN:14,DRAW_eligible:36,early_projections:4,early_prefixes:24,finite_routes:0,finite_fixtures:0,mutation_rejections:107},phase_count:8,exports:21,source_methods_byte_unchanged:16,source_methods_scope_only:2,exact_lifetime_functions:5,exact_port_edit_groups:Object.values(port.changes).reduce((n,r)=>n+r.edits.length,0),first_interface_sha256:g.first_interface_sha256,second_interface_sha256:g.second_interface_sha256,rank_semantics:"actual_free_cells",outer_start:115,after_first_O6:113,aggregate_RSS_cap_kib:245760,python_compatible_recursive_serialization:true,child_validity_replayed:false,original_endpoint_access:false,source_or_native_or_Python_execution:false,source_completion_accepted:false,complete_local_H5_controller:false,whole_H5_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}
