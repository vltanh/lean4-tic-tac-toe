async function uploadPlan({root,planPath,uploadedPath,batch=18}) {
  const quote=s=>"'"+s.replaceAll("'","'\\''")+"'";
  async function command(code,args=[],max=2000) {
    const result=await tools.exec_command({
      cmd:"python3 -c "+quote(code)+" "+args.map(quote).join(" "),
      workdir:root,shell:"/bin/bash",login:false,max_output_tokens:max,yield_time_ms:1000
    });
    if(result.exit_code!==0) throw Error("Native command failed: "+result.output);
    return result.output;
  }
  const state=JSON.parse(await command(
    "from pathlib import Path;import json,sys;print(json.dumps({'plan':json.loads(Path(sys.argv[1]).read_text()),'uploaded':json.loads(Path(sys.argv[2]).read_text())}))",
    [planPath,uploadedPath],50000));
  const plan=state.plan,uploaded=state.uploaded;
  const pending=Object.entries(plan.files).filter(([path,pin])=>uploaded[path]!==pin.git_blob).slice(0,batch);
  for(const [path,pin] of pending) {
    const chunks=[];
    for(let offset=0;offset<pin.bytes;offset+=120000) {
      const part=JSON.parse(await command(
        "from pathlib import Path;import base64,hashlib,json,sys;raw=Path(sys.argv[1]).read_bytes();off=int(sys.argv[2]);print(json.dumps({'bytes':len(raw),'sha256':hashlib.sha256(raw).hexdigest(),'offset':off,'data':base64.b64encode(raw[off:off+120000]).decode()}))",
        [path,String(offset)],100000));
      if(part.bytes!==pin.bytes||part.sha256!==pin.sha256||part.offset!==offset)
        throw Error("File changed: "+path);
      chunks.push(part.data);
    }
    let result=await tools.mcp__codex_apps__github_create_blob({
      repository_full_name:plan.repository_full_name,content:chunks.join(""),encoding:"base64"});
    if(!result.structuredContent?.sha) result=await tools.mcp__codex_apps__github_create_blob({
      repository_full_name:plan.repository_full_name,content:chunks.join(""),encoding:"base64"});
    if(result.structuredContent?.sha!==pin.git_blob) throw Error("Remote SHA mismatch: "+path);
    uploaded[path]=pin.git_blob;
  }
  await command("from pathlib import Path;import json,sys;Path(sys.argv[1]).write_text(json.dumps(json.loads(sys.argv[2]),indent=2,sort_keys=True)+'\\n')",
    [uploadedPath,JSON.stringify(uploaded)]);
  return {uploaded:Object.keys(uploaded).length,total:Object.keys(plan.files).length,bytes:plan.total_bytes};
}
