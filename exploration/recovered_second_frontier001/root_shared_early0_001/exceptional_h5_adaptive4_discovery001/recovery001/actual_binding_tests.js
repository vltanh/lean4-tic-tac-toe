function testExceptionalAdaptive4Binding(u,g,refs,make,pack,gzip,decode,consume,bindingRaw){
"use strict";
const f=make(u,g,refs,"empty",bindingRaw),p=pack(f,u,gzip),d=decode(p.log,u,f.observed,bindingRaw),r=consume(d,f.observed,refs,u);
u.ok(r.status==="RECOVERED_CANDIDATES_ONLY"&&r.shared_unknown===449&&r.callback_unknown===452&&r.complete_candidate_books===0,"Synthetic exact-ID positive");
let wrongJob=false,wrongPath=false;
try{decode(p.log,u,{...f.observed,job_id:f.observed.job_id+1},bindingRaw);}catch(e){wrongJob=String(e.message||e)==="Observed exact source";}
const b=u.parse(bindingRaw);b.output+="-wrong";
try{decode(p.log,u,f.observed,u.encoded(b));}catch(e){wrongPath=String(e.message||e)==="Binding output and unread premise";}
u.ok(wrongJob&&wrongPath,"Exact-ID negative boundaries");
return{format:"EXCEPTIONAL-H5-ADAPTIVE4-SYNTHETIC-BINDING-TESTS-V1",synthetic_only:true,original_outputs_read:false,binding:u.rawMeta(u.bytes(bindingRaw)),cases:3,passed:3,positive_unknown_targets:r.shared_unknown,wrong_job_rejected:wrongJob,wrong_output_rejected:wrongPath};
}