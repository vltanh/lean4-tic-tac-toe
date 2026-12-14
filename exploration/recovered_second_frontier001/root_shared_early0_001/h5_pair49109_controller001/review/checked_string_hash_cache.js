function makeH5Pair49109CheckedStringCache(u,git,state){
"use strict";state=state||{sha:[],git:[]};
const sha=new Map(state.sha),gits=new Map(state.git),byteSources=new WeakMap(),baseBytes=u.bytes,baseSha=u.sha,baseGit=git.gitBlob;
const uu={...u,bytes:value=>{const data=baseBytes(value);byteSources.set(data,value);return data;}};
uu.sha=data=>{const raw=byteSources.get(data);if(raw===undefined)return baseSha(data);const exact=baseBytes(raw);if(exact.length!==data.length)return baseSha(data);for(let i=0;i<exact.length;i++)if(exact[i]!==data[i])return baseSha(data);if(!sha.has(raw))sha.set(raw,baseSha(data));return sha.get(raw);};
uu.rawMeta=data=>({bytes:data.length,sha256:uu.sha(data)});
uu.checked=(data,p,limit=136*1024*1024)=>{u.pinShape(p,limit);u.ok(data.length===p.bytes&&uu.sha(data)===p.sha256,"Exact byte/hash mismatch");return data;};
const gg={...git,gitBlob:raw=>{if(!gits.has(raw))gits.set(raw,baseGit(raw));return gits.get(raw);}};
return{u:uu,git:gg,snapshot:()=>({sha:[...sha],git:[...gits]})};
}