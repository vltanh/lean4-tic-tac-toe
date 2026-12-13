function testEarlierParent106Inputs(audit,u,git,refs){
"use strict";const results=[],base=audit(u,git,refs);results.push({name:"valid330_domain_and79_reconstructed_imports",pass:true});function test(name,mutate){const copy={...refs,derive_refs:{...refs.derive_refs}};mutate(copy);let rejected=false,message="";try{audit(u,git,copy);}catch(e){rejected=true;message=String(e.message).slice(0,200);}u.ok(rejected,name);results.push({name,pass:true,rejected,message});}function json(r,k,change){const v=u.parse(r[k]);change(v);r[k]=u.encoded(v);}
test("stale_original_parent100_rejected",r=>json(r,"targets",v=>v.X6=v.X6.map(x=>x===106?100:x)));
test("source_completion_claim_rejected",r=>json(r,"pins",v=>v.complete_source=true));
test("longer_frame_deadline_rejected",r=>{json(r,"pins",v=>v.bounds.frame_deadline_seconds=[180,180,180]);json(r,"contract",v=>v.bounds.frame_deadline_seconds=[180,180,180]);});
test("dropped_virtual_child_rejected",r=>json(r,"seeds",v=>v.frames[1].selected_indices.pop()));
test("altered_proposal_origin_rejected",r=>{const v=u.parse(r.derive_refs.candidate);v.frames[0].origins[0].source_row++;r.derive_refs.candidate=u.encoded(v);});
test("unreviewed_worker_change_rejected",r=>{r.worker+="\n# unreviewed byte\n";});
test("old_two_pass_history_rejected",r=>{json(r,"pins",v=>v.bounds.attempt_history_caps=[256,256,256]);json(r,"contract",v=>v.bounds.attempt_history_caps=[256,256,256]);});
return u.encoded({format:"EARLIER-PARENT106-INPUT-TESTS-V1",passed:results.length,total:results.length,results,positive_audit:u.rawMeta(u.bytes(base)),native_or_Python_execution:false,source_completion_accepted:false,original_output_accesses:0});
}
