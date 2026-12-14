function computeRegularTwoProposedTree(u,git,parentRoot,rawTrees,changes){
"use strict";const ok=u.ok,trees={},rows=[];
function cmp(a,b){const x=git.utf8Bytes(a.path+(a.type==="tree"?"/":"")),y=git.utf8Bytes(b.path+(b.type==="tree"?"/":""));for(let i=0;i<Math.min(x.length,y.length);i++)if(x[i]!==y[i])return x[i]-y[i];return x.length-y.length;}
function treeHash(entries){
 const names=new Set(),parts=[];let size=0;
 for(const e of entries.slice().sort(cmp)){
  ok(typeof e.path==="string"&&e.path.length>0&&!/[\/\0]/.test(e.path)&&!names.has(e.path),"exact unique Git tree name");names.add(e.path);
  ok(["blob","tree","commit"].includes(e.type)&&/^[0-7]+$/.test(e.mode)&&/^[0-9a-f]{40}$/.test(e.sha),"Git tree entry type/mode/SHA");
  ok(e.type!=="tree"||e.mode==="040000","Git directory mode");
  const prefix=git.utf8Bytes(e.mode.replace(/^0+/,"")+" "+e.path+"\0"),bytes=new Uint8Array(prefix.length+20);bytes.set(prefix);
  for(let i=0;i<20;i++)bytes[prefix.length+i]=parseInt(e.sha.slice(2*i,2*i+2),16);
  parts.push(bytes);size+=bytes.length;
 }
 const head=git.utf8Bytes("tree "+size+"\0"),out=new Uint8Array(head.length+size);out.set(head);let at=head.length;for(const p of parts){out.set(p,at);at+=p.length;}return git.sha1Bytes(out);
}
for(const[sha,raw]of Object.entries(rawTrees)){const t=u.parse(raw);ok(t.sha===sha&&t.truncated===false&&Array.isArray(t.tree),"complete original tree "+sha);ok(treeHash(t.tree)===sha,"original Git tree recomputed "+sha);trees[sha]=t.tree;}
ok(Object.hasOwn(trees,parentRoot),"complete parent root");ok(changes.length===36&&new Set(changes.map(p=>p.path)).size===36,"exact36 public writes");
function lookup(root,path){let sha=root,e=null;const segs=path.split("/");for(let i=0;i<segs.length;i++){ok(Object.hasOwn(trees,sha),"provided membership subtree");e=trees[sha].find(x=>x.path===segs[i]);if(!e)return null;if(i<segs.length-1){ok(e.type==="tree","membership parent is directory");sha=e.sha;}}return e;}
const trie={children:new Map()};
for(const p of changes){ok(p.path.length>0&&!p.path.startsWith("/")&&!p.path.includes("//"),"relative public path");let node=trie;for(const s of p.path.split("/")){ok(s!=="."&&s!=="..","canonical public path");if(!node.children.has(s))node.children.set(s,{children:new Map()});node=node.children.get(s);}ok(!node.file&&node.children.size===0,"no duplicate/tree shadow");node.file=p;}
const derived=[];
function apply(oldSha,node,prefix){
 const es=oldSha?trees[oldSha].map(e=>({...e})):[];ok(!oldSha||Array.isArray(trees[oldSha]),"changed parent tree available");
 for(const[name,edit]of node.children){const i=es.findIndex(e=>e.path===name),before=i<0?null:es[i],path=prefix+name;let after;
  if(edit.file){ok(edit.children.size===0&&(!before||before.type==="blob"&&before.mode==="100644"),"regular public file");ok(!before||before.sha!==edit.file.git_blob,"public file actually changes");after={path:name,mode:"100644",type:"blob",sha:edit.file.git_blob};rows.push({path,kind:before?"modified":"added",before_sha:before?before.sha:null,after_sha:after.sha});}
  else{ok(!before||before.type==="tree"&&before.mode==="040000","parent directory");after={path:name,mode:"040000",type:"tree",sha:apply(before?before.sha:null,edit,path+"/")};}
  if(i<0)es.push(after);else es[i]=after;
 }
 const sha=treeHash(es);trees[sha]=es;derived.push({path:prefix.endsWith("/")?prefix.slice(0,-1):prefix,old_sha:oldSha,new_sha:sha,entries:es.length});return sha;
}
const expected=apply(parentRoot,trie,""),modified=rows.filter(r=>r.kind==="modified").map(r=>r.path).sort();
ok(u.same(modified,[".github/workflows/lean_action_ci.yml","README.md","ordinary-5x5x5/FiveCube.lean","ordinary-5x5x5/README.md"].sort()),"exact four existing modifications");
ok(rows.filter(r=>r.kind==="added").length===32,"exact32 additions");
return{parent_root:parentRoot,expected_root:expected,original_trees_rehashed:Object.keys(rawTrees).length,changed_trees:derived,changes:rows.sort((a,b)=>a.path<b.path?-1:a.path>b.path?1:0),added:32,modified:4,deleted:0,lookup:(path,proposed=false)=>lookup(proposed?expected:parentRoot,path)};
}