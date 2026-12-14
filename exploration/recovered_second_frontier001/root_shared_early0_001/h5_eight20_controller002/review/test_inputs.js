function testH5Eight20LazyInputs(u,git,auditCode,original,positiveRaw,options) {
"use strict";
options=options||{};
const CASES=[{"label":"exact frozen positive"},{"label":"wrong copied premise tag","file":"common.py","old":"assert dep[\"format\"]==\"H5-EIGHT20-COMPLETED-H6-PREMISE-V1\"","replacement":"assert dep[\"format\"]==\"H5-EIGHT20-LAZY-COMPLETED-H6-PREMISE-V1\"","expect":"parser/premise compatibility"},{"label":"strong idle role cache","file":"source.py","old":"self._handles=weakref.WeakValueDictionary()","replacement":"self._handles=dict()","expect":"weak role cache"},{"label":"strong handle registry","file":"source.py","old":"self._claims=weakref.WeakKeyDictionary()","replacement":"self._claims=dict()","expect":"weak handle registry"},{"label":"finalizer captures handle","file":"source.py","old":"weakref.finalize(self,_retire_provider,provider,api.Family.close,lifecycle)","replacement":"weakref.finalize(self,_retire_provider,self,api.Family.close,lifecycle)","expect":"noncapturing provider finalizer"},{"label":"continuation omits strong handle","file":"source.py","old":"class _Continuation:\n    owner: object\n    role: str\n    handle: object","replacement":"class _Continuation:\n    owner: object\n    role: str","expect":"strong state-owned handle _Continuation"},{"label":"snapshot stores dynamic class","file":"source.py","old":"self._method_contracts[role]=(api.Family,methods)","replacement":"self._method_contracts[role]=(type(child),methods)","expect":"static accepted class snapshot"},{"label":"accepted class identity skipped","file":"source.py","old":"assert api.Family is family_class","replacement":"assert True","expect":"accepted class identity"},{"label":"live generation replaced","file":"source.py","old":"self._check_handle(handle)\n                return handle","replacement":"self._check_handle(handle)\n                pass","expect":"same live generation reused"},{"label":"continuation uses role cache","file":"source.py","old":"handle=state.handle;provider,api=self._check_handle(handle)","replacement":"handle=self._acquire(role);provider,api=self._check_handle(handle)","expect":"continuation owns its exact provider"},{"label":"X-before-O guard removed","file":"source.py","old":"xx=x|{xp};assert not d.won(xx),\"An X win precedes every O reply\"","replacement":"xx=x|{xp}","expect":"X win before first reply"},{"label":"incomplete actual DRAW allowed","file":"source.py","old":"assert xx|o==d.BOARD and len(xx)==63 and len(o)==62","replacement":"assert True","expect":"full actual DRAW board"},{"label":"completed child receipt skipped","file":"source.py","old":"assert child.completed_receipt()==self._child_receipts[role]","replacement":"assert True","expect":"real completed receipt check"},{"label":"constructor provider retirement skipped","file":"source.py","old":"handle.close();handle=None;gc.collect()","replacement":"handle=None;gc.collect()","expect":"sequential constructor retirement"},{"label":"inactive boundary checks skipped","file":"source.py","old":"assert self._boundaries[role]==b.merge(self._dependencies[role][\"proof_inputs\"])","replacement":"assert True","expect":"all static accepted boundaries"},{"label":"parent closes no registered handles","file":"source.py","old":"for handle in handles:handle.close()","replacement":"for handle in handles[:0]:handle.close()","expect":"all live providers closed"},{"label":"observer retains strong states","file":"verify.py","old":"seen.append((handle.role,weakref.ref(child),weakref.ref(value)))","replacement":"seen.append((handle.role,child,value))","expect":"weak observer records only"},{"label":"inherited reopens inactive providers","file":"verify.py","old":"for role in b.ROLES:family._static_role(role)","replacement":"for role in b.ROLES:family._acquire(role)","expect":"no redundant inactive constructor in inherited"},{"label":"old fixed-role mutation dropped","file":"verify.py","old":"(first,\"role\",\"narrow90\",first),(first,\"child\",duplicate.child,first),","replacement":"(first,\"child\",duplicate.child,first),","expect":"56 fixed-role mutations preserved"},{"label":"new static-method mutation dropped","file":"verify.py","old":"api.Family.start=lambda *_args:None","replacement":"api.Family.start=method","expect":"inactive static API mutation"},{"label":"constructor callback unit corrupted","file":"verify.py","old":"assert count==54 and len(waits)==8","replacement":"assert count==8 and len(waits)==8","expect":"exact completed constructor callback units"},{"label":"RSS cap increased","file":"common.py","old":"assert value<=245760,(\"RSS bound\",value)","replacement":"assert value<=491520,(\"RSS bound\",value)","expect":"unchanged real lifetime RSS cap"},{"label":"failed driver allowed","file":"delivery.py","old":"assert stopped[\"failed\"] is False and stopped[\"complete_source\"] is True","replacement":"assert stopped[\"failed\"] in (False,True) and stopped[\"complete_source\"] is True","expect":"unchanged delivery unit completed"},{"label":"overall deadline increased","file":"driver.py","old":"deadline=started+7200","replacement":"deadline=started+14400","expect":"unchanged driver mechanics"}],ok=u.ok,enc=u.encoded,parse=u.parse;
const start=options.start??0,end=options.end??CASES.length;ok(Number.isInteger(start)&&Number.isInteger(end)&&0<=start&&start<end&&end<=CASES.length,"bounded test range");
const pa=auditCode.indexOf("const PINS="),pz=auditCode.indexOf(";\nconst ok=",pa);
ok(pa>=0&&pz>pa,"frozen auditor pin table");
const productionPins=JSON.parse(auditCode.slice(pa+"const PINS=".length,pz));
const positive=parse(positiveRaw);
ok(positive.status==="PASS_PREOUTPUT_INPUTS_NO_SOURCE_ADMISSION"&&positive.authenticated_raw_inputs===137,"prior exact positive audit");
const known=new Map();
function collect(p,x){if(p&&typeof p.git_blob==="string"){ok(typeof x==="string","original raw input");const previous=known.get(x);if(previous)ok(previous.bytes===p.bytes&&previous.sha256===p.sha256&&previous.git_blob===p.git_blob,"same raw identities");else known.set(x,p);return;}for(const k of Object.keys(p))collect(p[k],x[k]);}
collect(productionPins,original);
const byteCache=new Map(),byteMeta=new WeakMap(),gitCache=new Map();
function bytes(raw){if(byteCache.has(raw))return byteCache.get(raw);const value=u.bytes(raw);byteCache.set(raw,value);const pin=known.get(raw);if(pin)byteMeta.set(value,{bytes:pin.bytes,sha256:pin.sha256});return value;}
function rawMeta(value){if(byteMeta.has(value))return byteMeta.get(value);const p=u.rawMeta(value);byteMeta.set(value,p);return p;}
function checked(value,p,limit=136<<20){ok(p&&Number.isSafeInteger(p.bytes)&&p.bytes>=0&&p.bytes<=limit&&typeof p.sha256==="string"&&/^[a-f0-9]{64}$/.test(p.sha256),"checked pin");const m=rawMeta(value);ok(m.bytes===p.bytes&&m.sha256===p.sha256,"Exact byte/hash mismatch");return value;}
function gitBlob(raw){if(known.has(raw))return known.get(raw).git_blob;if(gitCache.has(raw))return gitCache.get(raw);const h=git.gitBlob(raw);gitCache.set(raw,h);return h;}
const U={...u,bytes,rawMeta,checked},G={...git,gitBlob},meta=raw=>({...rawMeta(bytes(raw)),git_blob:gitBlob(raw)});
ok(meta(original.authority).git_blob===positive.authority.git_blob&&meta(original.freeze).git_blob===positive.production_freeze.git_blob,"positive binds original production");
function clone(x){if(typeof x==="string"||x===null||typeof x!=="object")return x;return Object.fromEntries(Object.entries(x).map(([k,v])=>[k,clone(v)]));}
function pins(x){if(typeof x==="string")return meta(x);return Object.fromEntries(Object.entries(x).map(([k,v])=>[k,pins(v)]));}
const reports=[];
for(let index=start;index<end;index++){
 const item=CASES[index],r=clone(original);let error=null,stage="audit",variantCode=auditCode;
 if(index){
  const code=r.binding_inputs.code[item.file];ok(code.split(item.old).length===2,"unique control anchor "+index);
  const changed=code.replace(item.old,item.replacement);r.binding_inputs.code[item.file]=changed;
  const port=parse(r.binding_inputs.core_port);port.operations[item.file].push({label:"CONTROL_ONLY_"+index,old:item.old,replacement:item.replacement,count:1});
  port.targets[item.file]={...port.targets[item.file],...meta(changed)};r.binding_inputs.core_port=enc(port);
  try{
   stage="binding";const bound=eval("("+r.binder+")")(U,G,r.binding_inputs);
   r.authority=bound.authority;r.workflow=bound.workflow;r.binding_audit=enc(bound.audit);r.workflow_port=enc(bound.workflow_port);
   const f=parse(r.freeze),P=f.prefix,fileRaw={...Object.fromEntries(Object.entries(r.binding_inputs.code).map(([n,x])=>[P+"/"+n,x])),
    ...Object.fromEntries(Object.entries(r.binding_inputs.dependencies).map(([n,x])=>[P+"/dependencies/"+n+".json",x])),
    [P+"/preoutput/expected_geometry.json"]:r.binding_inputs.geometry,[P+"/preoutput/fixture_plan.json"]:r.binding_inputs.fixtures,
    [P+"/authority.json"]:r.authority,[".github/workflows/h5_eight20_controller002.yml"]:r.workflow};
   f.files=f.files.map(p=>({...p,...meta(fileRaw[p.path])}));
   f.authority={...f.authority,...meta(r.authority)};f.workflow={...f.workflow,...meta(r.workflow)};
   f.core_port={...f.core_port,...meta(r.binding_inputs.core_port)};f.workflow_port={...f.workflow_port,...meta(r.workflow_port)};
   r.freeze=enc(f);const schema=parse(r.schema);schema.authority={...schema.authority,...meta(r.authority)};schema.production_freeze={...schema.production_freeze,...meta(r.freeze)};r.schema=enc(schema);
   variantCode=auditCode.slice(0,pa)+"const PINS="+JSON.stringify(pins(r))+auditCode.slice(pz);
   stage="audit";eval("("+variantCode+")")(U,G,r);
  }catch(e){error=String(e?.message??e);}
  ok(error!==null&&error.includes(item.expect),"targeted rejection "+index+": "+String(error));
 }else{
  const result=eval("("+auditCode+")")(U,G,r);ok(enc(result)===positiveRaw,"exact positive control");
 }
 reports.push({index,label:item.label,passed:true,kind:index?"rebound_input_rejection":"positive",stage,
 expected:index?item.expect:null,observed:error,production_unchanged:true,auditor_PIN_table_only_rebound_for_negative:Boolean(index&&variantCode!==auditCode),
 exact_raw_hash_memoization_from_prior_positive:true});
 if(options.progress)options.progress(reports[reports.length-1]);
}
return {format:"H5-EIGHT20-LAZY-PRODUCER-CONTROL-SHARD-V1",start,end,total:CASES.length,passed:reports.length,
 cases:reports,positive_premise:meta(positiveRaw),production_freeze:positive.production_freeze,
 scope:"Preoutput control tests only; no Python or source admission",source_admission:false};
}