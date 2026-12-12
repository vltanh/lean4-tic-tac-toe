async function persistMain24Batch(batch, checkpoint) {
 const codec=eval(load("gzipUtilityTypedSource"));
 const key="main24Fanout001Recovered:"+batch,b=load(key),checks=load("main24Fanout001RootCheck:"+batch);
 if(!b||!checks)throw Error("Authenticated recovery and root check required");
 let map=load("progress"+checkpoint+"ArtifactMap")||[];
 const oldMaps=["progress073ArtifactMap","progress074ArtifactMap"].flatMap(k=>load(k)||[]);
 function add(entry){const old=map.find(x=>x.path===entry.path);if(old&&JSON.stringify(old)!==JSON.stringify(entry))throw Error("Conflicting staged path "+entry.path);if(!old)map.push(entry);store("progress"+checkpoint+"ArtifactMap",map);}
 const files=[];
 for(const [name,f]of Object.entries(b.value.files)){
  const prior=oldMaps.find(x=>x.bytes===f.bytes&&x.sha256===f.sha256);
  if(!f.git_blob&&prior)f.git_blob=prior.blob;
  if(!f.git_blob){const r=await tools.mcp__codex_apps__github_create_blob({repository_full_name:"vltanh/lean4-tic-tac-toe",content:f.content,encoding:f.encoding});if(r.isError)throw Error(JSON.stringify(r));f.git_blob=r.structuredContent.sha;store(key,b);}
  const entry={path:b.value.output+"/"+name,blob:f.git_blob,bytes:f.bytes,sha256:f.sha256};add(entry);files.push(entry);
 }
 let archive=load("main24Fanout001Archive:"+batch);
 if(!archive){const r=await tools.mcp__codex_apps__github_create_blob({repository_full_name:"vltanh/lean4-tic-tac-toe",content:b.compressedBase64,encoding:"base64"});if(r.isError)throw Error(JSON.stringify(r));archive={path:"exploration/recovery_checkpoint/progress"+checkpoint+"/main24_fanout_batch"+String(batch).padStart(2,"0")+".json.gz",blob:r.structuredContent.sha,...b.header.gzip};store("main24Fanout001Archive:"+batch,archive);}
 add(archive);
 const record={format:"MAIN24-FANOUT-ROOT-RECOVERY-V1",source_head:b.value.source_head,run:Number(b.value.source_run),attempt:Number(b.value.source_attempt),batch,header:b.header,checks,all_member_raw_and_gzip_hashes_checked:true,root_check:"Independent 109-line geometry, exact disjoint parent selection, all actual reply partitions, positive journal chains and actual bindings, complete cold terminal digest and exact 46-input closure.",limitation:"Local certificate validity is established by the reviewed fresh Actions public checker.",files,archive,whole_source_complete:false};
 const raw=JSON.stringify(record,null,2)+"\n",path="exploration/recovery_checkpoint/progress"+checkpoint+"/main24_fanout_batch"+String(batch).padStart(2,"0")+"_recovery.json";
 if(!map.some(x=>x.path===path)){const r=await tools.mcp__codex_apps__github_create_blob({repository_full_name:"vltanh/lean4-tic-tac-toe",content:raw,encoding:"utf-8"});if(r.isError)throw Error(JSON.stringify(r));add({path,blob:r.structuredContent.sha,bytes:codec.utf8Bytes(raw).length,sha256:codec.sha256Bytes(codec.utf8Bytes(raw))});}
 store("main24Fanout001Recovery:"+batch,record);
 store("main24Fanout001RecoveryRaw:"+batch,raw);
 return {batch,checks,files:files.length,staged_paths:map.length,archive};
}
