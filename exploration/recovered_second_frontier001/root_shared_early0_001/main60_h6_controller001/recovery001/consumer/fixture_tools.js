function main60H6SyntheticFixtureTools(u,refs,geometry) {
 // Fabricated trusted-transport fixtures for receipt logic, never for transport decoding.
 const clone=v=>JSON.parse(JSON.stringify(v)),part=p=>({bytes:p.bytes,sha256:p.sha256});
 const P="exploration/recovered_second_frontier001/root_shared_early0_001/main60_h6_controller001";
 const C="exploration/recovered_second_frontier001/winning_attack/main60_whole_source001",OUT=P+"/runs/actions-49069230958-1";
 const a=u.parse(refs.authority),dep=u.parse(refs.dependency),cv=u.parse(refs.child_verified),FRAME=a.frame;
 const meta=raw=>u.rawMeta(u.bytes(raw)),merge=(...maps)=>Object.assign({},...maps.map(m=>Object.fromEntries(Object.entries(m).map(([p,v])=>[p,part(v)]))));
 const child=dep.proof_inputs,own=merge(a.files,a.child_code,{[P+"/authority.json"]:meta(refs.authority)}),initial=merge(own,child);
 const NATIVE={format:"MAIN60-H6-NATIVE-INTERFACES-V1",geometry_only:true,raw_H6:260130,admitted_H6:253416,excluded_X6_wins:1,occupied_60_nonwinning:6669,retiming_excluded:44,forced_60_roots:114,legal_X7_interfaces:28636008,all_actual_X7_nonwinning:true,excluded_X7_wins_unreachable:true,multiplicity:{"0":11,"1":0,"2":0,"3":4928,"4":7155306},whole_H6_router_complete:false};
 const binaryPins={[OUT+"/h6_flags.bin"]:part(geometry.flags),[OUT+"/x7_multiplicity.bin"]:part(geometry.multiplicity)};
 function fakeParts(pin,key){const parts=[];for(let offset=0,n=0;offset<pin.bytes;offset+=1048576,n++){const raw={bytes:Math.min(1048576,pin.bytes-offset),sha256:u.sha(u.bytes("synthetic raw part "+key+" "+n))},gzip={bytes:120+n,sha256:u.sha(u.bytes("synthetic gzip "+raw.sha256))};parts.push({number:n,offset,raw,gzip,file:"objects/"+gzip.sha256+".gz"});}return parts;}
 function record(pin,key){return{raw:pin,parts:fakeParts(pin,key)};}
 function framing(kind,p,extra){const length=4*Math.ceil(p.bytes/3),chunks=Math.ceil(length/4096),header={format:"MAIN60-H6-DURABLE-LOG-V1",kind,...p,chunks,...extra};let n=u.bytes("MAIN60_H6_DURABLE_BEGIN "+u.encoded(header).trimEnd()).length+1+("MAIN60_H6_DURABLE_END "+p.sha256).length+1;for(let i=0;i<chunks;i++)n+=("MAIN60_H6_DURABLE_CHUNK "+i+" ").length+Math.min(4096,length-i*4096)+1;return n;}
 function reframe(t) {
  const m=t.manifest.value,objects={};for(const r of Object.values(m.files))for(const p of r.parts)objects[p.file]={raw:p.raw,gzip:p.gzip,file:p.file};
  m.raw_file_count=Object.keys(m.files).length;m.total_raw_bytes=Object.values(m.files).reduce((n,r)=>n+r.raw.bytes,0);m.objects=Object.keys(objects).length;
  const vals=Object.values(objects),gzip=vals.reduce((n,p)=>n+p.gzip.bytes,0),stdout=vals.reduce((n,p)=>n+framing("gzip-part",p.gzip,{raw:p.raw,file:p.file}),0);
  m.emission={gzip_bytes:gzip,object_stdout_bytes:stdout,manifest_stdout_bytes:0,total_application_stdout_bytes:0};
  for(let i=0;i<8;i++){const raw=u.encoded(m),p=meta(raw),size=framing("manifest",p,{complete_local_H6_controller:m.complete_local_H6_controller,raw_files:m.raw_file_count});if(m.emission.manifest_stdout_bytes===size){t.manifest={value:m,rawText:raw,pin:p};return t;}m.emission.manifest_stdout_bytes=size;m.emission.total_application_stdout_bytes=stdout+size;}
  throw Error("synthetic framing failed");
 }

 function build(edit=()=>{}) {
  const fixtures=cv.full_board_plays.map((p,i)=>({source_index:p.index,reverse:!!(i%2),prefer_nested:true,steps:10+i,result:p.continued_after_O_wins?"OWIN":"DRAW",actual_certificate_checks:6+i,matched_completed_child_virtual_play:true}));
  const finiteSet=new Set(cv.finite_provider_transcripts.flatMap(p=>p.indices));let supplemental=0;while(finiteSet.has(supplemental)||fixtures.some(f=>f.source_index===supplemental)||cv.excluded_X_win_indices.includes(supplemental))supplemental++;
  fixtures.push({source_index:supplemental,reverse:false,prefer_nested:false,steps:57,result:"DRAW",actual_certificate_checks:56});
  const loaded=[P+"/verify.py",P+"/source.py",P+"/common.py",P+"/domains.py",C+"/__init__.py",C+"/source.py",C+"/common.py",C+"/domains.py","ordinary-5x5x5/last4_early104_guards/runtime.py"].sort();
  const docs={
   geometry:{format:"MAIN60-H6-GEOMETRY-COMPLETE-V1",geometry_only:true,frame:clone(FRAME),native:clone(NATIVE),Python_H6_guard_equals_native:true,independent_omitted_predecessor_multiplicity_equals_native:true,admission_sha256:geometry.admission_sha256,flags:binaryPins[OUT+"/h6_flags.bin"],multiplicity:binaryPins[OUT+"/x7_multiplicity.bin"],proof_inputs:clone(initial)},
   runtime:{format:"MAIN60-H6-RUNTIME-COMPLETE-V1",frame:clone(FRAME),runtime_H6_starts:253416,runtime_rejected_other_H6:6714,runtime_handoffs_checked:52553,direct_allocations_checked:49428,finite_roots_checked:3125,remaining_counts:{"0":49428,"1":3015,"2":110},nested_remaining_two_to_one_to_zero_checked:true,all_payload_identities_preserved:true,inherited_policy_method_identities_preserved:true,handoff_sha256:"1".repeat(64),ordinary_fixtures:fixtures,ordinary_terminal_kinds:["DRAW","OWIN"],actual_ordinary_timing_checked:true,runtime_restored_after_nested_exception:true,closed_and_foreign_states_rejected:true,loaded_repository_python:loaded,proof_inputs:clone(initial)},
   performance:{seconds:3,rss_kib:100000,fresh_no_argument_default_passed:true},
   preflight:{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},
   restoreLog:[{restored_files:167,complete_source:true,artifact_downloads:0}],
   verifyLog:[...[1,2,3,4,5].map(i=>({phase:"H6 starts",checked:50000*i,rss_kib:100000})),{phase:"complete H6 adapter",roots:253416,interfaces:28636008,runtime_handoffs:52553,ordinary_terminal_kinds:["DRAW","OWIN"],whole_H6_router_complete:false}]
  };
  edit("receipts",docs);
  const captured={};captured[OUT+"/geometry.json"]=u.encoded(docs.geometry);captured[OUT+"/runtime.json"]=u.encoded(docs.runtime);
  const outputs={...binaryPins,[OUT+"/geometry.json"]:meta(captured[OUT+"/geometry.json"]),[OUT+"/runtime.json"]:meta(captured[OUT+"/runtime.json"])},proof=merge(initial,outputs);
  docs.report={format:"MAIN60-H6-ADAPTER-COMPLETE-V1",complete_local_H6_controller:true,frame:clone(FRAME),whole_H6_router_complete:false,ordinary_opening_complete:false,compiled_legal_X7_interfaces:28636008,runtime_H6_starts:253416,runtime_handoffs_checked:52553,max_start_remaining:3,completed_child_inputs:clone(child),gate_outputs:clone(outputs),all_excluded_X7_wins_unreachable:true,all_child_payload_identities_preserved:true,all_inherited_policy_methods_unchanged:true,actual_ordinary_timing_checked:true,closed_and_foreign_states_rejected:true,runtime_restored_after_nested_exception:true,completed_child_required_in_verifier:true,child_archive_replayed:false,child_validity_inherited_from_completed_receipt:true,ordinary_terminal_kinds:clone(docs.runtime.ordinary_terminal_kinds),ordinary_fixtures:clone(docs.runtime.ordinary_fixtures),proof_inputs:proof,concrete_Lean_instance:false};
  edit("aggregate",docs);
  captured[OUT+"/verified.json"]=u.encoded(docs.report);captured[P+"/verified.json"]=captured[OUT+"/verified.json"];
  captured[OUT+"/performance.json"]=u.encoded(docs.performance);captured[OUT+"/termination_preflight.json"]=u.encoded(docs.preflight);
  captured[OUT+"/child_restore.log"]=docs.restoreLog.map(u.encoded).join("");captured[OUT+"/verify.log"]=docs.verifyLog.map(u.encoded).join("");

  const root="/synthetic/checkout",python="/synthetic/python";
  docs.driver={format:"MAIN60-H6-DRIVER-V1",frame:clone(FRAME),whole_H6_router_complete:false,ordinary_opening_complete:false,
   phases:[
    {name:"child_restore",argv:[python,"-B","-u",root+"/"+C+"/durable.py","restore","--authority-sha256",dep.authority.sha256,"--manifest",root+"/"+a.child_restore.manifest.path,"--manifest-sha256",a.child_restore.manifest.sha256],limit_seconds:900,returncode:0,seconds:1,log:meta(captured[OUT+"/child_restore.log"])},
    {name:"verify",argv:[python,"-B","-u",root+"/"+P+"/verify.py","--authority-sha256",meta(refs.authority).sha256,"--output",root+"/"+OUT],limit_seconds:3600,returncode:0,seconds:5,log:meta(captured[OUT+"/verify.log"])}],
   artifact_downloads:0,child_archives_replayed:false,complete_local_H6_controller:true,failed:false,seconds:7,all_managed_children_stopped_before_export:true,unreaped_children:[]};
  edit("driver",docs);captured[OUT+"/driver_report.json"]=u.encoded(docs.driver);edit("captured",captured);
  const filePins={...binaryPins,...Object.fromEntries(Object.entries(captured).map(([p,raw])=>[p,meta(raw)]))},files={};
  for(const[p,v]of Object.entries(filePins))files[p]=record(v,v.sha256);
  const manifest={format:"MAIN60-H6-DURABLE-RESTORE-V1",authority:meta(refs.authority),source_run:"49069230958",source_attempt:"1",source_head:"3d78e76d4cfb37cd877464ebada0ba165a980ff4",output:OUT,frame:clone(FRAME),complete_local_H6_controller:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,validation_error:null,raw_file_count:0,total_raw_bytes:0,objects:0,files,
   limits:{max_files:16,max_file_bytes:16777216,max_raw_bytes:33554432,max_objects:64,max_gzip_bytes:8388608,max_stdout_bytes:12582912},artifact_required_for_restoration:false,child_restore_manifest:clone(a.child_restore.manifest),
   restore_recipe:{module:P+"/delivery.py",module_pin:part(a.code[P+"/delivery.py"]),mode:"restore",child_restore_required_first:true,manifest_sha256_required:true,each_reconstructed_gzip_and_raw_part_checked:true,existing_files_checked_by_complete_file_hash:true,overwrites_forbidden:true},emission:{}};
  const binarySummaries={};
  for(const[name,value]of [[OUT+"/h6_flags.bin",geometry.flags],[OUT+"/x7_multiplicity.bin",geometry.multiplicity]])binarySummaries[name]=clone(Object.fromEntries(["bytes","counts","sum","zero_indices","three_indices"].map(k=>[k,value[k]])));
  const transport={manifest:{value:manifest},filePins,captured,binarySummaries,allFilesHashChecked:true,missingFiles:[],unreferencedObjects:[],original_log:meta("synthetic original log\n")};
  const observed={run_id:"49069230958",job_id:"150938674263",head_sha:"3d78e76d4cfb37cd877464ebada0ba165a980ff4",run_attempt:"1",workflow_path:".github/workflows/main60_h6_controller001.yml",job_status:"completed",job_conclusion:"success"};
  edit("manifest",manifest);reframe(transport);edit("transport",transport);edit("observed",observed);
  return{transport,observed,documents:docs};
 }
 return{build,reframe,P,OUT};
}

