async function runPrimary003RepairCases(u,consume,materialize,makeFixture,pack,gzip,auditRefs,refs,state){
"use strict";
const data=materialize(auditRefs,u),base=makeFixture(refs,u,data,{}),b=u.parse(refs.source_binding),OUT=b.output,P=OUT.split("/runs/")[0],cache=state?(state.cache||(state.cache={})):{},cases=[];
function mutateNative(h7,h8){const files={...base.files},v=u.parse(files[OUT+"/native.json"]);v.native.H7_live_max=h7;v.native.H8_live_max=h8;v.independent_Python.H7_live_max=h7;v.independent_Python.H8_live_max=h8;files[OUT+"/native.json"]=u.encoded(v);return files;}
for(const[name,h7,h8]of [
["rehashed_old_53262_domain_histograms",[0,5461,44260,3541,0],[0,4063,45548,3651,0]],
["rehashed_wrong_histogram_with_correct6188_total",[0,309,4979,900,0],[0,209,5049,930,0]]]){
 const packet=pack(mutateNative(h7,h8),u,refs,gzip,{cache});let error=null;try{consume(packet.transport,u,refs,base.observed);}catch(e){error=String(e.message);}
 u.ok(error&&error.includes("Native receipt"),"Reject independently rehashed histogram "+name+": "+error);cases.push({name,outcome:"REJECTED_AT_NATIVE_GEOMETRY",error});
}
const files={...base.files};for(const path of[OUT+"/verified.json",OUT+"/performance.json",OUT+"/default_contract.json",P+"/complete.json"])delete files[path];
files[OUT+"/failure.txt"]="Synthetic late aggregate failure; no source validity.\n";
u.ok(Object.keys(files).length===69,"Exact late-failure member count");
const packet=pack(files,u,refs,gzip,{cache,complete:false});packet.transport.sourceJobSuccess=false;
const diagnostic=consume(packet.transport,u,refs,{...base.observed,job_conclusion:"failure"});
u.ok(diagnostic.sourceCompletionAccepted===false&&diagnostic.status==="RECOVERED_DIAGNOSTICS_ONLY","Late aggregate failure remains diagnostic");
cases.push({name:"all_public_runtime_receipts_but_failed_aggregate_69_files",outcome:"DIAGNOSTIC_ONLY",files:69});
return{format:"PRIMARY32-SOURCE003-REPAIR-REGRESSIONS-V1",synthetic_only:true,original_outputs_read:false,source_execution_claimed:false,cases,passed:cases.length};
}