(function () {
"use strict";
const CONTEXT={run:49020563251,job:150780937624,attempt:1,head:"9d5c826fe8e45a7f7f7035d1b983c7fa408360a9"};
const PREFIX="exploration/recovered_second_frontier001/components/main60_xy_fresh_check001";
const OLD="exploration/recovered_second_frontier001/adversarial/main60_xy_enrichment001";
const OLDOUT=OLD+"/runs/actions-49012155102-1";
const OLDHEAD="516834451056c011452d2bcf6402ddc59f122d4f";
const REFERENCES={
 authority:{git_blob:"28af406594c5208d9d64b31b4444c500a385399e",bytes:41787,sha256:"911e96339878f38bbe516c20fe6c3557cd3eeca7515a5f5d8dc36b1b22999603"},
 source_authority:{git_blob:"bc56b738268957069eddb0aaef2ac1b821a7ed7c",bytes:30828,sha256:"ec4d9ef10978c7ab2322a4e11390043003ee3337ea6ad72fa92a042a9fe92e40"},
 archive:{git_blob:"d2ac2e592f70992a181b1bc70c3f35489412aebe",bytes:15711,sha256:"d16d53104300b39f87882e12b073f14b65aea9e834351cc4cb7de6cf21d77087"}
};
function need(ok,message){if(!ok)throw new Error(message);}
function stable(value){
 if(Array.isArray(value))return "["+value.map(stable).join(",")+"]";
 if(value&&typeof value==="object")return "{"+Object.keys(value).sort().map(k=>JSON.stringify(k)+":"+stable(value[k])).join(",")+"}";
 return JSON.stringify(value);
}
function same(a,b,label){need(stable(a)===stable(b),label);}
function part(pin){need(pin&&Number.isSafeInteger(pin.bytes)&&pin.bytes>=0&&/^[0-9a-f]{64}$/.test(pin.sha256),"Invalid pin");return {bytes:pin.bytes,sha256:pin.sha256};}
function safe(name){need(typeof name==="string"&&name.length>0&&!name.startsWith("/")&&!name.split("/").some(x=>x===""||x==="."||x===".."),"Unsafe path");return name;}
function sortedUnique(xs,label){need(Array.isArray(xs)&&stable(xs)===stable([...new Set(xs)].sort((a,b)=>typeof a==="number"?a-b:a<b?-1:a>b?1:0)),label);}
function merge(...maps){const out={};for(const map of maps)for(const [name,pin]of Object.entries(map)){safe(name);const p=part(pin);if(out[name])same(out[name],p,"Pin conflict "+name);else out[name]=p;}return out;}
function buildReferences(options){
 const {codec:o,primitives:p,logHelpers:l}=options;
 need(o&&p&&l,"Verified codec/primitives/log helpers required");
 const checked=(bytes,pin)=>{need(bytes.length===pin.bytes&&o.sha256Bytes(bytes)===pin.sha256,"Byte/SHA mismatch");if(pin.git_blob!==undefined)need(p.gitBlob(bytes)===pin.git_blob,"Git blob mismatch");return bytes;};
 const meta=bytes=>({bytes:bytes.length,sha256:o.sha256Bytes(bytes)});
 const read=text=>p.parseUnique(text);
 const refs={};
 for(const name of Object.keys(REFERENCES)){need(typeof options[name+"Text"]==="string","Missing "+name);checked(o.utf8Bytes(options[name+"Text"]),REFERENCES[name]);refs[name]=read(options[name+"Text"]);}
 const a=refs.authority,old=refs.source_authority,archive=refs.archive;
 need(a.format==="MAIN60-XY-FRESH-CHECK-AUTHORITY-V1"&&a.bound===true&&a.candidate_only===true&&a.complete_source===false,"Authority scope");
 need(a.prefix===PREFIX&&a.source_checkpoint==="34f6257d7639b6d59a4b10f0021e3c0d34372046","Authority basis");
 need(Object.keys(a.files).length===117&&a.new_files.length===7,"Authority count");
 need(old.prefix===OLD&&Object.keys(old.files).length===91,"Old authority");
 need(archive.format==="MAIN60-XY-LOSSLESS-ARTIFACT-ARCHIVE-V1"&&archive.fresh_final_reconstruction_passed===false,"Archive scope");
 same(archive.source,{run:49012155102,job:150753762903,head:OLDHEAD,attempt:1,conclusion:"failure"},"Original failed run");
 same(a.bundle.members,archive.members,"Original member pins");
 same(a.bundle.pieces,archive.ranges.map(r=>r.path),"Original ordered ranges");
 need(Object.keys(archive.members).length===18&&archive.ranges.length===16,"Archive counts");
 const fixed=merge(a.files,{[PREFIX+"/authority.json"]:REFERENCES.authority});
 const oldFixed=merge(old.files,{[OLD+"/authority.json"]:REFERENCES.source_authority});
 need(Object.keys(fixed).length===118&&Object.keys(oldFixed).length===92,"Fixed closures");
 for(const [n,pin]of Object.entries(oldFixed))same(fixed[n],pin,"Current old input "+n);
 const provenance={format:"MAIN60-XY-PRIVATE-COPIES-V1",candidate_only:true,complete_source:false,
  mapping:old.runtime_copies,source_inputs:oldFixed,old_runtime_or_lease_reused:false,Finder_is_not_instantiated:true};
 const copies={};
 for(const [name,source]of Object.entries(old.runtime_copies))copies[OLDOUT+"/runtime/"+name]=part(old.files[source]);
 copies[OLDOUT+"/runtime/copied_inputs.json"]=meta(o.utf8Bytes(stable(provenance)+"\n"));
 need(Object.keys(copies).length===12,"Generated code copies");
 const records=Object.fromEntries(Object.entries(archive.members).map(([n,pin])=>[OLDOUT+"/"+n,part(pin)]));
 const prepared=merge(oldFixed,{[OLDOUT+"/preparation.json"]:records[OLDOUT+"/preparation.json"]},copies);
 const generated=merge(copies,{[OLDOUT+"/seed/positive.jsonl"]:old.expected_positive});
 need(Object.keys(prepared).length===105&&Object.keys(generated).length===13,"Prepared closures");
 const failure={original_source_run:49012155102,original_source_job:150753762903,
  original_source_head:OLDHEAD,original_attempt:1,original_run_failed:true,
  original_fresh_final_reconstruction_passed:false,original_result:records[OLDOUT+"/run_result.json"],
  exact_traceback:records[OLDOUT+"/logs/fresh_check.log.tail"],observed_timeout_seconds:600,
  last_successful_replayed_rows:6038,new_rows_requiring_fresh_replay:8689,search_phases_reexecuted:0};
 return {o,p,l,checked,meta,read,a,old,archive,fixed,oldFixed,copies,records,prepared,generated,failure};
}
function decodeLog(log,options){
 const r=buildReferences(options),{o,p,l,checked,meta,read}=r;
 need(typeof log==="string"&&log.length<=8*1024*1024,"Log limit");
 const begin="MAIN60_XY_FRESH_CHECK_BEGIN ",chunk="MAIN60_XY_FRESH_CHECK_CHUNK ",end="MAIN60_XY_FRESH_CHECK_END ";
 let active=null;const complete=[],incomplete=[];
 function abandon(reason){if(active){incomplete.push({reason,chunks:active.parts.length,expected:active.header.chunks});active=null;}}
 for(const line of l.logLines(log)){
  if(line.startsWith(begin)){
   abandon("new_begin");
   const h=read(line.slice(begin.length));
   need(h.format==="MAIN60-XY-FRESH-CHECK-LOG-V1"&&h.candidate_only===true&&h.complete_source===false,"Header scope");
   need(typeof h.fresh_reconstruction_passed==="boolean"&&h.native_queries===0&&h.search_phases_reexecuted===0,"Header status");
   part(h.gzip);part(h.json);
   need(h.gzip.bytes>0&&h.gzip.bytes<=2*1024*1024&&h.json.bytes<=16*1024*1024,"Envelope bounds");
   need(Number.isSafeInteger(h.chunks)&&h.chunks>0&&h.chunks<=683,"Chunk count");
   need(Number.isSafeInteger(h.members)&&h.members>=2&&h.members<=12,"Member count");
   active={header:h,parts:[]};
  }else if(line.startsWith(chunk)){
   need(active,"Orphan chunk");
   const match=/^(0|[1-9][0-9]*) ([A-Za-z0-9+/=]{1,4096})$/.exec(line.slice(chunk.length));
   need(match&&Number(match[1])===active.parts.length,"Chunk order");
   need(active.parts.length<active.header.chunks,"Excess chunk");
   active.parts.push(match[2]);
  }else if(line.startsWith(end)){
   need(active,"Orphan end");
   need(line.slice(end.length)===active.header.gzip.sha256&&active.parts.length===active.header.chunks,"End mismatch");
   const packed=p.base64Bytes(active.parts.join(""));checked(packed,active.header.gzip);
   const raw=o.gunzip64(p.bytes64(packed));checked(raw,active.header.json);
   const value=read(p.utf8(raw));
   need(value.format==="MAIN60-XY-FRESH-CHECK-EXPORT-V1","Payload format");
   need(Object.keys(value.files).length===active.header.members,"Header members");
   need(value.fresh_reconstruction_passed===active.header.fresh_reconstruction_passed,"Header/body status");
   complete.push({header:active.header,packed,raw,value});active=null;
  }else if(line.startsWith("MAIN60_XY_FRESH_CHECK_")){
   throw new Error("Malformed protocol line");
  }else if(active&&line){
   abandon("diagnostic_boundary");
  }
 }
 abandon("end_of_log");
 need(complete.length>0,"No complete envelope");
 const selected=complete[0];
 for(const x of complete.slice(1)){same(x.header,selected.header,"Changed complete retry");need(p.bytes64(x.packed)===p.bytes64(selected.packed),"Changed retry bytes");}
 return {...selected,complete_envelopes:complete.length,incomplete_attempts:incomplete,log_pin:meta(o.utf8Bytes(log)),references:r};
}
function verifyDecoded(decoded){
 const {value:v,header,packed,raw,references:r}=decoded;
 const {o,p,checked,meta,read,a,old,archive,fixed,records,prepared,generated,failure}=r;
 const OUT=PREFIX+"/runs/actions-"+CONTEXT.run+"-"+CONTEXT.attempt;
 need(v.candidate_only===true&&v.complete_source===false&&v.source_or_opening_completion_claim===false,"Export scope");
 need(v.native_queries===0&&v.search_phases_reexecuted===0&&v.new_journal_records_created===0,"No search");
 need(String(v.source_run)===String(CONTEXT.run)&&String(v.source_attempt)==="1"&&v.source_head===CONTEXT.head,"New run identity");
 need(v.output===OUT,"Output path");
 same(v.inputs,fixed,"Export current inputs");
 need(v.original_failed_run===49012155102&&v.original_failed_job===150753762903&&v.original_failed_head===OLDHEAD&&v.original_fresh_final_reconstruction_passed===false,"Original failure identity");
 need(v.original_archive===a.bundle.archive,"Archive locator");
 same(v.original_archive_pin,a.files[a.bundle.archive],"Archive pin");
 need(v.new_reports_and_remaining_zero_list_included===true,"Recovery scope");
 const allowed=new Set(["bootstrap.json","inputs.json","verified.json","manifest.json","failure.json","completion.json",
  "check/remaining.json","authority/authority.json","authority/gc_delta001.json",
  "diagnostics/bootstrap.log.tail","diagnostics/fresh_check.log.tail","diagnostics/status.log.tail"]);
 const files={},pins={};
 for(const [name,item]of Object.entries(v.files)){
  safe(name);need(allowed.has(name)&&item.encoding==="base64","Unknown output member");
  const bytes=p.base64Bytes(item.content);checked(bytes,item);files[name]=bytes;pins[name]=meta(bytes);
 }
 for(const n of ["authority/authority.json","authority/gc_delta001.json"])need(files[n],"Missing authority member");
 checked(files["authority/authority.json"],REFERENCES.authority);
 checked(files["authority/gc_delta001.json"],a.files[PREFIX+"/gc_delta001.json"]);
 const json=name=>{need(files[name],"Missing "+name);return read(p.utf8(files[name]));};
 for(const [name,info]of Object.entries(v.diagnostics)){
  need(["bootstrap.log","fresh_check.log","status.log"].includes(name),"Diagnostic name");
  part(info.full);part(info.tail);need(info.full_in_artifact===true,"Full log provenance");
  same(pins["diagnostics/"+name+".tail"],info.tail,"Tail pin");
  need(info.tail.bytes<=65536&&info.full.bytes>=info.tail.bytes,"Tail size");
  need(info.truncated===(info.full.bytes!==info.tail.bytes),"Tail truncation");
 }
 const summary={format:"MAIN60-XY-FRESH-CHECK-RECOVERY-V1",context:CONTEXT,
  candidate_only:true,complete_source:false,fresh_reconstruction_passed:false,
  source_or_opening_completion_claim:false,original_failed_run:49012155102,
  original_fresh_final_reconstruction_passed:false,
  full_gzip:meta(packed),full_json:meta(raw),original_log:decoded.log_pin,
  members:Object.keys(files).length,complete_envelopes:decoded.complete_envelopes,
  incomplete_attempts:decoded.incomplete_attempts,references:REFERENCES,member_pins:pins,
  no_source_or_native_execution_by_consumer:true,current_repository_rehash_performed_by_source_gate_only:true};
 if(!v.fresh_reconstruction_passed){
  need(v.fresh_candidate===null,"Partial candidate label");
  summary.partial_status_preserved=true;summary.validation_error=v.validation_error;
  return {summary,files,values:v,packed,raw};
 }
 need(v.validation_error===null,"Passed export validation error");
 need(!files["failure.json"],"Failure file cannot pass");
 need(v.original_journals_reused_byte_identically===true,"Original journal preservation");
 same(v.original_source_integrity,{
  all_original_source_records_present_and_unchanged:true,
  original_failed_result:records[OLDOUT+"/run_result.json"],
  original_failed_lease:records[OLDOUT+"/work/inputs.json"],
  original_failed_status_preserved:true},"Original source integrity");
 const boot=json("bootstrap.json"),lease=json("inputs.json"),report=json("verified.json"),
  manifest=json("manifest.json"),marker=json("completion.json"),remaining=json("check/remaining.json");
 need(boot.format==="MAIN60-XY-FRESH-CHECK-BOOTSTRAP-V1"&&boot.candidate_only===true&&boot.complete_source===false,"Bootstrap scope");
 same(boot.inputs,fixed,"Bootstrap fixed");same(boot.source_records,records,"Original restored records");
 same(boot.restored_generated,generated,"Original generated copies");
 same(boot.original_source_inputs,prepared,"Original105 inputs");same(boot.original_failure,failure,"Failed-source record");
 same(boot.original_lease,records[OLDOUT+"/work/inputs.json"],"Old lease");
 need(boot.failed_output_and_lease_preserved===true&&boot.worker_or_saved_selector_resumed===false&&boot.native_queries===0&&boot.search_passes===0,"Bootstrap boundary");
 const before=merge(fixed,prepared,records,generated,{[OUT+"/bootstrap.json"]:pins["bootstrap.json"]});
 need(Object.keys(before).length===150,"Before-lease closure");
 const journals={"positive.jsonl":records[OLDOUT+"/work/positive.jsonl"],"events.jsonl":records[OLDOUT+"/work/events.jsonl"]};
 need(lease.format==="MAIN60-XY-RECOVERY-FRESH-CHECK-LEASE-V1"&&lease.candidate_only===true&&lease.complete_source===false,"Fresh lease");
 same(lease.inputs,before,"Lease closure");same(lease.original_failed_run,failure,"Lease failure");
 same(lease.original_lease,boot.original_lease,"Lease prior");same(lease.journals,journals,"Lease journals");same(lease.limits,a.limits,"Lease limits");
 need(lease.no_saved_selector_input===true&&lease.no_search_phase===true&&lease.original_lease_authenticated_not_resumed===true,"Fresh lease boundary");
 const full=merge(before,{[OUT+"/inputs.json"]:pins["inputs.json"]});
 need(Object.keys(full).length===151,"Fresh151 closure");
 need(report.format==="MAIN60-XY-RECOVERY-FRESH-CHECK-V1"&&report.complete_fresh_candidate_reconstruction===true&&report.candidate_only===true&&report.complete_source===false,"Fresh report");
 same(report.inputs,full,"Fresh input closure");same(report.original_source_inputs,prepared,"Historical prepared closure");
 same(report.original_failure,failure,"Fresh failed-source record");same(report.fresh_check_lease,pins["inputs.json"],"Fresh lease pin");
 same(report.original_lease,boot.original_lease,"Original lease unchanged");same(report.seed,records[OLDOUT+"/seed.json"],"Original seed pin");
 same(report.census,records[OLDOUT+"/census.json"],"Census pin");same(report.journals,journals,"Journal pins");
 same(report.journal_chain_tips,{positive:a.expected.positive_chain_sha256,events:a.expected.events_chain_sha256},"Chain tips");
 const exact={input_originals:43826,retained_originals:43631,new_originals:8689,covered:7151149,
  new_candidate_positions:39897,remaining_required:9085,initial_required_zeros:48982,
  possible_exact_gain:41895,intersection_count:7087,useful_donor_count:14305,
  resolved_donors:10636,donor_proposals_started:10637,native_queries:0,search_phases_reexecuted:0,
  rss_ceiling_kib:245760,gc_cadence:64,setup_deadline_seconds:600,child_timeout_seconds:900};
 for(const [k,n]of Object.entries(exact))need(report[k]===n,"Fresh count "+k);
 for(const k of ["original_failed_result_unchanged","original_failed_lease_unchanged","all_new_originals_freshly_rechecked",
  "original_candidate_gain_claim_freshly_reproduced","runtime_restored","live_RSS_check_after_each_accepted_row",
  "final_full_gc","loaded_repository_python_inputs_bound"])need(report[k]===true,"Fresh required "+k);
 for(const k of ["saved_selectors_used","selected_donors_exhausted","symmetry_target_reached","source_or_opening_completion_claim"])need(report[k]===false,"Fresh excluded "+k);
 same(report.proposals_by_phase,{"1":2445,"2":4096,"3":4096},"Phase counts");
 need(report.statistics.fresh_public_witnesses===8689&&report.statistics.fresh_native_witnesses===43631,"Actual witness counters");
 for(const k of ["before_clear","after_clear","final_rss"]){
  const m=report[k];same(Object.keys(m).sort(),["current_rss_kib","cyclic_objects_collected"].sort(),"RSS object");
  need(Number.isSafeInteger(m.current_rss_kib)&&m.current_rss_kib>=0&&m.current_rss_kib<=245760,"Live RSS cap");
  need(Number.isSafeInteger(m.cyclic_objects_collected)&&m.cyclic_objects_collected>=0,"GC diagnostic");
 }
 sortedUnique(report.loaded_repository_python,"Loaded Python order");
 need(report.loaded_repository_python.every(n=>full[n]),"Loaded Python closure");
 const gaps=report.remaining_by_flag;same(Object.keys(gaps).sort(),["0","1","2","3"],"Flag keys");
 need(gaps["1"]===11&&Object.values(gaps).every(n=>Number.isSafeInteger(n)&&n>=0)&&Object.values(gaps).reduce((a,b)=>a+b,0)===9096,"Required zero census");
 const names=["baseline_selector.bin","baseline_retained.json","selector.bin","classification.bin","retained.json","remaining.json"];
 same(Object.keys(report.files).sort(),names.slice().sort(),"Fresh file inventory");
 for(const n of names)part(report.files[n]);
 same(report.files["remaining.json"],pins["check/remaining.json"],"Fresh remaining pin");
 same(report.files["baseline_selector.bin"],old.expected_selector,"Full baseline selector");
 same(report.files["classification.bin"],old.expected_classification,"Full flags");
 need(report.files["selector.bin"].bytes===28640980,"Final selector length");
 const expectedArtifact=Object.fromEntries(names.filter(n=>n!=="remaining.json").map(n=>["check/"+n,report.files[n]]));
 same(v.artifact_only_reproducible_files,expectedArtifact,"Artifact-only arrays");
 const base=report.baseline;
 need(base.input_originals===35137&&base.covered===7111252&&base.retained_originals===34942,"Baseline counts");
 same(base.selector,report.files["baseline_selector.bin"],"Baseline selector pin");
 same(base.retained_rows,report.files["baseline_retained.json"],"Baseline ordered rows");
 same(base.classification,report.files["classification.bin"],"Baseline flags");
 same(base.remaining_by_flag,{"0":45674,"1":11,"2":3299,"3":9},"Baseline zeros");
 need(remaining.candidate_only===true&&remaining.complete_source===false,"Remaining scope");
 sortedUnique(remaining.indices,"Fresh zeros");sortedUnique(remaining.intersection,"Intersection");
 sortedUnique(remaining.selected_donors_not_resolved,"Unresolved donors");
 need(remaining.indices.length===9085&&remaining.intersection.length===7087&&remaining.selected_donors_not_resolved.length===3669,"Remaining lengths");
 need(remaining.indices.every(n=>Number.isSafeInteger(n)&&n>=0&&n<7160245),"Zero rank range");
 const zeroSet=new Set(remaining.indices);need(remaining.intersection.every(n=>zeroSet.has(n)),"Intersection inclusion");
 need(remaining.selected_donors_not_resolved.every(n=>Number.isSafeInteger(n)&&n>=1&&n<=34942),"Donor range");
 same(manifest,{format:"MAIN60-XY-RECOVERY-FRESH-CHECK-MANIFEST-V1",candidate_only:true,complete_source:false,
  files:{...Object.fromEntries(names.map(n=>["check/"+n,report.files[n]])),"verified.json":pins["verified.json"]}},"Fresh manifest");
 need(marker.format==="MAIN60-XY-RECOVERY-FRESH-CHECK-COMPLETION-V1"&&marker.candidate_only===true&&marker.complete_source===false,"Completion marker");
 need(marker.fresh_reconstruction_passed===true&&marker.source_or_opening_completion_claim===false&&marker.successful_check_step_required_by_workflow===true,"Completion boundary");
 same(marker.inputs,fixed,"Completion inputs");same(marker.verified,pins["verified.json"],"Completion receipt");same(marker.manifest,pins["manifest.json"],"Completion manifest");
 need(marker.output===OUT&&String(marker.new_source_run)===String(CONTEXT.run)&&marker.new_source_head===CONTEXT.head&&String(marker.new_source_attempt)==="1","Completion run");
 need(marker.original_source_run===49012155102&&marker.original_source_job===150753762903&&marker.original_source_head===OLDHEAD&&marker.original_fresh_final_reconstruction_passed===false,"Completion old failure");
 need(marker.native_queries===0&&marker.search_phases_reexecuted===0,"Completion no search");
 const candidate={input_originals:43826,retained_originals:43631,covered:7151149,
  remaining_by_flag:gaps,remaining_required:9085};
 same(marker.fresh_candidate,candidate,"Completion candidate");
 same(v.fresh_candidate,{...candidate,verified:pins["verified.json"]},"Export candidate");
 Object.assign(summary,{fresh_reconstruction_passed:true,static_inputs:118,historical_prepared_inputs:105,
  fresh_before_lease_inputs:150,fresh_receipt_inputs:151,exact_originals:43826,retained_originals:43631,
  covered:7151149,remaining_by_flag:gaps,remaining_required:9085,original_source_failure_preserved:true,
  fresh_check_seconds:report.seconds,final_rss_kib:report.final_rss.current_rss_kib,
  verified:pins["verified.json"],manifest:pins["manifest.json"],completion:pins["completion.json"],
  remaining:pins["check/remaining.json"],artifact_only_reproducible_files:expectedArtifact,
  prior_archive_and_journals_reused_without_new_search:true});
 return {summary,files,values:v,report,remaining,packed,raw};
}
function recover(log,options){return verifyDecoded(decodeLog(log,options));}
return {recover,decodeLog,verifyDecoded,buildReferences,context:CONTEXT,references:REFERENCES};
})()
