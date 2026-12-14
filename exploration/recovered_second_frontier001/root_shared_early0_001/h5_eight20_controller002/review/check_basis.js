async function checkH5Eight20LazyBasis(u,git,oldProof,commitRaw,fetchTree,existing,namespace) {
 const ok=u.ok,commit=u.parse(commitRaw),basis="927eb82b7641cad14d761673f009083263624771",root="3daa2d83c3d4f990b62e2d5643cfeb0858280d35";
 ok(commit.sha===basis&&commit.tree.sha===root,"basis commit/tree");
 const cached=new Map(Object.values(oldProof.trees).map(t=>[t.sha,t])),trees={},rawTrees={};
 function hashTree(tree) {
  const body=[];
  const entries=[...tree].sort((a,b)=>{const x=a.path+(a.type==="tree"?"/":"\0"),y=b.path+(b.type==="tree"?"/":"\0");return x<y?-1:x>y?1:0;});
  ok(new Set(entries.map(e=>e.path)).size===entries.length,"unique tree paths");
  for(const e of entries) {
   ok(typeof e.path==="string"&&e.path&&!e.path.includes("/")&&/^[0-9a-f]{40}$/.test(e.sha),"tree entry");
   body.push(...git.utf8Bytes(e.mode.replace(/^0+/,"")+" "+e.path+"\0"));
   for(let i=0;i<40;i+=2)body.push(parseInt(e.sha.slice(i,i+2),16));
  }
  return git.sha1Bytes([...git.utf8Bytes("tree "+body.length+"\0"),...body]);
 }
 async function tree(path,sha) {
  if(trees[path]){ok(trees[path].sha===sha,"path tree");return trees[path];}
  let item=cached.get(sha);
  if(!item){const raw=await fetchTree(sha);item=u.parse(raw);rawTrees[sha]=raw;}
  ok(item.sha===sha&&item.truncated!==true&&Array.isArray(item.tree),"shallow tree");
  ok(hashTree(item.tree)===sha,"recomputed tree "+path);
  const result={sha,tree:item.tree};trees[path]=result;return result;
 }
 const wanted=[...Object.keys(existing),...oldProof.absent_initializers,namespace,".github/workflows/h5_eight20_controller002.yml"];
 const dirs=new Set([""]);
 for(const path of wanted){const a=path.split("/");for(let i=1;i<a.length;i++)dirs.add(a.slice(0,i).join("/"));}
 await tree("",root);
 const ordered=[...dirs].sort((a,b)=>a.split("/").length-b.split("/").length||a.localeCompare(b));
 for(let depth=1;depth<=Math.max(...ordered.map(p=>p.split("/").length));depth++){
  const jobs=ordered.filter(p=>p&&p.split("/").length===depth).map(async path=>{
   const i=path.lastIndexOf("/"),parent=i<0?"":path.slice(0,i),name=path.slice(i+1);
   const e=trees[parent]?.tree.find(e=>e.path===name);ok(e&&e.type==="tree"&&e.mode==="040000","directory "+path);await tree(path,e.sha);
  });
  const results=await Promise.allSettled(jobs);for(const r of results)ok(r.status==="fulfilled",String(r.reason||"tree"));
 }
 const leaf=path=>{const i=path.lastIndexOf("/"),parent=i<0?"":path.slice(0,i),name=path.slice(i+1);return trees[parent]?.tree.find(e=>e.path===name);};
 const checked={};
 for(const [path,pin]of Object.entries(existing)){const e=leaf(path);ok(e&&e.type==="blob"&&e.mode==="100644"&&e.sha===pin.git_blob&&e.size===pin.bytes,"inherited leaf "+path);checked[path]={...pin,mode:e.mode};}
 for(const path of oldProof.absent_initializers)ok(!leaf(path),"absent initializer "+path);
 ok(!leaf(namespace)&&!leaf(".github/workflows/h5_eight20_controller002.yml"),"new namespace/workflow absent");
 return {format:"H5-EIGHT20-LAZY-BASIS-PROOF-V1",basis,basis_tree:root,absent_initializers:oldProof.absent_initializers,
  checked_files:checked,file_count:Object.keys(checked).length,trees,new_namespace:namespace,new_namespace_absent:true,new_workflow_absent:true,
  all_shallow_tree_Git_objects_recomputed:true,all_inherited_paths_exact_Git_modes_and_sizes:true,
  fresh_raw_SHA256_read_of_all_child_files:false,raw_SHA256_premises_inherited_from_authenticated_accepted_boundaries:true,
  workflow_rechecks_all_static_raw_bytes:true,original_output_endpoints_read:0,raw_new_trees:rawTrees};
}