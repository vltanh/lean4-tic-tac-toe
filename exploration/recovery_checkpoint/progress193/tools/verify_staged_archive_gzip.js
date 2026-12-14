async function verifyStagedArchiveGzip(key,namespace,stageHead,reviewNamespace){
 const {u,git,repo,save}=eval("("+load("r172:UtilCode")+")")(),n=namespace+":"+key,ps=load(n+"GzipPins"),bases=load(n+"GzipBase64Map");
 u.ok(load(n+"ArchiveComplete")&&load(n+"SuccessfulOriginalLogRetrievals")===1&&ps.length>0,"Once-read archived source");
 const checked=[];
 for(let start=0;start<ps.length;start+=6){
  const results=await Promise.allSettled(ps.slice(start,start+6).map(async p=>{
   const r=await tools.mcp__codex_apps__github_fetch_file({repository_full_name:repo,path:p.path,ref:stageHead,encoding:"base64"});
   u.ok(!r.isError&&r.structuredContent,"Staged gzip fetch");
   const s=r.structuredContent,b64=s.content.replace(/\s/g,""),b=u.b64decode(b64);
   u.checked(b,p,32<<20);u.ok(git.gitBlob(b)===p.git_blob&&s.sha===p.git_blob,"Staged exact gzip Git");
   u.ok(b64===bases[p.git_blob],"Staged original compressed bytes");
   return p;
  }));
  for(const r of results){if(r.status!=="fulfilled")throw r.reason;checked.push(r.value);}
 }
 const doc={format:"ORIGINAL-GZIP-STAGED-READBACK-V1",source:load(n+"Source"),stage_head:stageHead,original_log_retrievals:1,source_completion_accepted:load(n+"SourceAccepted")===true,objects:checked.length,bytes:checked.reduce((a,p)=>a+p.bytes,0),all_staged_sha256_git_and_original_base64_equal:true,files:checked};
 const pin=await save("exploration/recovery_checkpoint/progress"+reviewNamespace.slice(1)+"/review/"+key.toLowerCase()+"_staged_gzip_readback.json",u.encoded(doc),n+"StagedGzipReadback");
 store(n+"StagedGzipReadbackPassed",true);store(n+"GzipStagedHead",stageHead);
 return{key,pin,objects:doc.objects,bytes:doc.bytes,sourceAccepted:doc.source_completion_accepted};
}