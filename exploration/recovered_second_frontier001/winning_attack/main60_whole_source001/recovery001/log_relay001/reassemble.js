async function reassembleMain60OriginalLog(planEnvelope,parts,u,makeSHA,progress){
"use strict";
const {ok,same}=u,M=1024*1024,PART=3*M,plan=planEnvelope.manifest;
ok(planEnvelope.header.kind==="plan"&&plan&&plan.format==="MAIN60-ORIGINAL-LOG-RELAY-PLAN-V1","Accepted plan required");
u.checked(u.bytes(planEnvelope.manifestText),planEnvelope.header.payload,32768);
ok(same(u.parse(planEnvelope.manifestText),plan),"Exact parsed plan");
const expected=plan.parts.map(p=>String(p.index)).sort((a,b)=>Number(a)-Number(b));
ok(same(Object.keys(parts).sort((a,b)=>Number(a)-Number(b)),expected),"Every part exactly once");
const hash=makeSHA(),texts=[],jobIds=new Set(),partPins=[];let byteCount=0,carry=new Uint8Array(0);
function decodeBlock(raw,final){
 const all=new Uint8Array(carry.length+raw.length);all.set(carry);all.set(raw,carry.length);
 let end=all.length;
 if(!final&&end){
  let i=end-1;while(i>=0&&(all[i]&0xc0)===0x80)i--;
  ok(i>=0,"Orphan UTF8 continuation");
  const lead=all[i],need=lead<0x80?1:lead>=0xc2&&lead<=0xdf?2:lead>=0xe0&&lead<=0xef?3:lead>=0xf0&&lead<=0xf4?4:0;
  ok(need>0,"Invalid UTF8 lead");
  if(i+need>end)end=i;
 }
 const decoded=u.utf8decode(all.subarray(0,end));carry=all.slice(end);ok(carry.length<=3,"UTF8 carry bound");texts.push(decoded);
}
for(const record of plan.parts){
 const value=parts[String(record.index)],h=value.header;
 ok(h.kind==="part"&&same(h.source,plan.source)&&same(h.relay,plan.relay),"Part source/relay binding");
 ok(same(h.manifest,planEnvelope.header.payload)&&same(h.original_log,plan.original_log)&&same(h.part,record)&&same(h.payload,u.pin(record)),"Exact cross-envelope plan binding");
 ok(!jobIds.has(value.relay_job.job_id),"Unique original relay job per part");jobIds.add(value.relay_job.job_id);
 const raw=u.b64decode(value.payloadBase64);u.checked(raw,record,PART);ok(record.offset===byteCount,"Contiguous offset");
 hash.update(raw);byteCount+=raw.length;ok(byteCount<=96*M,"Original log bound");decodeBlock(raw,false);
 partPins.push({index:record.index,offset:record.offset,...u.pin(record),relay_job_id:value.relay_job.job_id});
 if(progress)await progress({parts:partPins.length,total_parts:plan.parts.length,bytes:byteCount});
}
decodeBlock(new Uint8Array(0),true);ok(carry.length===0,"Complete terminal UTF8");
const original={bytes:byteCount,sha256:hash.digest()};ok(same(original,plan.original_log),"Exact whole original log hash");
return{format:"MAIN60-EXACT-ORIGINAL-LOG-REASSEMBLY-V1",original_log:original,text:texts.join(""),part_pins:partPins,all_parts_exact:true,strict_UTF8:true,no_text_normalization:true,source:plan.source,relay:plan.relay,source_completion_adopted:false};
}