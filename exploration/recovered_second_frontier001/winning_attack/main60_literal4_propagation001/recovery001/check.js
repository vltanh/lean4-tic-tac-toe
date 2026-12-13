function checkMain60Literal4Recovery(bundle,refs,u){
 "use strict";
 const {ok,same,parse,encoded,bytes,sha,pin,object}=u;
 const PREFIX="exploration/recovered_second_frontier001/winning_attack/main60_literal4_propagation001";
 const AUTH={bytes:102528,sha256:"64f02a904b8d659bfe3da804d8b47b3c1db68b67a3cbc506375ad9e0fd537f93"};
 const FRAME="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31";
 const meta=t=>u.rawMeta(bytes(t)),integer=(n,lo,hi)=>Number.isSafeInteger(n)&&n>=lo&&n<=hi;
 const listEq=(a,b,label)=>ok(same(a,b),label),scope=x=>ok(x.candidate_only===true&&x.complete_source===false,"Candidate-only scope");
 const safe=n=>typeof n==="string"&&n&&!n.startsWith("/")&&!n.includes("\\")&&!/[\x00-\x1f\x7f]/.test(n)&&n.split("/").every(x=>x&&x!=="."&&x!=="..");
 const maps=(...items)=>{const out={};for(const item of items)for(const[n,p]of Object.entries(item)){ok(safe(n),"Pin path");u.pinShape(p,64*1024*1024);ok(!out[n]||same(out[n],pin(p)),"Pin collision");out[n]=pin(p);}return out;};
 const a=parse(refs.authority_text);u.checked(bytes(refs.authority_text),AUTH);
 ok(a.format==="MAIN60-LITERAL4-PROPAGATION-AUTHORITY-V1"&&a.prefix===PREFIX,"Authority");scope(a);
 ok(a.repository==="vltanh/lean4-tic-tac-toe"&&Object.keys(a.files).length===196,"Authority input count");
 const expected=refs.expected_source;
 ok(object(expected)&&integer(expected.run,1,Number.MAX_SAFE_INTEGER)&&integer(expected.job,1,Number.MAX_SAFE_INTEGER)&&integer(expected.attempt,1,100)&&/^[0-9a-f]{40}$/.test(expected.head),"Independent expected source");
 const run=parse(refs.run_text),jobs=parse(refs.jobs_text),job=jobs.jobs?.find(j=>j.id===expected.job);
 ok(run.id===expected.run&&run.run_attempt===expected.attempt&&run.head_sha===expected.head,"Observed run");
 ok(run.repository?.full_name==="vltanh/lean4-tic-tac-toe"&&run.path===".github/workflows/main60_literal4_propagation001.yml"&&run.event==="push","Observed workflow");
 ok(job&&job.run_id===run.id&&job.run_attempt===run.run_attempt&&job.head_sha===run.head_sha&&job.name==="propagation","Observed job");
 ok(bundle.authenticated_bundle===true&&bundle.all_complete_envelopes_identical===true,"Authenticated numbered export");
 const b=bundle.value;scope(b);
 ok(b.format==="MAIN60-LITERAL4-EXPORT-V1"&&b.source_run===String(run.id)&&b.source_attempt===String(run.run_attempt)&&b.source_head===run.head_sha,"Export identity");
 const OUT=PREFIX+"/runs/actions-"+run.id+"-"+run.run_attempt;
 ok(b.output===OUT&&b.native_game_queries===0&&b.all_partial_new_original_bytes_included===true&&b.large_binary_outputs_in_artifact===true&&b.source_or_opening_completion_claim===false,"Export boundary");
 const fileBytes=n=>{ok(Object.hasOwn(b.files,n),"Missing exported file "+n);return u.fileBytes(b.files[n]);};
 const text=n=>u.utf8decode(fileBytes(n)),file=n=>parse(text(n)),filePin=n=>u.rawMeta(fileBytes(n));
 for(const[n,f]of Object.entries(b.files)){ok(safe(n),"Member path");u.fileBytes(f);}
 const fixed=maps(a.files,{[PREFIX+"/authority.json"]:AUTH});ok(Object.keys(fixed).length===197,"197 static inputs");
 listEq(b.inputs,fixed,"Export static closure");
 const sourcePins={},source=(path,key)=>{
  ok(a.files[path]&&typeof refs[key]==="string","Missing immutable source "+key);
  u.checked(bytes(refs[key]),a.files[path]);sourcePins[path]=pin(a.files[path]);return parse(refs[key]);
 };
 const observation={run:run.id,job:job.id,attempt:run.run_attempt,head:run.head_sha,workflow:run.path,conclusion:job.conclusion};
 if(run.conclusion!=="success"||job.conclusion!=="success"||!b.files["verified.json"]){
  return{format:"MAIN60-LITERAL4-STRUCTURAL-RECOVERY-V1",status:"PARTIAL_EVIDENCE_ONLY",source:observation,
   authenticated_members:Object.keys(b.files).length,static_inputs:197,accepted_propagation_gain:null,
   fresh_measurement_accepted:false,source_or_opening_completion_claim:false,
   original_log:bundle.original_log,raw_export:bundle.header.json,original_gzip:bundle.header.gzip,
   native_or_certificate_replay_performed:false};
 }
 ok(run.status==="completed"&&job.status==="completed","Completed successful run");
 for(const name of ["Authenticate every executable and both immutable bases","Check managed child termination","Prepare measure and independently reconstruct the four originals"]){
  const step=job.steps?.find(s=>s.name===name);ok(step?.status==="completed"&&step.conclusion==="success","Mandatory step "+name);
 }
 const c=source(a.cross.authority,"cross_authority_text"),old=source(a.cross.report,"cross_report_text");
 const oldPrep=source(a.cross.preparation,"cross_preparation_text"),oldSeed=source(a.cross.seed,"cross_seed_text");
 const oldRemaining=source(a.cross.remaining,"cross_remaining_text"),src=source(a.literal.candidate,"literal_candidate_text");
 const srcReceipt=source(a.literal.receipt,"literal_receipt_text"),hist=source(c.pool.report,"history_report_text");
 const crossFixed=maps(c.files,{[a.cross.authority]:meta(refs.cross_authority_text)});
 ok(Object.keys(crossFixed).length===173&&Object.keys(hist.inputs).length===175,"Historical closures");
 for(const[n,p]of Object.entries(crossFixed))listEq(fixed[n],p,"Cross pin "+n);
 listEq(oldPrep.history_inputs,hist.inputs,"Pinned historical input map");
 scope(old);ok(old.format==="MAIN33-TO-MAIN60-FRESH-RECONSTRUCTION-V1"&&old.covered===7153168&&old.input_originals===45689&&old.retained_originals===45494,"Accepted cross baseline");
 listEq(old.files,a.expected.baseline_files,"Baseline four-file manifest");
 listEq(old.remaining_by_flag,{"0":3941,"1":11,"2":3121,"3":4},"Accepted baseline flags");
 ok(Object.keys(old.inputs).length===224&&old.runtime_restored===true&&old.native_queries===0,"Accepted cross receipt");
 const restored={};for(const[n,p]of Object.entries(old.inputs))if(!Object.hasOwn(fixed,n))restored[n]=p;else listEq(fixed[n],p,"Accepted fixed overlap");
 listEq(restored,a.restored_accepted_inputs,"Exact restored50");ok(Object.keys(restored).length===50,"Restored count");
 const prior=OUT+"/prior",copies={};
 for(const[n,path]of Object.entries(c.runtime_copies)){ok(safe(n),"Runtime copy");copies[prior+"/runtime/"+n]=pin(c.files[path]);}
 const provenance={format:"MAIN33-TO-MAIN60-PRIVATE-COPIES-V1",candidate_only:true,complete_source:false,mapping:c.runtime_copies,source_inputs:crossFixed,old_runtime_or_lease_reused:false,Finder_is_not_instantiated:true};
 copies[prior+"/runtime/copied_inputs.json"]=meta(encoded(provenance));
 const bootName=prior+"/historical100/bootstrap.json",bootPin=pin(c.files[c.pool.historical_bootstrap]);
 listEq(filePin("prior/historical100/bootstrap.json"),bootPin,"Historical bootstrap bytes");
 const priorPrep=file("prior/preparation.json");
 listEq(priorPrep,{...oldPrep,inputs:crossFixed,copies,history_bootstrap:{[bootName]:bootPin}},"Exact fresh prior preparation");
 listEq(priorPrep.catalog_authentication,filePin("prior/catalog_authentication.json"),"Catalog metadata binding");
 const priorPins=maps(crossFixed,hist.inputs,{[bootName]:bootPin},copies,{[prior+"/preparation.json"]:filePin("prior/preparation.json")});
 ok(Object.keys(priorPins).length===224,"Fresh prior224");
 const priorSeed=file("prior/seed.json");listEq(priorSeed,{...oldSeed,inputs:priorPins},"Exact original-only prior seed");
 ok(priorSeed.original_records===45685&&priorSeed.duplicate_originals===0&&priorSeed.saved_selector_or_worker_lease_seeded===false&&priorSeed.native_queries===0,"Prior original provenance");
 const preparation=file("preparation.json");
 listEq(preparation,{format:"MAIN60-LITERAL4-PREPARATION-V1",candidate_only:true,complete_source:false,inputs:fixed,cross_prepared_inputs:priorPins,accepted_cross_inputs:old.inputs,frozen_prepare_reused:true,historical_selector_or_retained_arrays_loaded:false,source_or_opening_completion_claim:false},"Fresh preparation");
 const seedInputs=maps(fixed,priorPins,old.inputs,{[OUT+"/preparation.json"]:filePin("preparation.json")});
 ok(Object.keys(seedInputs).length===256,"Seed closure256");
 const seed=file("seed.json");scope(seed);
 ok(seed.format==="MAIN60-LITERAL4-SEED-V1"&&seed.original_records===45689&&seed.duplicate_originals===0&&seed.ordered_original_concatenation===true&&seed.saved_selector_used===false&&seed.old_worker_lease_reused===false&&seed.native_game_queries===0,"New original seed");
 listEq(seed.inputs,seedInputs,"Seed inputs");u.pinShape(seed.positive_seed,20*1024*1024);ok(seed.positive_seed.bytes===18245859,"Seed byte count");
 listEq(seed.pieces,[{path:prior+"/seed/positive.jsonl",pin:priorSeed.positive_seed,records:45685},{path:a.cross.positive,pin:pin(a.files[a.cross.positive]),records:4}],"Exact two-piece concatenation");
 const pins=maps(seedInputs,{[OUT+"/seed.json"]:filePin("seed.json"),[OUT+"/seed/positive.jsonl"]:seed.positive_seed});
 ok(Object.keys(pins).length===258,"Prepared closure258");
 const cells=(v,n)=>Array.isArray(v)&&v.length===n&&v.every((x,i)=>integer(x,0,124)&&(i===0||v[i-1]<x));
 const B=[0,1,120],O=[4,31,33,60,62,91],vars=Array.from({length:125},(_,i)=>i).filter(i=>!B.includes(i)&&!O.includes(i));
 const choose=(n,k)=>{if(n<k)return 0;let z=1;for(let i=1;i<=k;i++)z=z*(n-k+i)/i;return z;};
 function rank(x){ok(cells(x,7)&&B.every(v=>x.includes(v))&&O.every(v=>!x.includes(v)),"Actual H7 domain");const t=x.filter(v=>!B.includes(v));return t.reduce((z,v,i)=>z+choose(vars.indexOf(v),i+1),0);}
 function decode(index){ok(integer(index,0,7160244),"Index");let left=index,upper=115,pos=[];for(let k=4;k>=1;k--){let n=upper;while(choose(n,k)>left)n--;pos.push(n);left-=choose(n,k);upper=n-1;}ok(left===0,"Colex remainder");return[...B,...pos.map(i=>vars[i])].sort((a,b)=>a-b);}
 const lineSet=new Map();
 for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  if(!(dx||dy||dz)||[x+4*dx,y+4*dy,z+4*dz].some(v=>v<0||v>4))continue;
  const l=Array.from({length:5},(_,k)=>(x+k*dx)+5*(y+k*dy)+25*(z+k*dz)).sort((a,b)=>a-b);lineSet.set(l.join(","),l);
 }
 const lines=[...lineSet.values()];ok(lines.length===109,"Independent109 lines");
 function classify(x){const s=new Set(x),tails=[],holes=new Set();for(const l of lines){if(l.some(v=>O.includes(v)))continue;const free=l.filter(v=>!s.has(v));if(!free.length)return 1;if(free.length===1)holes.add(free[0]);if(free.length===2)tails.push(free);}ok(holes.size<=1,"No double four in frame");if(holes.size)return 2;for(let i=0;i<tails.length;i++)for(let j=0;j<i;j++)if(tails[i].join(",")!==tails[j].join(",")&&tails[i].some(v=>tails[j].includes(v)))return 3;return 0;}
 const indexList=(xs,label)=>{ok(Array.isArray(xs)&&xs.every((x,i)=>integer(x,0,7160244)&&(i===0||xs[i-1]<x)),label);};
 const flat=q=>Array.isArray(q)&&q.length===2&&integer(q[0],0,2)&&Array.isArray(q[1])&&q[1].length===5&&q[1].every(m=>integer(m,0,33554431));
 const indices=[2369,2373,1088383,1088405];listEq(a.cases.map(x=>x.index),indices,"Four cases");
 ok(src.format==="MAIN60-FOUR-QUIET-CANDIDATE-V1"&&src.complete_candidate===true,"Literal source candidate");scope(src);
 listEq(src.target_indices,indices,"Literal target indices");listEq(src.unknown_indices,[],"Literal complete");
 ok(srcReceipt.format==="MAIN60-FOUR-QUIET-COLD-SUBSET-V1"&&srcReceipt.complete_exact_subset===true&&srcReceipt.all_four_literal_roots_complete===true&&srcReceipt.root_count===4&&srcReceipt.actual_terminal_occurrences===4&&srcReceipt.actual_callbacks===0&&srcReceipt.finite_nodes===0&&srcReceipt.max_reply_remaining===0,"Literal cold source");
 listEq(srcReceipt.complete_indices,indices,"Literal receipt domain");listEq(srcReceipt.unknown_indices,[],"Literal receipt complete");
 ok(Object.keys(srcReceipt.proof_inputs).length===25,"Literal25 pins");for(const[n,p]of Object.entries(srcReceipt.proof_inputs))listEq(fixed[n],p,"Literal code pin "+n);
 let signature="";const cases=a.cases.map(q=>{ok(rank(q.x7)===q.index&&same(decode(q.index),q.x7)&&classify(q.x7)===0,"Literal colex/quiet");
  const e=src.entries[String(q.index)];ok(e&&e.reply===q.reply&&flat(e.policy)&&!q.x7.includes(q.reply)&&!O.includes(q.reply),"Literal actual reply");const row=[[...O,q.reply].sort((a,b)=>a-b),e.policy[0],e.policy[1]];
  signature+=encoded([q.x7,row[0],row.slice(1)]);return{index:q.index,x7:q.x7,reply:q.reply,row,row_sha256:sha(bytes(encoded(row)))};
 });
 ok(sha(bytes(signature))===a.expected.source_terminal_sha256&&srcReceipt.terminal_signature_sha256===a.expected.source_terminal_sha256,"Literal terminal digest");
 const lease=file("work/inputs.json");
 listEq(lease,{format:"MAIN60-LITERAL4-LEASE-V1",candidate_only:true,complete_source:false,inputs:pins,seed:filePin("seed.json"),positive_seed:seed.positive_seed,source_candidate:pin(a.files[a.literal.candidate]),source_receipt:pin(a.files[a.literal.receipt]),cases,baseline:{covered:7153168,retained_originals:45494,selector:a.expected.baseline_files["selector.bin"],retained:a.expected.baseline_files["retained.json"],classification:a.expected.baseline_files["classification.bin"]},limits:a.limits,original_only_reconstruction:true,saved_selectors_used:false,native_game_queries:0},"Exact new lease");
 indexList(oldRemaining.indices,"Old remaining");ok(oldRemaining.indices.length===7066,"Old remaining7066");const oldSet=new Set(oldRemaining.indices);
 const journal=text("work/originals.jsonl");ok(bytes(journal).length<=65536&&journal.endsWith("\n"),"Complete bounded journal");
 const rawLines=journal.slice(0,-1).split("\n").map(t=>t+"\n");ok(rawLines.length===4,"Exactly4 original records");
 let tip="0".repeat(64),gain=0,commits=0;const records=[],nativeWitnesses=new Set();
 for(let i=0;i<4;i++){const line=rawLines[i],r=parse(line),c=cases[i];listEq(encoded(r),line,"Canonical journal");
  ok(r.format==="MAIN60-LITERAL4-ORIGINAL-V1"&&r.candidate_only===true&&r.sequence===i&&r.previous_sha256===tip&&r.lease_sha256===filePin("work/inputs.json").sha256&&r.frame_sha256===FRAME,"Original chain/frame");
  listEq(r.row,c.row,"Exact literal allocation");ok(r.row_sha256===c.row_sha256&&r.witness===c.index&&same(r.witness_x,c.x7)&&r.public_checked===true,"Actual literal witness");
  listEq(r.origin,{kind:"completed_literal_four",source_index:c.index,source_candidate:pin(a.files[a.literal.candidate]),source_receipt:pin(a.files[a.literal.receipt]),actual_target_public_checked:true},"Original provenance");
  ok(integer(r.candidate_gain,0,7066)&&integer(r.prior_target_token,0,45494+commits),"Gain/token range");
  ok(r.prior_target_token===0||r.prior_target_token>45494,"Initially zero literal cannot have an old token");
  if(r.prior_target_token===0)ok(r.candidate_gain>0,"Current zero positive gain");
  if(r.candidate_gain){ok(r.native_public_checked===true&&integer(r.native_witness,0,7160244)&&oldSet.has(r.native_witness)&&!nativeWitnesses.has(r.native_witness),"Fresh native witness");
   ok(rank(r.native_witness_x)===r.native_witness&&!r.native_witness_x.some(x=>c.row[0].includes(x)),"Native actual board");
   ok(classify(r.native_witness_x)!==1,"Native X not won");nativeWitnesses.add(r.native_witness);commits++;
  }else ok(r.native_public_checked===false&&r.native_witness===-1&&r.native_witness_x===null&&r.prior_target_token>0,"Zero-gain provenance");
  gain+=r.candidate_gain;tip=sha(bytes(line));records.push(r);
 }
 ok(gain>0&&gain<=7066&&commits>=1&&commits<=4,"Measured gain bounds");
 const measure=file("measure/report.json"),verify=file("check/report.json"),receipt=file("verified.json"),remaining=file("measure/remaining.json");
 const result=measure.result,checks={actual_literal_checks:4,fresh_native_public_checks:commits,native_commits:commits};
 const stats={Hall_rows:45693,committed_originals:45494+commits,fallback_matchings:0,fresh_native_witnesses:45494+commits,fresh_public_witnesses:commits,probes:45693};
 indexList(remaining.indices,"Final remaining");const newSet=new Set(remaining.indices);
 ok(remaining.indices.every(i=>oldSet.has(i))&&remaining.indices.length===7066-gain&&indices.every(i=>!newSet.has(i))&&[...nativeWitnesses].every(i=>!newSet.has(i)),"Exact remaining subset and literal removal");
 const counts={"0":0,"1":11,"2":0,"3":0};for(const i of remaining.indices){const flag=classify(decode(i));ok(flag!==1,"No excluded win remains");counts[String(flag)]++;}
 listEq(remaining,{format:"MAIN60-LITERAL4-REMAINING-V1",candidate_only:true,complete_source:false,indices:remaining.indices,remaining_by_flag:counts,baseline_required_zeros:7066,source_or_opening_completion_claim:false},"Remaining geometry");
 listEq(filePin("check/remaining.json"),filePin("measure/remaining.json"),"Complete remaining byte equality");
 for(const [phase,report,format,isVerify]of[["measure",measure,"MAIN60-LITERAL4-MEASUREMENT-V1",false],["check",verify,"MAIN60-LITERAL4-FRESH-VERIFICATION-V1",true]]){
  scope(report);ok(report.format===format&&report.measurement_complete===true&&report.error===null&&report.runtime_restored===true,"Completed report "+phase);
  listEq(report.inputs,pins,"Report closure258");listEq(report.lease,filePin("work/inputs.json"),"Report lease");listEq(report.seed,filePin("seed.json"),"Report seed");
  listEq(report.original_journal,filePin("work/originals.jsonl"),"Report journal");ok(report.original_journal_tip===tip,"Journal tip");
  listEq(report.checks,checks,"Actual checks");listEq(report.statistics,stats,"Native statistics");
  ok(report.input_originals===45693&&report.new_actual_originals===4&&report.all_literal_certificates_freshly_checked===true&&report.every_positive_native_gain_has_fresh_public_witness===true&&report.fsynced_original_before_nonce_commit===true,"Admission reporting");
  ok(report.native_game_queries===0&&report.saved_selectors_used===false&&report.separate_fresh_process===isVerify&&report.full_selector_and_retained_equality===isVerify&&report.source_or_opening_completion_claim===false,"Fresh-process scope");
  ok(integer(report.final_rss.current_rss_kib,1,245760)&&integer(report.before_clear.current_rss_kib,1,245760)&&integer(report.after_clear.current_rss_kib,1,245760),"RSS bounds");
  ok(Array.isArray(report.loaded_repository_python)&&new Set(report.loaded_repository_python).size===report.loaded_repository_python.length&&report.loaded_repository_python.every(n=>pins[n]&&n.endsWith(".py")),"Loaded Python closure");
  const base=report.baseline;ok(base.input_originals===45689&&base.retained_originals===45494&&base.covered===7153168&&base.remaining_required===7066,"Exact baseline counts");
  listEq(base.remaining_by_flag,a.expected.baseline_remaining_by_flag,"Baseline flags");listEq(base.selector,a.expected.baseline_files["selector.bin"],"Baseline selector");listEq(base.retained,a.expected.baseline_files["retained.json"],"Baseline retained");listEq(base.classification,a.expected.baseline_files["classification.bin"],"Baseline classification");
  const rr=report.result;ok(rr.covered===7153168+gain&&rr.new_candidate_positions===gain&&rr.retained_originals===45494+commits&&rr.remaining_required===7066-gain,"Result counts");listEq(rr.remaining_by_flag,counts,"Result independent flags");
  listEq(rr.files,result.files,"Both full binary hashes");listEq(rr.files["remaining.json"],filePin(phase+"/remaining.json"),"Remaining bytes");
  listEq(rr.files["classification.bin"],a.expected.baseline_files["classification.bin"],"Unchanged classification bytes");ok(rr.files["selector.bin"].bytes===28640980,"Selector byte count");for(const f of Object.values(rr.files))u.pinShape(f,32*1024*1024);
  const manifest=file(phase+"/manifest.json");listEq(manifest,{candidate_only:true,complete_source:false,files:{...rr.files,"report.json":filePin(phase+"/report.json")}},"Manifest");
  const status=file(phase+"/status.json");scope(status);ok(status.phase===(isVerify?"verify":"measure")&&status.measurement_complete===true&&status.error===null&&status.runtime_restored===true&&status.native_game_queries===0,"Phase status");listEq(status.checks,checks,"Status checks");listEq(status.journal,filePin("work/originals.jsonl"),"Status journal");
 }
 listEq(verify.measurement_report,filePin("measure/report.json"),"Fresh report names exact measurement");
 listEq(verify.statistics,measure.statistics,"Independent native statistics equality");
 listEq(receipt,{format:"MAIN60-LITERAL4-PROPAGATION-CHECK-V1",candidate_only:true,complete_source:false,measurement_validated:true,full_domain_selector_and_retained_equality:true,native_game_queries:0,baseline_covered:7153168,covered:7153168+gain,new_candidate_positions:gain,input_originals:45693,retained_originals:45494+commits,remaining_required:7066-gain,remaining_by_flag:counts,new_actual_originals:4,fresh_literal_checks_per_process:4,fresh_native_witness_checks_per_process:commits,measurement:filePin("measure/report.json"),verification:filePin("check/report.json"),original_journal:filePin("work/originals.jsonl"),proof_inputs:pins,source_or_opening_completion_claim:false},"Exact completed receipt");
 const runResult=file("run_result.json");scope(runResult);
 ok(runResult.format==="MAIN60-LITERAL4-RUN-V1"&&runResult.fresh_verification_passed===true&&runResult.error===null&&runResult.native_game_queries===0&&runResult.source_or_opening_completion_claim===false,"Successful orchestrator");listEq(runResult.phases_passed,["prepare","measure","verify"],"Three fresh phases");
 listEq(b.fresh_propagation,{baseline_covered:7153168,covered:7153168+gain,new_candidate_positions:gain,input_originals:45693,retained_originals:45494+commits,remaining_required:7066-gain,remaining_by_flag:counts},"Export completion summary");
 return{format:"MAIN60-LITERAL4-STRUCTURAL-RECOVERY-V1",status:"PASS",source:observation,candidate_only:true,complete_source:false,accepted_scope:"Authenticated fresh candidate-coverage measurement, not complete main60 or an opening.",
  input_originals:45693,new_actual_originals:4,baseline_covered:7153168,covered:7153168+gain,gain,retained_originals:45494+commits,remaining_required:7066-gain,remaining_by_flag:counts,
  removed_indices:oldRemaining.indices.filter(i=>!newSet.has(i)),original_rows:records.map(r=>({index:r.witness,reply:r.row[0].find(q=>!O.includes(q)),row:r.row,candidate_gain:r.candidate_gain,native_witness:r.native_witness})),
  checks_per_process:checks,proof_inputs_count:258,static_inputs_count:197,restored_accepted_inputs_count:50,source_literal_proof_inputs_count:25,reference_pins:sourcePins,
  literal_receipt:pin(a.files[a.literal.receipt]),receipt:filePin("verified.json"),original_journal:filePin("work/originals.jsonl"),journal_tip:tip,remaining:filePin("check/remaining.json"),full_binary_manifest:result.files,
  full_binary_bytes_rehashed_by_recovery:false,full_binary_equality_required_by_authenticated_fresh_producer:true,all_exported_member_bytes_authenticated:true,independent_remaining_geometry:true,
  original_log:bundle.original_log,original_gzip:bundle.header.gzip,raw_export:bundle.header.json,
  native_or_certificate_replay_performed:false,source_or_opening_completion_claim:false};
}
