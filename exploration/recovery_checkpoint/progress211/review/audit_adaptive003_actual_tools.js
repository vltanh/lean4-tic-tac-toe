function auditAdaptive003ActualRuntimePort(u,git,inputs){
"use strict";
const pins={"ledger":{"bytes":5247,"sha256":"b514117d298ec6c9479ab8c841399e6215daab9f51f180641277b5bde53d712a","git_blob":"fc047022a1461f5eda65dfd0fbd825d28e3c2221"},"baseline.NativeBinder":{"bytes":7338,"git_blob":"9a827ca0b872f100d81b89e078a0d76b4c8e7bcb","sha256":"c91033544aa2a538c17ef08223457fd19472ef53116361d6bd323cbb6cce2abf"},"output.NativeBinder":{"bytes":7408,"git_blob":"4ff1fe808138cb12eac400664494a6a325b20171","path":"exploration/recovery_checkpoint/progress210/tools/bind_adaptive003.js","sha256":"443eded116b62b1304b5c97a9dedf94b38815fbc1722f7a220c0a6fbd97f518c"},"baseline.NativeRecover":{"bytes":4099,"git_blob":"4decf27ff45b2df13e6fd731f96f4e50efff250e","sha256":"47ec6d9ec25f7caf9c84799e415e9559a118cf37ccda8cc7a64eb875f7344d06"},"output.NativeRecover":{"bytes":4135,"git_blob":"272a313971c16f77d37da1ebd4bf21f2f96a5042","path":"exploration/recovery_checkpoint/progress210/tools/recover_adaptive003.js","sha256":"dce8b9f9b87e4da2f583353393ccfeae0b8a67eb52e867386ab2298629f4ca2a"},"baseline.NativeArchive":{"bytes":4591,"git_blob":"d3551757252a19c942b31e7ca437f394308a382c","sha256":"07424d5220943df1ee574b1dbbb80a22ad6848f45cba6aa414ba61d24f01ec99"},"output.NativeArchive":{"bytes":4599,"git_blob":"38e079206c3f853875911205ea59b8949dcddd90","path":"exploration/recovery_checkpoint/progress210/tools/archive_adaptive003.js","sha256":"c1f6c5afa65ffb3e7cae13176f40c0c94b1a193cd6cf918e495c99ab739ea2fa"},"fixture":{"bytes":24716,"git_blob":"85926370b438eeb7f93a1fa083d17ed7e48afda7","path":"exploration/recovered_second_frontier001/root_shared_early0_001/adaptive_h7_source003/recovery001/fixture_tools.js","sha256":"ef0b2ce92fc238abafe393c0f76f64270209febb500e83b9f68121e4fafe47aa"},"binding_tests":{"bytes":1207,"git_blob":"3d6d7d28fc8fc1fe35d8a7f8a9ee047994d35cec","path":"exploration/recovered_second_frontier001/root_shared_early0_001/adaptive_h7_source003/recovery001/actual_binding_tests.js","sha256":"0573bee01cbfa43661aaed900c4826e3ea94ee918f2d612d2ba60e88bd5bf362"},"consumer":{"bytes":43167,"git_blob":"f329f3310963d1842677537051db9da2ed307b9f","path":"exploration/recovered_second_frontier001/root_shared_early0_001/adaptive_h7_source003/recovery001/check_receipts.js","sha256":"75d0ee3c167818ada0e73fdbd9b4ef94e2d2327b12201419d17a74ddb8d7c4c4"},"expected":{"bytes":6573,"git_blob":"6e66ecfeb202d4c61b061538688f790a06e40e48","path":"exploration/recovered_second_frontier001/root_shared_early0_001/adaptive_h7_source003/recovery001/expected_data.json","sha256":"44dd350fb473a08af7f6e25b9ea8cccefa87348efb7a2c11a7f716cf65b22f53"},"comparator":{"bytes":1845,"git_blob":"6110e550b6c6801add04dac791e8e87a0968cf46","path":"exploration/recovered_second_frontier001/root_shared_early0_001/adaptive_h7_source003/recovery001/compare_actual_references.js","sha256":"fa194b967e99cf8217b694bc476c63313ddc114f5bd50df6b92f8fd97668973c"}};
u.ok(u.same(Object.keys(inputs).sort(),Object.keys(pins).sort()),"Exact 12 immutable review inputs");
for(const[k,p]of Object.entries(pins)){u.ok(typeof inputs[k]==="string","Input text "+k);u.checked(u.bytes(inputs[k]),p,1<<20);u.ok(git.gitBlob(inputs[k])===p.git_blob,"Input Git "+k);}
const ledger=u.parse(inputs.ledger);u.ok(ledger.kind==="adaptivefive003"&&ledger.ports.length===3,"Exact runtime family");
const replay=[];for(const p of ledger.ports){let raw=inputs["baseline."+p.key],count=0;for(const e of p.edits){const n=raw.split(e.before).length-1;u.ok(n===e.count,"Exact literal occurrence "+p.key);raw=raw.split(e.before).join(e.after);count+=n;}u.ok(raw===inputs["output."+p.key],"Exact replay "+p.key);replay.push({key:p.key,groups:p.edits.length,replacements:count,baseline:p.baseline.git_blob,output:p.output.git_blob});}
u.ok(replay.reduce((n,p)=>n+p.groups,0)===19&&replay.reduce((n,p)=>n+p.replacements,0)===22,"Exact port census");
const b=inputs["output.NativeBinder"],r=inputs["output.NativeRecover"],a=inputs["output.NativeArchive"];const checks=[];
function has(name,text,parts){for(const s of parts)u.ok(text.includes(s),name+": "+s);checks.push({name,literal_guards:parts.length});}
has("actual identity and unread binding",b,[
'!load(n+"OriginalLogReadAttempted")&&!load(n+"PreoutputReady")',
'Number.isSafeInteger(v)&&v>0',
'run.id===job.run_id&&run.head_sha===load(namespace+":FinalHead")&&run.path===spec.workflow_path&&run.run_attempt===1&&job.run_attempt===1&&job.name===spec.job_name',
'u.same(binding.authority,u.rawMeta(u.bytes(refs0.authority)))',
'binding.source_outputs_read=false',
'const family=spec.kind==="adaptivefive003"?"AdaptiveH7Source003":',
'fn(p["actual_binding_tests.js"])(u,api,refs)',
'tested.passed===3',
'synthetic_tests_are_not_source_execution:true']);
has("matched fixture and actual-binding census",inputs.fixture+inputs.binding_tests,[
'function makeAdaptiveH7Source003Fixture(',
'function packAdaptiveH7Source003Fixture(',
'function testAdaptiveH7Source003ActualBinding(',
'r.status==="ACCEPT_COMPLETE_PRODUCER_ADAPTIVE_H7_SOURCE"&&r.statistics.roots===5&&r.statistics.callbacks===1100&&r.default_input_count===47&&r.original_files===26',
'executed:3,passed:3']);
has("once-read recovery and all reference comparison",r,[
'load(n+"PreoutputReady")&&load(n+"OriginalLogReadAttempted")&&load(n+"SuccessfulOriginalLogRetrievals")===1',
'"adaptivefive003"].includes(spec.kind)?["decode_log.js","check_manifest.js","stream_files.js","check_receipts.js"]',
'["adaptivefive","adaptiveten","regularh7","regularh7four","adaptivefive003"].includes(spec.kind)&&receipt.sourceCompletionAccepted===true',
'"ACCEPT_COMPLETE_PRODUCER_ADAPTIVE_H7_SOURCE"',
'const comparison=fn(producer["compare_actual_references.js"])(u,expectedRaw,runtimeRaw,publicRaw)',
'store(n+"ActualReferencesPassed",true)']);
has("archive acceptance and exact output dimensions",a,[
'load(n+"LaunchSpec").kind==="adaptivefive003"&&r.sourceCompletionAccepted===true&&load(n+"ActualReferencesPassed")===true&&load(n+"SuccessfulOriginalLogRetrievals")===1',
'r.status==="ACCEPT_COMPLETE_PRODUCER_ADAPTIVE_H7_SOURCE"&&r.original_files===26&&r.default_input_count===47',
'Object.keys(t.binaryBase64||{}).length===0&&Object.keys(t.captured).length===26&&Object.keys(d.objects).length===26',
'Object.keys(defaults).length===45&&perf.proof_inputs===45&&perf.explicit_proof_inputs===46&&perf.default_proof_inputs===47&&perf.fresh_explicit_and_no_argument_defaults_passed===true',
'[out+"/verified.json",prefix+"/complete.json"]',
'!defaults[path]',
'u.same(defaults,r.default_inputs)&&Object.keys(defaults).length===47',
'files.length===56&&new Set(files.map(p=>p.path)).size===56',
'files.push(ix)']);
has("text and compressed hashes with staged readback pending",a,[
'u.checked(u.bytes(raw),t.filePins[path],32<<20)',
'const pin=await save(path,raw,null)',
'u.checked(bytes,obj.gzip,32<<20)',
'z.structuredContent.sha===git.gitBlob(bytes)',
'u.rawMeta(bytes)',
'gzip_staged_readback_pending:true',
'original_gzip_staged_readback_pending:true',
'ordinary_opening_complete:false']);
has("receiver closure and source status",inputs.consumer,[
'status:"ACCEPT_COMPLETE_PRODUCER_ADAPTIVE_H7_SOURCE",sourceCompletionAccepted:true',
'phase_receipts:9,original_files:26',
'receipt_inputs:45,default_inputs:defaults,default_input_count:47',
'integer(performance.rss_kib,1,245760,"RSS ceiling")']);
const e=u.parse(inputs.expected);u.ok(u.same(e.public_roots.map(p=>p.index),[121673,122097,122933,124130,133878]),"Five exact public references");u.ok(e.runtime.ordinary_fixture_count===126&&e.runtime.ordinary_OWIN===123&&e.runtime.ordinary_DRAW===3&&e.runtime.ordinary_steps===3862&&e.runtime.opaque_public_payloads===4533,"Exact ordinary totals");
has("mandatory eight reference hashes",inputs.comparator,[
u.sha(u.bytes(inputs.expected)),
'"callback_sha256","terminal_sha256"',
'e.runtime.ordinary_plays_sha256',
'"actual_leaf_sha256"',
'requires_separate_successful_source_recovery:true',
'source_admission_claimed_here:false']);
return{format:"ADAPTIVE003-INDEPENDENT-ACTUAL-RUNTIME-PORT-REVIEW-V1",status:"PASS_EXACT_REPLAY_AND_GUARD_INSPECTION",inputs:12,ledger:pins.ledger.git_blob,ports:replay,edit_groups:19,literal_replacements:22,checks,scope:{family:"AdaptiveH7Source003",kind:"adaptivefive003",original_files:26,gzip_objects:26,receipt_inputs:45,explicit_inputs:46,default_inputs:47,archive_files_including_index:57,mandatory_reference_hashes:8},ordinary_reference:{fixtures:126,OWIN:123,DRAW:3,steps:3862,opaque:4533},streaming_and_hash_implementations_changed:false,once_only_guards_changed:false,completed_constructor_boundary:"45 receipt inputs + verified.json + complete.json = 47 default inputs",gzip_staged_readback_still_required:true,original_endpoint_invocations:0,actual_port_functions_executed:false,controls_executed:false,source_execution_claimed:false,source_admission:false};
}
