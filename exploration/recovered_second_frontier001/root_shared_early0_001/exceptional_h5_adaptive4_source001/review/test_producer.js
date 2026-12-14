function testExceptional4Producer(u,git,raws){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),clone=x=>JSON.parse(JSON.stringify(x)),out=[];
const pin=(raw,old)=>({...old,...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(raw)});
const derive=eval("("+raws.deriver+")"),port=eval("("+raws.port_checker+")");
const positive=derive(u,git,raws.input);eq(positive.audit,u.parse(raws.expected_input_audit),"Fresh input positive control");
out.push({name:"fresh_input_positive_control",accepted:true});
eq(port(u,git,raws.port),u.parse(raws.expected_port_audit),"Exact dual-port positive control");
out.push({name:"exact_port_positive_control",accepted:true});
function inputNegative(name,change,expected){
 const r=clone(raws.input),objects={};for(const k of ["authority","candidates","direct112","counter"])objects[k]=u.parse(r[k]);
 change(objects);
 r.candidates=u.encoded(objects.candidates);
 if(r.candidates!==raws.input.candidates){
  const p=pin(r.candidates,objects.authority.candidate_input);objects.authority.candidate_input=p;
  objects.authority.files[p.path]={bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob};
 }
 for(const k of ["authority","direct112","counter"])r[k]=u.encoded(objects[k]);
 const a=raws.deriver.indexOf("const PINS=")+11,b=raws.deriver.indexOf(",ok=u.ok",a),old=JSON.parse(raws.deriver.slice(a,b));
 const pins=Object.fromEntries(Object.entries(old).map(([k,p])=>[k,pin(r[k],p)]));
 const recoded=raws.deriver.slice(0,a)+JSON.stringify(pins)+raws.deriver.slice(b);
 let message=null;try{eval("("+recoded+")")(u,git,r);}catch(e){message=String(e.message||e);}
 ok(message!==null&&message.includes(expected),"Expected semantic input rejection "+name+": "+message);
 out.push({name,rejected:true,layer:"rehash_bound_input_semantics",reason:message});
}
inputNegative("foreign_authority_family",o=>o.authority.format="EXCEPTIONAL-H5-ADAPTIVE3-AUTHORITY-V1","Authority format");
inputNegative("global_H6_completion_claim",o=>o.authority.whole_H6_router_complete=true,"Limited unexecuted authority");
inputNegative("wrong_actual_X6_root",o=>o.authority.scope.roots[0].x6=[0,1,60,90,93,120],"Exact mixed ordinary scope");
inputNegative("logical_rank_replaces_actual_rank",o=>o.authority.scope.rank_semantics="child_logical_rank","Exact mixed ordinary scope");
inputNegative("wrong_outer_start_rank",o=>o.authority.scope.max_start_remaining=111,"Exact mixed ordinary scope");
inputNegative("wrong_forced_handoff_rank",o=>o.authority.scope.counter.forced_handoff_remaining=111,"Exact mixed ordinary scope");
inputNegative("nonzero_actual_terminal_rank",o=>o.authority.scope.counter.terminal_remaining=1,"Exact mixed ordinary scope");
inputNegative("all_first_callbacks_claimed_pure",o=>o.authority.scope.pure_children_only=true,"Exact mixed ordinary scope");
inputNegative("three_or_four_book_count_in_local_gate",o=>o.authority.statistics.H6_roots=4,"Exact declared statistics");
inputNegative("default_closure_omits_descriptor",o=>o.authority.expected_closures.default=42,"Exact closures");
inputNegative("candidate_validity_inheritance",o=>o.authority.candidate_inputs_supply_no_validity=false,"Limited unexecuted authority");
inputNegative("counter93_inserted_into_direct_selected_domain",o=>{o.candidates.frames[0].selected_indices[0]=82;},"Exact selected callback domain");
inputNegative("all_raw_counter_X8_selected_as_pure",o=>o.candidates.frames[1].selected_indices=Array.from({length:111},(_,i)=>i),"Exact selected callback domain");
inputNegative("direct_row_order_changed",o=>o.candidates.frames[0].supports.reverse(),"Exact sorted proposal projection");
inputNegative("forced_candidate_mask_bit_changed",o=>o.candidates.frames[1].supports[0][2][0]^=1,"Exact sorted proposal projection");
inputNegative("wrong_counter_O7",o=>o.counter.O7=33,"Actual counter timing");
inputNegative("wrong_forced_X8_endpoint",o=>o.counter.continuation_response.when_X8=35,"Actual counter timing");
inputNegative("wrong_forced_O8_reply",o=>o.counter.continuation_response.O8=42,"Actual counter timing");
inputNegative("wrong_immediate_OWIN_reply",o=>o.counter.terminal_response.O8=32,"Exact actual terminal response");
inputNegative("different_direct_book_identity",o=>o.direct112.book_id="H5_91_X6_90","Sole literal book");
const lineHunks=function lineHunks(before,after){
 const a=before.split("\n"),b=after.split("\n"),n=a.length,m=b.length,dp=new Uint32Array((n+1)*(m+1)),w=m+1;
 for(let i=n-1;i>=0;i--)for(let j=m-1;j>=0;j--)dp[i*w+j]=a[i]===b[j]?dp[(i+1)*w+j+1]+1:Math.max(dp[(i+1)*w+j],dp[i*w+j+1]);
 const groups=[];let i=0,j=0,h=null;
 function flush(){if(h){groups.push(h);h=null;}}
 while(i<n||j<m){
  if(i<n&&j<m&&a[i]===b[j]){flush();i++;j++;continue;}
  if(!h)h={old_line_zero_based:i,before:[],after:[]};
  if(i<n&&(j===m||dp[(i+1)*w+j]>=dp[i*w+j+1]))h.before.push(a[i++]);else h.after.push(b[j++]);
 }
 flush();return groups;
};
function rebindPort(r){
 const ledger=u.parse(r.ledger),spec=u.parse(r.authority),freeze=u.parse(r.freeze),oldAuthority=ledger.target_authority;
 for(const path of Object.keys(spec.code)){
  const p=pin(r.target[path],{path});spec.code[path]={bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob};spec.files[path]=spec.code[path];
 }
 r.authority=u.encoded(spec);const ap=pin(r.authority,oldAuthority);
 const wp=Object.keys(r.target).find(p=>p.endsWith(".yml"));r.target[wp]=r.target[wp].replaceAll(oldAuthority.sha256,ap.sha256);
 freeze.authority=ap;freeze.workflow=pin(r.target[wp],freeze.workflow);
 freeze.files=freeze.files.map(p=>p.path===ap.path?ap:Object.hasOwn(r.target,p.path)?pin(r.target[p.path],p):p);
 r.freeze=u.encoded(freeze);ledger.target_authority=ap;ledger.production_freeze=pin(r.freeze,ledger.production_freeze);
 for(const e of ledger.entries){e.target=pin(r.target[e.target.path],e.target);e.groups=lineHunks(r.baseline[e.template][e.baseline.path],r.target[e.target.path]);}
 r.ledger=u.encoded(ledger);
}
function portNegative(name,file,change,expected){
 const r=clone(raws.port),path=Object.keys(r.target).find(p=>p.endsWith("/"+file));ok(path,"Test source path");
 const before=r.target[path];r.target[path]=change(before);ok(r.target[path]!==before,"Mutation applied "+name);rebindPort(r);
 let message=null;try{port(u,git,r);}catch(e){message=String(e.message||e);}
 ok(message!==null&&message.includes(expected),"Expected semantic port rejection "+name+": "+message);
 out.push({name,rejected:true,layer:"rehash_bound_exact_port_semantics",reason:message});
}
portNegative("outer_cap_silently_raised","common.py",s=>s.replace("assert size<=245760","assert size<=393216"),"Unchanged245760");
portNegative("Hard24_pending_OWIN_reply_changed","source.py",s=>s.replace('return a,self._issue(xx,state.o|{a},"OWIN",None)','return d.B,self._issue(xx,state.o|{a},"OWIN",None)'),"Accepted Hard24 pending");
portNegative("X_win_check_moved_out_of_actual_step","source.py",s=>s.replace('xx=state.x|{xp};assert not d.won(xx),"X wins before the O reply"','xx=state.x|{xp};assert True,"X wins before the O reply"'),"Actual X wins rejected");
portNegative("issued_state_seal_disabled","source.py",s=>s.replace('self._same_seal(self._state_seal(state),self._issued[state])','pass # changed issued-state check'),"Unchanged repaired primitive _check_state");
portNegative("failed_constructor_lifetime_flag_removed","common.py",s=>s.replace('"failed_constructor_probe_disposal_checked",',""),"Exact18 completion flags");
portNegative("aggregate_live_family_not_closed","verify.py",s=>s.replace("family.close();gc.collect();assert family._closed and family._stream is None","gc.collect()"),"Aggregate closes live family");
portNegative("phase_envelope_retained","verify.py",s=>s.replace("del gg;gc.collect()","gc.collect()"),"Lifetime repair del gg");
portNegative("default_constructor_omitted","verify.py",s=>s.replace("for argument,expected in ((out,explicit_inputs),(None,default_inputs)):","for argument,expected in ((out,explicit_inputs),):"),"Both real completed constructors");
portNegative("regressed_synthetic_DRAW_cell112","verify.py",s=>s.replace("106,108,110,112,113,114","106,108,110,41,113,114"),"Entire accepted synthetic DRAW");
portNegative("workflow_push_scope_broadened","exceptional_h5_adaptive4_source001.yml",s=>s.replace("  workflow_dispatch:","      - '**'\n  workflow_dispatch:"),"Exact push path filter");
portNegative("managed_process_cleanup_removed","driver.py",s=>s.replace("                stop(proc)","                pass"),"Driver timers/process lifecycle");
return{format:"EXCEPTIONAL4-PREOUTPUT-PRODUCER-TEST-RESULTS-V1",tests:out.length,passed:out.length,failed:0,positive_controls:2,input_semantic_negatives:20,port_semantic_negatives:11,all_negatives_rehashed_before_semantic_checks:true,production_code_changed_by_tests:false,Python_or_native_executed:false,source_execution_claimed:false,ordinary_source_accepted:false,original_endpoint_reads:0,results:out};
}
