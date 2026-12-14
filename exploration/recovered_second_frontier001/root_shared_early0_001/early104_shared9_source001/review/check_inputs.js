function auditShared9Inputs(u,git,deriveStatic,bindAuthority,deriveData,refs){
 const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),a=JSON.parse(refs.authority),ledger=JSON.parse(refs.production_port),wl=JSON.parse(refs.workflow_port);
 u.ok(Object.keys(refs.code).length===10&&Object.keys(ledger.files).length===10,"Ten executables");
 let groups=0,replacements=0;
 for(const [name,entry] of Object.entries(ledger.files)){
  let text=refs.baseline_code[name];u.ok(u.same(pin(text),entry.baseline),"Baseline "+name);
  for(const e of entry.edits){u.ok(text.split(e.before).length-1===e.count,"Port count "+e.label);text=text.split(e.before).join(e.after);groups++;replacements+=e.count;}
  u.ok(text===refs.code[name]&&u.same(pin(text),entry.proposed)&&u.same(pin(text),a.code[a.prefix+"/"+name]),"Proposed "+name);
 }
 u.ok(groups===101&&replacements===136,"Exact production port");
 let workflow=refs.baseline_workflow;u.ok(u.same(pin(workflow),wl.baseline),"Workflow baseline");
 for(const e of wl.edits){u.ok(workflow.split(e.before).length-1===e.count,"Workflow edit");workflow=workflow.split(e.before).join(e.after);}
 u.ok(workflow===refs.workflow&&u.same(pin(workflow),wl.proposed)&&wl.edits.length===17&&wl.edits.reduce((s,e)=>s+e.count,0)===33,"Workflow exact17/33");
 const bound=bindAuthority(u,git,deriveStatic,{baseline_authority:refs.baseline_authority,geometry:refs.geometry,candidates:refs.candidates,code:refs.code,existing:refs.existing,original_archive:refs.original_archive,rederivation_delivery:refs.rederivation_delivery});
 u.ok(bound===refs.authority,"Authority reconstruction");
 u.ok(workflow.includes(pin(refs.authority).sha256)&&workflow.includes(a.basis),"Workflow bound authority and basis");
 u.ok(workflow.includes('spec["public_batches"]==5 and spec["runtime_batches"]==9 and spec["complete_export_files"]==46'),"Launcher literal batch cross-check");
 u.ok(workflow.includes('spec["scope"]["family_values"]==[41,61,64,79,81,84,93,121,123]'),"Launcher family identities");
 const c=JSON.parse(refs.candidates);let origins=0;
 const common=refs.code["common.py"],counts=[188,195,157],names=["h7","virtual_x32","virtual_x34"];
 u.ok(common.includes('assert len(value["families"])==9 and isinstance(value["frames"],list) and len(value["frames"])==3')&&common.includes('item=value["frames"][f]'),"Python candidate loader requires list and integer indexing");
 u.ok(!common.includes('set(value["frames"])')&&!common.includes('value["frames"][str(f)]'),"No dict-shaped candidate loader");
 const shape=x=>Array.isArray(x.frames)&&x.frames.length===3&&x.frames.every((item,f)=>u.object(item)&&item.name===names[f]&&u.same(item.frame,a.scope.frames[f])&&Array.isArray(item.supports)&&item.supports.length===counts[f]&&Array.isArray(item.origins)&&item.origins.length===counts[f]);
 u.ok(shape(c),"Exact current candidate frame-list shape");
 const badShapes=[
  {...c,frames:Object.fromEntries(c.frames.map((v,i)=>[String(i),v]))},
  {...c,frames:c.frames.slice(0,2)},
  {...c,frames:c.frames.concat(c.frames[0])},
  {...c,frames:[c.frames[1],c.frames[0],c.frames[2]]},
  {...c,frames:c.frames.map((v,i)=>i? v:{...v,supports:v.supports.slice(1)})},
  {...c,frames:c.frames.map((v,i)=>i? v:{...v,origins:v.origins.slice(1)})}
 ];
 u.ok(badShapes.every(x=>!shape(x)),"Six malformed candidate frame shapes rejected");

 for(let f=0;f<3;f++){
  const item=c.frames[f],pool=JSON.parse(refs.original_pools[f]),p=pin(refs.original_pools[f]);
  u.ok(pool.candidate_only===true&&pool.complete_source===false,"Original candidate boundary");
  for(let i=0;i<item.supports.length;i++){
   const o=item.origins[i];u.ok(u.same(o.candidate_file,p)&&o.original_token===o.original_row_zero_based+1,"Exact row origin");
   u.ok(u.same(item.supports[i],pool.supports[o.original_row_zero_based]),"Unchanged original row value");origins++;
  }
 }
 u.ok(origins===540,"All original selected rows");
 const derived=deriveData(u,git,deriveStatic,{authority:refs.authority,candidates:refs.candidates,selection:refs.selection,geometry:refs.geometry,verify:refs.code["verify.py"],common:refs.code["common.py"]});
 u.ok(derived.expected===refs.expected,"All preoutput data and transcripts");
 const expected=JSON.parse(derived.expected),verify=refs.code["verify.py"],driver=refs.code["driver.py"],delivery=refs.code["delivery.py"];
 u.ok(verify.includes('with runtime.bounded_runtime(),authenticated_public_phase(family,pins):'),"Runtime enters before verifier cache");
 u.ok(verify.includes('release_closed_family(family)\n    for argument,expected')&&verify.includes('finally:release_closed_family(completed)'),"Sequential completed-family disposal");
 u.ok(verify.includes('assert stream is None or stream() is None')&&verify.includes('family.__dict__.clear();family._closed=True'),"Closed stream release");
 u.ok(verify.includes('assert len(checks)==33 and len(set(checks))==33')&&verify.includes('"mutations_rejected_before_public_access":15'),"Exact guard roster");
 u.ok(driver.split('for name in b.PHASES:').length-1===2&&driver.includes('name.startswith("runtime")'),"Exact driver phase plan");
 u.ok(delivery.includes('set(paths)==expected and len(paths)==len(OUTPUTS)==46')&&delivery.includes('set(manifest["files"])==expected_paths and len(expected_paths)==len(OUTPUTS)==46'),"Both export and restore complete rosters");
 u.ok(delivery.includes('"max_files":64')&&delivery.includes('"max_objects":64')&&delivery.includes('"max_raw_bytes":16<<20'),"Bounded transport");
 u.ok(driver.includes('deadline=started+5400')&&refs.code["common.py"].includes('size<=245760'),"Bounded process and RSS");
 const stale=/EARLIER_PARENT94|EARLIER-PARENT94|d\.X6\b|d\.XY_X6\b|d\.COUNTER_X\b|==330\b|==5232\b|==5280\b|==6068\b|len\(paths\)==22\b/;
 for(const [name,text] of Object.entries(refs.code))u.ok(!stale.test(text),"No stale parent-only literal "+name);
 return u.encoded({format:"EARLY104-SHARED9-INPUT-AUDIT-V1",authority:pin(refs.authority),basis:a.basis,
  production_groups:groups,production_replacements:replacements,workflow_groups:17,workflow_replacements:33,
  exact_inherited_files:Object.keys(refs.existing).length,static_inputs:32,expected_closures:a.expected_closures,
  candidate_rows:origins,actual_roots:18,canonical_families:9,shared_bindings:2862,family_bindings:2970,
  original_values_unchanged:true,candidate_frame_container:"list",candidate_frame_integer_indexing:true,candidate_frame_rows:counts,malformed_candidate_shapes_rejected:6,geometry_and_data_rederived:true,prepared_data:expected.data,
  public_batches:expected.public_batches.map(r=>({batch:r.batch_id,rows:r.fresh_rows,bindings:r.selected_bindings})),
  family_runtime:expected.runtime_batches.map(r=>({value:r.family.family_value,cases:r.initial_counter_cases,pure_fixtures:r.pure_fixture_domains.length,pure_steps:r.pure_fixture_steps,pending:r.pending_counter_callbacks})),
  phases:18,exports:46,guards:33,prepublic_mutations:15,ordinary_fixture_count_per_orientation:999,
  exact_export_restore_default_rosters:true,exact_family_tags_and_cross_family_guard:true,
  proposed_limits:{public_and_guard_seconds:600,runtime_seconds:1800,driver_seconds:5400,rss_kib:245760},
  original_endpoint_reads:0,refs_mutated:false,Python_or_native_executed:false,source_accepted:false});
}