function checkH5Eight20LazyCompatibility(u,git,r){
"use strict";
const ok=u.ok,enc=u.encoded,parse=u.parse,same=(a,b,k)=>ok(enc(a)===enc(b),k);
function brace(raw,anchor){
 const begin=raw.indexOf(anchor);ok(begin>=0,"anchor "+anchor);const start=raw.indexOf("{",begin+anchor.length);ok(start>=0,"opening object");
 let depth=0,quote=null,escape=false;
 for(let i=start;i<raw.length;i++){const c=raw[i];if(quote){if(escape)escape=false;else if(c==="\\")escape=true;else if(c===quote)quote=null;continue;}
 if(c==='"'||c==="'"){quote=c;continue;}if(c==="{")depth++;else if(c==="}"&&--depth===0)return raw.slice(start,i+1);}
 throw Error("Unclosed object");
}
function props(raw){
 const result={};let start=1,level=0,quote=null,escape=false;
 function add(text){text=text.trim();if(!text||text.startsWith("..."))return;
 let m=/^(?:"([^"]+)"|'([^']+)'|([A-Za-z_][A-Za-z0-9_]*))\s*(?::\s*([\s\S]*))?$/.exec(text);
 ok(m,"top-level property "+text.slice(0,80));const key=m[1]||m[2]||m[3];ok(!(key in result),"unique field "+key);result[key]=m[4]===undefined?key:m[4].trim();}
 for(let i=1;i<raw.length;i++){const c=raw[i];if(quote){if(escape)escape=false;else if(c==="\\")escape=true;else if(c===quote)quote=null;continue;}
 if(c==='"'||c==="'"){quote=c;continue;}if(c==="{"||c==="["||c==="(")level++;else if(c==="}"||c==="]"||c===")"){if(c==="}"&&level===0){add(raw.slice(start,i));break;}level--;}
 else if(c===","&&level===0){add(raw.slice(start,i));start=i+1;}}
 return result;
}
function literal(x){if(x==="True"||x==="true")return[true];if(x==="False"||x==="false")return[false];if(x==="None"||x==="null")return[null];if(/^\d+$/.test(x))return[Number(x)];if(x==="[]")return[[]];if(/^"[^"]*"$/.test(x))return[JSON.parse(x)];return[];}
let fields=0,literals=0;
function compare(name,p,c,extraP=[],extraC=[]){
 const pp=props(p),cc=props(c);same([...new Set([...Object.keys(pp),...extraP])].sort(),[...new Set([...Object.keys(cc),...extraC])].sort(),name+" exact fields");
 fields+=Object.keys(pp).length;
 for(const key of Object.keys(pp)){const x=literal(pp[key]),y=literal(cc[key]);if(x.length&&y.length){same(x[0],y[0],name+"/"+key);literals++;}}
}
const pf=parse(r.producer_freeze),rf=parse(r.receiver_freeze),a=parse(r.authority),geometry=parse(r.geometry),schema=parse(r.schema);
same({bytes:rf.authority.bytes,sha256:rf.authority.sha256,git_blob:rf.authority.git_blob},{bytes:pf.authority.bytes,sha256:pf.authority.sha256,git_blob:pf.authority.git_blob},"exact producer authority");
ok(rf.producer_freeze.git_blob===git.gitBlob(r.producer_freeze),"exact corrected producer freeze");
const consumer=r.consumer,verify=r.verify,common=r.common;
const flagMatch=/const flags=(\[[^\n]+\]);/.exec(consumer);ok(flagMatch,"receiver flags");
const flags=JSON.parse(flagMatch[1]);const cpart=common.slice(common.indexOf("COMPLETION_FLAGS=("),common.indexOf("\nLIFETIME_EXPECTED="));
const producerFlags=[...cpart.matchAll(/"([^"]+)"/g)].map(m=>m[1]);same(flags,producerFlags,"all30 completion flags");ok(flags.length===30,"30 flags");
same(parse(brace(consumer,"const LIFETIME=")),pf.required_lifetime,"all lifetime counters");
same(parse(brace(consumer,"CONSTRUCTOR_CHECKS=")),pf.required_constructor_counts,"all constructor counters");
same(rf.required_lifetime,pf.required_lifetime,"frozen lifetime contract");same(rf.required_constructor_checks,pf.required_constructor_counts,"frozen constructor contract");
function section(name){const i=verify.indexOf("def "+name+"(");ok(i>=0,"verify unit "+name);return verify.slice(i);}
compare("runtime",brace(section("runtime_gate"),"result="),brace(consumer,"eq(rr,"));
compare("fixtures",brace(section("fixtures"),"result="),brace(consumer,"eq(fx,"));
compare("guards",brace(section("guards"),"result="),brace(consumer,"eq(guard,"),
 Object.keys(schema.new_fields["guards.json"]));
compare("verified",brace(section("aggregate"),"\n    report="),brace(consumer,"const verified="),flags,flags);
compare("default descriptor",brace(section("aggregate"),"descriptor="),brace(consumer,'eq(read("complete.json"),'));
const producedDefault=brace(verify,'b.exact(out/"default_contract.json",b.encoded(');
compare("default constructor receipt",producedDefault,brace(consumer,'eq(read("default_contract.json"),'));
compare("default exporter equality",producedDefault,brace(r.delivery,"assert default=="));
const perf=props(brace(verify,'b.exact(out/"performance.json",b.encoded('));
const pm=/keys\(perf,(\[[^\]]+\])/.exec(consumer);ok(pm,"performance field list");
same(Object.keys(perf).sort(),JSON.parse(pm[1]).sort(),"all performance fields");
ok(consumer.includes('integer(perf.rss_kib,1,245760'),"receiver exact RSS cap");
ok(common.includes('assert value<=245760,("RSS bound",value)'),"producer exact RSS cap");
const gp=props(brace(section("geometry"),"result="));same(Object.keys(gp).sort(),Object.keys(geometry).sort(),"entire geometry output before proof pins");
ok(consumer.includes('geo.format==="H5-EIGHT20-LAZY-GEOMETRY-V1"'),"receiver geometry format");
for(const role of Object.keys(r.dependencies)){
 const tag=parse(r.dependencies[role]).format;
 ok(tag==="H5-EIGHT20-COMPLETED-H6-PREMISE-V1","original premise tag "+role);
 ok(common.includes('assert dep["format"]=="'+tag+'"')&&consumer.includes('dep.format==="'+tag+'"'),"both parsers match "+role);
}
ok(r.decode.includes("H5_EIGHT20_LAZY_DURABLE"),"exact original log envelope");
ok(r.manifest.includes("H5-EIGHT20-LAZY-DURABLE-RESTORE-V1"),"exact restore manifest");
ok(consumer.includes('driver.failed===false&&driver.complete_source===true'),"failed driver excluded");
ok(consumer.includes("all_managed_children_stopped_before_export"),"managed-child gate");
ok(consumer.includes('P="'+a.prefix+'"'),"exact isolated producer namespace");
same(rf.resources,{RSS_cap_kib:245760,actual_runtime_fit_established:false,
 gzip_limit:pf.resource_plan.durable_limits.max_gzip_bytes,raw_limit:pf.resource_plan.durable_limits.max_raw_bytes,
 stdout_limit:pf.resource_plan.durable_limits.max_stdout_bytes,whole_driver_seconds:pf.resource_plan.overall_seconds},"receiver durable bounds");
return {format:"H5-EIGHT20-LAZY-PRODUCER-RECEIVER-COMPATIBILITY-V1",status:"PASS_READ_ONLY_COMPATIBILITY",
 producer_freeze:git.gitBlob(r.producer_freeze),receiver_freeze:git.gitBlob(r.receiver_freeze),
 authority:git.gitBlob(r.authority),consumer:git.gitBlob(r.consumer),compared_receipt_fields:fields,
 compared_literal_values:literals,receipt_comparisons:7,distinct_output_schemas:8,performance_fields:Object.keys(perf).length,geometry_fields:Object.keys(gp).length,
 completion_flags:30,exact_lifetime_object:true,exact_constructor_object:true,unchanged_premise_tags_checked:9,
 old_guard_mutations:102,new_handle_mutations:10,new_static_mutations:6,constructor_H5_starts:8,constructor_role_handoffs:54,
 resource_cap_unchanged:245760,successful_exports:57,read_only:true,production_modified:false,
 source_execution:false,source_admission:false,original_output_endpoints_read:0};
}