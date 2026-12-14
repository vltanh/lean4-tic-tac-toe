function auditAdaptiveFiveLeanPublicBasis(u,git,authorityRaw,proofRaw,raws){
"use strict";const A=u.parse(authorityRaw),P=u.parse(proofRaw),ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m);
eq(u.rawMeta(u.bytes(authorityRaw)),{bytes:24988,sha256:"4433939602036a069d115132bf513ca632d3dccdf53f6f7bbeb8773aae7d4f5b"},"Frozen authority");
eq(P.commit,"fd47cbeec25f5da128af810bcade5753e4b17ed9","Public commit");eq(P.tree,"95edab5c29f062d9c0d1a245055b3c6735f37773","Public tree");
const expected=Object.fromEntries(A.existing_files.map(p=>[p,A.files[p]]));eq(P.files,expected,"Exact30 inherited pins");
function hash(t){const out=[];for(const e of [...t.tree].sort((a,b)=>{const x=a.path+(a.type==="tree"?"/":""),y=b.path+(b.type==="tree"?"/":"");return x<y?-1:x>y?1:0;}))out.push(...u.bytes(e.mode.replace(/^0+/,"")+" "+e.path+"\0"),...e.sha.match(/../g).map(x=>parseInt(x,16)));const h=u.bytes("tree "+out.length+"\0"),v=new Uint8Array(h.length+out.length);v.set(h);v.set(out,h.length);return git.sha1Bytes(v);}
for(const[path,t]of Object.entries(P.trees)){
 ok(t.truncated===false&&hash(t)===t.sha,"Exact Git tree");if(!path){eq(t.sha,P.tree,"Root tree");continue;}
 const j=path.lastIndexOf("/"),parent=j<0?"":path.slice(0,j),name=j<0?path:path.slice(j+1);
 ok(P.trees[parent].tree.some(e=>e.path===name&&e.type==="tree"&&e.sha===t.sha),"Tree path linkage");
}
for(const[path,p]of Object.entries(expected)){
 const j=path.lastIndexOf("/"),parent=j<0?"":path.slice(0,j),name=j<0?path:path.slice(j+1),e=P.trees[parent].tree.find(e=>e.path===name);
 ok(e&&e.type==="blob"&&e.mode==="100644"&&e.sha===p.git_blob&&e.size===p.bytes,"Published leaf "+path);
 const raw=raws["inherited:"+path];ok(typeof raw==="string","Fresh raw premise");eq(u.rawMeta(u.bytes(raw)),{bytes:p.bytes,sha256:p.sha256},"Exact raw "+path);eq(git.gitBlob(raw),p.git_blob,"Raw Git "+path);
}
eq(Object.keys(P.trees).length,8,"Eight linked trees");eq(Object.keys(expected).length,30,"Thirty inputs");eq(Object.keys(A.foundation_files).length,23,"Twenty-three foundations");
return{format:"ADAPTIVE-FIVE-LEAN-INDEPENDENT-PUBLIC-BASIS-AUDIT-V1",status:"PASS",public_commit:P.commit,public_tree:P.tree,recomputed_trees:8,exact_raw_inputs:30,foundation_files:23,foundation_edits:false,Lean_executed:false,source_outputs_read:false};
}
