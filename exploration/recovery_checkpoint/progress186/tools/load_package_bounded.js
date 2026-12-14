async function loadPackageBounded(namespace,key,sha){
 const {u,fn,rawBlob}=eval("("+load("r172:UtilCode")+")")();
 if(!load(namespace+":"+key+"Files"))await fn(load("r173:LoadPackageCode"))(namespace,key,sha,false);
 const pins=load(namespace+":"+key+"Files"),raw=load(namespace+":"+key+"Raw")||{};
 for(let i=0;i<pins.length;i+=6){
  const rs=await Promise.allSettled(pins.slice(i,i+6).map(async p=>{const v=raw[p.path]===undefined?await rawBlob(p.git_blob,p):raw[p.path];return[p.path,v];}));
  for(const r of rs){u.ok(r.status==="fulfilled",String(r.reason));raw[r.value[0]]=r.value[1];}
  store(namespace+":"+key+"Raw",raw);
 }
 const production=Object.fromEntries(Object.entries(raw).map(([path,s])=>[path.split("/").at(-1),s]));store(namespace+":"+key+"Production",production);
 return{key,files:pins.length,keys:Object.keys(production)};
}
