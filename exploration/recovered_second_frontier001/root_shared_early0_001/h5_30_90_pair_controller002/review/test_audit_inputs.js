function testH53090Pair002Audit(u,git,audit,refs,only){
"use strict";
if(only===undefined)only=null;
const encoded=eval("("+refs.serializer+")");
const clone=r=>({...r,production:{...r.production},dependencies:{...r.dependencies},defaults:{...r.defaults}});
const pin=(raw,path)=>({...path?{path}:{},...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)});
function rebind(r,a){
 const before=u.parse(r.freeze),oldAuthority=before.authority.sha256;
 const names=Object.keys(r.production),P=a.prefix;
 for(const n of names){const path=P+"/"+n,p=pin(r.production[n],path);a.code[path]={bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob};a.files[path]=a.code[path];}
 for(const field of ["expected_geometry","expected_fixture_plan"]){
  const raw=r[field==="expected_geometry"?"geometry":"fixture_plan"],path=a[field].path,p=pin(raw,path);
  a[field]=p;a.files[path]={bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob};
 }
 for(const role of Object.keys(r.dependencies)){const path=a.providers[role].dependency.path,p=pin(r.dependencies[role],path);a.providers[role].dependency=p;a.files[path]={bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob};}
 r.authority=encoded(a);before.authority=pin(r.authority,before.authority.path);
 r.workflow=r.workflow.replace("AUTHORITY_SHA256: "+oldAuthority,"AUTHORITY_SHA256: "+before.authority.sha256);before.workflow=pin(r.workflow,before.workflow.path);
 before.files=before.files.map(p=>{
  const n=p.path.slice(P.length+1);
  if(p.path===before.authority.path)return before.authority;
  if(p.path===before.workflow.path)return before.workflow;
  if(Object.hasOwn(r.production,n))return pin(r.production[n],p.path);
  if(n==="preoutput/expected_geometry.json")return pin(r.geometry,p.path);
  if(n==="preoutput/fixture_plan.json")return pin(r.fixture_plan,p.path);
  return pin(r.dependencies[n.slice(13,-5)],p.path);
 });
 r.freeze=encoded(before);
 const port=u.parse(r.port);port.target_production_freeze=pin(r.freeze,port.target_production_freeze.path);
 const wf=port.changes["workflow.yml"];wf.target=pin(r.workflow,wf.target.path);
 wf.edits=[{old_line:1,old_lines:r.baseline["workflow.yml"].split("\n"),new_lines:r.workflow.split("\n")}];
 r.port=encoded(port);
}
const tests=[
 ["scope_H5_91","authority",(_r,a)=>{a.frame.selected_X5=[30,91];}],
 ["actual_O5_conflation","authority",(_r,a)=>{a.frame.selected_O5=[91,91];}],
 ["exposed_canonical_O6","authority",(_r,a)=>{a.frame.retimed_actual_O6=30;}],
 ["provider_stage_as_outer_rank","authority",(_r,a)=>{a.frame.max_start_remaining=3;}],
 ["whole_H5_scope_claim","authority",(_r,a)=>{a.whole_H5_router_complete=true;}],
 ["wrong_child_boundary_count","authority",(_r,a)=>{a.expected_child_boundary_counts.exceptional4=42;}],
 ["wrong_default_closure","authority",(_r,a)=>{a.expected_input_counts.default=435;}],
 ["unaccepted_fourth_dependency","dependency",r=>{const d=u.parse(r.dependencies.exceptional4);d.accepted_completed_source=false;r.dependencies.exceptional4=encoded(d);}],
 ["extra_static_path","authority",(_r,a)=>{a.files[a.prefix+"/unbound.json"]={bytes:3,sha256:"0".repeat(64)};a.new_files.push(a.prefix+"/unbound.json");a.new_files.sort();}],
 ["wrong_basis_blob","basis",r=>{const b=u.parse(r.basis_check);b.rows[0].git_blob="0".repeat(40);r.basis_check=encoded(b);}],
 ["geometry_canonical_reply","geometry",r=>{const g=u.parse(r.geometry);g.first_interfaces[0][8]=91;g.first_interface_sha256=u.sha(u.bytes(encoded(g.first_interfaces)));r.geometry=encoded(g);}],
 ["geometry_native_index","geometry",r=>{const g=u.parse(r.geometry);g.first_interfaces[0][2]+=1;g.first_interface_sha256=u.sha(u.bytes(encoded(g.first_interfaces)));r.geometry=encoded(g);}],
 ["fixture_finite_zero_rank","fixture",r=>{const p=u.parse(r.fixture_plan),f=p.rows.find(v=>v.scenario==="finite_lowest");f.expected_child_rank_path[f.expected_child_rank_path.length-1]=109;r.fixture_plan=encoded(p);}],
 ["fixture_forced_reply34","fixture",r=>{const p=u.parse(r.fixture_plan),f=p.rows.find(v=>v.scenario==="exceptional_forced");f.expected_prefix_O_replies[2]=34;r.fixture_plan=encoded(p);}],
 ["fixture_forced_rank111","fixture",r=>{const p=u.parse(r.fixture_plan),f=p.rows.find(v=>v.scenario==="exceptional_forced");f.expected_child_rank_path[2]=111;r.fixture_plan=encoded(p);}],
 ["source_exposes_provider_reply","code",r=>{r.production["source.py"]=r.production["source.py"].replace("            q=actual\n","            q=canonical\n");}],
 ["source_skips_reply_authentication","code",r=>{r.production["source.py"]=r.production["source.py"].replace("assert type(provider_reply) is int and provider_reply==canonical","assert type(provider_reply) is int");}],
 ["source_equal_child_copy","code",r=>{r.production["source.py"]=r.production["source.py"].replace("result.child is child","result.child==child");}],
 ["default_omits_exceptional4","code",r=>{r.production["verify.py"]=r.production["verify.py"].replaceAll('else ("o30","exceptional4")','else ("o30",)');}],
 ["lifetime_disposal_removed","code",r=>{r.production["verify.py"]=r.production["verify.py"].replace("family.__dict__.clear();family._closed=True","family._closed=True");}],
 ["code_RSS_cap_raised","code",r=>{r.production["common.py"]=r.production["common.py"].replace("value<=245760","value<=393216");}],
 ["authority_RSS_cap_raised","authority",(_r,a)=>{a.resource_plan.aggregate_RSS_admission_kib=393216;}],
 ["public_cache_enabled","authority",(_r,a)=>{a.resource_plan.verifier_public_cache_used=true;}],
 ["fixture_batch_cap_raised","authority",(_r,a)=>{a.resource_plan.maximum_fixtures_per_batch=21;}],
 ["durable_raw_cap_raised","authority",(_r,a)=>{a.resource_plan.durable_limits.max_raw_bytes*=2;}],
 ["phase_watchdog_raised","authority",(_r,a)=>{a.resource_plan.parent_watchdogs.runtime=1231;}],
 ["private_ancestor_guard_removed","authority",(_r,a)=>{a.absent_initializers=[];}],
 ["legacy_row_hash_and_four_fixtures_rebound","serialization",r=>{
  const g=u.parse(r.geometry),p=u.parse(r.fixture_plan),old="ae5b1c59d1e62b15ea7956901d5db90f21fb1c72ce38ffec096aa215b5416b71";
  g.finite_entries["narrow90/14"].entry_pin.sha256=old;
  for(const row of p.rows)if(row.finite_entry_pin&&row.role==="narrow90")row.finite_entry_pin.sha256=old;
  r.geometry=encoded(g);r.fixture_plan=encoded(p);
 }],
 ["single_stale_finite_fixture_hash","serialization",r=>{
  const p=u.parse(r.fixture_plan);p.rows[4].finite_entry_pin.sha256="ae5b1c59d1e62b15ea7956901d5db90f21fb1c72ce38ffec096aa215b5416b71";r.fixture_plan=encoded(p);
 }],
 ["legacy_deriver_encoder_restored","serialization",r=>{
  const from='const entryRaw=encoded(late.entries["14"])';u.ok(r.geometry_deriver.includes(from),"Deriver regression seam");
  r.geometry_deriver=r.geometry_deriver.replace(from,'const entryRaw=u.encoded(late.entries["14"])');
 }],
 ["strict_Python_geometry_equality_removed","code",r=>{
  const from="    assert result==b.expected_geometry(spec)";u.ok(r.production["verify.py"].includes(from),"Python equality seam");
  r.production["verify.py"]=r.production["verify.py"].replace(from,"    assert True");
 }]
];
const wanted=only===null?tests:tests.filter(([name])=>only.includes(name)),results=[];
if(only===null||only.includes("control")){
 const result=audit(u,git,refs);u.ok(result.passed===true,"positive control");results.push({name:"control",passed:true,rejected:false});
}
for(const[name,kind,mutate]of wanted){
 const r=clone(refs),a=u.parse(r.authority);mutate(r,a);rebind(r,a);
 let reason=null;try{audit(u,git,r);}catch(e){reason=String(e.message||e);}
 u.ok(reason!==null,"Mutation accepted: "+name);
 results.push({name,kind,passed:true,rejected:true,own_metadata_rebound:true,workflow_authority_literal_rebound:true,production_code_port_targets_unchanged:true,reason});
}
return {format:"H5-30-90-PAIR2-PRODUCER-MATCHED-AUDIT-TESTS-V1",passed:results.every(r=>r.passed),test_count:results.length,results,Python_or_native_executed:false,production_source_executed:false,source_acceptance_claimed:false};
}