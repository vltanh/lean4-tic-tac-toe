function testRegularH7Source002Inputs(u,git,auditCode,inputs,start,end,setupOnly){
"use strict";const ok=u.ok,P=u.parse,py=eval("("+inputs.serializer+")");
const cases=[
["positive",null,null],
["raw_hash_corruption","code/source.py",r=>r+"\n"],
["stale_native_dimensions","code/source_check.cpp",r=>patch(r,"int nr=read_int(input,4,4),nn=read_int(input,8,8);","int nr=read_int(input,2,2),nn=read_int(input,4,4);")],
["stale_native_global_census","code/source_check.cpp",r=>patch(r,"total.nodes==8&&total.callbacks==880&&total.pure==436&&total.owin==440","total.nodes==4&&total.callbacks==440&&total.pure==218&&total.owin==220")],
["stale_native_emitted_roots","code/source_check.cpp",r=>patch(r,'\\"root_count\\":4,','\\"root_count\\":2,')],
["removed_X_before_O_guard","code/source_check.cpp",r=>patch(r,'need(!win(xx),"Actual X win precedes response");','')],
["wrong_regular_literal_triple","code/domains.py",r=>patch(r,"52621:(20,24,77)","52621:(20,100,77)")],
["wrong_forced_O8","code/assemble.py",r=>patch(r,"assert q8==2","assert q8==24")],
["stale_donor_library_count","code/assemble.py",r=>patch(r,'seed["library_row_count"]==89','seed["library_row_count"]==41')],
["disabled_issued_seal","code/source.py",r=>patch(r,'self._fingerprint(state)==digest','True')],
["premature_DRAW_guard_removed","code/source.py",r=>patch(r,'assert xx|state.o==d.BOARD and len(xx)==63 and len(state.o)==62','assert True')],
["wrong_real_constructor_reply","code/verify.py",r=>patch(r,'answer==d.ROOT_O8[index]','answer==24')],
["process_group_stop_removed","code/driver.py",r=>patch(r,"os.killpg(proc.pid,signal.SIGKILL)","None")],
["transport_limit_increase","code/delivery.py",r=>patch(r,'"max_files":48','"max_files":64')],
["donor_order_swapped","input/library",r=>json(r,x=>{[x.rows[0],x.rows[1]]=[x.rows[1],x.rows[0]];})],
["selected_mask_corrupted","input/library",r=>json(r,x=>{x.rows[0][2][0]^=1;})],
["first_fit_selector_substituted","input/seed",r=>json(r,x=>{x.roots[0].library_selectors[0][1]=89;})],
["obsolete_residual_scope","input/residual",r=>json(r,x=>{x.format="PRIMARY-H7-RESIDUAL153-V1";x.target_count=153;})],
["model_root_omitted","model",r=>json(r,x=>{x.literal_indices.pop();})],
["normalized_root_misaddressed","prepared/normalized",r=>patch(r,"R 142524 32 2","R 142524 32 0")],
["origin_projection_swapped","input/origins_input",r=>json(r,x=>{x.root_routes[0].motion="reflected";})],
["basis_runtime_identity_changed","basis",r=>json(r,x=>{const path="ordinary-5x5x5/three_round";x.trees[path].tree.find(e=>e.path==="verify.py").sha="0".repeat(40);})],
["authority_default_closure_stale","authority",r=>json(r,x=>{x.expected.no_argument_default_inputs=52;})],
["freeze_root_count_stale","production_freeze",r=>json(r,x=>{x.scope.roots=10;})],
["accepted002_exclusion_forged","accepted002",r=>json(r,x=>{x.H7[0]=52621;})],
["inherited_primitive_changed","runtime/exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/source_proof/source.py",r=>r+"\n"],
["unapproved_third_finite_ply","code/policy.py",r=>patch(r,"MAX_REMAINING=2","MAX_REMAINING=3")],
["accepted_regular001_exclusion_forged","accepted_regular001",r=>json(r,x=>{x.H7[0]=52621;})],
["accepted_regular001_residual_bit_restored","input/residual",r=>json(r,x=>{const b=u.b64decode(x.target_mask.base64);b[2251>>>3]|=1<<(2251&7);x.target_mask.base64=u.b64encode(b);x.target_mask.sha256=u.sha(b);x.target_count++;x.regular_query_count++;x.accepted_primary_positions--;})],
["second_pair_summary_incomplete","pair_second",r=>json(r,x=>{x.counts.selected_rows=97;})]
];
function patch(r,a,b){ok(r.split(a).length-1===1,"One mutation anchor "+a);return r.replace(a,b);}
function json(r,f){const x=P(r);f(x);return u.encoded(x);}
ok(Number.isSafeInteger(start)&&Number.isSafeInteger(end)&&0<=start&&start<end&&end<=cases.length,"Half-open case range");
const out=[];
for(let i=start;i<end;i++){
 const[name,key,change]=cases[i],raws={...inputs};if(change){raws[key]=change(raws[key]);ok(raws[key]!==inputs[key],"Effective mutation "+name);}
 if(setupOnly){out.push({ordinal:i,name,setup_passed:true,changed:key});continue;}
 let runner=auditCode;
 if(i>1){const pins=Object.fromEntries(Object.entries(raws).map(([k,r])=>[k,{...u.rawMeta(u.bytes(r)),git_blob:git.gitBlob(r)}]));const begin=runner.indexOf("const PINS="),finish=runner.indexOf("\nconst ok",begin);ok(begin>=0&&finish>begin,"Frozen auditor pin map");runner=runner.slice(0,begin)+"const PINS="+JSON.stringify(pins)+";"+runner.slice(finish);}
 let result=null,error=null;try{result=eval("("+runner+")")(u,git,raws);}catch(e){error=String(e.message||e);}
 if(i===0){ok(error===null&&result.status==="PASS_ALL_FRESH_INPUT_AND_EXACT_PORT_CHECKS","Full positive control");out.push({ordinal:i,name,passed:true,outcome:"ACCEPTED_CONTROL",audit_sha256:u.sha(u.bytes(u.encoded(result)))});}
 else{ok(error!==null,"Mutated input rejected "+name);if(i===1)ok(error.includes("Immutable input code/source.py"),"Byte identity rejection");
 else ok(!error.startsWith("Immutable input "),"Rehashed mutation reached semantic/port gate "+name);
 out.push({ordinal:i,name,passed:true,outcome:"REJECTED_MUTATION",changed:key,rehashed_outer_input_pins:i>1,error});}
}
return{format:"REGULAR-H7-SOURCE002-PRODUCER-CONTROL-SHARD-V1",start,end,catalog_count:cases.length,setup_only:Boolean(setupOnly),passed:out.length,results:out,production_modified:false,auditor_modified_only_in_test_for_outer_pin_rebinding:true,source_admission:false,original_endpoints_read:0};
}