async function runPrimary011FocusedRecoveryTests(u,api,refs,auditRefs){
"use strict";
const data=api.materialize(auditRefs,u),fixture=api.make(refs,u,data,{}),packet=api.pack(fixture.files,u,refs,api.gzip,{});
const decoded=api.decode(packet.log,u,api.makeSHA),plan=api.manifest(decoded,u,refs,fixture.observed);
const transport=await api.stream(decoded,plan,u,api.makeSHA),receipt=api.consume(transport,u,refs,fixture.observed);
u.ok(receipt.sourceCompletionAccepted===true&&receipt.selected_H7_roots===2&&receipt.selected_supports===2&&receipt.native_counter_callbacks===222&&receipt.native_actual_OWIN_deviations===220&&receipt.default_proof_inputs===45&&receipt.accepted009010_disjoint===true&&receipt.accepted009010_validity_inherited===false&&receipt.residual_is_frozen_historical_premise===true,"Exact Source011 full-pipeline positive");
const state={};
const scope=await api.scope(u,api.consume,api.materialize,api.make,api.pack,api.gzip,auditRefs,refs,state);
const semantic=[];
for(const selected of[[9,11,14,18,21],[30,31]])semantic.push(await api.receipt(selected,u,api.consume,api.pack,api.gzip,api.make,api.materialize,auditRefs,refs,state));
const identity=await api.identity(u,refs,auditRefs,api.materialize,api.make,api.pack,api.gzip,api.consume);
return{format:"PRIMARY32-SOURCE011-FOCUSED-RECOVERY-TESTS-V1",synthetic_only:true,original_source_outputs_read:false,public_or_native_execution:false,
 full_pipeline:{passed:true,files:receipt.files,raw_bytes:receipt.verified_raw_file_bytes,original_log:transport.original_log,default_proof_inputs:45,selected_H7_roots:2,retained_supports:2},
 scope,semantic,identity,passed:1+scope.passed+semantic.reduce((n,v)=>n+v.passed,0)+identity.passed,total:14,
 inherited_transport_catalog_rerun:false,inherited_receipt_catalog_total:38,inherited_receipt_cases_run:7,
 decoded_pipeline_once:true,semantic_cases_rehash_changed_files_but_do_not_repeat_decode:true};
}
