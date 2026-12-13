function testCompanion011ActualBinding(testSource,decode,consume,seedRaw,pinsRaw,preservedRaw,u,bindingRaw){
"use strict";
u.checked(u.bytes(testSource),{bytes:17077,sha256:"b57dd84706e9b6c62d4dfe48c148217388ad0f190d0daa5806d41cdb1711770d"},32768);
u.checked(u.bytes(bindingRaw),{bytes:347,sha256:"9f3d60f6b6cca1cf432b8a18932c48469201b5c1095a1eca203203b260a9971f"},4096);
const binding=u.parse(bindingRaw);u.ok(u.encoded(binding)===bindingRaw,"Preserve canonical frozen binding bytes");
const before='const binding={format:"COMPANION-DISCOVERY011-SOURCE-V1",run_id:1,job_id:2,run_attempt:1,head_sha:"0".repeat(40),workflow_path:".github/workflows/companion_discovery011.yml",output:"exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery011/runs/actions-1-1"};';
u.ok(testSource.split(before).length===2,"One exact synthetic-binding declaration");
const sourceBefore='const source={run_id:1,run_attempt:1,head_sha:binding.head_sha',sourceAfter='const source={run_id:binding.run_id,run_attempt:binding.run_attempt,head_sha:binding.head_sha';
u.ok(testSource.split(sourceBefore).length===2,"One exact synthetic source-ID declaration");
const actualTestSource=testSource.replace(before,"const binding="+bindingRaw.trimEnd()+";").replace(sourceBefore,sourceAfter);
const test=eval("("+actualTestSource+")"),results=[];
for(const range of[[0,2],[11,12]]){const part=test(decode,consume,seedRaw,pinsRaw,preservedRaw,u,range);u.ok(part.total_cases===41,"Same exact fixture suite");results.push(...part.tests);}
u.ok(results.length===3&&results[0].index===0&&results[1].index===1&&results[2].index===11,"Three actual-bound fixtures");
return{format:"COMPANION-DISCOVERY011-ACTUAL-BOUND-SYNTHETIC-TESTS-V1",source_binding:u.rawMeta(u.bytes(bindingRaw)),original_outputs_read:false,synthetic_metadata_only:true,production_unchanged:true,fixture_change:"The synthetic binding declaration and its fixture run/attempt literals are replaced by externally frozen actual metadata. All remaining fixture bodies and assertions are byte-identical.",total:3,all_passed:true,tests:results};
}
