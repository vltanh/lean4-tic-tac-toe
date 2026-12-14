function replayDiscovery025ReceiverPort(u,refs){
const p=u.parse(refs.port),code={decoder:refs.baseline_decoder,consumer:refs.baseline_consumer};u.ok(p.format==="COMPANION-DISCOVERY025-RECEIVER-EXACT-PORT-V1","Exact port format");let replacements=0;
for(const name of ["decoder","consumer"])u.checked(u.bytes(code[name]),p.baseline[name],128*1024);
for(const e of p.edits){u.ok(["decoder","consumer"].includes(e.file)&&typeof e.before==="string"&&e.before.length>0&&typeof e.after==="string","Literal edit");const n=code[e.file].split(e.before).length-1;u.ok(n===e.count&&n>0,"Exact edit count "+e.label);code[e.file]=code[e.file].split(e.before).join(e.after);replacements+=n;}
u.ok(p.edits.length===56&&p.groups===56&&replacements===66&&p.replacements===66,"Port totals");
for(const name of ["decoder","consumer"]){u.ok(code[name]===refs[name],"Exact current bytes "+name);u.checked(u.bytes(code[name]),p.output[name],128*1024);u.ok(typeof eval("("+code[name]+")")==="function","Function compilation "+name);}
return u.encoded({format:"COMPANION-DISCOVERY025-RECEIVER-PORT-REPLAY-V1",groups:56,replacements:66,modules:p.output,exact:true,synthetic_suite_executed:false,source_outputs_read:false,source_completion_accepted:false});
}