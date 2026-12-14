function testH54484PairAudit(u,git,makeSHA,audit,base,only){
"use strict";
const encode=eval("("+base.serializer+")"),pin=(s,path)=>({...path?{path}:{},...u.rawMeta(u.bytes(s)),git_blob:git.gitBlob(s)});
const clone=()=>({...base,production:{...base.production},dependencies:{...base.dependencies},defaults:{...base.defaults},receipts:{...base.receipts},child_authorities:{...base.child_authorities},geometry_inputs:{...base.geometry_inputs}});
function change(r,name,a,b){u.ok(r.production[name].includes(a),"Test mutation target");r.production[name]=r.production[name].replace(a,b);}
function rebind(r,a){
 const f=u.parse(r.freeze),old=u.parse(base.authority),P=a.prefix,rawByPath={};
 for(const[n,raw]of Object.entries(r.production)){const p=pin(raw,P+"/"+n),q={bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob};a.code[p.path]=q;a.files[p.path]=q;a.new_files[p.path]=q;rawByPath[p.path]=raw;}
 for(const[field,key]of[["expected_geometry","geometry"],["expected_fixture_plan","fixture_plan"]]){const p=pin(r[key],a[field].path),q={bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob};a[field]=p;a.files[p.path]=q;a.new_files[p.path]=q;rawByPath[p.path]=r[key];}
 for(const[role,raw]of Object.entries(r.dependencies)){const p=pin(raw,a.providers[role].dependency.path),q={bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob};a.providers[role].dependency=p;a.files[p.path]=q;a.new_files[p.path]=q;rawByPath[p.path]=raw;}
 r.authority=encode(a);r.workflow=r.workflow.replace("AUTHORITY_SHA256: "+u.rawMeta(u.bytes(base.authority)).sha256,"AUTHORITY_SHA256: "+u.rawMeta(u.bytes(r.authority)).sha256);
 rawByPath[P+"/authority.json"]=r.authority;rawByPath[".github/workflows/h5_44_84_pair_controller001.yml"]=r.workflow;
 f.files=f.files.map(p=>pin(rawByPath[p.path],p.path));f.resource_plan=a.resource_plan;f.basis_check=pin(r.basis_check,f.basis_check.path);f.deriver=pin(r.geometry_deriver,f.deriver.path);r.freeze=encode(f);
 const p=u.parse(r.port);p.target_production_freeze=pin(r.freeze,p.target_production_freeze.path);
 for(const[n,x]of Object.entries(p.changes)){const raw=n==="workflow.yml"?r.workflow:r.production[n];x.target=pin(raw,x.target.path);x.edits=[{old_line:1,old_lines:r.baseline[n].split("\n"),new_lines:raw.split("\n")}];}
 for(const[role,x]of Object.entries(p.dependency_format_ports))x.target=pin(r.dependencies[role],x.target.path);
 p.serializer=pin(r.serializer,p.serializer.path);p.geometry_deriver_change.target=pin(r.geometry_deriver,p.geometry_deriver_change.target.path);
 p.geometry_deriver_change.edits=[{old_line:1,old_lines:r.baseline_metadata["derive_geometry.js"].split("\n"),new_lines:r.geometry_deriver.split("\n")}];
 r.port=encode(p);
}
const tests=[
["wrong_second_H5","Literal two-root frame",(_r,a)=>a.frame.selected_X5=[44,79]],
["wrong_actual_O5","Literal two-root frame",(_r,a)=>a.frame.selected_O5=30],
["provider_rank_as_outer_rank","Literal two-root frame",(_r,a)=>a.frame.max_start_remaining=3],
["whole_H5_claim","Honest parent scope",(_r,a)=>a.whole_H5_router_complete=true],
["wrong_default_count","Parent closure counts",(_r,a)=>a.expected_input_counts.default=529],
["wrong_family44_boundary","Five accepted boundaries",(_r,a)=>a.expected_child_boundary_counts.family44=55],
["unaccepted_family44","Completed premise identity",r=>{const d=u.parse(r.dependencies.family44);d.accepted_completed_source=false;r.dependencies.family44=encode(d);}],
["cross_role_dependency","Completed premise identity",r=>{const d=u.parse(r.dependencies.family44);d.role="shared9";r.dependencies.family44=encode(d);}],
["dropped_default_input","Complete default proof closure",r=>{const d=u.parse(r.dependencies.family44);delete d.proof_inputs[d.authority.path];r.dependencies.family44=encode(d);}],
["extra_static_input","Exact static closure",(_r,a)=>{const p=a.prefix+"/unbound.json",pin={bytes:3,sha256:"0".repeat(64),git_blob:"0".repeat(40)};a.files[p]=pin;a.new_files[p]=pin;}],
["wrong_basis_blob","Basis blob and mode",r=>{const b=u.parse(r.basis_check);b.rows[0].git_blob="0".repeat(40);r.basis_check=encode(b);}],
["geometry_outer_rank","Fresh independent geometry",r=>{const g=u.parse(r.geometry);g.first_interfaces[0][5]=3;g.first_interface_sha256=u.sha(u.bytes(encode(g.first_interfaces)));r.geometry=encode(g);}],
["geometry_XY_reply","Fresh independent geometry",r=>{const g=u.parse(r.geometry),row=g.first_interfaces.find(r=>r[4]===24);row[4]=104;g.first_interface_sha256=u.sha(u.bytes(encode(g.first_interfaces)));r.geometry=encode(g);}],
["geometry_early_role","Fresh independent geometry",r=>{const g=u.parse(r.geometry),row=g.first_interfaces.find(r=>r[3]==="family44");row[3]="shared9";g.first_interface_sha256=u.sha(u.bytes(encode(g.first_interfaces)));r.geometry=encode(g);}],
["geometry_fake_finite_route","Fresh independent geometry",r=>{const g=u.parse(r.geometry);g.finite_route_instances=[{H5_move:44,X6_move:2}];r.geometry=encode(g);}],
["fixture_family_tag","Fresh complete fixture plan",r=>{const p=u.parse(r.fixture_plan),row=p.rows.find(r=>r.role==="shared9");row.early_prefix_contract.family_value=44;r.fixture_plan=encode(p);}],
["fixture_XY_projection","Fresh complete fixture plan",r=>{const p=u.parse(r.fixture_plan),row=p.rows.find(r=>r.role==="family44");row.early_prefix_contract.projection="xy";r.fixture_plan=encode(p);}],
["fixture_exposed_O_reply","Fresh complete fixture plan",r=>{const p=u.parse(r.fixture_plan),row=p.rows.find(r=>r.role==="family44");row.early_prefix_contract.actual_O_replies[0]=24;r.fixture_plan=encode(p);}],
["fixture_wrong_forced_endpoint","Fresh complete fixture plan",r=>{const p=u.parse(r.fixture_plan),row=p.rows.find(r=>r.scenario==="early_pending_forced");row.prefix_X_moves[3]=2;r.fixture_plan=encode(p);}],
["fixture_missing_pending_prefix","Fresh complete fixture plan",r=>{const p=u.parse(r.fixture_plan),row=p.rows.find(r=>r.scenario==="early_pending_OWIN");row.prefix_X_moves.pop();r.fixture_plan=encode(p);}],
["fixture_batch_boundary","Fresh complete fixture plan",r=>{const p=u.parse(r.fixture_plan);p.fixture_batches[0].ordinary_fixture_count=21;r.fixture_plan=encode(p);}],
["broadened_family_guard","Exact role-specific family guard",r=>change(r,"source.py","child.family_value in d.EARLY_REACHED_VALUES[role]","child.family_value in (44,84)")],
["removed_X_before_O","Exact source method step",r=>change(r,"source.py",'xx=x|{xp};assert not d.won(xx),"An X win precedes every O reply"','xx=x|{xp}')],
["premature_DRAW","Exact source method step",r=>change(r,"source.py","assert type(state) is _Continuation and state.remaining==1","assert type(state) is _Continuation")],
["weakened_issued_adoption","Exact source method _adopt",r=>change(r,"source.py","assert child.owner is provider._owner and child.x==xx and child.o==oo","assert child.x==xx and child.o==oo")],
["removed_outer_rank_seal","Exact source method _seal",r=>change(r,"source.py","assert state.remaining==(0 if type(state) is _Terminal else len(d.BOARD-state.x-state.o))","assert state.remaining>=0")],
["removed_strict_geometry_equality","Verifier contract",r=>change(r,"verify.py","    assert result==b.expected_geometry(spec)","    assert result is not None")],
["removed_cross_provider_substitution","Verifier contract",r=>change(r,"verify.py",'("role",other_role),("child",other_child)','("role",other_role),')],
["removed_disposal_collection","Exact lifetime unit release_closed_family",r=>change(r,"verify.py",'    gc.collect()\n    assert all(ref() is None for ref in children)','    assert all(ref() is None for ref in children)')],
["removed_failed_probe_collection","Exact lifetime unit reject_uncompleted_constructor",r=>change(r,"verify.py",'        del probe\n        gc.collect()','        del probe')],
["missing_lifetime_completion_flag","Twenty-two completion flags",r=>change(r,"common.py",'    "phase_envelopes_released_after_validation")','    )')],
["default_constructor_omits_family44","Both real completed constructors",r=>{r.production["verify.py"]=r.production["verify.py"].split('assert roles==sorted(("o30","o30_3100","narrow90","shared9","family44"))').join('assert roles==sorted(("o30","o30_3100","narrow90","shared9"))');}],
["raised_authority_RSS_cap","Exact resource plan",(_r,a)=>a.resource_plan.aggregate_RSS_admission_kib=393216],
["raised_code_RSS_cap","Unchanged peak RSS gates",r=>change(r,"common.py","assert value<=245760","assert value<=393216")],
["missing_guard_phase","Eight complete phases",(_r,a)=>a.resource_plan.phases=a.resource_plan.phases.filter(p=>p!=="guards")],
["wrong_export_count","Exact resource plan",(_r,a)=>a.resource_plan.expected_text_exports=22],
["wrong_envelope","Bounded driver and export",r=>change(r,"delivery.py",'TAG="H5_44_84_PAIR_DURABLE"','TAG="H5_SHARED9_SEVEN_DURABLE"')],
["unfiltered_push","Exact push path filter",r=>{r.workflow=r.workflow.replace("      - 'exploration/recovered_second_frontier001/root_shared_early0_001/h5_44_84_pair_controller001/dependencies/**'\n","");}],
["changed_Action_pin","Unchanged pinned Actions",r=>{r.workflow=r.workflow.replace("actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1","actions/checkout@"+"0".repeat(40));}],
["numeric_key_encoder_regression","Python lexical numeric-string ordering",r=>{r.serializer=r.serializer.replace("Object.keys(v).sort()","Object.keys(v)");}]
];
const names=["positive",...tests.map(t=>t[0])];if(only==="names")return names;const wanted=only?new Set(only):new Set(names),results=[];
if(wanted.has("positive")){const result=audit(u,git,makeSHA,base);u.ok(result.status==="PASS_BOUND_PRODUCER_INPUT_AUDIT","Positive audit");results.push({name:"positive",pass:true,result_sha256:u.sha(u.bytes(encode(result)))});}
for(const[name,expected,mutate]of tests){if(!wanted.has(name))continue;const r=clone(),a=u.parse(base.authority);mutate(r,a);rebind(r,a);let error=null;try{audit(u,git,makeSHA,r);}catch(e){error=String(e.message||e);}u.ok(error&&error.includes(expected),"Unexpected mutation outcome "+name+": "+error);results.push({name,pass:true,rejected:true,reason:error,rebuilt_authority_freeze_workflow_and_port:true});}
u.ok(results.length===wanted.size,"All selected cases");return{format:"H5-44-84-PAIR-AUDIT-TESTS-V1",passed:results.length,failed:0,total_available:names.length,tests:results,source_or_native_execution:false,original_endpoint_reads:0};
}
