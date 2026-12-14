function auditH53090Pair002(u,git,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),parse=u.parse,encoded=eval("("+refs.serializer+")");
const meta=raw=>u.rawMeta(u.bytes(raw)),pinCheck=(raw,p,m)=>{u.checked(u.bytes(raw),p);if(p.git_blob)ok(git.gitBlob(raw)===p.git_blob,"Git "+m);};
const freeze=parse(refs.freeze),a=parse(refs.authority),port=parse(refs.port),basis=parse(refs.basis_check);
ok(freeze.format==="H5-30-90-PAIR2-PRODUCTION-FREEZE-V1"&&a.format==="H5-30-90-PAIR2-AUTHORITY-V1","formats");
pinCheck(refs.authority,freeze.authority,"authority");pinCheck(refs.workflow,freeze.workflow,"workflow");
ok(a.prefix===freeze.prefix&&a.basis===freeze.basis&&a.basis===basis.basis,"basis identity");
ok(a.bound_completed_children===true&&a.all_logical_inputs_present_before_execution===true,"completed premises");
ok(a.whole_H5_router_complete===false&&a.ordinary_opening_complete===false&&a.concrete_Lean_instance===false,"honest scope");
eq(a.frame,{base_x:[0,1,60,120],before_o4:[4,31,33,62],selected_X5:[30,90],selected_O5:[90,30],selected_H5_roots:2,legal_X6_interfaces:230,local_H5_only:true,rank_semantics:"actual_free_cells",max_start_remaining:115,retimed_provider_starts:228,exceptional_provider_starts:2,retimed_actual_O6:91,exceptional_actual_O6:20},"literal frame");
eq(a.expected_child_boundary_counts,{o30:337,narrow90:37,exceptional3:43,exceptional4:43},"four boundaries");
eq(a.expected_input_counts,{static:412,initial:413,receipt:434,explicit:435,default:436},"closure counts");
const roles=["exceptional3","exceptional4","narrow90","o30"];eq(Object.keys(a.providers).sort(),roles,"provider roles");
const union={},known={};
for(const role of roles){
 const dep=parse(refs.dependencies[role]),child=parse(refs.receipts[role]),ca=parse(refs.child_authorities[role]),item=a.providers[role];
 pinCheck(refs.dependencies[role],item.dependency,"dependency "+role);eq(u.pin(item.dependency),u.pin(a.files[item.dependency.path]),"static dependency pin");pinCheck(refs.receipts[role],dep.receipt,"receipt "+role);
 pinCheck(refs.child_authorities[role],dep.authority,"child authority "+role);
 eq(Object.keys(dep).sort(),["accepted_completed_source","authority","default_descriptor","format","module","prefix","proof_inputs","receipt","role"],"dependency fields");
 ok(dep.format==="H5-30-90-PAIR2-COMPLETED-H6-PREMISE-V1"&&dep.role===role&&dep.prefix===item.prefix&&dep.module===item.module&&dep.module==="source","dependency identity");
 ok(dep.accepted_completed_source===true&&child.complete_local_H6_controller===true,"accepted child");
 const formats={o30:"O30-H6-2552-COMPLETE-V1",narrow90:"NARROW90-ORDINARY-H6-COMPLETE-V1",exceptional3:"EXCEPTIONAL-H5-ADAPTIVE3-COMPLETE-V1",exceptional4:"EXCEPTIONAL-H5-ADAPTIVE4-COMPLETE-V1"};ok(child.format===formats[role],"child receipt format");
 for(const key of ["whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance"])ok(child[key]===false,"child scope "+key);
 const expected={...child.proof_inputs,[dep.receipt.path]:u.pin(dep.receipt)};
 if(role==="narrow90")ok(dep.default_descriptor===null,"narrow local completion");
 else{const raw=refs.defaults[role],d=parse(raw);pinCheck(raw,dep.default_descriptor,"default "+role);
   const formats={o30:"O30-H6-2552-DEFAULT-V1",exceptional3:"EXCEPTIONAL-H5-ADAPTIVE3-DEFAULT-V1",exceptional4:"EXCEPTIONAL-H5-ADAPTIVE4-DEFAULT-V1"};ok(d.format===formats[role],"child default format");
   eq(d.authority,u.pin(dep.authority),"default authority");eq(d.verified,u.pin(dep.receipt),"default receipt");
   ok(dep.receipt.path===d.root+"/verified.json"&&dep.default_descriptor.path===item.prefix+"/complete.json","default paths");
   expected[dep.default_descriptor.path]=u.pin(dep.default_descriptor);
 }
 eq(dep.proof_inputs,expected,"full default closure "+role);
 ok(Object.keys(expected).length===a.expected_child_boundary_counts[role],"boundary size "+role);
 for(const[path,pin]of Object.entries(expected)){if(union[path])eq(union[path],u.pin(pin),"union conflict");union[path]=u.pin(pin);}
 for(const[path,pin]of Object.entries(item.code)){eq(u.pin(pin),expected[path],"provider code closure");eq(a.files[path],pin,"authority provider code");eq(u.pin(ca.code[path]),u.pin(pin),"provider child code");}
 known[dep.authority.path]=dep.authority.git_blob;known[dep.receipt.path]=dep.receipt.git_blob;
 if(dep.default_descriptor)known[dep.default_descriptor.path]=dep.default_descriptor.git_blob;
 if(role==="o30"){ok(child.runtime_H6_starts===2552&&child.runtime_X7_interfaces===288376&&child.max_start_remaining===3,"O30 premise domain");}
 if(role==="narrow90"){ok(child.runtime_H6_starts===114&&child.runtime_X7_interfaces===12882&&child.direct_interfaces===12880&&child.finite_interfaces===2&&child.finite_callbacks_checked===222&&child.max_start_remaining===2,"narrow premise domain");}
 if(role.startsWith("exceptional")){
  const fourth=role==="exceptional4";ok(child.runtime_H6_starts===(fourth?1:3)&&child.runtime_H7_interfaces===(fourth?113:339)&&child.max_start_remaining===113&&child.rank_semantics==="actual_free_cells","exceptional premise");
  const root=child.scope.roots[0];eq(root.x6,fourth?[0,1,60,90,91,120]:[0,1,30,60,91,120],"selected literal book");
  eq(root.before_o5,fourth?[4,30,31,33,62]:[4,31,33,62,90],"selected O5");
  ok(root.reply_O6===20,"exceptional reply");
  for(const k of ["failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"])ok(child[k]===true,"child lifetime");
  if(fourth)ok(child.runtime_counter_H8_interfaces===111&&child.statistics.counter_immediate_OWIN===110&&child.statistics.forced_pure_handoffs===1,"fourth accepted counter");
 }
}
ok(Object.keys(union).length===399,"exact child union");eq(Object.keys(union).sort(),a.existing_files,"existing basis partition");
const own=["__init__.py","domains.py","common.py","source.py","verify.py","driver.py","delivery.py"];
eq(Object.keys(a.code).sort(),own.map(n=>a.prefix+"/"+n).sort(),"seven own code files");
const required=new Set(Object.keys(union));
for(const name of own){const path=a.prefix+"/"+name;pinCheck(refs.production[name],a.code[path],"own "+name);eq(a.code[path],a.files[path],"own authority pin");required.add(path);}
for(const role of roles)required.add(a.providers[role].dependency.path);
pinCheck(refs.geometry,a.expected_geometry,"geometry");pinCheck(refs.fixture_plan,a.expected_fixture_plan,"fixtures");
eq(u.pin(a.expected_geometry),u.pin(a.files[a.expected_geometry.path]),"static geometry pin");eq(u.pin(a.expected_fixture_plan),u.pin(a.files[a.expected_fixture_plan.path]),"static fixture pin");
required.add(a.expected_geometry.path);required.add(a.expected_fixture_plan.path);
eq([...required].sort(),Object.keys(a.files).sort(),"exact static closure");ok(required.size===412,"static");
eq([...required].filter(p=>!union[p]).sort(),a.new_files,"13 new paths");ok(a.new_files.length===13,"new path count");
for(const[path,pin]of Object.entries(union))eq(pin,u.pin(a.files[path]),"static child metadata");
ok(basis.existing_count===399&&basis.all_Git_blob_identities_match===true&&basis.original_endpoint_reads===0,"basis check");
eq(basis.rows.map(r=>r.path).sort(),a.existing_files,"basis check exact domain");
for(const r of basis.rows)ok(r.git_blob===(a.files[r.path].git_blob||known[r.path]),"basis immutable file "+r.path);
const g=parse(refs.geometry),p=parse(refs.fixture_plan);
const fresh=eval("("+refs.geometry_deriver+")")(u,git,refs.geometry_inputs);
eq(fresh.geometry,g,"fresh independent geometry");eq(fresh.fixture_plan,p,"fresh complete fixture plan");
eq(g.frame,a.frame,"geometry frame");eq(p.frame,a.frame,"fixture frame");
ok(g.first_interfaces.length===230&&g.geometric_X7_interfaces===25990&&g.distinct_H6_children===230,"full pair scope");
ok(p.ordinary_fixture_count===351&&p.fixture_batches.length===18&&p.rows.length===351,"fixture bounds");
eq(p.scenario_counts,{first_branch:230,finite_lowest:4,finite_highest:4,finite_OWIN:2,exceptional_forced:1,exceptional_OWIN:110},"fixture cases");
function apply(raw,edits){
 const a=raw.split("\n"),out=[];let at=0;
 for(const e of edits){const start=e.old_line-1;ok(Number.isInteger(start)&&start>=at,"port order");
  eq(a.slice(start,start+e.old_lines.length),e.old_lines,"port old literal");
  out.push(...a.slice(at,start),...e.new_lines);at=start+e.old_lines.length;}
 out.push(...a.slice(at));return out.join("\n");
}
ok(port.format==="H5-30-90-PAIR2-EXACT-PORT-V1"&&port.baseline_producer==="9f187ecefc8c9d7e7ce1f7cdc4ea257a56ab4cae","port lineage");
pinCheck(refs.freeze,port.target_production_freeze,"exact port freeze");
const targets={...refs.production,"workflow.yml":refs.workflow};
for(const[name,item]of Object.entries(port.changes)){
 pinCheck(refs.baseline[name],item.baseline,"baseline "+name);pinCheck(targets[name],item.target,"port target "+name);
 ok(apply(refs.baseline[name],item.edits)===targets[name],"literal port "+name);
}
eq(Object.keys(port.changes).sort(),[...own,"workflow.yml"].sort(),"exact port domain");
ok(port.baseline_source_status==="FAILED_GEOMETRY_NO_ACCEPTANCE","Prior gate remains failed");
const normal=raw=>raw.split("h5_30_90_pair_controller001").join("h5_30_90_pair_controller002")
 .split("h5-30-90-pair-controller001").join("h5-30-90-pair-controller002")
 .split("H5-30-90-PAIR-").join("H5-30-90-PAIR2-").split("H53090P").join("H53090P2")
 .split("_h5_30_90_pair_completed_").join("_h5_30_90_pair2_completed_");
