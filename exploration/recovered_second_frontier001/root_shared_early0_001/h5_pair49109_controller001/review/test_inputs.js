function testH5Pair49109InputCase(u,git,auditorRaw,rawInputs,expectedRaw,number,cacheFactory,state){
"use strict";
const cached=cacheFactory(u,git,state),v=cached.u,g=cached.git,enc=v.encoded,parse=v.parse,ok=v.ok;
const clone=x=>JSON.parse(JSON.stringify(x)),r=clone(rawInputs),cases=[];
const target=path=>{let obj=r;for(const k of path.slice(0,-1))obj=obj[k];return[obj,path.at(-1)];};
const text=(path,old,next)=>{const[o,k]=target(path);ok(o[k].split(old).length===2,"unique mutation anchor "+path.join("/"));o[k]=o[k].replace(old,next);};
const json=(path,edit)=>{const[o,k]=target(path),a=parse(o[k]);edit(a);o[k]=enc(a);};
const meta=raw=>({...v.rawMeta(v.bytes(raw)),git_blob:g.gitBlob(raw)});
function code(name,old,next){
 text(["binding","code",name],old,next);
 json(["binding","core_port"],p=>{p.operations[name].push({label:"SYNTHETIC_NEGATIVE",old,replacement:next,count:1});p.targets[name]={...p.targets[name],...meta(r.binding.code[name])};});
}
function add(name,needle,edit){cases.push({name,needle,edit});}
add("positive_full97_input_replay",null,()=>{});
add("original_dependency_tag_required","parser/premise tag o30",()=>code("common.py",'assert dep["format"]=="H5-EIGHT20-COMPLETED-H6-PREMISE-V1"','assert dep["format"]=="H5-PAIR49109-COMPLETED-H6-PREMISE-V1"'));
add("rehashed_wrong_new_dependency_tag","premise identity o30_4",()=>json(["binding","dependencies","o30_4"],p=>p.format="H5-PAIR49109-COMPLETED-H6-PREMISE-V1"));
add("rehashed_incomplete_H64_boundary","exact accepted boundary o30_4",()=>json(["binding","dependencies","o30_4"],p=>delete p.proof_inputs[Object.keys(p.proof_inputs)[0]]));
add("different_H5_literal","domain literal SELECTED=(49,109)",()=>code("domains.py","SELECTED=(49,109)","SELECTED=(48,109)"));
add("removed_actual_X_before_O_check","unchanged source semantics step",()=>code("source.py",'xx=x|{xp};assert not d.won(xx),"An X win precedes every O reply"','xx=x|{xp}'));
add("removed_issued_provider_reply_check","unchanged source semantics step",()=>code("source.py","            assert q==expected","            assert type(q) is int"));
add("premature_DRAW_rank","unchanged source semantics step",()=>code("source.py","assert type(state) is _Continuation and state.remaining==1","assert type(state) is _Continuation and state.remaining==3"));
add("lost_same_role_provider_identity","unchanged source semantics _acquire",()=>code("source.py","self._check_handle(handle)\n                return handle","self._check_handle(handle)\n                return None"));
add("retained_states_survive_parent_close","unchanged source semantics close",()=>code("source.py","        for handle in handles:handle.close()","        for handle in handles:pass"));
add("strong_handle_claim_registry","weak ownership registry self._claims=weakref.WeakKeyDictionary()",()=>code("source.py","self._claims=weakref.WeakKeyDictionary()","self._claims={}"));
add("wrong_initial_static_union_count","static closure",()=>code("common.py","EXPECTED_STATIC_COUNT=727","EXPECTED_STATIC_COUNT=728"));
add("removed_every_first_branch_fullplay_gate","all first branches executed",()=>code("verify.py",'assert len({(p["H5_move"],p["X6_move"]) for p in plays if p["scenario"]=="ordinary"})==230','assert len(plays)==282'));
add("removed_foreign_state_guard","scoped guard reject(lambda:family.step(foreign,2))",()=>code("verify.py","                reject(lambda:family.step(foreign,2))","                pass"));
add("wrong_real_constructor_handoff_unit","real constructor units assert count==10 and len(waits)==2",()=>code("verify.py","assert count==10 and len(waits)==2","assert count==5 and len(waits)==2"));
add("workflow_omits_new_H64_provider","exact authority/workflow reconstruction",()=>text(["workflow"],'{"o30","o30_3100","o30_184","o30_4","narrow90"}','{"o30","o30_3100","o30_184","narrow90"}'));
add("freeze_wrong_default_count","frozen closure units",()=>json(["freeze"],p=>p.closure.default_inputs=748));
add("freeze_wrong_export_census","frozen full scope",()=>json(["freeze"],p=>p.exports=44));
add("schema_wrong_default_handoff_count","default constructor schema",()=>json(["schema"],p=>p.new_fields["default_contract.json"].default_constructor_checks.role_handoffs_checked=5));
add("missing_first_fullplay_fixture","fresh9-input geometry/fullplay-plan audit",()=>json(["binding","fixtures"],p=>p.rows.splice(0,1)));
add("wrong_published_leaf_mode","regular Git leaf",()=>json(["binding","basis_proof"],p=>p.checked_files[Object.keys(p.checked_files)[0]].mode="100755"));
add("increased_RSS_cap","exact authority/workflow reconstruction",()=>json(["authority"],p=>p.resource_plan.aggregate_RSS_admission_kib=245761));
add("inactive_static_role_domain_weakened","unchanged source semantics pin_check",()=>code("source.py","assert set(self._apis)==set(self._method_contracts)==set(self._boundaries)==set(b.ROLES)","assert set(self._apis)==set(self._boundaries)"));
if(number==="list")return{names:cases.map(c=>c.name),count:cases.length};
ok(Number.isInteger(number)&&number>=0&&number<cases.length,"case number");
const c=cases[number];c.edit();
function pins(x){return typeof x==="string"?meta(x):Object.fromEntries(Object.entries(x).map(([k,v])=>[k,pins(v)]));}
let raw=auditorRaw;
if(number!==0){const begin=raw.indexOf("const PINS="),end=raw.indexOf(";\n",begin);ok(begin>=0&&end>begin,"frozen audit pin declaration");raw=raw.slice(0,begin)+"const PINS="+JSON.stringify(pins(r))+raw.slice(end);}
let result=null,error=null;
try{result=eval("("+raw+")")(v,g,r);}catch(e){error=String(e.message||e);}
if(number===0){ok(error===null,"positive input replay: "+error);ok(enc(result)===expectedRaw,"byte-exact positive audit");}
else{ok(error!==null,"negative accepted "+c.name);ok(error.includes(c.needle),"wrong negative boundary "+c.name+": "+error);}
const report={format:"H5-PAIR49109-PRODUCER-FOCUSED-CASE-V1",number,name:c.name,pass:true,
 expected_rejection:c.needle,observed_rejection:error,positive_result:number===0?meta(enc(result)):null,
 synthetic_inputs_rehashed:number!==0,code_mutation_ports_rebuilt:number!==0,
 positive_hash_cache_computes_every_new_raw_byte:true,
 production_modified:false,source_execution:false,source_admission:false,original_output_endpoints_read:0};
return{report,cache:cached.snapshot()};
}