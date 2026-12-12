(()=>{
function recover(log,profile,c,p){
const lines=p.logLines(log);
function tagged(tag){return lines.filter(s=>s.startsWith(tag+" ")).map(s=>JSON.parse(s.slice(tag.length+1)));}
const reports=tagged("SHARED91_OBSERVER_REPORT"),headers=tagged("SHARED91_OBSERVER_ARCHIVE"),chunks=tagged("SHARED91_OBSERVER_CHUNK"),done=tagged("SHARED91_OBSERVER_DONE");
if(reports.length!==1||headers.length!==1||done.length!==1)throw Error("observer envelope cardinality");
const h=headers[0],d=done[0],r=reports[0];
if(h.profile!==profile||r.profile!==profile||d.profile!==profile||!h.candidate_only||h.complete_source||!d.candidate_only||d.complete_source)throw Error("observer scope");
const canonical=v=>{function rec(x){return Array.isArray(x)?x.map(rec):(x&&typeof x==="object"?Object.fromEntries(Object.keys(x).sort().map(k=>[k,rec(x[k])])):x);}return JSON.stringify(rec(v))+"\n";};
if(canonical(h)!==canonical(d.archive))throw Error("observer done pins");
chunks.sort((a,b)=>a.index-b.index);
if(chunks.length!==h.chunks||chunks.some((v,i)=>v.index!==i||v.profile!==profile||v.total!==h.chunks||v.compressed_sha256!==h.compressed.sha256))throw Error("observer chunks");
const compressedBase64=chunks.map(v=>v.base64).join(""),z=p.base64Bytes(compressedBase64);
p.checkedBytes(z,h.compressed,c);const bytes=c.gunzip64(compressedBase64);p.checkedBytes(bytes,h.raw,c);
const raw=p.decodeUtf8(bytes),bundle=JSON.parse(raw);
if(bundle.format!=="SHARED91-ARTIFACT-OBSERVATION-BUNDLE-V1"||canonical(bundle.summary)!==canonical(r))throw Error("observer raw summary");
p.checkedBytes(c.utf8Bytes(canonical(r)),d.observation,c);
const names=new Set();
for(const item of bundle.files){if(names.has(item.path)||!r.selected_files[item.path])throw Error("observer unexpected member");names.add(item.path);const b=item.encoding==="utf-8"?c.utf8Bytes(item.content):item.encoding==="base64"?p.base64Bytes(item.content):null;if(!b)throw Error("observer encoding");p.checkedBytes(b,item,c);p.checkedBytes(b,r.selected_files[item.path],c);}
if(names.size!==Object.keys(r.selected_files).length)throw Error("observer missing file");
if(r.source_run!==48959622381||r.source_head!=="ca5f4e1035a1e90b63aef933835c6f62bf39add3"||r.complete_source||r.candidate_coverage_recomputed_here||r.completed_strategy_claimed)throw Error("observer authority");
return {header:h,report:r,bundle,raw,compressedBase64};
}
return {recover};
})()