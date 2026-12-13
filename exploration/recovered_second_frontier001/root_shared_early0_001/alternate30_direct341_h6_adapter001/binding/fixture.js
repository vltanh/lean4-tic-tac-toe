function makeAdditional341BindingSyntheticRefs(factory,check,u,coldRefs,selectorRaw,closureRaw,priorSyntheticAcceptance){
"use strict";
if(priorSyntheticAcceptance===undefined)priorSyntheticAcceptance=null;
const fixture=factory(u,coldRefs,selectorRaw)(()=>{},false);
u.ok(fixture.synthetic_only===true&&fixture.producer_outputs_used===false,"Only a fabricated producer fixture");
const accepted=priorSyntheticAcceptance===null?check(fixture.transport,u,coldRefs,fixture.observed):priorSyntheticAcceptance;
u.ok(u.same(accepted.accepted_output_files,fixture.transport.filePins),"Exact same synthetic output files");
u.ok(u.same(accepted.source,fixture.observed?Object.fromEntries(Object.entries(fixture.observed).filter(([k])=>!["job_status","job_conclusion"].includes(k))):null),"Synthetic source identity");
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_direct_h7_source001",O=P+"/runs/actions-49088580528-1";
const raw=u.encoded(accepted);
return {accepted:raw,accepted_pin:u.rawMeta(u.bytes(raw)),authority:coldRefs.authority,
 source:fixture.transport.captured[O+"/source.json"],verified:fixture.transport.captured[O+"/verified.json"],
 descriptor:fixture.transport.captured[P+"/complete.json"],coverage_base64:fixture.transport.binaryBase64[O+"/source.coverage"],
 mask_document:coldRefs.mask,closure_report:closureRaw};
}
