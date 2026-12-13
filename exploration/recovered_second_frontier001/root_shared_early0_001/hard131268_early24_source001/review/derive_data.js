function deriveHard24ColdData(u,g,bind,refs){
const check=(x,m)=>{if(!x)throw Error(m);},a=JSON.parse(refs.authority),r=JSON.parse(bind(u,g,refs.candidates)),P=a.prefix;
check(a.format==="HARD131268-EARLY24-AUTHORITY-V1"&&a.expected_candidate_rows===105&&a.concrete_Lean_instance===false,"Authority scope");
check(Object.keys(a.files).length===32&&Object.keys(a.code).length===10&&Object.keys(a.runtime_inputs).length===18&&Object.keys(a.native_inputs).length===2,"Static closure");
check(u.same(u.rawMeta(u.bytes(refs.candidates)),{bytes:a.candidate_input.bytes,sha256:a.candidate_input.sha256}),"Candidate bytes");
const part=p=>({bytes:p.bytes,sha256:p.sha256}),initial=Object.fromEntries(Object.entries(a.files).map(([p,v])=>[p,part(v)]));
initial[P+"/authority.json"]=u.rawMeta(u.bytes(refs.authority));
check(Object.keys(initial).length===33,"Initial closure");
let policies="",rows=[];
for(let i=0;i<r.rows.length;i++){const raw=u.encoded(r.rows[i]);rows.push({token:i+1,frame:r.rows[i][0],offset:u.bytes(policies).length,...u.rawMeta(u.bytes(raw))});policies+=raw;}
const description={format:"HARD131268-EARLY24-DATA-V1",candidate_only:true,complete_source:false,scope:a.scope,proof_inputs:initial,statistics:a.statistics};
const index={format:"HARD131268-EARLY24-INDEX-V1",candidate_only:true,complete_source:false,scope:a.scope,policies:u.rawMeta(u.bytes(policies)),rows,bindings:r.bindings,row_witnesses:r.row_witnesses};
const files={"source.json":u.encoded(description),"index.json":u.encoded(index),"policies.jsonl":policies,"source.txt":r.normalized},pins=Object.fromEntries(Object.entries(files).map(([p,v])=>[p,u.rawMeta(u.bytes(v))]));
const digest=rows=>u.rawMeta(u.bytes(rows.map(v=>u.encoded(v)).join(""))).sha256;
const bindings=r.bindings.map(v=>[v.frame,v.index,v.cell,v.token,v.reply]),witnesses=r.row_witnesses.map(w=>[w.token,w.frame,w.index,w.cell,r.rows[w.token-1][1][0].find(p=>!a.scope.frames[w.frame].before_o.includes(p))]);
const initialH7=a.scope.frames[0].variables.map(xp=>{if(xp===90)return[xp,30,"counter",111,0];const v=r.bindings.find(v=>v.frame===0&&v.cell===xp);check(v,"H7 cell");return[xp,v.reply,"single",111,v.token];});
const x7=[0,1,20,60,90,100,120],o7=[4,24,30,31,33,62,91],counter=[],safe=[],pending=[];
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
check(counter.length===111&&safe.length===3300&&pending.length===3270,"Exact counter interfaces");
const guardNames=["initial_endpoint_preserves_finite_book_identity","first_adopted_book_step_enters_pure_policy","rank_mutation","equal_value_outer_container_replacement","virtual_book_frame_mutation","pure_mask_value_mutation","equal_value_nested_list_replacement","equal_value_payload_replacement","set_type_replacement","unissued_equal_virtual_replacement","unissued_and_foreign_states_rejected","wrong_root_and_illegal_X_rejected","closed_family_rejected","actual_X_win_rejected_before_O_or_public_access","premature_pure_pass_rejected","full_virtual_pass_preserves_actual_rank_3_1_0","mixed_virtual_None_and_reply_rejected","incomplete_virtual_pass_rejected","virtual_weak_key_has_no_self_retention","nested_runtime_and_gate_cache_exception_restoration","authenticated_parent_hook_checked"];
const expected={format:"HARD131268-EARLY24-PREOUTPUT-EXPECTED-V1",source_execution_claim:false,initial_inputs:initial,data:pins,scope:a.scope,statistics:a.statistics,rows:r.rows,bindings:r.bindings,row_witnesses:r.row_witnesses,selected_tokens:[...new Set(r.bindings.map(v=>v.token))].sort((a,b)=>a-b),native:{support_rows:105,selected_bindings:330,frame_rows:[34,33,38],frame_bindings:[112,109,109],row_board_pairs_examined:11547,unresolved:0,used_supports:96,forced_leaf_bindings:7,actual_H7_interfaces:113,special_X7:90,special_O7:30},
public:{fresh_rows:105,planar_local_games:525,actual_certificate_checks:435,row_witnesses:105,selected_bindings:330,row_witness_records:witnesses,row_witness_sha256:digest(witnesses),binding_sha256:digest(bindings)},
runtime:{initial_H7_records:initialH7,initial_counter_records:counter,initial_H7_sha256:digest(initialH7),initial_counter_sha256:digest(counter),safeNext_sha256:digest(safe),pending_callbacks_sha256:digest(pending),initial_counter_cases:{endpoint:2,equal:79,unequal:30,full_pass:0},initial_unequal_safeNext_checks:3300,pending_counter_callbacks:3270,pending_actual_OWIN:3240,pending_pure_handoffs:30,initial_opaque_adoptions:32,pure_fixture_steps:5738,pure_fixture_domains:r.row_witnesses.map(w=>({token:w.token,frame:w.frame,index:w.index,cell:w.cell,virtual_steps:w.frame===0?56:54})),ordinary_fixture_initial_cells:counter.map(v=>v[0]),ordinary_fixture_step_bound:56},
guards:{checks:guardNames,checks_count:21,mutations_rejected_before_public_access:8,synthetic_full_pass_rank:[3,1,0],synthetic_transition_guards_are_not_certificate_premises:true},
phases:["assemble","native","public","runtime","guards","aggregate"],complete_outputs:["source.json","index.json","policies.jsonl","source.txt","native.json","certificates.json","runtime.json","guards.json","selection.json","assembly.json","verified.json","performance.json","default_contract.json","driver_report.json","termination_preflight.json","assemble.log","native.log","public.log","runtime.log","guards.log","aggregate.log","$PREFIX/complete.json"].sort(),
expected_closures:{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43},certificate_terminal_validity_replayed:false,metadata_only_expected_after_fresh_producer_execution:true};
check(expected.selected_tokens.length===96&&expected.complete_outputs.length===22,"Rows/output census");
return {files,expected:u.encoded(expected)};
}