for(const name of own)eq(normal(refs.baseline[name]),refs.production[name],"Python namespace-only port "+name);
const oldAuthority=parse(refs.baseline_authority);
pinCheck(refs.baseline_authority,port.baseline_authority,"Pair001 authority");
eq(a.basis,oldAuthority.basis,"Same immutable dependency basis");
eq(a.resource_plan,oldAuthority.resource_plan,"All resource/public/phase gates unchanged");
eq(a.expected_input_counts,oldAuthority.expected_input_counts,"All closures unchanged");
eq(a.expected_child_boundary_counts,oldAuthority.expected_child_boundary_counts,"All child boundaries unchanged");
eq(a.existing_files,oldAuthority.existing_files,"Same399 child input paths");
for(const path of a.existing_files)eq(a.files[path],oldAuthority.files[path],"Same child input pin "+path);
const metaTargets={"preoutput/expected_geometry.json":refs.geometry,"preoutput/fixture_plan.json":refs.fixture_plan};
for(const role of roles)metaTargets["dependencies/"+role+".json"]=refs.dependencies[role];
eq(Object.keys(port.metadata_changes).sort(),Object.keys(metaTargets).sort(),"Six metadata ports");
for(const[name,item]of Object.entries(port.metadata_changes)){
 pinCheck(refs.baseline_metadata[name],item.baseline,"Metadata baseline "+name);pinCheck(metaTargets[name],item.target,"Metadata target "+name);
 let raw=refs.baseline_metadata[name];
 for(const e of item.literal_edits){eq(raw.split(e.before).length-1,e.occurrences,"Metadata edit multiplicity "+name);raw=raw.split(e.before).join(e.after);}
 eq(raw,metaTargets[name],"Exact metadata port "+name);
}
const dc=port.geometry_deriver_change;
pinCheck(refs.baseline_metadata["preoutput/derive_geometry.js"],dc.baseline,"Baseline deriver");
pinCheck(refs.geometry_deriver,dc.target,"Corrected deriver");
eq(apply(refs.baseline_metadata["preoutput/derive_geometry.js"],dc.edits),refs.geometry_deriver,"Exact deriver correction port");
pinCheck(refs.serializer,port.serializer,"Exact serializer");
eq(encoded({"2":0,"10":0}),'{"10":0,"2":0}\n',"Python lexical numeric-string order");
for(const k of ["narrow_late","nested_policies"])eq(encoded(parse(refs.geometry_inputs[k])),refs.geometry_inputs[k],"Accepted whole-file canonical bytes "+k);
const corrected={bytes:6534,sha256:"23de743cd8b81715483a0cf35e1ee000dd241a07c5164c715de185ad226afad1"};
eq(meta(encoded(parse(refs.geometry_inputs.narrow_late).entries["14"])),corrected,"Independent corrected narrow row pin");
eq(port.corrected_row_pin,corrected,"Port correction identity");
eq(g.finite_entries["narrow90/14"].entry_pin,corrected,"Fresh geometry corrected row");
const finiteRows=p.rows.filter(row=>row.finite_entry_pin&&row.role==="narrow90");
eq(finiteRows.map(row=>row.id),[4,5,7,8],"Exactly four affected fixture references");
for(const row of finiteRows)eq(row.finite_entry_pin,corrected,"Correct finite fixture row hash");
eq(port.changed_fixture_ids,[4,5,7,8],"Exact correction fixture IDs");
ok(refs.production["verify.py"].includes("    assert result==b.expected_geometry(spec)"),"Original strict Python equality retained");

