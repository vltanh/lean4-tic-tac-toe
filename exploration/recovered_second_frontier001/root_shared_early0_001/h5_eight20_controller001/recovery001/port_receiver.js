function portH5EightReceiver(u,baseline,config){
 const edits=[],out={};const replace=(file,before,after,count)=>{let s=out[file],n=s.split(before).length-1;u.ok(n>0&&(count===undefined||n===count),"Port context "+file+" "+before.slice(0,100));out[file]=s.split(before).join(after);edits.push({file,before,after,replacements:n});};
 for(const file of ["check_receipts.js","check_manifest.js","decode_log.js","stream_files.js"]){out[file]=baseline[file];for(const[a,b]of [["H5Shared9Seven","H5Eight20"],["h5_shared9_seven_controller001","h5_eight20_controller001"],["H5-SHARED9-SEVEN","H5-EIGHT20"],["H5_SHARED9_SEVEN_DURABLE","H5_EIGHT20_DURABLE"]])if(out[file].includes(a))replace(file,a,b);}
 const file="check_receipts.js",geo=config.geometry,plan=config.fixtures,roles=["o30","o30_3100","o30_362","o30_184","o30_52","o30_34","o30_20","narrow90","shared9"],counts={o30:337,o30_3100:391,o30_362:402,o30_184:451,o30_52:475,o30_34:500,o30_20:552,narrow90:37,shared9:55},roots={o30:2552,o30_3100:3100,o30_362:362,o30_184:184,o30_52:52,o30_34:34,o30_20:20};
 const lit=x=>JSON.stringify(x),line=(needle,after)=>{const lines=out[file].split("\n").filter(l=>l.includes(needle));u.ok(lines.length===1,"Unique line "+needle);replace(file,lines[0],after,1);};
 replace(file,'{"bytes":318196,"sha256":"e9f85a3019f8853157c652e1567ccf846675691633abcf703df7ab7505082e48"}',lit(config.authority),1);
 replace("check_manifest.js",'{"bytes":318196,"sha256":"e9f85a3019f8853157c652e1567ccf846675691633abcf703df7ab7505082e48"}',lit(config.authority),1);
 replace(file,'{"bytes":49666,"sha256":"e26da72e56ac6d998f3f176335938e5f29a482b5981ec535e00601163f77dcf1"}',lit(config.geometry_pin),1);
 replace(file,'{"bytes":109498,"sha256":"c79c3dccb6c190095fc6240cb18ab3347f287a841348d71bb97d29d3ee021930"}',lit(config.fixtures_pin),1);
 for(const[a,b]of [["805","920"],["90965","103960"],["784","892"],["213","392"],["541","815"],["555","833"],["556","834"],["575","859"],["576","860"],["577","861"],["324","102"],["110","109"]]){
  const hits=[...out[file].matchAll(new RegExp("(?<![A-Za-z0-9_])"+a+"(?![A-Za-z0-9_])","g"))];u.ok(hits.length>0,"Count "+a);
  const before=out[file];out[file]=before.replace(new RegExp("(?<![A-Za-z0-9_])"+a+"(?![A-Za-z0-9_])","g"),b);edits.push({file,kind:"numeric_tokens",before:a,after:b,replacements:hits.length});
 }
 line("const ROLES=","const ROLES="+lit(roles)+",COUNTS="+lit(counts)+";");
 line("const CHILD_RANKS=","const CHILD_RANKS="+lit(geo.child_rank_semantics)+",CHILD_MAX="+lit(geo.child_max_remaining)+";");
 line("const frame=","const frame="+lit(geo.frame)+";");
 replace(file,"64945dcfeb2047050fd0f74fcb1367d5766d9b1c","52134801c5489c50465baa23a358adedf9f5581e",1);
 line("const dependencies=","const dependencies={},childReceipts={},boundaries={},childPrefixes="+lit(config.child_prefixes)+";");
 replace(file,"Five exact providers","Nine exact providers",1);
 replace(file,"{o30:[2552,288376],o30_3100:[3100,350300],o30_362:[362,40906]}",lit(Object.fromEntries(Object.entries(roots).map(([r,n])=>[r,[n,113*n]]))),1);
 replace(file,"{o30:2552,o30_3100:3100,o30_362:362}",lit(roots),1);
 replace(file,"geo.H5_starts===7","geo.H5_starts===8",1);
 line("const ROLE_COUNTS=","const ROLE_COUNTS="+lit(geo.child_roles)+",NEXT_ROLES="+lit(geo.next_roles)+";");
 const batchNames=plan.fixture_batches.map(b=>b.phase),phases=["geometry","runtime",...batchNames,"guards","aggregate"],results=["geometry.json","runtime.json",...batchNames.map(n=>n+".json"),"guards.json"];
 line("const SELECTED=","const SELECTED="+lit(geo.frame.selected_X5)+",BATCH_MOVES="+lit(plan.fixture_batches.map(b=>b.H5_move))+",PHASES="+lit(phases)+",RESULTS="+lit(results)+";");
 const perRoot=Object.fromEntries(geo.frame.selected_X5.map(v=>[v,[...new Set(geo.first_interfaces.filter(r=>r[0]===v).map(r=>r[3]))].sort()]));
 line("for(const selected of SELECTED)","const ROOT_ROLES="+lit(perRoot)+";\nfor(const selected of SELECTED)eq([...new Set(geo.first_interfaces.filter(row=>row[0]===selected).map(row=>row[3]))].sort(),ROOT_ROLES[selected],\"Exact per-root constructor role set\");\nok(geo.H620_receipt_required===true&&geo.completed_child_receipts_required===true&&geo.child_source_validity_replayed===false,\"Accepted H620 premise remains explicit\");eq(geo.finite_entries,{},\"No reachable finite entry\");eq(geo.finite_route_instances,[],\"No reachable finite route\");");
 line("ok(plan.ordinary_fixture_count","ok(plan.ordinary_fixture_count===392&&Array.isArray(plan.rows)&&plan.rows.length===392&&plan.fixed_OWIN_on_prefix===166&&plan.DRAW_eligible===226&&plan.finite_fixture_count===0&&plan.shared_family_fixture_count===12&&plan.ordinary_fixed_role_fixture_count===380&&plan.reachable_finite_policy_fixture_claimed===true&&plan.pure_certificates_replayed===false,\"Exactly392 ordinary fixtures,12 shared prefixes and zero finite routes\");");
 line("eq(plan.scenario_counts","eq(plan.scenario_counts,"+lit(plan.scenario_counts)+",\"Exact scenario coverage\");");
 line("eq(plan.fixture_batches.map","eq(plan.fixture_batches.map(b=>[b.number,b.H5_move,b.phase,b.ordinary_fixture_count,b.fixed_OWIN]),"+lit(plan.fixture_batches.map(b=>[b.number,b.H5_move,b.phase,b.ordinary_fixture_count,b.fixed_OWIN]))+",\"Twenty-two fixed batches no larger than20\");");
 line("eq(a.resource_plan","eq(a.resource_plan,"+lit(config.resources)+",\"Exact producer resource/cache contract\");");
 for(const[a,b]of [
  ['names.length===45,"Exactly45 complete outputs"','names.length===57,"Exactly57 complete outputs"'],
  ['"All45 original files"','"All57 original files"'],['"All45 raw UTF8 captures"','"All57 raw UTF8 captures"'],
  ["Array.from({length:16}","Array.from({length:22}"],["for(let j=0;j<16;j++)","for(let j=0;j<22;j++)"],
  ["runtime_H5_starts:7","runtime_H5_starts:8"],['["finite26","finite22"]','["finite26","finite22","finite4"]'],
  ['["primary","primary002","primary004","alternate"]','["primary","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010","alternate"]'],
  ["sharedProjections.size===14","sharedProjections.size===2"],['"All14 Shared9 family projections"','"Both Shared9 family79 projections"'],
  ["finitePlays.length===28","finitePlays.length===0"],['"All28 finite fixture records"','"Zero finite fixture records"'],
  ["finiteRoutes.size===12","finiteRoutes.size===0"],['"Twelve finite route instances"','"Zero finite route instances"'],
  ["[240463,246791,246903,246904]","[]"],['"Four exact finite child indices"','"No finite child indices"'],
  ["early_state_projections_checked:14","early_state_projections_checked:2"],
  ["finite_payload_states_checked:16","finite_payload_states_checked:0"],
  ["premature_DRAW_projections_checked:15","premature_DRAW_projections_checked:3"],
  ['"Exact324 pre-public mutations,14 projections and ordinary guards"','"Exact102 pre-public mutations,2 projections and ordinary guards"'],
  ['"Twenty successful isolated phases"','"Twenty-six successful isolated phases"'],
  ["fixture_batches:16","fixture_batches:22"],["finite_fixture_count:28","finite_fixture_count:0"],
  ["finite_route_instances:12","finite_route_instances:0"],["t.manifest.value.raw_file_count,45","t.manifest.value.raw_file_count,57"],
  ["H5_roots:7","H5_roots:8"],["forced_counter_fixture_count:39","forced_counter_fixture_count:164"],
  ["actual_OWIN_counter_fixture_count:39","actual_OWIN_counter_fixture_count:164"],
  ["shared_family_fixture_count:84","shared_family_fixture_count:12"],["shared_family_projections:14","shared_family_projections:2"],
  ["actual_OWIN_finite_fixture_count:4","actual_OWIN_finite_fixture_count:0"],["original_files:45","original_files:57"],["managed_phases:20","managed_phases:26"],
  ['"Exact seven H5 roots and actual outer rank"','"Exact eight H5 roots and actual outer rank"'],
  ['"including41 and81"','"including family79"']
 ])if(out[file].includes(a))replace(file,a,b);
 line("eq(roles,","eq(roles,"+lit(Object.fromEntries(roles.map(r=>[r,plan.rows.filter(p=>p.role===r).length])))+",\"All eight roots and reached child role pairs exercised\");eq(scenarios,plan.scenario_counts,\"Every planned scenario accounted\");");
 const manifest="check_manifest.js",oldAllowed=out[manifest].split("\n").find(l=>l.startsWith("const allowed="));u.ok(oldAllowed,"Manifest allowlist");
 const allowed=[...results,"verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json","failure.txt",...phases.map(n=>n+".log")];
 replace(manifest,oldAllowed,"const allowed=new Set("+lit(allowed)+"),files={},references={},missingFiles=[];let total=0;",1);
 for(const [a,b]of [["Frozen213-fixture plan","Frozen392-fixture plan"],["Exact805 actual runtime handoffs","Exact920 actual runtime handoffs"],["213 complete ordinary fixtures","392 complete ordinary fixtures"],["Exact finite26/22 fixture scope","Exact finite26/22/4 fixture scope"],["All12 exact finite26/22 routes including both H5 orders","Exact empty finite route census"],["Exact canonical/XY family tag including41 and81","Exact canonical/XY family79 tag"]])if(out[file].includes(a))replace(file,a,b);
 for(const [f,raw]of Object.entries(out))u.ok(typeof eval("("+raw+")")==="function","Port syntax "+f);
 return{files:out,edits};
}
