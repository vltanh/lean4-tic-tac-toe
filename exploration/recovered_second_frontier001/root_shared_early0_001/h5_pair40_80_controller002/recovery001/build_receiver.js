function buildH54080MemoryReceiver(u,refs){
"use strict";
const files={},edits=[],pin=raw=>u.rawMeta(u.bytes(raw)),FLAGS=["failed_constructor_probe_disposal_checked","aggregate_reduction_without_live_family","phase_envelopes_released_after_validation"];
const oldNS="h5_pair40_80_controller001",newNS="h5_pair40_80_controller002",oldHash="c12fefbcbb7f84c21d5b1f957362b1b1792f356714e8036c76f7ffcbd8200f70",newHash="04ecf42d92f43e47f60e8283259481d7cafe7795fabe34e56b7fe6ca67d689e7";
const names=["decode_log.js","check_manifest.js","check_receipts.js","stream_files.js","synthetic_fixture.js","binding_tests.js","synthetic_source_binding.json","focused_tests.js"];
for(const name of names){u.ok(typeof refs[name]==="string","Raw baseline file "+name);files[name]=refs[name];}
function replace(name,from,to,count,reason){u.ok(from!==to&&from.length>0,"Substantive exact replacement");const parts=files[name].split(from);u.ok(parts.length-1===count,"Exact replacement count "+name+" "+reason);files[name]=parts.join(to);edits.push({file:name,from,to,count,reason});}
for(const name of ["check_manifest.js","check_receipts.js","synthetic_source_binding.json"]){
 replace(name,oldNS,newNS,2,"Fresh producer namespace and workflow");
 replace(name,oldHash,newHash,1,"Fresh exact authority bytes");
}
const listEnd='"fresh_explicit_and_default_constructors_checked","all_nested_finite_prefixes_checked"]';
const newListEnd='"fresh_explicit_and_default_constructors_checked","all_nested_finite_prefixes_checked",'+FLAGS.map(x=>JSON.stringify(x)).join(",")+']';
for(const name of ["check_receipts.js","synthetic_fixture.js"]){
 replace(name,listEnd,newListEnd,1,"Require every producer lifetime flag in verified receipt");
 replace(name,'all_H5_roots_and_child_roles_checked:true,strict_public_hook_exercised:true,proof_inputs:defaults',
 'all_H5_roots_and_child_roles_checked:true,strict_public_hook_exercised:true,'+FLAGS.map(x=>x+":true").join(",")+',proof_inputs:defaults',1,"Require every producer lifetime flag in default contract");
}
replace("check_receipts.js",'seconds:driver.seconds,rss_kib:perf.rss_kib};','seconds:driver.seconds,rss_kib:perf.rss_kib,'+FLAGS.map(x=>x+":true").join(",")+'};',1,"Expose checked lifetime flags in independent recovery result");
for(const name of ["decode_log.js","stream_files.js","binding_tests.js","focused_tests.js"])u.ok(files[name]===refs[name],"Unchanged trusted baseline "+name);
const production=["decode_log.js","check_manifest.js","check_receipts.js","stream_files.js"],by=(set)=>edits.filter(e=>set.includes(e.file));
const primary=by(production),helper=edits.filter(e=>!production.includes(e.file));
return{files,ledger:{format:"H5-PAIR40-80-CONTROLLER002-RECEIVER-EXACT-PORT-V1",baseline_receiver:"cf0934b5919980efaa55ef708f604633f445c09f",producer:"e0675591190b34393236926886e37fd8b90ad0d7",required_lifetime_flags:FLAGS,files:Object.fromEntries(names.map(name=>[name,{before:pin(refs[name]),after:pin(files[name]),unchanged:files[name]===refs[name]}])),edits,production_groups:primary.length,production_replacements:primary.reduce((n,e)=>n+e.count,0),helper_groups:helper.length,helper_replacements:helper.reduce((n,e)=>n+e.count,0),decoder_and_stream_byte_identical:true,ordinary_scope_and_resource_caps_unchanged:true,source_outputs_read:false,Python_or_native_execution:false,source_completion_claimed:false}};
}
