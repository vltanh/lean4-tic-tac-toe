function checkMain60H6Recovery(transport,u,refs,observed) {
 "use strict";
 const ok=(v,m)=>u.ok(v,"H6 recovery: "+m),same=(a,b,m)=>ok(u.same(a,b),m);
 const object=(v,m)=>ok(v!==null&&typeof v==="object"&&!Array.isArray(v),m);
 const keys=(v,names,m)=>{object(v,m);same(Object.keys(v).sort(),[...names].sort(),m+" keys");};
 const sha=v=>ok(typeof v==="string"&&/^[0-9a-f]{64}$/.test(v),"SHA256");
 const integer=(v,lo,hi,m)=>ok(Number.isSafeInteger(v)&&lo<=v&&v<=hi,m);
 const finite=(v,lo,hi,m)=>ok(typeof v==="number"&&Number.isFinite(v)&&lo<=v&&v<=hi,m);
 const safe=name=>{ok(typeof name==="string"&&name.length>0&&!name.startsWith("/")&&!name.includes("\\")&&!name.includes("\0"),"relative path");ok(name.split("/").every(p=>p&&p!=="."&&p!==".."),"normalized relative path");return name;};
 const pin=p=>{keys(p,["bytes","sha256"],"pin");integer(p.bytes,0,268435456,"pin bytes");sha(p.sha256);return p;};
 const part=p=>pin({bytes:p.bytes,sha256:p.sha256});
 const merge=(...maps)=>{const out=Object.create(null);for(const m of maps){object(m,"input map");for(const [name,p] of Object.entries(m)){safe(name);const value=part(p);if(Object.hasOwn(out,name))same(out[name],value,"conflicting input "+name);out[name]=value;}}return Object.fromEntries(Object.entries(out).sort(([a],[b])=>a<b?-1:a>b?1:0));};
 const P="exploration/recovered_second_frontier001/root_shared_early0_001/main60_h6_controller001";
 const C="exploration/recovered_second_frontier001/winning_attack/main60_whole_source001";
 const SOURCE={run_id:"49069230958",job_id:"150938674263",head_sha:"3d78e76d4cfb37cd877464ebada0ba165a980ff4",run_attempt:"1",workflow_path:".github/workflows/main60_h6_controller001.yml"};
 const CHILD_SOURCE={run_id:"49058286663",job_id:"150903582601",head_sha:"226c73e4ff015e01a40e841285d467b1bc7f72e8",run_attempt:"1",workflow_path:".github/workflows/main60_whole_source001.yml"};
 const RP={
 authority:{bytes:266896,sha256:"ba590ca7227a78b741d3eb9f0018604935cad152f445a4f6aa3d8476847d2653"},
 dependency:{bytes:209204,sha256:"4c087df1494ff713870c4cb58d5177fe5e797e82252b16ef59d34219e70c266b"},
 child_verified:{bytes:217829,sha256:"26b1e9dba48c93dafb33cdeb32f893b73574cdcb571390793ac34bee2c5cad97"},
 child_default:{bytes:361,sha256:"b8d43fc325838cf82c3e5663f88f5e65d800e7a5deabefef2fd6a1a1bae816c3"},
 child_accepted:{bytes:2437,sha256:"f007d9f786c83985bc278c1852632fc389221f93f5b7ad9789e37d7906103d51"}};
 keys(refs,Object.keys(RP),"five frozen references");
 const values={};for(const k of Object.keys(RP)){ok(typeof refs[k]==="string","raw reference "+k);same(u.rawMeta(u.bytes(refs[k])),RP[k],"frozen reference "+k);values[k]=u.parse(refs[k]);}
 const a=values.authority,dep=values.dependency,cv=values.child_verified,cd=values.child_default,ca=values.child_accepted;
 const FRAME={base_x6:[0,1,120],before_o5:[4,31,33,62,91],reply_o6:60,raw_H6:260130,admitted_H6:253416,legal_X7_interfaces:28636008,forced_60_roots:114,retiming_roots_excluded:44,whole_H6_router_complete:false,local_H6_only:true};
 const WINS=[2623,3377,6479,2266403,2376494,2845283,2973187,3380219,5337058,5546245,7160244];
 const CHILD_AUTH={bytes:301394,sha256:"39ec3647a5883df16cc44e6d6f7cdeca1444e35c1070c581de61a13b6d83cff5"};
 function identity(v,expected,label){for(const k of ["run_id","job_id","run_attempt"]){ok((typeof v[k]==="string"&&/^[1-9][0-9]*$/.test(v[k]))||(typeof v[k]==="number"&&Number.isSafeInteger(v[k])&&v[k]>0),label+" id");same(String(v[k]),expected[k],label+" "+k);}same(v.head_sha,expected.head_sha,label+" head");same(v.workflow_path,expected.workflow_path,label+" workflow");}
 identity(observed,SOURCE,"observed source");
 const sourceSuccess=observed.job_status==="completed"&&observed.job_conclusion==="success";
 ok(a.format==="MAIN60-H6-ADAPTER-AUTHORITY-V1"&&a.prefix===P,"authority");
 same(a.frame,FRAME,"frame");ok(a.completed_child_required===true&&a.whole_H6_router_complete===false&&a.ordinary_opening_complete===false&&a.concrete_Lean_instance===false,"authority scope");
 same(a.basis,"29a7a1dad0089d53212f6bf92c0d849421fd247b","authority basis");
 same(part(a.dependency),RP.dependency,"dependency pin");same(a.dependency.path,P+"/dependency.json","dependency path");same(part(a.files[a.dependency.path]),RP.dependency,"dependency input");

 ok(dep.format==="MAIN60-H6-COMPLETED-CHILD-V1"&&dep.accepted_completed_source===true&&dep.child_prefix===C,"completed child dependency");
 same(dep.authority,CHILD_AUTH,"child authority");same(cd.authority,CHILD_AUTH,"child default authority");
 ok(cd.format==="MAIN60-WHOLE-DEFAULT-V1"&&cd.root===C+"/runs/actions-49058286663-1","child default root");
 same(cd.verified,RP.child_verified,"child default receipt");
 same(dep.receipt.path,cd.root+"/verified.json","child receipt path");same(part(dep.receipt),RP.child_verified,"child receipt pin");
 same(dep.default_descriptor.path,C+"/complete.json","child descriptor path");same(part(dep.default_descriptor),RP.child_default,"child descriptor pin");
 ok(cv.format==="MAIN60-WHOLE-COMPLETE-V1"&&cv.complete_source===true&&cv.local_H7_only===true&&cv.ordinary_opening_complete===false&&cv.concrete_Lean_instance===false,"child receipt completion");
 same(cv.base_x,[0,1,120],"child base");same(cv.before_o6,[4,31,33,60,62,91],"child O6");same(cv.excluded_X_win_indices,WINS,"child exclusions");
 same([cv.raw_positions,cv.nonwinning_positions,cv.direct_positions,cv.finite_positions,cv.local_originals],[7160245,7160234,7157109,3125,49428],"child census");
 ok(ca.status==="ACCEPT_COMPLETE_PRODUCER_SOURCE"&&ca.sourceCompletionAccepted===true&&ca.source_complete_receipt_checked===true&&ca.observed_source_job_success===true,"accepted child recovery");
 ok(ca.independently_replayed_native_or_public_certificates===false&&ca.ordinary_opening_complete===false&&ca.concrete_Lean_instance===false,"child recovery scope");
 identity(ca.source_job,CHILD_SOURCE,"accepted child source");identity(dep.source,CHILD_SOURCE,"dependency source");identity(a.accepted_child.source,CHILD_SOURCE,"authority child source");
 same(ca.receipt,RP.child_verified,"accepted child receipt");same(ca.default_descriptor,RP.child_default,"accepted child default");same(ca.authority,CHILD_AUTH,"accepted child authority");
 same(part(dep.accepted_recovery),RP.child_accepted,"dependency accepted receipt");same(part(a.accepted_child.receipt_recovery),RP.child_accepted,"authority accepted receipt");
 same(part(a.child_restore.manifest),ca.manifest,"child restore manifest");same(a.child_restore.manifest.path,cd.root+"/exports/durable/manifest.json","child restore manifest path");
 same(Object.keys(cv.proof_inputs).length,841,"child aggregate input count");
 const child=merge(cv.proof_inputs,{[dep.receipt.path]:RP.child_verified,[dep.default_descriptor.path]:RP.child_default});
 same(child,dep.proof_inputs,"exact843 completed child inputs");same(Object.keys(child).length,843,"completed child count");
 const own=merge(a.files,a.child_code,{[P+"/authority.json"]:RP.authority});same(Object.keys(own).length,320,"own exact inputs");
 const initial=merge(own,child);same(Object.keys(initial).length,1149,"initial runtime input union");
 const diagnostic=(status,reason)=>({format:"MAIN60-H6-INDEPENDENT-RECEIPT-RECOVERY-V1",status,reason,sourceCompletionAccepted:false,source_job:SOURCE,observed_source_job_success:sourceSuccess,ordinary_opening_complete:false,concrete_Lean_instance:false,independently_replayed_native_or_public_certificates:false});
 if(!transport||!transport.manifest)return diagnostic("DIAGNOSTIC_NO_MANIFEST","No complete authenticated manifest was recovered.");
 const mw=transport.manifest;pin(mw.pin);ok(typeof mw.rawText==="string","raw manifest");same(u.rawMeta(u.bytes(mw.rawText)),mw.pin,"manifest raw pin");same(u.parse(mw.rawText),mw.value,"manifest parsed identity");const m=mw.value;
 keys(m,["format","authority","source_run","source_attempt","source_head","output","frame","complete_local_H6_controller","whole_H6_router_complete","ordinary_opening_complete","concrete_Lean_instance","validation_error","raw_file_count","total_raw_bytes","objects","files","limits","artifact_required_for_restoration","child_restore_manifest","restore_recipe","emission"],"manifest");
 ok(m.format==="MAIN60-H6-DURABLE-RESTORE-V1","manifest format");same(m.authority,RP.authority,"manifest authority");same(m.frame,FRAME,"manifest frame");
 same(m.source_run,SOURCE.run_id,"manifest run");same(m.source_attempt,SOURCE.run_attempt,"manifest attempt");same(m.source_head,SOURCE.head_sha,"manifest head");
 const OUT=P+"/runs/actions-"+SOURCE.run_id+"-"+SOURCE.run_attempt;same(m.output,OUT,"output path");
 ok(typeof m.complete_local_H6_controller==="boolean"&&m.whole_H6_router_complete===false&&m.ordinary_opening_complete===false&&m.concrete_Lean_instance===false&&m.artifact_required_for_restoration===false,"manifest scope");
 const LIMITS={max_files:16,max_file_bytes:16777216,max_raw_bytes:33554432,max_objects:64,max_gzip_bytes:8388608,max_stdout_bytes:12582912};same(m.limits,LIMITS,"export limits");
 same(m.child_restore_manifest,a.child_restore.manifest,"child restore binding");
 same(m.restore_recipe,{module:P+"/delivery.py",module_pin:part(a.code[P+"/delivery.py"]),mode:"restore",child_restore_required_first:true,manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},"restore recipe");

 const OUTPUTS=["geometry.json","h6_flags.bin","x7_multiplicity.bin","runtime.json","verified.json","performance.json","driver_report.json","failure.txt","child_restore.log","verify.log","termination_preflight.json"];
 const SUCCESS=OUTPUTS.filter(p=>p!=="failure.txt").map(p=>OUT+"/"+p).concat(P+"/verified.json").sort();
 object(m.files,"manifest files");same(Object.keys(m.files).length,m.raw_file_count,"file count");integer(m.raw_file_count,0,16,"file cap");
 const objects=Object.create(null);let totalRaw=0;
 for(const [name,record] of Object.entries(m.files)){
  safe(name);ok(name===P+"/verified.json"?m.complete_local_H6_controller===true:name.startsWith(OUT+"/")&&OUTPUTS.includes(name.slice(OUT.length+1)),"export file scope");
  keys(record,["raw","parts"],"file record");pin(record.raw);integer(record.raw.bytes,0,LIMITS.max_file_bytes,"file bytes");ok(Array.isArray(record.parts),"parts list");
  same(record.parts.length,Math.ceil(record.raw.bytes/1048576),"part count");totalRaw+=record.raw.bytes;
  record.parts.forEach((p,i)=>{keys(p,["number","offset","raw","gzip","file"],"part");pin(p.raw);pin(p.gzip);
   same(p.number,i,"part ordinal");same(p.offset,1048576*i,"part offset");same(p.raw.bytes,Math.min(1048576,record.raw.bytes-p.offset),"part raw length");
   integer(p.gzip.bytes,1,1052672,"gzip part cap");same(p.file,"objects/"+p.gzip.sha256+".gz","object filename");
   const value={raw:p.raw,gzip:p.gzip,file:p.file};if(Object.hasOwn(objects,p.file))same(objects[p.file],value,"shared object identity");objects[p.file]=value;
  });
 }
 same(totalRaw,m.total_raw_bytes,"total raw");integer(totalRaw,0,LIMITS.max_raw_bytes,"raw aggregate cap");same(Object.keys(objects).length,m.objects,"object union");integer(m.objects,0,LIMITS.max_objects,"object cap");
 function framing(kind,p,extra){
  const length=4*Math.ceil(p.bytes/3),chunks=Math.ceil(length/4096),header={format:"MAIN60-H6-DURABLE-LOG-V1",kind,...p,chunks,...extra};
  const begin="MAIN60_H6_DURABLE_BEGIN "+u.encoded(header).trimEnd(),end="MAIN60_H6_DURABLE_END "+p.sha256;
  let bytes=u.bytes(begin).length+1+u.bytes(end).length+1;
  for(let i=0;i<chunks;i++)bytes+=("MAIN60_H6_DURABLE_CHUNK "+i+" ").length+Math.min(4096,length-4096*i)+1;
  return bytes;
 }
 keys(m.emission,["gzip_bytes","object_stdout_bytes","manifest_stdout_bytes","total_application_stdout_bytes"],"emission");
 const objectValues=Object.values(objects),gzipBytes=objectValues.reduce((n,v)=>n+v.gzip.bytes,0),objectStdout=objectValues.reduce((n,v)=>n+framing("gzip-part",v.gzip,{raw:v.raw,file:v.file}),0);
 const manifestStdout=framing("manifest",mw.pin,{complete_local_H6_controller:m.complete_local_H6_controller,raw_files:m.raw_file_count});
 same(m.emission,{gzip_bytes:gzipBytes,object_stdout_bytes:objectStdout,manifest_stdout_bytes:manifestStdout,total_application_stdout_bytes:objectStdout+manifestStdout},"exact emission");
 integer(gzipBytes,0,LIMITS.max_gzip_bytes,"gzip aggregate cap");integer(objectStdout+manifestStdout,0,LIMITS.max_stdout_bytes,"stdout aggregate cap");
 if(transport.allFilesHashChecked!==true)return diagnostic("DIAGNOSTIC_INCOMPLETE_TRANSPORT","At least one declared file lacks a complete authenticated byte stream.");
 same(transport.missingFiles,[],"no missing files");same(transport.unreferencedObjects,[],"no orphan objects");
 same(transport.filePins,Object.fromEntries(Object.entries(m.files).map(([p,r])=>[p,r.raw])),"all exact complete file hashes");
 if(m.complete_local_H6_controller!==true)return diagnostic("DIAGNOSTIC_PARTIAL_PRODUCER","Producer did not claim completed H6 validation.");
 ok(sourceSuccess,"completed successful observed source job");same(m.validation_error,null,"successful export validation");same(Object.keys(m.files).sort(),SUCCESS,"exact11 successful files");
 const binaryNames=[OUT+"/h6_flags.bin",OUT+"/x7_multiplicity.bin"];
 keys(transport.captured,SUCCESS.filter(p=>!binaryNames.includes(p)),"captured nonbinary files");
 keys(transport.binarySummaries,binaryNames,"two binary summaries");
 for(const [name,raw] of Object.entries(transport.captured)){ok(typeof raw==="string","captured UTF8");same(u.rawMeta(u.bytes(raw)),transport.filePins[name],"captured file hash "+name);}
 const read=name=>u.parse(transport.captured[name]),fp=name=>pin(transport.filePins[name]);
 const originalLog=part(transport.original_log);integer(originalLog.bytes,1,67108864,"original log cap");
 const EXPECTED_BINARY=[
  {name:binaryNames[0],bytes:260130,sha256:"7ecb77f1ccda2238106c166cfd3f8be39cea262d43be37a4a134e2b3a4764240",counts:[1,253416,6669,44],sum:266886,zero:[96796],threes:44,three_sha:"a3fa40deaa129ccf1e70abe3dc23555ff65a9e65871f0de6d6c5c9921354fe6e"},
  {name:binaryNames[1],bytes:7160245,sha256:"f9c53e16d1ea0a7f397ac91c07e4d134ccb8838f1758af4e01e5919d59301726",counts:[11,0,0,4928,7155306],sum:28636008,zero:WINS,threes:4928,three_sha:"7632d5a14273da6206d395726bd593069c2e94e018dd61d72c5de046c4d4fbdb"}];
 for(const expected of EXPECTED_BINARY){
  const s=transport.binarySummaries[expected.name];keys(s,["bytes","counts","sum","zero_indices","three_indices"],"binary summary");
  same(fp(expected.name),{bytes:expected.bytes,sha256:expected.sha256},"independently derived binary bytes");
  same([s.bytes,s.counts,s.sum,s.zero_indices],[expected.bytes,expected.counts,expected.sum,expected.zero],"exact binary census and zero indices");
  ok(Array.isArray(s.three_indices)&&s.three_indices.length===expected.threes,"three-index count");
  s.three_indices.forEach((v,i)=>{integer(v,0,expected.bytes-1,"three index");if(i)ok(v>s.three_indices[i-1],"strict three-index order");});
  same(u.sha(u.bytes(u.encoded(s.three_indices))),expected.three_sha,"exact independently derived three indices");
 }
 const NATIVE={format:"MAIN60-H6-NATIVE-INTERFACES-V1",geometry_only:true,raw_H6:260130,admitted_H6:253416,excluded_X6_wins:1,occupied_60_nonwinning:6669,retiming_excluded:44,forced_60_roots:114,legal_X7_interfaces:28636008,all_actual_X7_nonwinning:true,excluded_X7_wins_unreachable:true,multiplicity:{"0":11,"1":0,"2":0,"3":4928,"4":7155306},whole_H6_router_complete:false};
 const geometry=read(OUT+"/geometry.json");
 keys(geometry,["format","geometry_only","frame","native","Python_H6_guard_equals_native","independent_omitted_predecessor_multiplicity_equals_native","admission_sha256","flags","multiplicity","proof_inputs"],"geometry receipt");
 ok(geometry.format==="MAIN60-H6-GEOMETRY-COMPLETE-V1"&&geometry.geometry_only===true&&geometry.Python_H6_guard_equals_native===true&&geometry.independent_omitted_predecessor_multiplicity_equals_native===true,"geometry flags");
 same(geometry.frame,FRAME,"geometry frame");same(geometry.native,NATIVE,"exact native census");
 same(geometry.admission_sha256,"079f3f409aaeda633514798807fab6bbc3fe469115b3c461645b0367efd0676b","independent admission transcript");
 same(geometry.flags,fp(binaryNames[0]),"flags pin");same(geometry.multiplicity,fp(binaryNames[1]),"multiplicity pin");same(geometry.proof_inputs,initial,"geometry1149 inputs");

 const runtime=read(OUT+"/runtime.json");
 keys(runtime,["format","frame","runtime_H6_starts","runtime_rejected_other_H6","runtime_handoffs_checked","direct_allocations_checked","finite_roots_checked","remaining_counts","nested_remaining_two_to_one_to_zero_checked","all_payload_identities_preserved","inherited_policy_method_identities_preserved","handoff_sha256","ordinary_fixtures","ordinary_terminal_kinds","actual_ordinary_timing_checked","runtime_restored_after_nested_exception","closed_and_foreign_states_rejected","loaded_repository_python","proof_inputs"],"runtime receipt");
 ok(runtime.format==="MAIN60-H6-RUNTIME-COMPLETE-V1","runtime format");same(runtime.frame,FRAME,"runtime frame");
 same([runtime.runtime_H6_starts,runtime.runtime_rejected_other_H6,runtime.runtime_handoffs_checked,runtime.direct_allocations_checked,runtime.finite_roots_checked],[253416,6714,52553,49428,3125],"runtime exact counts");
 keys(runtime.remaining_counts,["0","1","2"],"remaining counts");same(runtime.remaining_counts["0"],49428,"pure handoffs");
 integer(runtime.remaining_counts["1"],0,3125,"remaining one");integer(runtime.remaining_counts["2"],1,127,"remaining two");same(runtime.remaining_counts["1"]+runtime.remaining_counts["2"],3125,"finite handoffs");
 for(const key of ["nested_remaining_two_to_one_to_zero_checked","all_payload_identities_preserved","inherited_policy_method_identities_preserved","actual_ordinary_timing_checked","runtime_restored_after_nested_exception","closed_and_foreign_states_rejected"])ok(runtime[key]===true,key);
 sha(runtime.handoff_sha256);same(runtime.proof_inputs,initial,"runtime1149 inputs");
 const loaded=runtime.loaded_repository_python;ok(Array.isArray(loaded),"loaded modules");same(loaded,[...new Set(loaded)].sort(),"loaded module sorted set");
 for(const p of loaded){safe(p);ok(p.endsWith(".py")&&Object.hasOwn(initial,p),"bound loaded Python module");}
 for(const p of [P+"/verify.py",P+"/source.py",P+"/common.py",P+"/domains.py",C+"/__init__.py",C+"/source.py",C+"/common.py",C+"/domains.py","ordinary-5x5x5/last4_early104_guards/runtime.py"])ok(loaded.includes(p),"required loaded module "+p);
 const finiteIndices=new Set(cv.finite_provider_transcripts.flatMap(r=>r.indices));same(finiteIndices.size,3125,"child finite index set");
 const fixtures=runtime.ordinary_fixtures;ok(Array.isArray(fixtures)&&fixtures.length>=cv.full_board_plays.length&&fixtures.length<=32,"ordinary fixture count");
 const fixtureIndices=new Set(),kinds=new Set();
 fixtures.forEach((f,i)=>{
  const core=i<cv.full_board_plays.length;
  keys(f,["source_index","reverse","prefer_nested","steps","result","actual_certificate_checks",...(core?["matched_completed_child_virtual_play"]:[])],"ordinary fixture");
  integer(f.source_index,0,7160244,"fixture index");ok(!WINS.includes(f.source_index)&&!fixtureIndices.has(f.source_index),"nonwinning unique fixture index");fixtureIndices.add(f.source_index);
  ok(typeof f.reverse==="boolean"&&typeof f.prefer_nested==="boolean","fixture switches");same(f.reverse,Boolean(i%2),"fixture direction");
  ok(f.result==="DRAW"||f.result==="OWIN","ordinary terminal result");kinds.add(f.result);
  integer(f.steps,1,f.result==="DRAW"?57:56,"ordinary steps");if(f.result==="DRAW")same(f.steps,57,"full-board draw steps");
  integer(f.actual_certificate_checks,0,f.result==="DRAW"?56:f.steps,"actual certificate check count");
  if(core){const original=cv.full_board_plays[i];same(f.source_index,original.index,"completed child virtual fixture");ok(f.prefer_nested===true&&f.matched_completed_child_virtual_play===true,"core fixture inheritance");same(f.result,original.continued_after_O_wins?"OWIN":"DRAW","ordinary stopping of virtual fixture");}
  else{ok(f.prefer_nested===false&&!finiteIndices.has(f.source_index),"supplementary pure fixture");}
 });
 const kindList=[...kinds].sort();same(runtime.ordinary_terminal_kinds,kindList,"reported actual terminal kinds");
 ok(kinds.has("OWIN"),"inherited core ordinary win fixtures");
 if(kinds.size===1)same(fixtures.length,32,"bounded search for a second terminal kind");
 else{same(kindList,["DRAW","OWIN"],"terminal kinds");same(fixtures.at(-1).result,"DRAW","stop upon first draw fixture");ok(fixtures.slice(0,-1).every(f=>f.result==="OWIN"),"no extra fixtures after second kind");}
 const outputs=Object.fromEntries(["geometry.json","h6_flags.bin","x7_multiplicity.bin","runtime.json"].map(n=>[OUT+"/"+n,fp(OUT+"/"+n)]));
 const proof=merge(initial,outputs);same(Object.keys(proof).length,1153,"completed receipt input count");
 const report=read(OUT+"/verified.json");
 keys(report,["format","complete_local_H6_controller","frame","whole_H6_router_complete","ordinary_opening_complete","compiled_legal_X7_interfaces","runtime_H6_starts","runtime_handoffs_checked","max_start_remaining","completed_child_inputs","gate_outputs","all_excluded_X7_wins_unreachable","all_child_payload_identities_preserved","all_inherited_policy_methods_unchanged","actual_ordinary_timing_checked","closed_and_foreign_states_rejected","runtime_restored_after_nested_exception","completed_child_required_in_verifier","child_archive_replayed","child_validity_inherited_from_completed_receipt","ordinary_terminal_kinds","ordinary_fixtures","proof_inputs","concrete_Lean_instance"],"completed H6 receipt");
 ok(report.format==="MAIN60-H6-ADAPTER-COMPLETE-V1"&&report.complete_local_H6_controller===true&&report.whole_H6_router_complete===false&&report.ordinary_opening_complete===false&&report.concrete_Lean_instance===false,"completed receipt scope");
 same(report.frame,FRAME,"completed frame");same([report.compiled_legal_X7_interfaces,report.runtime_H6_starts,report.runtime_handoffs_checked,report.max_start_remaining],[28636008,253416,52553,3],"completed counts");
 same(report.completed_child_inputs,child,"completed exact child inputs");same(report.gate_outputs,outputs,"four gate outputs");same(report.proof_inputs,proof,"exact1153 receipt closure");
 for(const key of ["all_excluded_X7_wins_unreachable","all_child_payload_identities_preserved","all_inherited_policy_methods_unchanged","actual_ordinary_timing_checked","closed_and_foreign_states_rejected","runtime_restored_after_nested_exception","completed_child_required_in_verifier","child_validity_inherited_from_completed_receipt"])ok(report[key]===true,key);
 ok(report.child_archive_replayed===false,"no child archive replay");same(report.ordinary_terminal_kinds,kindList,"aggregate terminal kinds");same(report.ordinary_fixtures,fixtures,"aggregate fixtures");
 same(transport.captured[P+"/verified.json"],transport.captured[OUT+"/verified.json"],"byte-identical default and run receipt");
 same(fp(P+"/verified.json"),fp(OUT+"/verified.json"),"default receipt hash");
 const completed=merge(proof,{[P+"/verified.json"]:fp(P+"/verified.json")});same(Object.keys(completed).length,1154,"completed default closure");
 const performance=read(OUT+"/performance.json");
 keys(performance,["seconds","rss_kib","fresh_no_argument_default_passed"],"performance");finite(performance.seconds,0,3600,"verification elapsed");integer(performance.rss_kib,1,245760,"verification RSS cap");ok(performance.fresh_no_argument_default_passed===true,"real no-argument default passed");

 const preflight=read(OUT+"/termination_preflight.json");
 same(preflight,{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"real-signal preflight receipt");
 const driver=read(OUT+"/driver_report.json");
 keys(driver,["format","frame","whole_H6_router_complete","ordinary_opening_complete","phases","artifact_downloads","child_archives_replayed","complete_local_H6_controller","failed","seconds","all_managed_children_stopped_before_export","unreaped_children"],"driver receipt");
 ok(driver.format==="MAIN60-H6-DRIVER-V1"&&driver.whole_H6_router_complete===false&&driver.ordinary_opening_complete===false&&driver.complete_local_H6_controller===true&&driver.failed===false&&driver.child_archives_replayed===false&&driver.all_managed_children_stopped_before_export===true,"successful driver");
 same(driver.frame,FRAME,"driver frame");same(driver.artifact_downloads,0,"no artifact downloads");same(driver.unreaped_children,[],"reaped processes");
 finite(driver.seconds,0,6000,"driver elapsed");ok(Array.isArray(driver.phases)&&driver.phases.length===2,"two serial phases");
 const [restorePhase,verifyPhase]=driver.phases;same(driver.phases.map(p=>p.name),["child_restore","verify"],"phase order");
 for(let i=0;i<2;i++){const p=driver.phases[i];keys(p,["name","argv","limit_seconds","returncode","seconds","log"],"successful phase");
  same(p.returncode,0,"successful phase exit");finite(p.limit_seconds,0.001,i===0?900:3600,"phase wall limit");finite(p.seconds,0,p.limit_seconds+30,"phase elapsed");
  same(p.log,fp(OUT+"/"+p.name+".log"),"phase log binding");ok(Array.isArray(p.argv)&&p.argv.every(v=>typeof v==="string"&&!/[\r\n\0]/.test(v)),"phase argv");
 }
 ok(driver.seconds+0.01>=restorePhase.seconds+verifyPhase.seconds,"driver contains phases");ok(verifyPhase.seconds+1>=performance.seconds,"verification duration");
 const ra=restorePhase.argv,va=verifyPhase.argv;
 ok(ra.length===11&&va.length===8&&ra[0].startsWith("/")&&!ra[0].includes(".."),"exact phase command lengths");same(va[0],ra[0],"same Python executable");
 const childSuffix="/"+C+"/durable.py";ok(ra[3].endsWith(childSuffix),"child restore module");
 const checkout=ra[3].slice(0,-childSuffix.length);ok(checkout.startsWith("/")&&checkout.length>1&&!checkout.includes("\\")&&!checkout.includes("//")&&!checkout.split("/").includes(".."),"absolute checkout root");
 same(ra,[ra[0],"-B","-u",checkout+childSuffix,"restore","--authority-sha256",CHILD_AUTH.sha256,"--manifest",checkout+"/"+a.child_restore.manifest.path,"--manifest-sha256",a.child_restore.manifest.sha256],"exact child restore command");
 same(va,[ra[0],"-B","-u",checkout+"/"+P+"/verify.py","--authority-sha256",RP.authority.sha256,"--output",checkout+"/"+OUT],"exact verify command");
 function jsonLog(raw,label){const rows=[];for(const line of raw.split(/\r?\n/)){const t=line.trim();if(!t)continue;if(t.startsWith("{"))rows.push(u.parse(t));}ok(rows.length>0,label+" JSON records");return rows;}
 same(jsonLog(transport.captured[OUT+"/child_restore.log"],"child restore"),[{restored_files:167,complete_source:true,artifact_downloads:0}],"completed child restoration log");
 const logRows=jsonLog(transport.captured[OUT+"/verify.log"],"verification");same(logRows.length,6,"five progress records and completion");
 for(let i=0;i<5;i++){const row=logRows[i];keys(row,["phase","checked","rss_kib"],"progress record");same([row.phase,row.checked],["H6 starts",50000*(i+1)],"start progress");integer(row.rss_kib,1,245760,"progress RSS");}
 same(logRows[5],{phase:"complete H6 adapter",roots:253416,interfaces:28636008,runtime_handoffs:52553,ordinary_terminal_kinds:kindList,whole_H6_router_complete:false},"completion log");
 const receipt={
 format:"MAIN60-H6-INDEPENDENT-RECEIPT-RECOVERY-V1",status:"ACCEPT_COMPLETE_PRODUCER_H6_CONTROLLER",
 sourceCompletionAccepted:true,complete_local_H6_controller:true,local_H6_only:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 source_job:SOURCE,observed_source_job_success:true,manifest_claims_complete:true,original_log:originalLog,manifest:mw.pin,authority:RP.authority,dependency:RP.dependency,
 receipt:fp(OUT+"/verified.json"),default_receipt:fp(P+"/verified.json"),accepted_child_receipt:RP.child_verified,accepted_child_recovery:RP.child_accepted,
 runtime_H6_starts:253416,compiled_legal_X7_interfaces:28636008,runtime_handoffs_checked:52553,direct_allocations_checked:49428,finite_roots_checked:3125,remaining_counts:runtime.remaining_counts,
 ordinary_terminal_kinds:kindList,ordinary_fixtures:fixtures,
 independent_checks:{exact_frozen_references:true,completed_child_inputs:843,initial_inputs:1149,completed_receipt_inputs:1153,completed_default_inputs:1154,
 exact_native_census:true,independently_derived_binary_hashes:true,independently_derived_admission_digest:true,exact_default_receipt_bytes:true,process_and_log_receipts:true,
 transport_file_hashes:true,manifest_part_union_and_emission:true,missing_files:0,orphan_objects:0},
 source_validation_origin:"Fresh native H6 geometry and ordinary wrapper/runtime checks executed by the fixed successful producer. Child policy validity is inherited from the exact previously accepted completed main60 H7 receipt.",
 independently_replayed_native_or_public_certificates:false,static_repository_files_reread_here:false
 };
 return{...receipt,default_inputs:completed};
}

