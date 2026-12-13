function checkLean004Focused(u,makeSHA,decode,check,makeFixture,makePacket,gzip,refs,auditRaw){
"use strict";
const clone=x=>JSON.parse(JSON.stringify(x)),G="ordinary-5x5x5/FiveCube/Hard131268Early24",OUT=u.parse(refs.source_binding).output;
const fixture=makeFixture(u,refs,auditRaw),packet=makePacket(fixture,u,refs,gzip),t=decode(packet.log,u,makeSHA),rows=[];
const run=x=>check(x,u,refs,fixture.observed);
const positive=run(t);u.ok(positive.status==="ACCEPT_COMPILED_HARD24_LEAN_INSTANCE","Complete focused pipeline");rows.push({name:"complete_compressed_pipeline",passed:true,status:positive.status});
function update(x,path,raw){x.files[path]={text:raw,pin:u.rawMeta(u.bytes(raw))};x.header.files[path]=x.files[path].pin;x.header.raw_file_count=Object.keys(x.files).length;x.header.total_raw_bytes=Object.values(x.files).reduce((s,f)=>s+f.pin.bytes,0);}
for(const [name,from,to]of[
 ["old_wrapper","simpa only [XWins, BitboardDefense.marks_put] using later","simpa only [BitboardDefense.marks_put] using later"],
 ["changed_fuel","exact direct_reply_2 0 (by simpa only [XWins,","exact direct_reply_2 1 (by simpa only [XWins,"]]){
 const x=clone(t),path=G+"/Strategy.lean",raw=x.files[path].text;u.ok(raw.split(from).length===2,"Unique focused mutation");update(x,path,raw.replace(from,to));
 const generation=u.parse(x.files[G+"/generation.json"].text),receipt=u.parse(x.files[OUT+"/run_receipt.json"].text);
 generation.files[path]=x.files[path].pin;generation.total_bytes=Object.values(generation.files).reduce((s,p)=>s+p.bytes,0);update(x,G+"/generation.json",JSON.stringify(generation)+"\n");
 receipt.generation=x.files[G+"/generation.json"].pin;receipt.generated_source_bytes=generation.total_bytes;update(x,OUT+"/run_receipt.json",JSON.stringify(receipt)+"\n");
 let error="";try{run(x);}catch(e){error=String(e.message||e);}u.ok(error.includes("Exact zero-fuel XWins proof wrapper"),"Focused semantic rejection: "+name+" "+error);rows.push({name,passed:true,error,coherently_rehashed_metadata:true});
}
return{format:"HARD24-LEAN004-INDEPENDENT-FOCUSED-TESTS-V1",synthetic_only:true,source_outputs_read:false,Python_or_Lean_executed:false,passed:rows.length,total:rows.length,tests:rows,positive_fixture:{files:Object.keys(fixture.files).length,source_files:fixture.source_count,gzip:packet.header.gzip,original_log:u.rawMeta(u.bytes(packet.log))}};
}
