function testPrimary011Inputs(u,git,audit,original,originalFiles){
"use strict";
const clone=x=>JSON.parse(JSON.stringify(x)),cases=[];
function add(name,change,good=false){cases.push({name,change,good});}
add("intact_frozen_input_port",()=>{},true);
add("historical170_substituted_for_current160",r=>{r.residual=r.math.prior_targets;});
add("new_support_mask_changed",r=>{const c=u.parse(r.candidates);c.supports[0][2][1]^=1;r.candidates=u.encoded(c);});
add("first_fit_token_order_reversed",r=>{const c=u.parse(r.candidate_bindings);c.reverse();r.candidate_bindings=u.encoded(c);});
add("public_first_selected_witness_reversed",r=>{const e=u.parse(r.expected_data);e.fixtures.reverse();r.expected_data=u.encoded(e);});
add("accepted009_summary_substituted_for010",r=>{r.math.accepted010=r.math.accepted009;});
add("current160_mask_reinserts_accepted_leaf",r=>{const c=u.parse(r.math.targets),b=u.b64decode(c.target_mask.base64);b[113711>>3]|=1<<(113711&7);c.target_mask.base64=u.b64encode(b);c.target_mask.sha256=u.sha(b);r.math.targets=u.encoded(c);});
add("native_selected_mask_corrupted",(r,f)=>{f["selected_mask.hpp"]=f["selected_mask.hpp"].replace("0x00","0x01");});
add("stale_five_root_histogram",(r,f)=>{f["verify.py"]=f["verify.py"].replaceAll("[0,0,0,2,0]","[0,0,0,5,0]");});
add("stale_native555_count",(r,f)=>{f["source_check.cpp"]=f["source_check.cpp"].replace("callbacks==222","callbacks==555");});
add("stale_driver10_sample_count",(r,f)=>{f["driver.py"]=f["driver.py"].replace('receipt["runtime_counter_callbacks"]==4','receipt["runtime_counter_callbacks"]==10');});
add("stale_exporter5_root_count",(r,f)=>{f["delivery.py"]=f["delivery.py"].replace('receipt["runtime_pure_handoffs"]==2','receipt["runtime_pure_handoffs"]==5');});
add("X_before_O_guard_removed",(r,f)=>{f["source.py"]=f["source.py"].replace("xx=state.x|{xp};assert not d.won(xx)","xx=state.x|{xp}");});
add("issued_payload_identity_removed",(r,f)=>{f["source.py"]=f["source.py"].replace("state.policy is policy and self._fingerprint(state)==digest","self._fingerprint(state)==digest");});
add("full_board_DRAW_guard_removed",(r,f)=>{f["source.py"]=f["source.py"].replace("assert xx|state.o==d.BOARD and len(xx)==63 and len(state.o)==62 and not d.won(state.o)","assert not d.won(state.o)");});
add("issued_state_cleanup_removed",(r,f)=>{f["source.py"]=f["source.py"].replace("self._issued.clear()","pass");});
add("default_closure_stale44",(r,f)=>{f["verify.py"]=f["verify.py"].replace("assert len(defaults)==45","assert len(defaults)==44");});
add("source_admission_scope_asserted",r=>{const a=u.parse(r.authority);a.whole_H6_router_complete=true;r.authority=u.encoded(a);});
const out=[];for(const c of cases){const r=clone(original),f=clone(originalFiles);c.change(r,f);u.ok(c.good||!u.same(r,original)||!u.same(f,originalFiles),"Mutation setup "+c.name);let rejected=false,error=null,value=null;try{value=audit(u,git,r,f);}catch(e){rejected=true;error=String(e.message||e);}
u.ok(c.good?!rejected&&value.passed===true:rejected,"Expected gate result "+c.name);out.push({name:c.name,expected:c.good?"PASS":"REJECT",observed:rejected?"REJECT":"PASS",passed:true,rejection:error});}
return{format:"PRIMARY011-FOCUSED-IMMUTABLE-INPUT-CONTROLS-V1",passed:true,total:out.length,positive:1,negative:out.length-1,cases:out,production_changed:false,trusted_pin_map_rebound:false,claim:"Tests protect the frozen input/code identities and exact port boundary; they do not emulate Python or replace the fresh source gate.",native_or_Python_executed:false,original_endpoint_reads:0};
}
