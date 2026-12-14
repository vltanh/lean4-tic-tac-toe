function testH620Inputs(u,git,auditCode,baseRefs,first,last,setupOnly){
"use strict";
const ok=u.ok,enc=eval("("+baseRefs.serializer+")"),copy=x=>JSON.parse(JSON.stringify(x)),meta=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))});
ok(meta(auditCode).git_blob==="025dc70dddd52ee561e1f4bf9900a0f7fbe7d37a","Exact frozen auditor");
const P=u.parse(baseRefs.authority).prefix,oldAuthority=meta(baseRefs.authority),cases=[];
function add(id,category,pattern,mutate){cases.push({id,category,pattern,mutate});}
function json(refs,file,change){const raw=file==="authority"?refs.authority:refs.current_files[file],v=u.parse(raw);change(v);if(file==="authority")refs.authority=enc(v);else refs.current_files[file]=enc(v);}
function code(refs,file,a,b,n){const holder=file==="workflow"?refs:refs.current_files,key=file==="workflow"?"workflow":file,s=holder[key];ok(s.split(a).length-1===(n===undefined?1:n),"Exact mutation anchor "+file);holder[key]=s.split(a).join(b);}
function rebind(refs){
 const f=refs.current_files,r=u.parse(f["routing.json"]);r.roots=u.rawMeta(u.bytes(f["roots20.json"]));const b=u.b64decode(r.base64);r.bytes=b.length;r.sha256=u.sha(b);f["routing.json"]=enc(r);
 const i=u.parse(f["review/expected_interfaces.json"]);i.fixture_plan=u.rawMeta(u.bytes(f["review/fixture_plan.json"]));f["review/expected_interfaces.json"]=enc(i);
 const a=u.parse(refs.authority);for(const[n,s]of Object.entries(f))a.files[P+"/"+n]=meta(s);for(const n of Object.keys(a.code))a.code[n]=meta(f[n.slice(P.length+1)]);
 for(const[field,n]of [["expected_geometry","review/expected_geometry.json"],["expected_interfaces","review/expected_interfaces.json"],["expected_fixture_plan","review/fixture_plan.json"]])a[field]={path:P+"/"+n,...meta(f[n])};
 for(const[role,p]of Object.entries(a.providers))p.dependency={path:P+"/dependencies/"+role+".json",...meta(f["dependencies/"+role+".json"])};
 refs.authority=enc(a);refs.workflow=refs.workflow.split(oldAuthority.sha256).join(meta(refs.authority).sha256);
}
add("positive_frozen20","positive","",()=>{});
add("source010_provider_missing","provider","Exact provider roster",r=>json(r,"authority",a=>{delete a.providers.primary010;}));
add("nineteen_declared_roots","scope","Count remains conditional",r=>json(r,"authority",a=>a.additional_H6_pending_acceptance=19));
add("wrong_prior_H6_count","scope","Count remains conditional",r=>json(r,"authority",a=>a.accepted_H6_before_gate=6285));
add("whole_router_claim","scope","Scope remains local",r=>json(r,"authority",a=>a.whole_H6_router_complete=true));
add("source010_receipt_requirement_removed","scope","Exact source prerequisites",r=>json(r,"roots20.json",d=>d.source010_acceptance_required=false));
add("hard_root_substitution","scope","Exact20 difference",r=>json(r,"roots20.json",d=>d.roots[d.roots.length-1]=[131268,20,100]));
add("source009_routed_as010","routing","New source only fills missing codes",r=>json(r,"routing.json",d=>{const f=u.b64decode(d.base64);f[121637]=15;d.base64=u.b64encode(f);}));
add("old_provider_code_overwritten","routing","All earlier codes unchanged",r=>json(r,"routing.json",d=>{const f=u.b64decode(d.base64),j=f.findIndex(x=>x>0&&x<14);f[j]=14;d.base64=u.b64encode(f);}));
add("new_masks_overlap","routing","Disjoint009/010 masks",r=>{const d=u.parse(r.source010_domain),m=u.b64decode(d.H7_mask.base64);m[191572>>>3]&=~(1<<(191572&7));m[121637>>>3]|=1<<(121637&7);d.H7_mask.base64=u.b64encode(m);d.H7_mask.sha256=u.sha(m);r.source010_domain=enc(d);});
add("required_child_index_mutated","geometry","Every independently derived new source prerequisite",r=>json(r,"review/expected_geometry.json",g=>g.required_new_sources[0].new_child.H7_index--));
add("first_interface_local_index_mutated","geometry","Exact first interface per role",r=>json(r,"review/expected_geometry.json",g=>g.first_interface_by_role.primary009.local_H7_index--));
add("role_census_mutated","geometry","Independent geometry role_handoffs",r=>json(r,"review/expected_geometry.json",g=>g.role_handoffs.primary009++));
add("spurious_zero_rank2_key","rank","Reached depth map",r=>json(r,"review/expected_interfaces.json",v=>v.reply_remaining_counts["2"]=0));
add("spurious_finite_entry","finite","No finite entries declared",r=>json(r,"review/expected_interfaces.json",v=>v.reachable_finite_entries.push({H7_index:317})));
add("occupied_first_O_reply","fixture","Exact paired20 fullplay plan",r=>json(r,"review/fixture_plan.json",v=>v.fixtures[0].expected_O7=31));
add("wrong_counter_forced_prefix","fixture","Exact paired20 fullplay plan",r=>json(r,"review/fixture_plan.json",v=>v.fixtures[2].forced_prefix=[32]));
add("default_closure551","closure","Exact closure progression",r=>json(r,"authority",a=>a.expected_input_counts.default=551));
add("source010_default_descriptor_removed","closure","Completed metadata belongs to child",r=>json(r,"dependencies/primary010.json",d=>{delete d.proof_inputs[d.default_descriptor.path];}));
add("authority_RSS_cap_relaxed","resource","Honest unchanged RSS admission",r=>json(r,"authority",a=>a.resource_plan.rss_admission_kib=245761));
add("code_RSS_cap_relaxed","resource","Exact resident check",r=>code(r,"common.py","assert value<=245760","assert value<=245761"));
add("start_rank_changed_to_free_cells","rank","Byte-identical issued-state method start",r=>code(r,"source.py","return d.O6,self._issue(_Wait(self._owner,x,d.AFTER,3))","return d.O6,self._issue(_Wait(self._owner,x,d.AFTER,113))"));
add("X_before_O_terminal_guard_removed","timing","Byte-identical issued-state method step",r=>code(r,"source.py",'assert not d.won(xx),"An X win precedes every O reply"',"assert True"));
add("issued_payload_digest_check_removed","identity","Byte-identical issued-state method _check_state",r=>code(r,"source.py",'assert digest==saved_digest,"Issued state or descendant payload was modified"',"assert True"));
add("verifier_disposal_maps_retained","lifetime","Exact public/identity/disposal semantics",r=>code(r,"verify.py","family.__dict__.clear();family._closed=True","family._closed=True"));
add("issued_registry_not_cleared","lifetime","Byte-identical issued-state method close",r=>code(r,"source.py","self._issued.clear()","pass"));
add("default_constructor_bypassed","default","Exact recorded port verify.py",r=>code(r,"verify.py","completed=source.Family()","completed=source.Family._for_verifier(out)"));
add("partial_descriptor_export_enabled","failure","Exact recorded port delivery.py",r=>code(r,"delivery.py",'if complete:\n            paths[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.HERE/"complete.json"','if True:\n            paths[str((b.HERE/"complete.json").relative_to(b.ROOT))]=b.HERE/"complete.json"'));
add("overall_budget_relaxed","resource","Bounded runtime unchanged",r=>json(r,"authority",a=>a.resource_plan.overall_seconds=4801));
add("wrong_workflow_namespace","workflow","Exact recorded port review/workflow.template.yml",r=>code(r,"workflow","group: o30-h620-controller-","group: o30-h634-controller-"));
add("nonempty_finite_digest","finite","Empty finite callback digest",r=>json(r,"review/expected_interfaces.json",v=>v.finite_callback_sha256="0".repeat(64)));
add("mutation_probe_count49","guard","Exact recorded port verify.py",r=>code(r,"verify.py","assert len(mutations)==50","assert len(mutations)==49"));
add("source010_prefix_alias","provider","Exact completed dependency",r=>json(r,"authority",a=>a.providers.primary010.prefix=a.providers.primary009.prefix));
add("source010_unaccepted_dependency","provider","Exact completed dependency",r=>json(r,"dependencies/primary010.json",d=>d.accepted_completed_source=false));
function pins(refs){return Object.fromEntries(Object.entries(refs).map(([k,v])=>[k,typeof v==="string"?(k==="direct_coverage"?{git_blob:git.gitBlob(u.b64decode(v)),...u.rawMeta(u.b64decode(v))}:meta(v)):Object.fromEntries(Object.entries(v).map(([n,s])=>[n,meta(s)]))]));}
const lo=first===undefined?0:first,hi=last===undefined?cases.length:Math.min(last,cases.length);ok(Number.isSafeInteger(lo)&&lo>=0&&lo<=hi,"Test interval");
const results=[];for(let index=lo;index<hi;index++){const c=cases[index],r=copy(baseRefs);c.mutate(r);if(index)rebind(r);
if(setupOnly){results.push({index,id:c.id,setup_passed:true});continue;}
let code=auditCode;if(index){const start=code.indexOf("const PINS=")+"const PINS=".length,end=code.indexOf(",ok=u.ok",start);ok(start>10&&end>start,"Exact audit reference instrumentation");code=code.slice(0,start)+JSON.stringify(pins(r))+code.slice(end);}
let error=null;try{eval("("+code+")")(u,git,r);}catch(e){error=String(e.message||e);}
if(index===0){ok(error===null,"Frozen positive "+error);results.push({index,id:c.id,category:c.category,expected:"PASS",observed:"PASS",passed:true});}
else{ok(error!==null,"Mutation accepted "+c.id);ok(!error.includes("Immutable audit input")&&!error.includes("Immutable nested input"),"Only semantic rejection counts");ok(error.includes(c.pattern),"Wrong rejection "+c.id+": "+error);results.push({index,id:c.id,category:c.category,expected:"REJECT",observed:"REJECT",passed:true,reason:error,own_file_and_authority_metadata_rebound:true,audit_input_pins_instrumented_for_semantic_control:true});}}
return{format:"O30-H6-20-PRODUCER-MUTATION-SHARD-V1",first:lo,last:hi,total:cases.length,setup_only:!!setupOnly,results,all_passed:setupOnly?results.every(r=>r.setup_passed):results.every(r=>r.passed),production_Python_native_public_executed:false,actual_outputs_read:false};
}
