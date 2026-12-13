function testAdditional341Binding(derive,u,syntheticRefs){
"use strict";
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),enc=v=>u.encoded(v),copy=v=>u.parse(enc(v)),meta=s=>u.rawMeta(u.bytes(s));
const P="exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_direct_h7_source001",O=P+"/runs/actions-49088580528-1";
const cases=[];
function accepted(r,edit){const a=u.parse(r.accepted);edit(a);r.accepted=enc(a);r.accepted_pin=meta(r.accepted);}
function refresh(r){
 const a=u.parse(r.accepted),v=u.parse(r.verified),d=u.parse(r.descriptor);
 for(const [name,pin] of [["source.json",meta(r.source)],["source.coverage",u.rawMeta(u.b64decode(r.coverage_base64))]]){
  a.accepted_output_files[O+"/"+name]=pin;v.proof_inputs[O+"/"+name]=pin;
 }
 r.verified=enc(v);const vp=meta(r.verified);a.accepted_output_files[O+"/verified.json"]=vp;a.accepted_verified=vp;
 d.verified=vp;r.descriptor=enc(d);const dp=meta(r.descriptor);a.accepted_output_files[P+"/complete.json"]=dp;a.accepted_descriptor=dp;
 a.accepted_default_proof_inputs={...v.proof_inputs,[O+"/verified.json"]:vp,[P+"/complete.json"]:dp};
 r.accepted=enc(a);r.accepted_pin=meta(r.accepted);
}
const baseline=derive(syntheticRefs,u);
eq([baseline.H6_starts,baseline.X7_interfaces],[341,38533],"Synthetic exact domain");
eq(baseline.expected,{initial_inputs:52,geometry_transcript:{bytes:623758,sha256:"f85ae6c64df534bb821a3a49c15339b1379395cfa36d560725c6a661242f926f"},handoff_sha256:"b909303ee9b17434cc37a4e6db3d0664f0fb3ee2f9ea1cc04914e0830ed0cb88"},"Frozen synthetic-selector expected binding");
eq(baseline.child_multiplicity,{"0":222588,"1":10540,"2":13338,"3":439},"All geometric multiplicities");
eq([baseline.complete_local_H6_controller,baseline.whole_H6_router_complete,baseline.native_or_public_replay],[false,false,false],"Binding never claims new execution");
cases.push({name:"synthetic completed-child metadata with full literal selector",pass:true});
function bad(name,edit,needle){
 const r=copy(syntheticRefs);edit(r);let error=null;try{derive(r,u);}catch(e){error=String(e.message||e);}
 ok(error!==null&&error.includes(needle),"Expected targeted rejection "+name+": "+error);
 cases.push({name,pass:true,rejection:needle});
}
bad("wrong externally frozen acceptance pin",r=>{r.accepted_pin.sha256="0".repeat(64);},"Externally authenticated");
bad("partial source cannot bind",r=>accepted(r,a=>{a.status="DIAGNOSTIC_PARTIAL";}),"Accepted producer boundary");
bad("original job identity has wrong type",r=>accepted(r,a=>{a.source.job_id=String(a.source.job_id);}),"Exact original source");
bad("missing completed child proof input",r=>accepted(r,a=>{delete a.accepted_default_proof_inputs[P+"/authority.json"];}),"Exact accepted closures");
bad("unmatched actual source bytes",r=>{r.source+=" ";},"Accepted original source.json");
bad("consistently rehashed noncomplete child receipt",r=>{const v=u.parse(r.verified);v.complete_ordinary_H7=false;r.verified=enc(v);refresh(r);},"Completed child fields");
bad("consistently rehashed wrong default output root",r=>{const d=u.parse(r.descriptor);d.root+="-wrong";r.descriptor=enc(d);refresh(r);},"Actual default descriptor");
bad("consistently rehashed source format drift",r=>{const s=u.parse(r.source);s.format="OTHER";r.source=enc(s);refresh(r);},"Pure source table");
bad("consistently rehashed omitted selected token",r=>{const raw=u.b64decode(r.coverage_base64),dv=new DataView(raw.buffer,raw.byteOffset,raw.byteLength);let i=0;while(!dv.getUint32(4*i,true))i++;dv.setUint32(4*i,0,true);r.coverage_base64=u.b64encode(raw);refresh(r);},"Exact selector domain");
bad("consistently rehashed token outside literal mask",r=>{const raw=u.b64decode(r.coverage_base64),dv=new DataView(raw.buffer,raw.byteOffset,raw.byteLength);let i=0;while(dv.getUint32(4*i,true))i++;dv.setUint32(4*i,1,true);r.coverage_base64=u.b64encode(raw);refresh(r);},"Exact selector domain");
bad("consistently rehashed illegal actual O7",r=>{
 const s=u.parse(r.source),raw=u.b64decode(r.coverage_base64),dv=new DataView(raw.buffer,raw.byteOffset,raw.byteLength);
 const before=[4,30,31,33,62,91],base=[0,1,60,120],vars=Array.from({length:125},(_,i)=>i).filter(p=>!before.includes(p)&&!base.includes(p));
 let j=1;while((j+1)*j/2<=154)j++;const i=154-j*(j-1)/2,x=[...base,vars[i],vars[j]];
 const xp=Array.from({length:125},(_,p)=>p).find(p=>!x.includes(p)&&!before.includes(p)),ranks=[i,j,vars.indexOf(xp)].sort((a,b)=>a-b);
 const index=ranks[0]+ranks[1]*(ranks[1]-1)/2+ranks[2]*(ranks[2]-1)*(ranks[2]-2)/6,token=dv.getUint32(4*index,true);
 s.supports[token-1][0]=[0,...before].sort((a,b)=>a-b);r.source=enc(s);refresh(r);
},"Actual O7 legal");
return {format:"ALTERNATE30-DIRECT341-H6-BINDING-SYNTHETIC-TESTS-V1",synthetic_only:true,original_source_outputs_read:false,
 producer_or_native_execution:false,public_certificate_replay:false,passed:cases.length,total:cases.length,cases,
 geometry_transcript:baseline.expected.geometry_transcript,synthetic_handoff_sha256:baseline.expected.handoff_sha256,
 new_H6_completion_claimed:false};
}
