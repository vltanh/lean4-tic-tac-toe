async function testExceptional5ActualBinding(u,api,refs,options){
"use strict";options=options||{};
const binding=u.parse(refs.source_binding),fixture=options.fixture||api.make(refs,u,{}),packet=options.packet||api.pack(fixture,u,{});
const observed={...binding.source,job_status:"completed",job_conclusion:"success"},decoded=api.decode(packet.log,u,api.makeSHA);
const plan=api.manifest(decoded,u,refs,observed),transport=await api.stream(decoded,plan,u,api.makeSHA),result=api.check(transport,u,refs,observed);
u.ok(result.sourceCompletionAccepted&&result.H6_roots===3&&result.pure_bindings===339&&result.support_rows===119&&result.counter_H8_interfaces===333&&result.original_files===22&&result.default_input_count===43,"Exact complete bound Exceptional5 pipeline");
u.ok(u.same(result.source,binding.source),"All original numeric/head/workflow fields preserved");
function reject(fn,label){let error=null;try{fn();}catch(e){error=String(e&&e.message||e);}u.ok(error!==null,label);return{pass:true,name:label,error};}
const tests=[{name:"exact_frozen_numeric_binding_pipeline",pass:true,files:22,roots:3,defaults:43}];
tests.push(reject(()=>api.manifest(decoded,u,refs,{...observed,job_id:observed.job_id+1}),"different_observed_job_rejected"));
const wrong=JSON.parse(refs.source_binding);wrong.source.workflow_path=".github/workflows/exceptional_h5_adaptive4_source_other.yml";
tests.push(reject(()=>api.manifest(decoded,u,{...refs,source_binding:u.encoded(wrong)},{...observed,workflow_path:wrong.source.workflow_path}),"different_workflow_rejected"));
return{format:"EXCEPTIONAL-H5-ADAPTIVE5-ACTUAL-BINDING-TESTS-V1",source:binding.source,authority:binding.authority,binding:u.rawMeta(u.bytes(refs.source_binding)),fixture_is_synthetic:true,original_outputs_read:false,source_or_native_execution:false,cases:3,passed:3,tests};
}
