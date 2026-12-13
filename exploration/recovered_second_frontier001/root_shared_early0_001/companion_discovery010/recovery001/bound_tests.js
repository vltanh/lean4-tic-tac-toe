function testCompanion010BoundSource(testRaw,decode,consume,seedRaw,pinsRaw,preservedRaw,bindingRaw,u){
"use strict";
u.checked(u.bytes(testRaw),{bytes:16530,sha256:"dcacf97c21cb8b7a4666602555e4e4644075bba598c3b6dc2277f1c5de4c02f8"},65536);
u.checked(u.bytes(bindingRaw),{bytes:347,sha256:"38946eddc63abec2dc66cc64e6c4ce82720f71aafbef177b025633075aca4ba4"},4096);
const binding=u.parse(bindingRaw);u.ok(u.encoded(binding)===bindingRaw,"Canonical frozen source binding");
const match=testRaw.match(/^const binding=\{[^\n]+\};$/m);u.ok(match&&match[0].includes('run_id:1,job_id:2'),"Exact fixture identity");
let source=testRaw.replace(match[0],"const binding="+JSON.stringify(binding)+";");
const old="const source={run_id:1,run_attempt:1,head_sha:binding.head_sha";
u.ok(source.split(old).length===2,"Exact source literal");
source=source.replace(old,"const source={run_id:binding.run_id,run_attempt:1,head_sha:binding.head_sha");
const test=eval("("+source+")"),results=[];
for(const range of [[0,2],[11,12]])results.push(test(decode,consume,seedRaw,pinsRaw,preservedRaw,u,range));
const cases=results.flatMap(r=>r.tests);u.ok(cases.length===3&&cases[0].result==="PASS"&&cases[1].result==="PASS"&&cases[2].result==="REJECTED","Bound fixture results");
return{format:"COMPANION-DISCOVERY010-BOUND-SYNTHETIC-TESTS-V1",candidate_only:true,complete_source:false,original_outputs_read:false,source_binding:u.rawMeta(u.bytes(bindingRaw)),derived_fixture:u.rawMeta(u.bytes(source)),fixture_edits:"Only source binding and run-ID literals",tests:cases};
}