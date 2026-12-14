async function bindReviewedActualSource(key,namespace,run,job){
 const{u,fn,save}=eval("("+load("r172:UtilCode")+")")(),n=namespace+":"+key,spec=load(n+"LaunchSpec"),p=load(n+"ReceiverProduction");
 u.ok(spec&&p&&!load(n+"OriginalLogReadAttempted")&&!load(n+"PreoutputReady"),"Frozen unread source required");
 for(const v of[run.id,job.id,run.run_attempt])u.ok(Number.isSafeInteger(v)&&v>0,"Numeric source identity");
 u.ok(run.id===job.run_id&&run.head_sha===load(namespace+":FinalHead")&&run.path===spec.workflow_path&&run.run_attempt===1&&job.run_attempt===1&&job.name===spec.job_name,"Exact actual workflow/head/job");
 const refs0=load(n+"RawRefs"),binding=u.parse(refs0.source_binding),P=spec.prefix,R=P+"/recovery001/";
 u.ok(binding.format===spec.binding_format&&binding.output.split("/runs/")[0]===P&&u.same(binding.authority,u.rawMeta(u.bytes(refs0.authority))),"Reviewed namespace and authority");
 const source={run_id:run.id,job_id:job.id,run_attempt:1,head_sha:run.head_sha,workflow_path:run.path};
 binding.source=source;binding.output=P+"/runs/actions-"+run.id+"-1";binding.source_outputs_read=false;
 const raw=u.encoded(binding),refs={...refs0,source_binding:raw};
 store(n+"Source",source);store(n+"Prefix",P);store(n+"RecoveryPrefix",R);store(n+"Output",binding.output);store(n+"ActualRefs",refs);store(n+"RunMetadata",run);store(n+"JobMetadata",job);
 const rp=await save(R+"original_run_metadata_before_output.json",u.encoded(run),n+"RunMetadataBefore");
 const jp=await save(R+"original_job_metadata_before_output.json",u.encoded(job),n+"JobMetadataBefore");
 const bp=await save(R+"actual_source_binding.json",raw,n+"SourceBinding");
 let tested;
 if(["lean10","leanadaptive5","leanadaptiveten","leanregulartwo"].includes(spec.kind)){
  tested=fn(p["actual_binding_tests.js"])(u,fn(load("resume:streamSHA")),fn(p["decode_log.js"]),fn(p["consume.js"]),fn(p["synthetic_fixture.js"]),fn(p["synthetic_packet.js"]),fn(p["synthetic_gzip.js"]),refs,load(n+"StaticSources"));
 }else if(["primary32","primary32ref"].includes(spec.kind)){
  const auditRefs={...load(n+"AuditRefs"),source_binding:raw};store(n+"ActualAuditRefs",auditRefs);
  tested=await fn(p["actual_identity_cases.js"])(u,refs,auditRefs,fn(p["materialize_data.js"]),fn(p["synthetic_fixture.js"]),fn(p["synthetic_packet.js"]),fn(p["synthetic_gzip.js"]),fn(p["check_receipt.js"]));
 }else if(spec.kind==="family44"){
  const fx=eval("(()=>{"+p["fixture_tools.js"]+";return{make:makeFamily44Fixture,pack:packFamily44Fixture};})()");
  const api={decoder:fn(p["decode.js"]),manifest:fn(p["manifest.js"]),stream:fn(p["stream.js"]),receipts:fn(p["receipts.js"]),makeSHA:fn(load("resume:streamSHA")),makeFixture:fx.make,packFixture:fx.pack};
  tested=await fn(p["actual_binding_tests.js"])(u,api,refs,{});
 }else if(spec.kind==="h54080"){
  const fx=eval("(()=>{"+p["synthetic_fixture.js"]+";return{make:makeH5Pair4080Fixture,pack:packH5Pair4080Fixture};})()");
  const api={...fx,decode:fn(p["decode_log.js"]),manifest:fn(p["check_manifest.js"]),stream:fn(p["stream_files.js"]),check:fn(p["check_receipts.js"]),makeSHA:fn(load("resume:streamSHA"))};
  tested=await fn(p["binding_tests.js"])(u,api,refs);
  if(typeof tested==="string")tested=u.parse(tested);
 }else if(["h53090","h53090p2","h54484"].includes(spec.kind)){
  const pairFamily=spec.kind==="h54484"?"H54484Pair":spec.kind==="h53090p2"?"H53090Pair2":"H53090Pair";
  const fx=eval("(()=>{"+p["synthetic_fixture.js"]+";return{make:make"+pairFamily+"Fixture,pack:pack"+pairFamily+"Fixture};})()");
  const api={...fx,decode:fn(p["decode_log.js"]),manifest:fn(p["check_manifest.js"]),stream:fn(p["stream_files.js"]),check:fn(p["check_receipts.js"]),makeSHA:fn(load("resume:streamSHA"))};
  tested=await fn(p["binding_tests.js"])(u,api,refs,{});
  if(typeof tested==="string")tested=u.parse(tested);
 }else if(["adaptivefive","adaptiveten","regularh7","regularh7four","adaptivefive003"].includes(spec.kind)){
  const family=spec.kind==="adaptivefive003"?"AdaptiveH7Source003":spec.kind==="regularh7four"?"RegularH7Source002":spec.kind==="regularh7"?"RegularH7Source001":spec.kind==="adaptiveten"?"AdaptiveH7Source002":"AdaptiveH7";
  const fx=eval("(()=>{"+p["fixture_tools.js"]+";return{make:make"+family+"Fixture,pack:pack"+family+"Fixture};})()");
  const api={...fx,decode:fn(p["decode_log.js"]),manifest:fn(p["check_manifest.js"]),stream:fn(p["stream_files.js"]),check:fn(p["check_receipts.js"]),makeSHA:fn(load("resume:streamSHA"))};
  tested=await fn(p["actual_binding_tests.js"])(u,api,refs);if(typeof tested==="string")tested=u.parse(tested);
 }else if(["h5eight20","h5eight20lazy","h5pair49109"].includes(spec.kind)){
  const family=spec.kind==="h5pair49109"?"H5Pair49109":spec.kind==="h5eight20lazy"?"H5Eight20Lazy":"H5Eight20";
  const fx=eval("(()=>{"+p["synthetic_fixture.js"]+";return{make:make"+family+"Fixture,pack:pack"+family+"Fixture};})()");
  const api={...fx,decode:fn(p["decode_log.js"]),manifest:fn(p["check_manifest.js"]),stream:fn(p["stream_files.js"]),check:fn(p["check_receipts.js"]),makeSHA:fn(load("resume:streamSHA"))};
  tested=await fn(p["binding_tests.js"])(u,api,refs,{});
  if(typeof tested==="string")tested=u.parse(tested);
 }else if(["seven","exceptional3","exceptional4","exceptional5","exceptional6","h634","h620","h64"].includes(spec.kind)){
  const seven=spec.kind==="seven",fixtureName=seven?"synthetic_fixture.js":"fixture_tools.js";
  const family=spec.kind==="h64"?"H64":spec.kind==="h620"?"H620":spec.kind==="h634"?"H634":spec.kind==="exceptional6"?"Exceptional6":spec.kind==="exceptional5"?"Exceptional5":spec.kind==="exceptional4"?"Exceptional4":"Exceptional3";
  const makeName=seven?"makeH5Shared9SevenFixture":"make"+family+"Fixture",packName=seven?"packH5Shared9SevenFixture":"pack"+family+"Fixture";
  const fx=eval("(()=>{"+p[fixtureName]+";return{make:"+makeName+",pack:"+packName+"};})()");
  const api={...fx,decode:fn(p["decode_log.js"]),manifest:fn(p["check_manifest.js"]),stream:fn(p["stream_files.js"]),check:fn(p["check_receipts.js"]),makeSHA:fn(load("resume:streamSHA"))};
  if(seven)tested=await fn(p["binding_tests.js"])(u,api,refs,{});
  else if(["h634","h620","h64"].includes(spec.kind)){
   tested=await fn(p["actual_binding_tests.js"])(u,api,refs);if(typeof tested==="string")tested=u.parse(tested);
  }
  else{
   const fixture=fx.make(refs,u,load(n+"FixtureInputs")),packet=fx.pack(fixture,u,{gzip:fn(load(namespace+":SyntheticGzipRaw"))});
   tested=await fn(p["actual_binding_tests.js"])(u,api,refs,{fixture,packet});
  }
 }else throw Error("Unreviewed receiver kind");
 u.ok(tested.passed===3,"Three actual-bound synthetic identity cases");
 const tp=await save(R+"actual_binding_tests_result.json",u.encoded(tested),n+"ActualTests");
 const record={format:"CHECKPOINT187-FROZEN-ACTUAL-PREOUTPUT-V1",source,producer:load(n+"ProducerDeliveryGit"),receiver:load(n+"ReceiverDeliveryGit"),launch_spec:spec,root_review:load(n+"RootReviewPin"),source_binding:bp,actual_binding_tests:tp,run_metadata:rp,job_metadata:jp,original_outputs_read:false,original_log_retrievals:0,immediate_log_journal_branch:"research/five-cube-intake-journal",synthetic_tests_are_not_source_execution:true};
 const pp=await save(R+"preoutput_review.json",u.encoded(record),n+"Preoutput");
 store(n+"PreoutputReady",true);store(n+"OriginalLogReadAttempted",false);
 return{key,source,preoutput:pp,original_outputs_read:false};
}