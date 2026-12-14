function testCompanion026ActualBinding(make,decode,check,frame,u,refs,expectedBindingPin){
"use strict";
u.checked(u.bytes(refs.source_binding),expectedBindingPin,4096);
const binding=u.parse(refs.source_binding),cases=[];
for(const complete of[true,false]){
 const f=make(u,refs,complete),wire=frame(f.decoded.bundle,u),decoded=decode(wire.log,u,refs,f.observed),result=check(decoded,u,refs,f.observed),expected="partial_candidate_pools";
 u.ok(result.classification===expected&&result.source_completion_accepted===false&&result.native_or_public_certificate_replay===false&&result.target_count_total===170&&result.unknown_targets_total===(complete?100:170)&&result.candidate_covered_targets_total===(complete?70:0),"Actual-bound synthetic result");
 u.ok(u.same(result.source,binding.source)&&u.same(result.source_binding,u.rawMeta(u.bytes(refs.source_binding))),"Actual binding retained");
 cases.push({name:complete?"actual_bound_synthetic_all_regular_covered":"actual_bound_synthetic_all_unknown",pass:true,classification:result.classification,candidate_covered:result.candidate_covered_targets_total,unknown:result.unknown_targets_total});
}
const f=make(u,refs,true),wire=frame(f.decoded.bundle,u);f.observed.job_id++;
let rejected=false,calls=0;const wrapped={...u,gunzip64(...args){calls++;return u.gunzip64(...args);}};
try{decode(wire.log,wrapped,refs,f.observed);}catch{rejected=true;}
u.ok(rejected&&calls===0,"Wrong original job before inflate");cases.push({name:"actual_bound_wrong_job_rejected_before_inflate",pass:true,inflate_calls:calls});
return{format:"COMPANION-DISCOVERY026-ACTUAL-BINDING-SYNTHETIC-TESTS-V1",synthetic_only:true,passed:3,total:3,source_binding:u.rawMeta(u.bytes(refs.source_binding)),source:binding.source,original026_source_outputs_read:false,native_or_public_certificate_replay:false,source_completion_accepted:false,cases};
}