function functions(raw,indent){
 const lines=raw.split("\n"),result={};let name=null,start=0;
 for(let i=0;i<=lines.length;i++){
  const line=lines[i]||"",m=line.match(new RegExp("^"+" ".repeat(indent)+"def ([A-Za-z0-9_]+)\\("));
  const stop=i===lines.length||(name&&line.trim()&&line.length-line.trimStart().length<indent);
  if(m||stop){if(name)result[name]=lines.slice(start,i).join("\n").trimEnd();name=m?m[1]:null;start=i;}
 }
 return result;
}
const lifetime=["check_loaded","release_closed_family","reject_uncompleted_constructor","prepare_foreign_wait","main"];
const oldVF=functions(refs.baseline["verify.py"],0),newVF=functions(refs.production["verify.py"],0);
for(const name of lifetime)ok(oldVF[name]===newVF[name]&&typeof oldVF[name]==="string","exact lifetime "+name);
const conserved=["_public","_json_refs","_seal","_issue","_check_state","max_remaining","_child_result","_adopt","pin_check","completed_receipt","proof_inputs","close"];
const oldSF=functions(refs.baseline["source.py"],4),newSF=functions(refs.production["source.py"],4);
for(const name of conserved)ok(oldSF[name]===newSF[name]&&typeof oldSF[name]==="string","source preserved "+name);
const sc=refs.production["source.py"],vc=refs.production["verify.py"],cc=refs.production["common.py"];
for(const t of ["provider_reply,child=provider.start(xx)","provider_reply==canonical","canonical in o and actual==91","child.o==d.CANONICAL_BEFORE|{canonical}==o|{actual}","q=actual","result.child is child","state.remaining==len(d.BOARD-x-o)>0","An X win precedes every O reply"])ok(sc.includes(t),"retiming source guard "+t);
ok(!sc.includes("family_value")&&!sc.includes("d.AFTER")&&!sc.includes("d.O5"),"retired shared assumptions");
for(const t of ["mutations==60","retiming_rejections==6","len(finite)==6","len(draw_states)==4","child.policy is forced_future","synthetic_full_pass_rank","early_state_projections_checked"])ok(vc.includes(t),"pair runtime guard "+t);
const cap=(cc.match(/245760/g)||[]).length+(refs.production["delivery.py"].match(/245760/g)||[]).length;
ok(cap===2&&cc.includes("resource.getrusage(resource.RUSAGE_SELF).ru_maxrss"),"unchanged peak RSS gates");
ok(a.resource_plan.aggregate_RSS_admission_kib===245760&&a.resource_plan.overall_seconds===7200&&a.resource_plan.expected_text_exports===49,"resource authority");
ok(a.resource_plan.fixture_batches===18&&a.resource_plan.ordinary_fixture_count===351&&a.resource_plan.maximum_fixtures_per_batch===20&&a.resource_plan.maximum_X_callbacks_per_fixture===58&&a.resource_plan.part_bytes===1048576&&a.resource_plan.native_or_child_certificate_replays===0&&a.resource_plan.verifier_public_cache_used===false&&a.resource_plan.public_lookup==="strict authenticated union on every valid callback","resource/public scope");
for(const p of a.resource_plan.phases){ok(a.resource_plan.internal_seconds[p]===(p==="runtime"||p==="guards"?1200:600)&&a.resource_plan.parent_watchdogs[p]===(p==="runtime"||p==="guards"?1230:630),"phase time budget");}
eq(a.absent_initializers,["exploration/__init__.py","exploration/recovered_second_frontier001/__init__.py","exploration/recovered_second_frontier001/root_shared_early0_001/__init__.py"],"private import ancestors");
eq(a.resource_plan.durable_limits,{max_file_bytes:4194304,max_files:64,max_gzip_bytes:4194304,max_objects:64,max_raw_bytes:16777216,max_stdout_bytes:8388608},"transport limits");
eq(a.resource_plan.phases,["geometry","runtime",...Array.from({length:18},(_,i)=>"fixtures"+String(i).padStart(3,"0")),"guards","aggregate"],"22 phases");
const paths=[...refs.workflow.matchAll(/^      - '([^']+)'$/gm)].map(m=>m[1]);
eq(paths.slice().sort(),[freeze.workflow.path,...a.new_files,a.prefix+"/authority.json"].sort(),"15 exact workflow trigger paths");
ok(paths.length===15&&paths.every(p=>!p.includes("*")),"narrow trigger");
eq(freeze.files.map(p=>p.path).sort(),paths.slice().sort(),"exact production freeze path set");
for(const p of freeze.files){const name=p.path.slice(a.prefix.length+1);let raw;
 if(p.path===freeze.workflow.path)raw=refs.workflow;else if(name==="authority.json")raw=refs.authority;else if(Object.hasOwn(refs.production,name))raw=refs.production[name];else if(name==="preoutput/expected_geometry.json")raw=refs.geometry;else if(name==="preoutput/fixture_plan.json")raw=refs.fixture_plan;else raw=refs.dependencies[name.slice(13,-5)];pinCheck(raw,p,"freeze file "+name);}
