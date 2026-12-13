function decodeCompanion002(log,u,observed){
"use strict";
const ok=u.ok,T="COMPANION_DISCOVERY",M=1024*1024;
ok(typeof log==="string"&&u.bytes(log).length<=8*M,"Log bound");
ok(observed.run_id===49066612847&&observed.job_id===150930319791&&observed.head_sha==="29a7a1dad0089d53212f6bf92c0d849421fd247b"&&observed.run_attempt===1&&observed.workflow_path===".github/workflows/companion_discovery002.yml"&&observed.status==="completed"&&observed.conclusion==="success","Observed exact source");
let header=null,ended=false,parts=[];
for(const line of u.logLines(log)){
 if(line.startsWith(T+"_BEGIN ")){ok(!header&&!ended,"One begin");header=u.parse(line.slice((T+"_BEGIN ").length));ok(header.format==="COMPANION-DISCOVERY-LOG-V1"&&header.candidate_only===true&&header.complete_source===false&&header.chunk_characters===8192,"Header scope");u.pinShape(header.gzip,4*M);u.pinShape(header.raw,12*M);ok(header.gzip.bytes>=18,"Gzip minimum");}
 else if(line.startsWith(T+"_CHUNK ")){ok(header&&!ended,"Chunk inside envelope");const q=line.slice((T+"_CHUNK ").length),at=q.indexOf(" ");ok(q.slice(0,at)===String(parts.length),"Exact chunk ordinal");const p=q.slice(at+1),total=4*Math.ceil(header.gzip.bytes/3);ok(p.length===Math.min(8192,total-parts.length*8192)&&p.length>0&&p.length%4===0&&/^[A-Za-z0-9+/]+={0,2}$/.test(p),"Exact chunk shape");if(parts.length*8192+p.length<total)ok(!p.includes("="),"No early padding");parts.push(p);}
 else if(line.startsWith(T+"_END")){ok(header&&!ended&&line===T+"_END "+header.gzip.sha256,"Exact end");ended=true;}
 else ok(!line.startsWith(T+"_"),"Unknown protocol line");
}
ok(header&&ended,"Complete envelope");const base64=parts.join(""),packed=u.b64decode(base64);ok(u.b64encode(packed)===base64,"Canonical base64");u.checked(packed,header.gzip,4*M);
ok(packed[0]===31&&packed[1]===139&&packed[2]===8,"Gzip header");const n=packed.length,z=(packed[n-4]|packed[n-3]<<8|packed[n-2]<<16|packed[n-1]<<24)>>>0;ok(z===header.raw.bytes&&z<=12*M,"ISIZE before inflate");
const raw=u.gunzip64(base64);u.checked(raw,header.raw,12*M);const bundle=u.parse(u.utf8decode(raw));
ok(bundle.format==="COMPANION-DISCOVERY-BUNDLE-V1"&&bundle.candidate_only===true&&bundle.complete_source===false&&bundle.ordinary_opening_complete===false,"Bundle scope");
ok(bundle.output==="exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery002/runs/actions-49066612847-1","Exact output");
ok(u.object(bundle.source)&&bundle.source.run_id===observed.run_id&&bundle.source.run_attempt===observed.run_attempt&&bundle.source.head_sha===observed.head_sha&&bundle.source.workflow_path===observed.workflow_path&&bundle.source.candidate_only===true&&bundle.source.complete_source===false,"Bundle source");
ok(u.same(bundle.source.inputs,{bytes:8574,sha256:"fb4d4e02712fe280ec62891351332e315e59dc3c48de6b576541000ef07d24b7"}),"Frozen inputs");
ok(u.object(bundle.members)&&Object.keys(bundle.members).length===header.members&&header.members<=64,"Member count");
let bytes=0;for(const[name,p]of Object.entries(bundle.members)){ok(name&&!name.startsWith("/")&&!name.includes("\\")&&!/[\x00-\x1f\x7f]/.test(name)&&name.split("/").every(v=>v&&v!=="."&&v!==".."),"Safe member");const b=u.b64decode(p.base64);ok(u.b64encode(b)===p.base64,"Canonical member");u.checked(b,p,2*M);bytes+=b.length;ok(bytes<=8*M,"Raw member cap");}
ok(bytes===bundle.member_bytes&&bytes===header.member_bytes&&u.same(bundle.skipped_files,header.skipped_files),"Exact member accounting");
return {header,bundle,gzip_base64:base64,original_log:u.rawMeta(u.bytes(log)),all_member_hashes_checked:true,source_completion_accepted:false};
}