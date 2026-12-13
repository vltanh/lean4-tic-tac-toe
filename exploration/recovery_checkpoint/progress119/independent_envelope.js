function rootLiteralEnvelope(log,u){
 const lines=u.logLines(log).filter(s=>s.startsWith("MAIN60_LITERAL4_")),tag="MAIN60_LITERAL4";
 u.ok(lines.length>=3,"Envelope lines");
 u.ok(lines[0].startsWith(tag+"_BEGIN "),"BEGIN");
 const h=u.parse(lines[0].slice((tag+"_BEGIN ").length));
 u.ok(h.format==="MAIN60-LITERAL4-LOG-V1"&&h.candidate_only===true&&h.complete_source===false,"Header");
 u.pinShape(h.gzip,8*1024*1024);u.pinShape(h.json,48*1024*1024);
 u.ok(Number.isSafeInteger(h.chunks)&&h.chunks>0&&h.chunks<=4096&&lines.length===h.chunks+2,"Single complete envelope");
 u.ok(lines.at(-1)===tag+"_END "+h.gzip.sha256,"END");
 const pieces=lines.slice(1,-1).map((s,i)=>{const p=tag+"_CHUNK "+i+" ";u.ok(s.startsWith(p),"Numbered chunk");const b=s.slice(p.length);u.ok(b.length>0&&b.length<=4096&&b.length%4===0&&/^[A-Za-z0-9+/]+={0,2}$/.test(b),"Base64 chunk");if(i<h.chunks-1)u.ok(b.length===4096&&!b.includes("="),"Full intermediate chunk");return b;});
 const base64=pieces.join(""),packed=u.b64decode(base64);u.checked(packed,h.gzip,8*1024*1024);
 const raw=u.gunzip64(base64);u.checked(raw,h.json,48*1024*1024);
 const value=u.parse(u.utf8decode(raw));u.ok(u.object(value.files)&&Object.keys(value.files).length===h.members&&h.members===21,"Member count");
 let total=0;for(const [n,f]of Object.entries(value.files)){u.ok(n&&!n.startsWith("/")&&!n.includes("\\")&&n.split("/").every(x=>x&&x!=="."&&x!=="..")&&!/[\x00-\x1f\x7f]/.test(n),"Member path");total+=u.fileBytes(f).length;u.ok(total<=32*1024*1024,"Expanded cap");}
 return{authenticated_bundle:true,all_complete_envelopes_identical:true,value,header:h,original_log:u.rawMeta(u.bytes(log)),compressedBase64:base64};
}