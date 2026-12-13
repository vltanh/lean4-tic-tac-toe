function testHard24Lean002Resources(u,makeSHA,decode,check,make,packet,gzip,refs,auditRaw){
"use strict";const f=make(u,refs,auditRaw),wire=packet(f,u,refs,gzip),t=decode(wire.log,u,makeSHA),out=u.parse(refs.source_binding).output;
const mutations=[
["old_Lake_version_probe",r=>{r.phases[0].argv=["lake","env","lean","--version"];},"Actual version command"],
["old_small_virtual_allowance",r=>{r.phases[0].address_space_limit_bytes=536870912;},"Enforced address-space cap"],
["missing_thread_environment",r=>{delete r.phases[0].thread_environment;},"Explicit inherited thread environment"],
["wrong_thread_stack",r=>{r.phases[0].thread_environment.LEAN_STACK_SIZE_KB="1024";},"Explicit inherited thread environment"],
["missing_virtual_observation",r=>{delete r.phases[0].peak_group_virtual_bytes;},"Observed virtual-size diagnostic"],
["virtual_below_resident",r=>{r.phases[0].peak_group_virtual_bytes=r.phases[0].peak_group_rss_bytes-1;},"Virtual-size observation covers resident size"],
["audit_without_thread_flags",r=>{r.phases[3].argv=["lake","env","lean","scripts/AuditHard131268Early24.lean"];},"Actual axiom audit command"]
],results=[];
for(const[name,mutate,expected]of mutations){const x=JSON.parse(JSON.stringify(t)),r=u.parse(x.files[out+"/run_receipt.json"].text);mutate(r);const text=JSON.stringify(r)+"\n",pin=u.rawMeta(u.bytes(text));x.files[out+"/run_receipt.json"]={text,pin};x.header.files[out+"/run_receipt.json"]=pin;x.header.total_raw_bytes=Object.values(x.files).reduce((s,f)=>s+f.pin.bytes,0);let error="";
try{check(x,u,refs,f.observed);}catch(e){error=String(e.message||e);}u.ok(error.includes(expected),"Targeted resource rejection "+name+": "+error);results.push({name,passed:true,error});}
return{format:"HARD24-LEAN002-ROOT-RESOURCE-TESTS-V1",synthetic_only:true,Lean_executed:false,source_outputs_read:false,passed:results.length,results};
}
