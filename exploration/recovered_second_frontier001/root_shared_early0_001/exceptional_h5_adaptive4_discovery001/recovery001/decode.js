function decodeExceptionalAdaptive4(log,u,observed,bindingRaw){
"use strict";
const ok=u.ok,T="COMPANION_DISCOVERY",M=1024*1024;
ok(typeof bindingRaw==="string"&&u.bytes(bindingRaw).length<=4096,"Source binding size");
const B=u.parse(bindingRaw);
ok(B.format==="EXCEPTIONAL-H5-ADAPTIVE4-DISCOVERY-SOURCE-V1","Frozen source binding");
ok(Number.isSafeInteger(B.run_id)&&B.run_id>0&&Number.isSafeInteger(B.job_id)&&B.job_id>0&&Number.isSafeInteger(B.run_attempt)&&B.run_attempt>0&&/^[0-9a-f]{40}$/.test(B.head_sha),"Binding IDs");
ok(B.workflow_path===".github/workflows/exceptional_h5_adaptive4_discovery001.yml","Binding workflow");
const OUTPUT="exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001/runs/actions-"+B.run_id+"-"+B.run_attempt;
ok(B.output===OUTPUT&&B.original_outputs_read===false,"Binding output and unread premise");
ok(u.same(u.pin(B.inputs),{"bytes":8611,"sha256":"7c519c8ea522ce9a1345929c25fe74e7757748d35335d3b6cb693c65ab9ac12c"}),"Binding input pin");
ok(typeof log==="string"&&u.bytes(log).length<=16*M,"Log bound");
ok(["run_id","job_id","head_sha","run_attempt","workflow_path"].every(k=>observed[k]===B[k])&&observed.status==="completed"&&["success","failure","cancelled","timed_out","action_required","neutral","skipped","stale"].includes(observed.conclusion),"Observed exact source");
let header=null,ended=false,parts=[];
for(const line of u.logLines(log)){
 if(line.startsWith(T+"_BEGIN ")){ok(!header&&!ended,"One begin");header=u.parse(line.slice((T+"_BEGIN ").length));ok(header.format==="COMPANION-DISCOVERY-LOG-V1"&&header.candidate_only===true&&header.complete_source===false&&header.chunk_characters===8192,"Header scope");u.pinShape(header.gzip,8*M);u.pinShape(header.raw,24*M);ok(header.gzip.bytes>=18,"Gzip minimum");}
 else if(line.startsWith(T+"_CHUNK ")){ok(header&&!ended,"Chunk inside envelope");const q=line.slice((T+"_CHUNK ").length),at=q.indexOf(" ");ok(q.slice(0,at)===String(parts.length),"Exact chunk ordinal");const p=q.slice(at+1),total=4*Math.ceil(header.gzip.bytes/3);ok(p.length===Math.min(8192,total-parts.length*8192)&&p.length>0&&p.length%4===0&&/^[A-Za-z0-9+/]+={0,2}$/.test(p),"Exact chunk shape");if(parts.length*8192+p.length<total)ok(!p.includes("="),"No early padding");parts.push(p);}
 else if(line.startsWith(T+"_END")){ok(header&&!ended&&line===T+"_END "+header.gzip.sha256,"Exact end");ended=true;}
 else {ok(!line.startsWith(T+"_"),"Unknown protocol line");ok(!header||ended||line==="","Interrupted evidence envelope");}
}
ok(header&&ended,"Complete envelope");const base64=parts.join("");ok(base64.length<=12*M,"Base64 envelope cap");const packed=u.b64decode(base64);ok(u.b64encode(packed)===base64,"Canonical base64");u.checked(packed,header.gzip,8*M);
ok(packed[0]===31&&packed[1]===139&&packed[2]===8,"Gzip header");const n=packed.length,z=(packed[n-4]|packed[n-3]<<8|packed[n-2]<<16|packed[n-1]<<24)>>>0;ok(z===header.raw.bytes&&z<=24*M,"ISIZE before inflate");
const raw=u.gunzip64(base64);u.checked(raw,header.raw,24*M);const bundle=u.parse(u.utf8decode(raw));
ok(bundle.format==="COMPANION-DISCOVERY-BUNDLE-V1"&&bundle.candidate_only===true&&bundle.complete_source===false&&bundle.ordinary_opening_complete===false,"Bundle scope");
ok(bundle.output===OUTPUT,"Exact output");
ok(u.object(bundle.source)&&bundle.source.run_id===observed.run_id&&bundle.source.run_attempt===observed.run_attempt&&bundle.source.head_sha===observed.head_sha&&bundle.source.workflow_path===observed.workflow_path&&bundle.source.candidate_only===true&&bundle.source.complete_source===false,"Bundle source");
ok(u.same(bundle.source.inputs,{"bytes":8611,"sha256":"7c519c8ea522ce9a1345929c25fe74e7757748d35335d3b6cb693c65ab9ac12c"}),"Frozen inputs");
ok(u.object(bundle.members)&&Object.keys(bundle.members).length===header.members&&Number.isSafeInteger(header.members)&&header.members>=0&&header.members<=64,"Member count");
let bytes=0;for(const[name,p]of Object.entries(bundle.members)){ok(name&&!name.startsWith("/")&&!name.includes("\\")&&!/[\x00-\x1f\x7f]/.test(name)&&name.split("/").every(v=>v&&v!=="."&&v!==".."),"Safe member");u.pinShape(p,2*M);ok(typeof p.base64==="string"&&p.base64.length===4*Math.ceil(p.bytes/3),"Member preallocation length");ok(bytes+p.bytes<=16*M,"Raw member preallocation cap");const b=p.base64===""?new Uint8Array(0):u.b64decode(p.base64);ok(u.b64encode(b)===p.base64,"Canonical member");u.checked(b,p,2*M);bytes+=b.length;}
ok(bytes===bundle.member_bytes&&bytes===header.member_bytes&&u.same(bundle.skipped_files,header.skipped_files),"Exact member accounting");
return {header,bundle,source_binding:u.rawMeta(u.bytes(bindingRaw)),gzip_base64:base64,original_log:u.rawMeta(u.bytes(log)),all_member_hashes_checked:true,source_completion_accepted:false};
}