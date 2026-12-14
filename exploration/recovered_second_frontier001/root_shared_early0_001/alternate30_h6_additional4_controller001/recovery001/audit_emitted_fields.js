function auditH64EmittedFields(u,input,pins){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m);function auth(p,r){if(p&&typeof p==="object"&&p.git_blob){u.checked(u.bytes(r),p,2*1024*1024);return;}eq(Object.keys(p).sort(),Object.keys(r).sort(),"Exact field-review inputs");for(const[k,v]of Object.entries(p))auth(v,r[k]);}auth(pins,input);
const inspect=function inspectH64EmittedFields(verify,common,driver,delivery){
function takeDict(s,at){const start=s.indexOf("{",at);if(start<0)throw Error("No dictionary");let quote=null,escape=false,depth=0;for(let i=start;i<s.length;i++){const c=s[i];if(quote){if(escape)escape=false;else if(c==="\\")escape=true;else if(c===quote)quote=null;continue;}if(c==='"'||c==="'"){quote=c;continue;}if(c==="{")depth++;else if(c==="}"&&!--depth)return s.slice(start,i+1);}throw Error("Unclosed dictionary");}
function topSplit(s,sep){const out=[];let at=0,depth=0,quote=null,escape=false;for(let i=0;i<s.length;i++){const c=s[i];if(quote){if(escape)escape=false;else if(c==="\\")escape=true;else if(c===quote)quote=null;continue;}if(c==='"'||c==="'"){quote=c;continue;}if("([{".includes(c))depth++;else if(")]}".includes(c))depth--;else if(c===sep&&depth===0){out.push(s.slice(at,i));at=i+1;}}out.push(s.slice(at));return out;}
function fields(s){const out={};for(const part of topSplit(s.slice(1,-1),",").map(x=>x.trim()).filter(Boolean)){if(part.startsWith("**")){out[part]=null;continue;}const p=topSplit(part,":");if(p.length!==2)throw Error("Not one key/value "+part);const m=/^["']([^"']+)["']$/.exec(p[0].trim());if(!m)throw Error("Nonliteral key "+p[0]);if(Object.hasOwn(out,m[1]))throw Error("Duplicate key");out[m[1]]=p[1].trim().replace(/\s+/g," ");}return out;}
function section(name){const start=verify.indexOf("def "+name+"(");if(start<0)throw Error("Missing function");const end=verify.indexOf("\ndef ",start+1);return verify.slice(start,end<0?undefined:end);}
const out={};for(const[name,key]of [["geometry","geometry.json"],["runtime_batch","runtime-000.json"],["fixtures","fixtures.json"],["guards","guards.json"],["aggregate","verified.json"]]){const s=section(name),at=s.indexOf("report={");if(at<0)throw Error("Missing emitted report");out[key]=fields(takeDict(s,at));if(out[key]["**actual"]!==undefined){delete out[key]["**actual"];Object.assign(out[key],fields(takeDict(s,s.indexOf("actual={"))));}}
const agg=section("aggregate");for(const name of["default_contract.json","performance.json"]){const at=agg.indexOf('b.exact(out/"'+name+'"');if(at<0)throw Error("Missing output");out[name]=fields(takeDict(agg,at));}out["complete.json"]=fields(takeDict(agg,agg.indexOf("descriptor={")));
out["driver_report.json"]=fields(takeDict(driver,driver.indexOf("observation={")));
if(!driver.includes("observation.update(complete_source=True,complete_local_H6_controller=True)")||!driver.includes('assert len(observation["phases"])==5')||!driver.includes("assert not _UNREAPED"))throw Error("Success driver assignments");
out["driver_report.json"].complete_source="True";out["driver_report.json"].complete_local_H6_controller="True";out["driver_report.json"].phases="observation.phases";
Object.assign(out["driver_report.json"],{failed:"False",seconds:"time.monotonic()-started",all_managed_children_stopped_before_export:"True",unreaped_children:"[]"});
out["termination_preflight.json"]=fields(takeDict(driver,driver.indexOf('b.exact(out/"termination_preflight.json"')));
const completion=/^COMPLETION_FLAGS=\(([\s\S]*?)\)\s*\n/m.exec(common);if(!completion)throw Error("Completion tuple");
const flags=[...completion[1].matchAll(/"([A-Za-z0-9_]+)"/g)].map(x=>x[1]);if(flags.length!==16)throw Error("Sixteen completion flags");
const flagsExpr=Object.keys(out["verified.json"]).find(k=>k.startsWith("**"));if(!flagsExpr||flagsExpr!=="**{flag:True for flag in b.COMPLETION_FLAGS}")throw Error("Exact completion flag unpack");
delete out["verified.json"][flagsExpr];for(const flag of flags){if(out["verified.json"][flag])throw Error("Duplicated completion flag");out["verified.json"][flag]="True";}
out["manifest.json"]=fields(takeDict(delivery,delivery.indexOf("manifest={")));out["manifest.json"].emission="manifest emission fixed point";
const recordFields=fields(takeDict(verify,verify.indexOf("plays.append({")));
const guard=section("guards"),guardLabels=[];for(const m of guard.matchAll(/checks\.(?:append|extend)\(([^\n]+)\)/g))for(const q of m[1].matchAll(/"([^"]+)"/g))guardLabels.push(q[1]);
return{packets:out,fixture_record_fields:Object.keys(recordFields),guard_labels:guardLabels,flags,fixture_constant:Number(/^FIXTURES=(\d+)$/m.exec(common)[1]),runtime_batches:Number(/^RUNTIME_BATCHES=(\d+)$/m.exec(common)[1]),constructor_probe_expressions:{emitted:out["default_contract.json"].initial_handoffs_checked,explicit:agg.includes("exercise(explicit,plan[::2])"),no_argument:agg.includes("exercise(completed,plan[1::2])")}};
};
const fields=inspect(input.verify,input.common,input.driver,input.delivery),fx=eval(input.fixture+";({makeH64Fixture,packH64Fixture})"),model=fx.makeH64Fixture(input.refs,u),a=u.parse(input.refs.authority),b=u.parse(input.refs.source_binding),plan=u.parse(input.refs.expected_fixture_plan).fixtures,e=u.parse(input.refs.expected_interfaces),P=a.prefix,OUT=b.output;
const packets=Object.fromEntries(Object.entries(model.files).filter(([n])=>n.endsWith(".json")).map(([n,v])=>[n===P+"/complete.json"?"complete.json":n.slice(OUT.length+1),u.parse(v)])),packed=fx.packH64Fixture(model,u);packets["manifest.json"]=packed.manifest;
eq(fields.fixture_constant,10,"Producer fixture constant10");eq(plan.length,fields.fixture_constant,"Producer plan has10 constructor records");eq(fields.runtime_batches,1,"One runtime batch");
eq(fields.constructor_probe_expressions,{emitted:"b.FIXTURES",explicit:true,no_argument:true},"Producer emits fixture count after interleaved constructor probes");
const explicit=plan.filter((_,i)=>i%2===0),defaults=plan.filter((_,i)=>i%2===1);eq([explicit.length,defaults.length],[5,5],"Five explicit and five no-argument records");
u.ok(input.consumer.includes("initial_handoffs_checked:10")&&!input.consumer.includes("initial_handoffs_checked:4"),"Consumer requires10, independently of root count");
eq(packets["default_contract.json"].initial_handoffs_checked,10,"Corrected synthetic probe scalar");
const literalChecks=[],deferred=[],counts={};
for(const[file,schema]of Object.entries(fields.packets)){const value=packets[file];u.ok(value,"Exact emitted file exists");eq(Object.keys(value).sort(),Object.keys(schema).sort(),"Producer-emitted keys "+file);counts[file]=Object.keys(schema).length;
 for(const[k,expr]of Object.entries(schema)){let resolved=false,want;
 if(expr==="True"){want=true;resolved=true;}else if(expr==="False"){want=false;resolved=true;}else if(expr==="None"){want=null;resolved=true;}
 else if(expr==="b.FIXTURES"){want=fields.fixture_constant;resolved=true;}else if(expr==="b.RUNTIME_BATCHES"){want=fields.runtime_batches;resolved=true;}
 else if(["len(pins)","len(proof_inputs)","len(explicit_inputs)","len(default_inputs)"].includes(expr)){want=a.expected_input_counts[{"len(pins)":"initial","len(proof_inputs)":"receipt","len(explicit_inputs)":"explicit","len(default_inputs)":"default"}[expr]];resolved=true;}
 else if(expr==="d.frame()"||expr==="b.d.frame()"){want=a.frame;resolved=true;}
 else{try{want=JSON.parse(expr);resolved=true;}catch{}}
 if(resolved){eq(value[k],want,"Producer literal/macro "+file+"."+k);literalChecks.push({file,field:k,expression:expr,value:want});}
 else deferred.push({file,field:k,expression:expr});
 }}