ok(refs.workflow.includes("AUTHORITY_SHA256: "+meta(refs.authority).sha256)&&refs.workflow.includes(a.basis),"workflow authority and basis");
ok(refs.workflow.includes('persist-credentials: false')&&refs.workflow.includes("contents: read")&&refs.workflow.includes("cancel-in-progress: false"),"workflow execution contract");
ok(refs.production["driver.py"].includes("all_managed_children_stopped_before_export")&&refs.production["driver.py"].includes("termination_preflight()"),"stopped exports");
return {format:"H5-30-90-PAIR2-INPUT-AUDIT-V1",passed:true,basis:a.basis,authority_git:git.gitBlob(refs.authority),workflow_git:git.gitBlob(refs.workflow),completed_child_inputs:399,static:412,initial:413,receipt:434,explicit:435,default:436,first_interfaces:230,geometric_X7_interfaces:25990,retimed_starts:228,exceptional_starts:2,ordinary_fullplay_fixtures:351,fixture_batches:18,finite_routes:4,finite_prefixes:10,finite_unique_nodes:3,finite_unique_callbacks:331,finite_path_callbacks_with_multiplicity:662,fourth_counter_prefixes:111,mutation_rejection_contract:60,retiming_negative_contract:6,full_DRAW_positive_contract:true,source_methods_preserved:conserved,lifetime_units_preserved:lifetime,workflow_paths:15,phase_count:22,complete_exports:49,resource_cap_kib:245760,child_validity_inherited:true,child_certificates_replayed:false,exact_port_replayed:true,geometry_reproduced:true,all_seven_Python_files_namespace_only:true,strict_ASCII_row_serialization:true,corrected_finite_fixture_ids:[4,5,7,8],prior_gate_remains_failed:true,source_execution_claimed:false,ordinary_source_accepted:false,original_endpoint_reads:0};
}