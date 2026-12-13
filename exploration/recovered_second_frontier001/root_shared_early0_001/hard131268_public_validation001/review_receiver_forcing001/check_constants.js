function reviewPublicValidationReceiverConstants(u,git,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m);
const pins={decoder:"91a57994c7bdbe82d7d0f55e675ac65a11e2e89b",consumer:"014ada889278956e527b5685fe76549e9627cea3",validator:"967c9f7cadb570e10505d00c302642e4a87326bf",contract:"92dd793b451e41473e328cf53b65df9aec829cf6"};
for(const[k,p]of Object.entries(pins))u.ok(typeof refs[k]==="string"&&git.gitBlob(u.bytes(refs[k]))===p,"Exact reviewed "+k);
const marker="const {ok,same,parse,bytes}=u",at=refs.consumer.indexOf(marker);
u.ok(at>0&&refs.consumer.indexOf(marker,at+1)<0,"Unique frozen constant boundary");
const c=eval("("+refs.consumer.slice(0,at)+"return {P,G,BASE,MOD,THEOREM,CODE,PUBLIC,FOUNDATIONS,REPLACEMENTS,RESOURCES,SCOPE,REQUIRED,AXIOMS,LIMITS};\n})")(null,u,git,null,null);
const contract=u.parse(refs.contract),checks=[];
const check=(name,fn)=>{u.ok(fn(),name);checks.push(name);};
check("Exactly22 preserved foundation entries",()=>Object.keys(c.FOUNDATIONS).length===22);
check("Exactly30 fixed existing/config/replacement inputs",()=>Object.keys(c.PUBLIC).length===30);
for(const[name,p]of Object.entries(c.PUBLIC)){
 const raw=refs.public_files[name];u.ok(typeof raw==="string","Provided public bytes "+name);
 check("Raw/Git public input "+name,()=>u.same({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(u.bytes(raw))},p));
}
for(const[n,id]of Object.entries(c.FOUNDATIONS))eq(c.PUBLIC[n].git_blob,id,"Foundation identity in exact public input map");
check("Receiver validator identity equals reviewed producer",()=>u.same({...u.rawMeta(u.bytes(refs.validator)),git_blob:git.gitBlob(u.bytes(refs.validator))},c.CODE));
check("Receiver resources equal reviewed contract",()=>u.same(c.RESOURCES,contract.resource_plan));
check("Receiver limits equal reviewed contract",()=>u.same(c.LIMITS,contract.limits));
check("Receiver entry theorem equals reviewed contract",()=>c.THEOREM===contract.required_entry);
check("Receiver required theorem count exact5",()=>c.REQUIRED.length===contract.required_exported_theorems&&new Set(c.REQUIRED).size===5);
check("Receiver axiom set equals reviewed contract",()=>u.same(c.AXIOMS,contract.allowed_axioms));
check("Receiver original/public basis equals contract",()=>c.BASE===contract.public_base&&c.P===contract.prefix);
return{format:"HARD24-PUBLIC-VALIDATION-RECEIVER-COMPATIBILITY-CHECKS-V1",checks,all_passed:true,raw_pin_count:31,foundation_pin_count:22,source_outputs_read:false,Lean_or_Python_execution:false};
}