eq(fields.guard_labels,packets["guards.json"].guard_rejections,"Exact producer guard-label sequence");
eq(fields.fixture_record_fields.slice().sort(),Object.keys(packets["fixtures.json"].ordinary_fixtures[0]).sort(),"Fullplay record field set");
for(const x of packets["fixtures.json"].ordinary_fixtures)eq(Object.keys(x).sort(),fields.fixture_record_fields.slice().sort(),"Every fullplay record field set");
for(const flag of fields.flags)u.ok(packets["verified.json"][flag]===true,"All16 emitted completion flags");
eq([packets["verified.json"].runtime_H6_starts,packets["verified.json"].runtime_X7_interfaces,packets["verified.json"].ordinary_fixture_count,packets["default_contract.json"].initial_handoffs_checked],[4,452,10,10],"Distinct source scope counts");
u.ok(input.verify.includes("assert len(plays)==b.FIXTURES")&&input.verify.includes('exercise(explicit,plan[::2])')&&input.verify.includes('exercise(completed,plan[1::2])'),"Constructor probes use the complete fixture plan");
u.ok(input.verify.includes("proof_inputs=b.merge(pins,outputs)")&&input.verify.includes('str((out/"verified.json").relative_to(b.ROOT))')&&input.verify.includes('default_inputs=b.merge(explicit_inputs,'),"Source closure flow inspected");
return{format:"O30-H64-DIRECT-EMITTED-FIELD-REVIEW-V1",passed:true,input_pins:pins,packet_field_counts:counts,total_fields:Object.values(counts).reduce((a,b)=>a+b,0),literal_and_macro_fields_checked:literalChecks.length,literal_and_macro_checks:literalChecks,fixture_record_fields:fields.fixture_record_fields,guard_labels:fields.guard_labels,completion_flags:fields.flags,constructor_probes:{producer_expression:"b.FIXTURES",fixture_constant:10,explicit_records:5,no_argument_records:5,receiver_assertion:10,synthetic_fixture:10,root_count:4},runtime_value_expressions_deferred_to_actual_gate:deferred,review_scope:"Direct producer dictionary/key/literal/macro comparison; dynamic runtime values are not executed or fabricated.",other_schema_mismatches_found:0,source_outputs_read:false,source_execution_claimed:false,source_completion_claimed:false};
}
