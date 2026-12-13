function deriveParent106ColdData(u,g,bind,refs){
const check=(x,m)=>{if(!x)throw Error(m);},a=JSON.parse(refs.authority),r=JSON.parse(bind(u,g,refs.candidates)),P=a.prefix;
check(a.format==="EARLIER-PARENT106-EARLY104-AUTHORITY-V1"&&a.expected_candidate_rows===102&&a.concrete_Lean_instance===false,"Authority scope");
check(Object.keys(a.files).length===32&&Object.keys(a.code).length===10&&Object.keys(a.runtime_inputs).length===18&&Object.keys(a.native_inputs).length===2,"Static closure");
check(u.same(u.rawMeta(u.bytes(refs.candidates)),{bytes:a.candidate_input.bytes,sha256:a.candidate_input.sha256}),"Candidate bytes");
const part=p=>({bytes:p.bytes,sha256:p.sha256}),initial=Object.fromEntries(Object.entries(a.files).map(([p,v])=>[p,part(v)]));
initial[P+"/authority.json"]=u.rawMeta(u.bytes(refs.authority));
check(Object.keys(initial).length===33,"Initial closure");
let policies="",rows=[];
for(let i=0;i<r.rows.length;i++){const raw=u.encoded(r.rows[i]);rows.push({token:i+1,frame:r.rows[i][0],offset:u.bytes(policies).length,...u.rawMeta(u.bytes(raw))});policies+=raw;}
const description={format:"EARLIER-PARENT106-EARLY104-DATA-V1",candidate_only:true,complete_source:false,scope:a.scope,proof_inputs:initial,statistics:a.statistics};
const index={format:"EARLIER-PARENT106-EARLY104-INDEX-V1",candidate_only:true,complete_source:false,scope:a.scope,policies:u.rawMeta(u.bytes(policies)),rows,bindings:r.bindings,row_witnesses:r.row_witnesses};
const files={"source.json":u.encoded(description),"index.json":u.encoded(index),"policies.jsonl":policies,"source.txt":r.normalized},pins=Object.fromEntries(Object.entries(files).map(([p,v])=>[p,u.rawMeta(u.bytes(v))]));
const digest=rows=>u.rawMeta(u.bytes(rows.map(v=>u.encoded(v)).join(""))).sha256;
const bindings=r.bindings.map(v=>[v.frame,v.index,v.cell,v.token,v.reply]),witnesses=r.row_witnesses.map(w=>[w.token,w.frame,w.index,w.cell,r.rows[w.token-1][1][0].find(p=>!a.scope.frames[w.frame].before_o.includes(p))]);
const initialH7=a.scope.frames[0].variables.map(xp=>{if(xp===90)return[xp,30,"counter",111,0];const v=r.bindings.find(v=>v.frame===0&&v.cell===xp);check(v,"H7 cell");return[xp,v.reply,"single",111,v.token];});
const x7=[0,1,20,60,90,106,120],o7=[4,30,31,33,62,91,104],counter=[],safe=[],pending=[];
for(const xp of g.B.filter(p=>!x7.includes(p)&&!o7.includes(p))){
 if(xp===32||xp===34){counter.push([xp,"endpoint",xp===32?34:32,"single",109,null,null]);continue;}
 const l=r.bindings.find(v=>v.frame===1&&v.cell===xp),q=r.bindings.find(v=>v.frame===2&&v.cell===xp);
 if(l.reply===q.reply){counter.push([xp,"equal",l.reply,"counter",109,l.reply,q.reply]);continue;}
 counter.push([xp,"unequal",34,"pending",109,l.reply,q.reply]);
 for(const t of g.B.filter(p=>![...x7,xp,...o7].includes(p))){check(!g.won([...x7,xp,t]),"Actual safeNext");safe.push([xp,t]);}
 for(const t of g.B.filter(p=>![...x7,xp,...o7,34].includes(p))){
  check(!g.won([...x7,xp,t]),"Actual pending X");
  if(t===32)pending.push([xp,t,l.reply,"single",107]);
  else{check(g.won([...o7,34,32]),"Actual pending OWIN");pending.push([xp,t,32,"OWIN",0]);}
 }
}
check(counter.length===111&&safe.length===4400&&pending.length===4360,"Exact counter interfaces");
const guardNames=["initial_endpoint_preserves_finite_book_identity","mirrored_root_and_nested_projection_guard","first_adopted_book_step_enters_pure_policy","rank_mutation","equal_value_outer_container_replacement","virtual_book_frame_mutation","pure_mask_value_mutation","equal_value_nested_list_replacement","equal_value_payload_replacement","set_type_replacement","unissued_equal_virtual_replacement","mirrored_canonical_rank_mutation","mirrored_unissued_canonical_replacement","mirrored_descendant_cycle_rejected","unissued_and_foreign_states_rejected","wrong_root_and_illegal_X_rejected","closed_family_rejected","actual_X_win_rejected_before_O_or_public_access","premature_pure_pass_rejected","full_virtual_pass_preserves_actual_rank_3_1_0","mirrored_full_virtual_pass_preserves_actual_rank_3_1_0","mixed_virtual_None_and_reply_rejected","incomplete_virtual_pass_rejected","virtual_weak_key_has_no_self_retention","mirrored_weak_keys_have_no_self_retention","nested_runtime_and_gate_cache_exception_restoration","authenticated_parent_hook_checked"];
const expected={format:"EARLIER-PARENT106-EARLY104-PREOUTPUT-EXPECTED-V1",source_execution_claim:false,initial_inputs:initial,data:pins,scope:a.scope,statistics:a.statistics,rows:r.rows,bindings:r.bindings,row_witnesses:r.row_witnesses,selected_tokens:[...new Set(r.bindings.map(v=>v.token))].sort((a,b)=>a-b),native:{support_rows:102,selected_bindings:330,frame_rows:[35,31,36],frame_bindings:[112,109,109],row_board_pairs_examined:11223,unresolved:0,used_supports:102,forced_leaf_bindings:1,actual_H7_interfaces:113,special_X7:90,special_O7:30},
public:{fresh_rows:102,planar_local_games:510,actual_certificate_checks:432,row_witnesses:102,selected_bindings:330,row_witness_records:witnesses,row_witness_sha256:digest(witnesses),binding_sha256:digest(bindings)},
runtime:{initial_H7_records:initialH7,initial_counter_records:counter,initial_H7_sha256:digest(initialH7),initial_counter_sha256:digest(counter),safeNext_sha256:digest(safe),pending_callbacks_sha256:digest(pending),initial_counter_cases:{endpoint:2,equal:69,unequal:40,full_pass:0},initial_unequal_safeNext_checks:4400,pending_counter_callbacks:4360,pending_actual_OWIN:4320,pending_pure_handoffs:40,initial_opaque_adoptions:42,pure_fixture_steps:5578,pure_fixture_domains:r.row_witnesses.map(w=>({token:w.token,frame:w.frame,index:w.index,cell:w.cell,virtual_steps:w.frame===0?56:54})),ordinary_fixture_initial_cells:counter.map(v=>v[0]),ordinary_fixture_step_bound:56},
guards:{checks:guardNames,checks_count:27,mutations_rejected_before_public_access:11,synthetic_full_pass_rank:[3,1,0],synthetic_transition_guards_are_not_certificate_premises:true},
phases:["assemble","native","public","runtime","guards","aggregate"],complete_outputs:["source.json","index.json","policies.jsonl","source.txt","native.json","certificates.json","runtime.json","guards.json","selection.json","assembly.json","verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json","assemble.log","native.log","public.log","runtime.log","guards.log","aggregate.log","$PREFIX/complete.json"].sort(),
expected_closures:{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43},certificate_terminal_validity_replayed:false,metadata_only_expected_after_fresh_producer_execution:true};
check(expected.selected_tokens.length===102&&expected.complete_outputs.length===22,"Rows/output census");
const xy=p=>25*((p/5|0)%5)+5*(p/25|0)+p%5,mapped=p=>p===null?null:xy(p);
const mirroredWitnesses=witnesses.map(([t,f,i,p,q])=>[t,f,i,xy(p),xy(q)]),mirroredBindings=bindings.map(([f,i,p,t,q])=>[f,i,xy(p),t,xy(q)]);
const mi=initialH7.map(v=>[xy(v[0]),xy(v[1]),...v.slice(2)]),mc=counter.map(v=>[xy(v[0]),v[1],xy(v[2]),v[3],v[4],mapped(v[5]),mapped(v[6])]);
const ms=safe.map(v=>v.map(xy)),mp=pending.map(v=>[xy(v[0]),xy(v[1]),xy(v[2]),...v.slice(3)]);
Object.assign(expected.native,{XY_line_automorphism_checked:true,mirrored_actual_matching_checks:432,mirrored_matching_gate_complete:true});
Object.assign(expected.public,{mirrored_fresh_rows:102,mirrored_planar_local_games:510,mirrored_actual_certificate_checks:432,mirrored_row_witnesses:102,mirrored_selected_bindings:330,mirrored_row_witness_records:mirroredWitnesses,mirrored_row_witness_sha256:digest(mirroredWitnesses),mirrored_binding_sha256:digest(mirroredBindings),mirrored_certificates_fresh:true});
Object.assign(expected.runtime,{runtime_H6_starts:2,runtime_H7_interfaces:226,runtime_initial_counter_interfaces:222,canonical_H6_starts:1,canonical_H7_interfaces:113,canonical_initial_counter_interfaces:111,initial_counter_case_scope:"canonical_root",
 mirrored:{runtime_H6_starts:1,runtime_H7_interfaces:113,runtime_initial_counter_interfaces:111,pending_callbacks:4360,safeNext_checks:4400,initial_H7_records:mi,initial_counter_records:mc,initial_H7_sha256:digest(mi),initial_counter_sha256:digest(mc),safeNext_sha256:digest(ms),pending_callbacks_sha256:digest(mp),ordinary_fixture_initial_cells:counter.map(v=>xy(v[0])),ordinary_fixture_step_bound:56,exact_XY_state_projection_checked:true,all_mirrored_actual_X_before_O_checked:true,actual_free_cell_rank_checked:true}});
Object.assign(expected.guards,{mirrored_issued_state_guards_checked:true,mirrored_full_pass_rank:[3,1,0]});
expected.mirrored_rows=r.mirrored.rows;expected.mirrored_certificate_terminal_validity_replayed=false;

return {files,expected:u.encoded(expected)};
}