function makePrimary009010LeanSyntheticPacket(fixture,u,refs,gzip){
"use strict";
const enc=v=>{function code(x){if(Array.isArray(x))return"["+x.map(code).join(",")+"]";if(x&&typeof x==="object")return"{"+Object.keys(x).sort().map(k=>JSON.stringify(k)+":"+code(x[k])).join(",")+"}";return JSON.stringify(x);}return code(v)+"\n";};
const pin=s=>u.rawMeta(u.bytes(s)),a=u.parse(refs.authority),b=u.parse(refs.source_binding);
const files={},members={};let total=0;
for(const[p,text]of Object.entries(fixture.files)){const m=pin(text);members[p]={...m,content:text};files[p]=m;total+=m.bytes;}
const raw=enc({format:"PRIMARY009010-H7-LEAN-FILES-V1",files:members});
const packed=gzip(u.bytes(raw)),payload=u.b64encode(packed),gzipPin=u.rawMeta(packed);
const receipt=u.parse(fixture.files[b.output+"/run_receipt.json"]),complete=receipt.concrete_Lean_instance;
const header={format:"PRIMARY009010-H7-LEAN-LOG-V1",authority:pin(refs.authority),source_run:String(b.source.run_id),
 source_attempt:String(b.source.run_attempt),source_head:b.source.head_sha,output:b.output,
 concrete_Lean_instance:complete,complete_exact_H7_domain_nonloss:complete,ordinary_opening_complete:false,module:a.module,
 files,raw_file_count:Object.keys(files).length,total_raw_bytes:total,envelope:pin(raw),gzip:gzipPin,
 chunks:Math.ceil(payload.length/4096),limits:a.limits,all_children_reaped:true,generated_sources_are_complete:complete,
 compiled_olean_bytes_are_reproducible_not_exported:true};
const lines=["PRIMARY009010_LEAN_EVIDENCE_BEGIN "+enc(header).trimEnd()];
for(let i=0;i<header.chunks;i++)lines.push("PRIMARY009010_LEAN_EVIDENCE_CHUNK "+i+" "+payload.slice(4096*i,4096*(i+1)));
lines.push("PRIMARY009010_LEAN_EVIDENCE_END "+gzipPin.sha256);
const log=lines.join("\n")+"\n";
u.ok(u.bytes(log).length<=a.limits.max_stdout_bytes,"Synthetic original framing cap");
return{format:"PRIMARY009010-LEAN-SYNTHETIC-PACKET-V1",synthetic_only:true,Lean_executed:false,log,header,
 envelope_raw:raw,compressed_base64:payload,raw_files:fixture.files};
}