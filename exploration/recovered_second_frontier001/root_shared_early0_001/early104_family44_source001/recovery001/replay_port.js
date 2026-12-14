function replayFamily44RecoveryPort(u,git,refs){
const pin=s=>({git_blob:git.gitBlob(u.bytes(s)),...u.rawMeta(u.bytes(s))}),p=JSON.parse(refs.port),rows=[];
for(const file of Object.keys(p.current).sort()){
 u.ok(u.same(pin(refs.baseline[file]),p.baseline[file]),"Baseline pin "+file);
 let raw=refs.baseline[file],groups=0,count=0;
 for(const e of p.edits.filter(e=>e.file===file)){
  if(e.kind==="numeric_literal"){const r=new RegExp("(?<![A-Za-z0-9_])"+e.from+"(?![A-Za-z0-9_])","g");u.ok([...raw.matchAll(r)].length===e.count,"Numeric edit count "+file);raw=raw.replace(r,e.to);}
  else{u.ok(raw.split(e.from).length-1===e.count,"Literal edit count "+file);raw=raw.split(e.from).join(e.to);}
  groups++;count+=e.count;
 }
 u.ok(raw===refs.current[file]&&u.same(pin(raw),p.current[file]),"Exact receiver/helper "+file);
 rows.push({file,groups,replacements:count,baseline:p.baseline[file],current:p.current[file]});
}
return u.encoded({format:"EARLY104-FAMILY44-RECOVERY-PORT-REPLAY-V1",files:rows,production_groups:p.production_groups,production_replacements:p.production_replacements,helper_groups:p.helper_groups,helper_replacements:p.helper_replacements,exact:true,source_or_native_execution:false,original_outputs_read:false});
}