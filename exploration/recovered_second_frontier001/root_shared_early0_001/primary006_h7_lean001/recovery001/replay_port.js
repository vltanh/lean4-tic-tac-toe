function replayPrimary006LeanRecoveryPort(u,git,portText,testPortText,raws){
"use strict";
const p=u.parse(portText),tp=u.parse(testPortText),rows=[];
function pin(raw){return{...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(u.bytes(raw))};}
for(const[name,spec]of Object.entries({...p.files,tests:tp})){
 const a=raws["baseline_"+name],b=raws[name];u.ok(typeof a==="string"&&typeof b==="string","Raw port pair "+name);
 u.ok(u.same(pin(a),spec.baseline),"Exact baseline "+name);let out=a,replacements=0;
 for(const e of spec.edits){const count=out.split(e.before).length-1;u.ok(count===e.count,"Exact occurrence count "+name);out=out.split(e.before).join(e.after);replacements+=count;}
 u.ok(out===b,"Exact transformed bytes "+name);u.ok(u.same(pin(b),spec.proposed),"Exact final pin "+name);
 rows.push({name,groups:spec.edits.length,replacements,baseline:pin(a),proposed:pin(b)});
}
u.ok(rows.filter(x=>["decoder","consumer"].includes(x.name)).reduce((n,x)=>n+x.groups,0)===41,"Production41 groups");
u.ok(rows.filter(x=>["decoder","consumer"].includes(x.name)).reduce((n,x)=>n+x.replacements,0)===57,"Production57 replacements");
return{format:"PRIMARY006-LEAN-RECOVERY-EXACT-PORT-REPLAY-V1",passed:true,original_source_outputs_read:false,Python_or_Lean_executed:false,
 production_groups:41,production_replacements:57,helper_groups:26,helper_replacements:34,test_groups:tp.groups,test_replacements:tp.replacements,files:rows};
}
