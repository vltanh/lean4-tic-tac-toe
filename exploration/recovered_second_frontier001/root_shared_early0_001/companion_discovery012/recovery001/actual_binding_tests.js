function testCompanion012ActualBinding(make,decode,check,frame,u,refs){
"use strict";
u.checked(u.bytes(refs.source_binding),{bytes:475,sha256:"7a40e0182016a07301b48382473d322e313b01bcb981fb1da95a01efe19765f7"});
const binding=u.parse(refs.source_binding),cases=[];
for(const complete of[true,false]){
 const f=make(u,refs,complete),wire=frame(f.decoded.bundle,u),decoded=decode(wire.log,u,refs,f.observed),result=check(decoded,u,refs,f.observed),expected=complete?"complete_candidate_pools":"partial_candidate_pools";
 u.ok(result.classification===expected&&result.source_completion_accepted===false&&result.native_or_public_certificate_replay===false&&result.target_count_total===60395,"Actual-bound synthetic result");
 u.ok(u.same(result.source,binding.source)&&u.same(result.source_binding,u.rawMeta(u.bytes(refs.source_binding))),"Actual binding retained");
 cases.push({name:complete?"actual_bound_synthetic_complete_shape":"actual_bound_synthetic_all_unknown",pass:true,classification:result.classification,candidate_covered:result.candidate_covered_targets_total,unknown:result.unknown_targets_total});
}
const f=make(u,refs,true),wire=frame(f.decoded.bundle,u);f.observed.job_id++;
let rejected=false,calls=0;const wrapped={...u,gunzip64(...args){calls++;return u.gunzip64(...args);}};
try{decode(wire.log,wrapped,refs,f.observed);}catch{rejected=true;}
u.ok(rejected&&calls===0,"Wrong original job before inflate");cases.push({name:"actual_bound_wrong_job_rejected_before_inflate",pass:true,inflate_calls:calls});
return{format:"COMPANION-DISCOVERY012-ACTUAL-BINDING-SYNTHETIC-TESTS-V1",synthetic_only:true,passed:3,total:3,source_binding:u.rawMeta(u.bytes(refs.source_binding)),source:binding.source,original_source_outputs_read:false,native_or_public_certificate_replay:false,source_completion_accepted:false,cases};
}
