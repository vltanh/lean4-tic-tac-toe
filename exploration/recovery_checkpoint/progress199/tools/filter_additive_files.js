async function filterAdditiveFiles(treeSha,files){
const{u,repo}=eval("("+load("r172:UtilCode")+")")(),cache=load("r199:TreeCache")||{},added=[],existing=[];
u.ok(new Set(files.map(p=>p.path)).size===files.length,"Unique incoming paths");
async function tree(sha){if(cache[sha])return cache[sha];const z=await tools.mcp__codex_apps__github_fetch({url:"https://api.github.com/repos/"+repo+"/git/trees/"+sha});u.ok(!z.isError&&typeof z.structuredContent?.content==="string","Read tree "+sha);const d=u.parse(z.structuredContent.content);u.ok(d.sha===sha&&d.truncated===false&&Array.isArray(d.tree),"Complete tree "+sha);cache[sha]=d;store("r199:TreeCache",cache);return d;}
let pending=[{sha:treeSha,prefix:"",files}];
while(pending.length){const batch=pending.splice(0,6),rs=await Promise.allSettled(batch.map(async task=>({task,d:await tree(task.sha)})));
for(const z of rs){u.ok(z.status==="fulfilled",String(z.reason));const{task,d}=z.value,entries=new Map(d.tree.map(e=>[e.path,e])),groups=new Map();
for(const p of task.files){const rel=p.path.slice(task.prefix.length),part=rel.split("/")[0];if(!groups.has(part))groups.set(part,[]);groups.get(part).push(p);}
for(const[name,group]of groups){const e=entries.get(name),path=task.prefix+name;if(!e){added.push(...group);continue;}
const leaf=group.length===1&&group[0].path===path;if(leaf){const p=group[0];u.ok(e.type==="blob"&&e.mode==="100644"&&e.sha===p.git_blob,"No overwrite "+path);if(e.size!==undefined&&p.bytes!==undefined)u.ok(e.size===p.bytes,"Existing byte size "+path);existing.push(p);}
else{u.ok(e.type==="tree"&&e.mode==="040000","Directory "+path);pending.push({sha:e.sha,prefix:path+"/",files:group});}}
}}
return{added:added.sort((a,b)=>a.path.localeCompare(b.path)),existing:existing.sort((a,b)=>a.path.localeCompare(b.path)),base_tree:treeSha,read_trees:Object.keys(cache).length};
}
