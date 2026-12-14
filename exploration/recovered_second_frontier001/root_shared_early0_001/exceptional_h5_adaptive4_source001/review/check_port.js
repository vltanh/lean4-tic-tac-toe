function checkExceptional4ExactPort(u,git,refs){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),ledger=u.parse(refs.ledger),spec=u.parse(refs.authority),oldSpec=u.parse(refs.baseline_authority),freeze=u.parse(refs.freeze);
eq(ledger.format,"EXCEPTIONAL4-EXACT-MIXED-PRODUCTION-PORT-V1","Port format");
eq(Object.keys(refs).sort(),["authority","baseline","baseline_authority","freeze","ledger","target"],"Exact port reference roster");
for(const[k,p]of [["authority",ledger.target_authority],["baseline_authority",ledger.baseline_authority],["freeze",ledger.production_freeze]]){u.checked(u.bytes(refs[k]),p,1<<20);ok(git.gitBlob(refs[k])===p.git_blob,"Port identity "+k);}
eq(Object.keys(refs.baseline).sort(),["hard24","repaired_three"],"Both exact baselines");
eq(Object.keys(refs.target).length,11,"Target11");eq(ledger.entries.length,22,"Two11-file exact transforms");
const totals={hard24:{files:0,groups:0,added_lines:0,removed_lines:0},repaired_three:{files:0,groups:0,added_lines:0,removed_lines:0}},seen=new Set(),results=[];
for(const e of ledger.entries){
 ok(Object.hasOwn(totals,e.template),"Known template");const key=e.template+":"+e.target.path;ok(!seen.has(key),"Unique port entry");seen.add(key);
 const old=refs.baseline[e.template][e.baseline.path],actual=refs.target[e.target.path];ok(typeof old==="string"&&typeof actual==="string","Named source");
 u.checked(u.bytes(old),e.baseline,1<<20);u.checked(u.bytes(actual),e.target,1<<20);
 ok(git.gitBlob(old)===e.baseline.git_blob&&git.gitBlob(actual)===e.target.git_blob,"Both Git blobs");
 const lines=old.split("\n"),out=[];let cursor=0;
 for(const h of e.groups){
  ok(Number.isInteger(h.old_line_zero_based)&&h.old_line_zero_based>=cursor&&h.old_line_zero_based<=lines.length,"Ordered exact hunk");
  ok(Array.isArray(h.before)&&Array.isArray(h.after)&&h.before.every(s=>typeof s==="string")&&h.after.every(s=>typeof s==="string"),"String hunk lines");
  eq(lines.slice(h.old_line_zero_based,h.old_line_zero_based+h.before.length),h.before,"Exact removed bytes");
  out.push(...lines.slice(cursor,h.old_line_zero_based),...h.after);cursor=h.old_line_zero_based+h.before.length;
  totals[e.template].groups++;totals[e.template].added_lines+=h.after.length;totals[e.template].removed_lines+=h.before.length;
 }
 out.push(...lines.slice(cursor));eq(out.join("\n"),actual,"Exact resulting source");totals[e.template].files++;
 results.push({template:e.template,path:e.target.path,git_blob:e.target.git_blob,groups:e.groups.length,exact:true});
}
for(const t of Object.keys(totals))eq(totals[t].files,11,"Complete template transform");
const find=(o,n)=>{const keys=Object.keys(o).filter(p=>p.endsWith("/"+n));ok(keys.length===1,"Unique source "+n);return o[keys[0]];};
const src=find(refs.target,"source.py"),v=find(refs.target,"verify.py"),common=find(refs.target,"common.py"),delivery=find(refs.target,"delivery.py"),workflow=Object.entries(refs.target).find(([p])=>p.endsWith(".yml"))[1];
const oldSource=find(refs.baseline.repaired_three,"source.py"),hardSource=find(refs.baseline.hard24,"source.py"),oldVerify=find(refs.baseline.repaired_three,"verify.py");
const method=(s,n)=>{const start=s.indexOf("    def "+n+"(");ok(start>=0,"Method "+n);const tail=s.slice(start+1),end=tail.search(/\n    (?:def |@)/);return s.slice(start,end<0?s.length:start+1+end+1);};
for(const n of ["_public","_json_refs","_virtual_seal","_same_seal","_check_virtual","_virtual","_state_seal","_check_state","_ordinary","_row","_leaf","_virtual_step","max_remaining","pin_check","completed_receipt","proof_inputs","close"])eq(method(src,n),method(oldSource,n),"Unchanged repaired primitive "+n);
const pending=hardSource.slice(hardSource.indexOf('        if state.kind=="pending":'),hardSource.indexOf("        left,right=state.policy\n"));
ok(pending.length>100&&src.includes(pending),"Accepted Hard24 pending response unchanged");u.checked(u.bytes(pending),ledger.accepted_pending_branch);
ok(!src.includes('value.kind=="book"')&&!src.includes("left,right=state.policy"),"No unrelated two-endpoint preview policy");
ok(src.includes('return d.B,self._issue(xx,state.o|{d.B},"pending",[d.A,q,value])')&&src.includes('q,value=self._leaf(1,d.SELECTED[1][0])'),"Exact single-hole entry route");
ok(src.includes('assert type(a) is int and a==d.A and type(q) is int and q==d.FORCED_REPLY')&&src.includes('assert value.x==x|{a} and value.o==o|{q}'),"Issued future handoff seal and board");
const step=method(src,"step"),sealAt=step.indexOf('self._check_state(state)'),xAt=step.indexOf('xx=state.x|{xp}'),winAt=step.indexOf('assert not d.won(xx)'),publicAt=step.indexOf('self._public()');ok(sealAt>=0&&xAt>sealAt&&winAt>xAt&&publicAt>winAt,"Actual X wins rejected before public access");
ok(src.includes('rank=0 if kind in ("OWIN","DRAW") else len(d.BOARD-x-o)')&&src.includes('assert 0<=rank<=113'),"Actual free-cell rank and terminal0");
const slice=(s,a,b)=>{const start=s.indexOf(a),end=s.indexOf(b,start);ok(start>=0&&end>start,"Preserved block bounds");return s.slice(start,end+b.length);};
const drawA="    fx=frozenset(",drawB='    checks.append("full_pure_pass_preserves_actual_rank_1_0")';
eq(slice(v,drawA,drawB),slice(oldVerify,drawA,drawB),"Entire accepted synthetic DRAW guard unchanged");
const probeA="    for argument in (out,None):",probeB='    checks.append("incomplete_constructors_disposed_and_collected")';
eq(slice(v,probeA,probeB),slice(oldVerify,probeA,probeB),"Failed completed constructors disposed and collected");
ok(v.includes("family.close();gc.collect();assert family._closed and family._stream is None"),"Aggregate closes live family before envelopes");
for(const block of ["del nv,nn;gc.collect()","del cc;gc.collect()","del pure,ordinary,rr;gc.collect()","del gg;gc.collect()","reference=weakref.ref(completed);del completed;gc.collect();assert reference() is None"])ok(v.includes(block),"Lifetime repair "+block);
const flags=["all_local_games_fresh","all_native_matchings_fresh","all_public_bindings_fresh","ordinary_X_before_O_checked","virtual_O_wins_do_not_stop","all_initial_interfaces_replayed","actual_free_cell_rank_checked","opaque_descendant_identity_preserved","issued_state_mutations_rejected","runtime_restored_after_nested_exception","ordinary_terminal_stops","literal_H6_start_checked","all_counter_H8_interfaces_replayed","forced_handoff_identity_preserved","actual_counter_OWIN_checked","failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"],guards=["incomplete_constructors_disposed_and_collected","uncompleted_receipt_interfaces_rejected","literal_start_checked","single_hole_counter_issued_state_and_identity","counter_OWIN_stops","invalid_pending_constructor_rejected","issued_actual_rank_change","issued_root_selector_change","actual_x_container_type_replacement","unissued_equal_virtual_replacement","pure_certificate_bit_change","pure_certificate_equal_container_replacement","pure_x_list_change","pure_kind_change","pending_endpoint_change","pending_reply_change","pending_equal_container_replacement","pending_unissued_future_replacement","pending_future_x_change","pending_future_certificate_bit_change","pending_rank_change","unissued_and_foreign_states_rejected","wrong_root_and_illegal_X_rejected","closed_family_rejected","actual_X_win_rejected_before_O_or_public_access","premature_pure_pass_rejected","full_pure_pass_preserves_actual_rank_1_0","actual_OWIN_terminal_stops","virtual_weak_key_has_no_self_retention","nested_runtime_and_gate_cache_exception_restoration","authenticated_parent_hook_checked"];
const parsedFlags=JSON.parse("["+common.match(/COMPLETE_FLAGS=\(([^]*?)\)\ndef scope/)[1]+"]");
eq(parsedFlags,flags,"Exact18 completion flags");
for(const flag of ledger.mandatory_lifetime_flags)ok(flags.includes(flag)&&v.includes('"'+flag+'":True')&&delivery.includes('"'+flag+'"'),"Mandatory lifetime default propagation "+flag);
for(const flag of ["forced_handoff_identity_preserved","actual_counter_OWIN_checked"])ok(v.includes('"'+flag+'":True')&&delivery.includes('"'+flag+'"'),"Mixed default propagation "+flag);
const parsedGuards=JSON.parse("["+v.slice(v.indexOf("GUARD_CHECKS=(")+14,v.indexOf(")\ndef guards("))+"]");eq(parsedGuards,guards,"Exact31 guards");
ok(v.includes('len(checks)==31')&&v.includes('"mutations_rejected_before_public_access":15'),"Changed-state mutation census");
ok(common.includes('assert size<=245760,("Exceptional4 verification RSS cap",size)'),"Unchanged245760 KiB outer current-resident cap");
ok(v.includes('phase_envelopes_released_after_validation')&&v.includes('for argument,expected in ((out,explicit_inputs),(None,default_inputs)):'),"Both real completed constructors checked");
const ren=s=>s.replaceAll("EXCEPTIONAL-H5-ADAPTIVE3","EXCEPTIONAL-H5-ADAPTIVE4").replaceAll("EXCEPTIONAL_H5_ADAPTIVE3","EXCEPTIONAL_H5_ADAPTIVE4").replaceAll("exceptional_h5_adaptive3","exceptional_h5_adaptive4").replaceAll("Exceptional3","Exceptional4").replaceAll("exceptional3","exceptional4");
eq(find(refs.target,"driver.py"),ren(find(refs.baseline.repaired_three,"driver.py")).replace("Cold three-book ordinary gate","Cold fourth-book mixed ordinary gate"),"Driver timers/process lifecycle unchanged");
eq(spec.runtime_inputs,oldSpec.runtime_inputs,"18 exact public runtime inputs");eq(spec.native_inputs,oldSpec.native_inputs,"Two exact native inputs");eq(spec.theorem_input,oldSpec.theorem_input,"Exact generic theorem input");
eq(spec.scope,ledger.target_scope,"Exact declared local scope");eq(spec.basis,ledger.target_basis,"Current basis");eq(spec.expected_closures,{static:32,initial:33,prepared:37,receipt:41,explicit:42,default:43},"Exact closure");
eq([Object.keys(spec.code).length,Object.keys(spec.files).length,spec.existing_files.length,spec.new_files.length],[10,32,21,11],"Own/static/existing/new input counts");
eq([...spec.existing_files,...spec.new_files].sort(),Object.keys(spec.files).sort(),"Exact static roster");
for(const[p,pin]of Object.entries(spec.code)){ok(Object.hasOwn(refs.target,p),"Target code");u.checked(u.bytes(refs.target[p]),pin);ok(git.gitBlob(refs.target[p])===pin.git_blob,"Authority code hash");eq(u.pin(spec.files[p]),u.pin(pin),"Static code pin");}
eq(freeze.authority,ledger.target_authority,"Production freeze authority");ok(freeze.synthetic_tests_started===false&&freeze.native_execution_claimed===false&&freeze.ordinary_source_accepted===false,"Unexecuted freeze");
const expectedPush=[...Object.keys(spec.code),spec.candidate_input.path,spec.prefix+"/authority.json",".github/workflows/exceptional_h5_adaptive4_source001.yml"].sort();
const actualPush=[...workflow.matchAll(/^      - '([^']+)'$/gm)].map(m=>m[1]).sort();eq(actualPush,expectedPush,"Exact push path filter");
ok(workflow.includes("AUTHORITY_SHA256: "+ledger.target_authority.sha256)&&workflow.includes('assert spec["basis"]=="'+spec.basis+'"'),"Workflow binds current authority and basis");
ok(workflow.includes("branches: [research/five-cube-recovery-checkpoint]")&&workflow.includes("contents: read")&&workflow.includes("persist-credentials: false"),"Scoped read-only workflow");
return{format:"EXCEPTIONAL4-EXACT-PORT-AUDIT-V1",source_execution_claimed:false,ordinary_source_accepted:false,all_exact:true,templates:totals,files_per_template:11,accepted_hard24_pending_branch_unchanged:true,unchanged_repaired_primitives:17,synthetic_DRAW_fixture_entire_block_unchanged:true,all_three_lifetime_repairs_preserved:true,outer_rss_cap_kib:245760,driver_lifecycle_and_timers_unchanged:true,dependency_files_unchanged:21,completion_flags:18,guards:31,guard_mutations:15,closure:spec.expected_closures,push_filter_paths:actualPush.length,results};
}
