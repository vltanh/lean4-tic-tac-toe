function replayShared9ReceiverPort(u,refs){
const p=u.parse(refs.port),code={};u.ok(p.format==="EARLY104-SHARED9-RECEIVER-EXACT-PORT-V1","Exact receiver port format");
for(const name of ["decoder","manifest","stream","receipts"]){code[name]=refs["baseline_"+name];u.checked(u.bytes(code[name]),p.baseline[name],128*1024);}
let replacements=0;for(const e of p.edits){u.ok(Object.hasOwn(code,e.file)&&typeof e.before==="string"&&e.before.length>0&&typeof e.after==="string","Literal receiver edit");const n=code[e.file].split(e.before).length-1;u.ok(n>0&&n===e.count,"Exact receiver edit count "+e.label);code[e.file]=code[e.file].split(e.before).join(e.after);replacements+=n;}
u.ok(p.edits.length===p.groups&&replacements===p.replacements&&p.groups===33&&p.replacements===60,"33/60 receiver edit totals");
for(const name of Object.keys(code)){u.ok(code[name]===refs[name],"Exact current receiver "+name);u.checked(u.bytes(code[name]),p.output[name],128*1024);u.ok(typeof eval("("+code[name]+")")==="function","Receiver function compiles "+name);}
return u.encoded({format:"EARLY104-SHARED9-RECEIVER-PORT-REPLAY-V1",groups:p.groups,replacements,all_four_modules_exact:true,modules:p.output,source_outputs_read:false,ordinary_source_accepted:false});
}