function replayExceptional4RecoveryPort(u,git,refs){
const p=u.parse(refs.port),pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),part=p=>({bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob}),results=[];
u.ok(u.same(Object.keys(refs).sort(),["baseline","current","port"]),"Exact port inputs");
u.ok(u.same(Object.keys(p.baseline).sort(),Object.keys(p.current).sort())&&u.same(Object.keys(refs.baseline).sort(),Object.keys(p.current).sort())&&u.same(Object.keys(refs.current).sort(),Object.keys(p.current).sort()),"Exact port module roster");
for(const file of Object.keys(p.current).sort()){
u.ok(u.same(pin(refs.baseline[file]),part(p.baseline[file])),"Pinned baseline "+file);let raw=refs.baseline[file],groups=0,count=0;
for(const e of p.edits.filter(e=>e.file===file)){u.ok(e.kind==="literal"&&Number.isSafeInteger(e.count)&&e.count>0,"Literal bounded edit");u.ok(raw.split(e.from).length-1===e.count,"Exact edit occurrence "+file);raw=raw.split(e.from).join(e.to);groups++;count+=e.count;}
u.ok(raw===refs.current[file]&&u.same(pin(raw),part(p.current[file])),"Exact reproduced module "+file);results.push({file,groups,replacements:count,baseline:p.baseline[file],current:p.current[file]});
}
return{format:"EXCEPTIONAL4-RECEIVER-PORT-REPLAY-V1",exact:true,files:results,groups:results.reduce((n,r)=>n+r.groups,0),replacements:results.reduce((n,r)=>n+r.replacements,0),original_outputs_read:false,source_or_native_execution:false};
}