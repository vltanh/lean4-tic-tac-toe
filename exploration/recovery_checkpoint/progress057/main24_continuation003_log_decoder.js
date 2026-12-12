// Recover exact main24 continuation journals from completed Actions logs.
// These checks authenticate discovery evidence, not a completed source proof.
function main24Continuation003(log,codec,parser,profile,seeds) {
 const profiles=["reply90_axis2","reply100_axis0"];
 if(!profiles.includes(profile))throw Error("Unknown profile");
 const roles=["new_originals_after_exact_seed_prefix","new_attempts_after_exact_seed_prefix","final_candidate_observation"];
 const lines=parser.logLines(log),headers=[],chunks=[],reports=[];
 for(const line of lines){
  if(line.startsWith("SHARED91_CONTINUATION_JOURNAL "))headers.push(JSON.parse(line.slice("SHARED91_CONTINUATION_JOURNAL ".length)));
  if(line.startsWith("SHARED91_CONTINUATION_JOURNAL_CHUNK "))chunks.push(JSON.parse(line.slice("SHARED91_CONTINUATION_JOURNAL_CHUNK ".length)));
  if(line.startsWith("SHARED91_CONTINUATION_EXPORT "))reports.push(JSON.parse(line.slice("SHARED91_CONTINUATION_EXPORT ".length)));
 }
 const h=headers.filter(x=>x.profile===profile),ch=chunks.filter(x=>x.profile===profile),rp=reports.filter(x=>x.profile===profile);
 if(h.length!==3||rp.length!==1||new Set(h.map(x=>x.role)).size!==3||h.some(x=>!roles.includes(x.role)))throw Error("Incomplete/duplicate journal exports");
 const report=rp[0];
 if(report.format!=="SHARED91-CONTINUATION003-EXPORT-V1"||report.candidate_only!==true||report.complete_source!==false||report.seed_installed!==true||report.completed_source_or_strategy_claim!==false)throw Error("Wrong candidate boundary");
 if(report.seed_union.records!==12570||report.seed_union.bytes!==4010510||report.seed_union.sha256!=="1d8c0dfd261fd6c6bdc223a29c10618cf6ecf25d3abbcb0880416153f75901a3")throw Error("Wrong positive seed");
 if(report.attempt_seed.records!==8580||report.attempt_seed.bytes!==3591252||report.attempt_seed.sha256!=="1a600cbf9eacf8bef7cd17db5491933256e4599c0cce794b44be9b8b38247fb4")throw Error("Wrong attempt seed");
 const names={new_originals_after_exact_seed_prefix:"new_positive",new_attempts_after_exact_seed_prefix:"new_attempts",final_candidate_observation:"observation"};
 const files={};
 for(const head of h){
  if(head.candidate_only!==true||head.complete_source!==false||head.payload_in_stdout!==true||!Number.isInteger(head.chunks)||head.chunks<1)throw Error("Header boundary");
  const list=ch.filter(x=>x.role===head.role).sort((a,b)=>a.index-b.index);
  if(list.length!==head.chunks)throw Error("Chunk count");
  for(let i=0;i<list.length;i++)if(list[i].index!==i||list[i].total!==list.length||list[i].compressed_sha256!==head.compressed.sha256)throw Error("Chunk identity");
  const base64=list.map(x=>x.base64).join("");
  const packed=parser.checkedBytes(parser.base64Bytes(base64),head.compressed,codec);
  const raw=parser.checkedBytes(codec.gunzip64(base64),head.uncompressed,codec);
  const text=parser.decodeUtf8(raw),name=names[head.role],pin=name==="observation"?report.observation:report.journals[name];
  if(pin.path!==head.path||pin.compressed.sha256!==head.compressed.sha256||pin.compressed.bytes!==head.compressed.bytes||pin.uncompressed.sha256!==head.uncompressed.sha256||pin.uncompressed.bytes!==head.uncompressed.bytes)throw Error("Manifest disagreement");
  if(text&&!text.endsWith("\n"))throw Error("Incomplete JSONL line");
  files[name]={header:head,text,compressedBase64:base64,...(name==="observation"?{value:JSON.parse(text)}:{records:text?text.slice(0,-1).split("\n").map(line=>JSON.parse(line)):[]})};
 }
 if(ch.length!==h.reduce((n,x)=>n+x.chunks,0))throw Error("Unknown extra chunks");
 if(report.partial_positive_tail_bytes!==0||report.partial_attempt_tail_bytes!==0)throw Error("Completed jobs must have no partial journal tails");
 for(const [name,seedText,seedPin,suffixName] of [
  ["all_positive",seeds.positive,report.seed_union,"new_positive"],
  ["all_attempts",seeds.attempts,report.attempt_seed,"new_attempts"]]){
  parser.checkedBytes(codec.utf8Bytes(seedText),seedPin,codec);
  if(!seedText.endsWith("\n")||seedText.slice(0,-1).split("\n").length!==seedPin.records)throw Error("Seed record count");
  const full=seedText+files[suffixName].text,bytes=codec.utf8Bytes(full);
  parser.checkedBytes(bytes,report.journals[name].uncompressed,codec);
  parser.checkedBytes(bytes,name==="all_positive"?report.raw_positive:report.raw_attempts,codec);
  files[name]={text:full,records:full.slice(0,-1).split("\n").map(line=>JSON.parse(line)),header:report.journals[name]};
 }
 const base=[1,91,93],before=[0,24,31,33,62,124],variables=Array.from({length:125},(_,i)=>i).filter(i=>!base.includes(i)&&!before.includes(i));
 const rank=new Map(variables.map((p,i)=>[p,i]));
 function comb(n,k){if(n<k)return 0;let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return Math.round(v);}
 function ascending(c,n){return Array.isArray(c)&&c.length===n&&c.every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(i===0||c[i-1]<p));}
 function checkX(x,index){
  if(!ascending(x,7)||!base.every(p=>x.includes(p))||before.some(p=>x.includes(p)))throw Error("Actual X board");
  const extras=x.filter(p=>!base.includes(p));
  if(extras.length!==4||!Number.isInteger(index)||index!==extras.reduce((n,p,i)=>n+comb(rank.get(p),i+1),0))throw Error("Actual X rank");
 }
 const frame="e278f73476f432d708c948d1b33772a37ff96e585672c65baaadc56df8b9fb2c";
 for(const item of files.all_positive.records){
  if(item.candidate_only!==true||item.public_checked!==true||item.frame_sha256!==frame)throw Error("Positive boundary");
  checkX(item.witness_x,item.witness);
  const row=item.row;
  if(!Array.isArray(row)||row.length!==3||!ascending(row[0],7)||!before.every(p=>row[0].includes(p))||row[0].some(p=>item.witness_x.includes(p))||!Number.isInteger(row[1])||row[1]<0||row[1]>2||!Array.isArray(row[2])||row[2].length!==5||row[2].some(m=>!Number.isInteger(m)||m<0||m>=2**25))throw Error("Allocation shape");
 }
 for(const item of files.all_attempts.records){
  if(item.frame_sha256!==frame||!["UNKNOWN","POSITIVE"].includes(item.result))throw Error("Attempt boundary");
  checkX(item.x,item.index);
  if(!Number.isInteger(item.reply)||item.reply<0||item.reply>=125||before.includes(item.reply)||item.x.includes(item.reply))throw Error("Illegal attempted O reply");
 }
 if(files.all_positive.records.length!==report.all_saved_original_records||files.new_positive.records.length!==report.new_original_records||files.new_attempts.records.length!==report.new_attempt_records||report.all_saved_original_records!==12570+report.new_original_records||files.all_attempts.records.length!==report.all_saved_attempt_records||report.all_saved_attempt_records!==8580+report.new_attempt_records)throw Error("Record counts");
 const observation=files.observation.value;
 if(observation.format!=="SHARED91-CONTINUATION003-FINAL-OBSERVATION-V1"||observation.profile!==profile||observation.candidate_only!==true||observation.complete_source!==false||observation.source_gates_replayed!==false)throw Error("Observation boundary");
 const metadata=observation.metadata;
 for(const name of ["authority.json","seed_receipt.json","run_status.json","reconstruction.json"])if(!metadata[name]?.value||!metadata[name].pin?.sha256)throw Error("Missing final metadata: "+name);
 const authority=metadata["authority.json"].value,status=metadata["run_status.json"].value,reconstruction=metadata["reconstruction.json"].value,receipt=metadata["seed_receipt.json"].value;
 if(authority.format!=="SHARED91-CONTINUATION003-AUTHORITY-V1"||authority.checkout_commit!=="0c7719faa9c0f5d079e1d9336fa7dc3a09d2ad9e"||authority.frame_sha256!==frame||authority.baseline_original_rows!==17283||authority.seed_rows_distinct!==12570||authority.saved_selectors_seeded!==false||authority.historical_preflight_reused!==true||authority.new_full_preflight_executed!==false||authority.old_local_games_replayed!==false)throw Error("Authority mismatch");
 if(receipt.profile!==profile||receipt.seed_union.sha256!==report.seed_union.sha256||receipt.attempt_seed.sha256!==report.attempt_seed.sha256||receipt.saved_selectors_seeded!==false)throw Error("Seed receipt mismatch");
 if(status.profile!==profile||status.candidate_only!==true||status.complete_source!==false||status.exitcode!==0||status.zero_query_reconstruction_checked!==true||status.current_pins_restored_and_rechecked!==true||status.error!==undefined)throw Error("Incomplete successful run");
 const snapshots=[reconstruction,observation.latest];
 for(const snap of snapshots){
  const sr=snap.snapshot_report;
  if(snap.snapshot_available!==true||snap.candidate_only!==true||snap.complete_source!==false||snap.source_certificate_replay_performed!==false||snap.saved_selectors_seeded!==false||!sr||sr.candidate_only!==true||sr.complete_source!==false)throw Error("Snapshot boundary");
  if(!Number.isInteger(sr.covered)||sr.covered<6555318||sr.covered>7141138||snap.candidate_coverage_from_fresh_original_reconstruction!==sr.covered||Object.values(sr.remaining_by_flag).reduce((a,b)=>a+b,0)!==7160245-sr.covered)throw Error("Snapshot count");
  if(snap.snapshot_manifest.files["table.coverage"].bytes!==4*7160245||snap.snapshot_manifest.files["classification.bin"].bytes!==7160245)throw Error("Snapshot domain");
 }
 const rr=reconstruction.snapshot_report,latest=observation.latest.snapshot_report;
 if(reconstruction.zero_query_phase_checked!==true||rr.queries!==0||rr.positive_queries!==0||rr.new_originals!==0||rr.before!==rr.covered||rr.imports_done!==true||rr.import_cursor!==0||rr.import_rows!==0)throw Error("Zero-query reconstruction mismatch");
 if(status.reconstructed_candidate_coverage!==rr.covered||status.final_candidate_coverage!==latest.covered||latest.covered<rr.covered)throw Error("Run coverage mismatch");
 return {profile,report,files,observation,reconstruction_coverage:rr.covered,coverage:latest.covered,remaining_by_flag:latest.remaining_by_flag,certificate_games_replayed:false,complete_source:false};

}
({main24Continuation003});
