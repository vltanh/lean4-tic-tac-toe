function testMain24DecoderOnObservedLog(log,decode,u){
 const lines=u.logLines(log),begin=lines.findIndex(s=>s.startsWith("MAIN24_H8_BUNDLE_BEGIN ")),end=lines.findIndex((s,i)=>i>begin&&s.startsWith("MAIN24_H8_BUNDLE_END "));
 u.ok(begin>=0&&end>begin,"Observed envelope");
 const full=lines.slice(begin,end+1).join("\n")+"\n",prefix=lines.slice(begin,begin+2).join("\n")+"\n",header=u.parse(lines[begin].slice("MAIN24_H8_BUNDLE_BEGIN ".length));
 const valid=[["observed",log,1,0],["identical duplicate",full+full,2,0],["torn then complete",prefix+full,1,1],["diagnostic-delimited retry",prefix+"##[error]Process interrupted\n##[group]Fallback export\n"+full,1,1],["complete then torn",full+prefix,1,1]];
 for(const[name,text,count,torn]of valid){const r=decode(text,u);u.ok(r.authenticated_bundle&&r.complete_envelopes===count&&r.incomplete_envelopes===torn&&u.same(r.header,header),"Decoder positive "+name);}
 const partial=decode(prefix,u);u.ok(!partial.authenticated_bundle&&partial.needs_artifact_or_complete_retry,"Torn export must remain unaccepted");
 const modifyHeader=fn=>{const h=u.parse(u.encoded(header));fn(h);return"MAIN24_H8_BUNDLE_BEGIN "+u.encoded(h)+lines.slice(begin+1,end+1).join("\n")+"\n";};
 const bad=[
 ["format",modifyHeader(h=>h.format="WRONG")],
 ["gzip bound",modifyHeader(h=>h.gzip.bytes=6*1024*1024+1)],
 ["raw hash",modifyHeader(h=>h.json.sha256="0".repeat(64))],
 ["member count",modifyHeader(h=>h.members++)],
 ["chunk count",modifyHeader(h=>h.chunks++)],
 ["footer",full.replace(/MAIN24_H8_BUNDLE_END [a-f0-9]+/,"MAIN24_H8_BUNDLE_END "+"0".repeat(64))],
 ["chunk index",full.replace("MAIN24_H8_BUNDLE_CHUNK 1 ","MAIN24_H8_BUNDLE_CHUNK 7 ")],
 ["chunk content",full.replace(/(MAIN24_H8_BUNDLE_CHUNK 0 )([A-Za-z0-9+/])/,(_,a,b)=>a+(b==="A"?"B":"A"))],
 ["duplicate header key",full.replace('{"candidate_only":true,','{"candidate_only":true,"candidate_only":true,')],
 ["orphan",lines[begin+1]+"\n"+full],
 ["malformed protocol",prefix+"MAIN24_H8_BUNDLE_CHUNK_BROKEN\n"+full],
 ["conflicting retries",full+modifyHeader(h=>h.cold_checked_roots--)]
 ];
 const rejected=[];for(const[name,text]of bad){let failed=false;try{decode(text,u);}catch{failed=true;}u.ok(failed,"Decoder negative "+name);rejected.push(name);}
 return{basis:"Exact observed batch0 log; all variations are parser tests only",positive_cases:valid.map(x=>x[0]),torn_export_not_promoted:true,negative_mutations_rejected:rejected};
}