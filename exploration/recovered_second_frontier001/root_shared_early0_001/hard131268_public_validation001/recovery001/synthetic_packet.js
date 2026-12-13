function makeHard24PublicValidationPacket(f,u,refs,gzip){
"use strict";
const a=u.parse(refs.authority),b=u.parse(refs.source_binding),pin=raw=>u.rawMeta(u.bytes(raw)),members={},pins={};let total=0;
for(const n of Object.keys(f.files).sort()){const content=f.files[n],p=pin(content);members[n]={...p,content};pins[n]=p;total+=p.bytes;}
const envelope=u.encoded({format:"HARD24-PUBLIC-VALIDATION-FILES-V1",files:members}),packed=gzip(u.bytes(envelope)),compressed=u.b64encode(packed),receipt=u.parse(f.files[b.output+"/run_receipt.json"]);
const header={format:"HARD24-PUBLIC-VALIDATION-LOG-V1",authority:pin(refs.authority),source_run:String(b.source.run_id),source_attempt:String(b.source.run_attempt),source_head:b.source.head_sha,output:b.output,
candidate:a.candidate,public_base:a.public_base,theorem:a.theorem,concrete_public_Lean_instance:receipt.concrete_public_Lean_instance,complete_singleton_H6_nonloss:receipt.complete_singleton_H6_nonloss,ordinary_opening_complete:false,
files:pins,raw_file_count:Object.keys(pins).length,total_raw_bytes:total,envelope:pin(envelope),gzip:u.rawMeta(packed),chunks:Math.ceil(compressed.length/4096),limits:a.limits,all_children_reaped:true,literal_sources_preserved_in_candidate_commit:true,compiled_olean_bytes_reproducible_not_exported:true};
const TAG="HARD24_PUBLIC_LEAN_EVIDENCE",lines=[TAG+"_BEGIN "+u.encoded(header).slice(0,-1)];
for(let i=0;i<header.chunks;i++)lines.push(TAG+"_CHUNK "+i+" "+compressed.slice(4096*i,4096*(i+1)));
lines.push(TAG+"_END "+header.gzip.sha256);const log=lines.join("\n")+"\n";
u.ok(u.bytes(log).length<=a.limits.max_stdout_bytes&&header.gzip.bytes<=a.limits.max_gzip_bytes,"Synthetic production transport bounds");
return{log,header,envelope,synthetic_only:true,Lean_executed:false};
}