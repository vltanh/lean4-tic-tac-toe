function auditH5Pair49109ReceiverPort(u,git,r){
"use strict";
const ok=u.ok,parse=u.parse;
const identity=(raw,p,label)=>{ok(typeof raw==="string",label+" raw");const m=u.rawMeta(u.bytes(raw));ok(m.bytes===p.bytes&&m.sha256===p.sha256&&git.gitBlob(raw)===p.git_blob,label+" exact bytes/SHA/Git");};
const production=parse(r.production_port),helpers=parse(r.helper_port),freeze=parse(r.production_freeze),hf=parse(r.helper_freeze);
ok(freeze.format==="H5-PAIR49109-RECEIVER-PRODUCTION-FREEZE-V1"&&freeze.immutable_before_matched_tests===true&&freeze.matched_controls_run===false,"Pretest production freeze");
identity(r.production_port,freeze.port,"Production ledger");identity(r.production_freeze,helpers.production_freeze,"Helper port production binding");
ok(u.same(freeze.files,production.targets),"Production ledger target map");
const result={};
for(const [label,ledger,base,target,expectedGroups,expectedReplacements]of [
 ["production",production,r.production_baseline,r.production_files,79,115],
 ["helpers",helpers,r.helper_baseline,r.helper_files,74,115]
]){
 ok(Object.keys(base).length===4&&Object.keys(target).length===4&&u.same(Object.keys(base).sort(),Object.keys(ledger.baseline).sort())&&u.same(Object.keys(target).sort(),Object.keys(ledger.targets).sort()),label+" four exact files");
 let groups=0,replacements=0;
 for(const name of Object.keys(base).sort()){
  identity(base[name],ledger.baseline[name],label+" baseline "+name);identity(target[name],ledger.targets[name],label+" target "+name);
  let raw=base[name];const ops=ledger.operations[name];ok(Array.isArray(ops),label+" operations "+name);
  for(const op of ops){ok(typeof op.old==="string"&&op.old.length>0&&typeof op.replacement==="string"&&Number.isInteger(op.count)&&op.count>0,label+" literal operation");const count=raw.split(op.old).length-1;ok(count===op.count,label+" exact occurrence count "+name+" "+op.label);raw=raw.split(op.old).join(op.replacement);groups++;replacements+=count;}
  ok(raw===target[name],label+" exact replay "+name);
 }
 ok(groups===ledger.groups&&replacements===ledger.literal_replacements&&groups===expectedGroups&&replacements===expectedReplacements,label+" exact counts");
 identity(r[label+"_builder"],ledger.builder,label+" builder");
 result[label]={files:4,groups,literal_replacements:replacements,targets:ledger.targets};
}
ok(u.same(hf.helpers,helpers.targets),"Frozen helper target map");
ok(freeze.dependency_premise_format==="H5-EIGHT20-COMPLETED-H6-PREMISE-V1"&&freeze.RSS_cap_kib===245760&&freeze.resource_caps_unchanged===true,"Accepted premise tag and unchanged resource gate");
ok(u.same(freeze.scope.H5,[49,109])&&freeze.scope.first_callbacks===230&&freeze.scope.second_callbacks===25990&&freeze.scope.fixtures===282&&freeze.scope.batches===16&&freeze.scope.phases===20&&freeze.scope.exports===45,"Exact pair scope");
ok(freeze.closure.default===749&&freeze.completion_flags===30&&freeze.constructor_checks.H5_starts_checked===2&&freeze.constructor_checks.role_handoffs_checked===10&&freeze.constructor_checks.static_provider_constructors_checked===5,"Exact closure and constructor units");
return{format:"H5-PAIR49109-RECEIVER-PORT-AUDIT-V1",status:"PASS_PREOUTPUT_PORT",production_freeze:{...u.rawMeta(u.bytes(r.production_freeze)),git_blob:git.gitBlob(r.production_freeze)},helper_freeze:{...u.rawMeta(u.bytes(r.helper_freeze)),git_blob:git.gitBlob(r.helper_freeze)},...result,all_eight_files_byte_exact:true,dependency_premise_format:freeze.dependency_premise_format,RSS_cap_kib:245760,original_outputs_read:false,source_execution:false,source_admission:false};
}