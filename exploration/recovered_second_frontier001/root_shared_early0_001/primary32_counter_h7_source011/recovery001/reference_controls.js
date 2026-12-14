async function runPrimary011ReferenceControls(u,api,refs,auditRefs,publicRaw){
"use strict";
const data=api.materialize(auditRefs,u),cases=[];
for(const kind of ["independent_two_support_reference","all_two_supports_DRAW"]){
 const fixture=kind==="independent_two_support_reference"?api.reference(u,refs,data,api.make,publicRaw):api.make(refs,u,data,{allDraw:true});
 const packet=api.pack(fixture.files,u,refs,api.gzip,{}),decoded=api.decode(packet.log,u,api.makeSHA),plan=api.manifest(decoded,u,refs,fixture.observed);
 const transport=await api.stream(decoded,plan,u,api.makeSHA),receipt=api.consume(transport,u,refs,fixture.observed);
 const expectedKinds=kind==="independent_two_support_reference"?["OWIN"]:["DRAW"];
 u.ok(receipt.sourceCompletionAccepted===true&&receipt.selected_H7_roots===2&&receipt.selected_supports===2&&receipt.files===22&&receipt.default_proof_inputs===45,"Exact full compressed current source control");
 u.ok(u.same(receipt.ordinary_terminal_kinds,expectedKinds),"Expected reference terminal kinds");
 cases.push({name:kind,outcome:"ACCEPTED_SYNTHETIC_METADATA",files:22,default_proof_inputs:45,original_log:transport.original_log,
  ordinary_terminal_kinds:expectedKinds,raw_file_bytes:receipt.verified_raw_file_bytes,
  ...(kind==="independent_two_support_reference"?{independent_reference:fixture.independent_public_reference,fixture_step_sha256:fixture.fixture_step_sha256}:{} )});
}
return{format:"PRIMARY011-COMPRESSED-REFERENCE-CONTROLS-V1",synthetic_only:true,original_source_outputs_read:false,source_admission:false,
 source_execution_claimed:false,public_or_native_execution:false,supplemental222_games_are_not_producer_exports:true,cases,passed:cases.length,total:2};
}