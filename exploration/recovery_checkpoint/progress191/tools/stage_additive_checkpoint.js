async function stageAdditiveCheckpoint(namespace,number,files,parentHead,parentTree,extra){
const{u,repo,save}=eval("("+load("r172:UtilCode")+")")(),base="exploration/recovery_checkpoint/progress"+namespace.slice(1),key=namespace+":Stage"+number;
u.ok(files.length>0&&files.length<298&&new Set(files.map(v=>v.path)).size===files.length,"Unique bounded files");
const resume={format:"ADDITIVE-CHECKPOINT-STAGE-RESUME-V1",namespace,stage:number,parent_head:parentHead,parent_tree:parentTree,files_before_resume:files,...extra};
const rp=await save(base+"/stage"+number+"_resume.json",u.encoded(resume),key+"Resume"),all=[...files,rp].sort((a,b)=>a.path.localeCompare(b.path));
const tr=await tools.mcp__codex_apps__github_create_tree({repository_full_name:repo,base_tree_sha:parentTree,tree_elements:all.map(v=>({path:v.path,mode:"100644",type:"blob",sha:v.git_blob}))});const tree=tr.structuredContent.sha;
const cr=await tools.mcp__codex_apps__github_create_commit({repository_full_name:repo,parent_sha:parentHead,tree_sha:tree,message:"research: checkpoint "+namespace.slice(1)+" stage "+number});const head=cr.structuredContent.sha;
store(key+"Head",head);store(key+"Tree",tree);store(key+"Files",all);
const diffRaw=await tools.mcp__codex_apps__github_fetch({url:"https://api.github.com/repos/"+repo+"/compare/"+parentHead+"..."+head});const diff=JSON.parse(diffRaw.structuredContent.content);
u.ok(diff.total_commits===1&&diff.files.length===all.length,"Exact stage length");const wanted=new Map(all.map(v=>[v.path,v.git_blob]));for(const f of diff.files)u.ok(f.status==="added"&&wanted.get(f.filename)===f.sha,"Exact additive stage diff");
store(key+"Diff",diff);return{head,tree,additions:all.length,resume:rp};
}