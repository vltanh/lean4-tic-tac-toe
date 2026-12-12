// Recover exact main24 continuation journals from completed Actions logs.
// These checks authenticate discovery evidence, not a completed source proof.
function main24Continuation(log,codec,parser,profile) {
 const profiles=["reply43_axis2","reply41_axis1"];
 if(!profiles.includes(profile))throw Error("Unknown profile");
 const roles=["all_saved_originals_including_4077_seed_records","new_originals_after_exact_seed_prefix","new_discovery_attempt_history"];
 const lines=parser.logLines(log),headers=[],chunks=[],reports=[];
 for(const line of lines){
  if(line.startsWith("SHARED91_CONTINUATION_JOURNAL "))headers.push(JSON.parse(line.slice("SHARED91_CONTINUATION_JOURNAL ".length)));
  if(line.startsWith("SHARED91_CONTINUATION_JOURNAL_CHUNK "))chunks.push(JSON.parse(line.slice("SHARED91_CONTINUATION_JOURNAL_CHUNK ".length)));
  if(line.startsWith("SHARED91_CONTINUATION_EXPORT "))reports.push(JSON.parse(line.slice("SHARED91_CONTINUATION_EXPORT ".length)));
 }
 const h=headers.filter(x=>x.profile===profile),ch=chunks.filter(x=>x.profile===profile),rp=reports.filter(x=>x.profile===profile);
 if(h.length!==3||rp.length!==1||new Set(h.map(x=>x.role)).size!==3||h.some(x=>!roles.includes(x.role)))throw Error("Incomplete/duplicate journal exports");
 const report=rp[0];
 if(report.format!=="SHARED91-CONTINUATION-EXPORT-V1"||report.candidate_only!==true||report.complete_source!==false||report.seed_installed!==true||report.completed_source_or_strategy_claim!==false)throw Error("Wrong candidate boundary");
 if(report.seed_union.records!==4077||report.seed_union.bytes!==1302493||report.seed_union.sha256!=="515b8473913ed6e15d2d1d123edb65ee16f9b8f205c07475a3cf13dd7f69732f")throw Error("Wrong seed");
 const names={all_saved_originals_including_4077_seed_records:"all_positive",new_originals_after_exact_seed_prefix:"new_positive",new_discovery_attempt_history:"new_attempts"};
 const files={};
 for(const head of h){
  if(head.candidate_only!==true||head.complete_source!==false||!Number.isInteger(head.chunks)||head.chunks<1)throw Error("Header boundary");
  const list=ch.filter(x=>x.role===head.role).sort((a,b)=>a.index-b.index);
  if(list.length!==head.chunks)throw Error("Chunk count");
  for(let i=0;i<list.length;i++)if(list[i].index!==i||list[i].total!==list.length||list[i].compressed_sha256!==head.compressed.sha256)throw Error("Chunk identity");
  const base64=list.map(x=>x.base64).join("");
  const packed=parser.checkedBytes(parser.base64Bytes(base64),head.compressed,codec);
  const raw=parser.checkedBytes(codec.gunzip64(base64),head.uncompressed,codec);
  const text=parser.decodeUtf8(raw),name=names[head.role],pin=report.journals[name];
  if(pin.path!==head.path||pin.compressed.sha256!==head.compressed.sha256||pin.compressed.bytes!==head.compressed.bytes||pin.uncompressed.sha256!==head.uncompressed.sha256||pin.uncompressed.bytes!==head.uncompressed.bytes)throw Error("Manifest disagreement");
  if(text&&!text.endsWith("\n"))throw Error("Incomplete JSONL line");
  files[name]={header:head,text,compressedBase64:base64,records:text?text.slice(0,-1).split("\n").map(line=>JSON.parse(line)):[]};
 }
 if(ch.length!==h.reduce((n,x)=>n+x.chunks,0))throw Error("Unknown extra chunks");
 const all=codec.utf8Bytes(files.all_positive.text),fresh=codec.utf8Bytes(files.new_positive.text);
 parser.checkedBytes(all.subarray(0,1302493),report.seed_union,codec);
 if(all.length!==1302493+fresh.length||codec.sha256Bytes(all.subarray(1302493))!==codec.sha256Bytes(fresh))throw Error("Seed/suffix mismatch");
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
 for(const item of files.new_attempts.records){
  if(item.frame_sha256!==frame||!["UNKNOWN","POSITIVE"].includes(item.result))throw Error("Attempt boundary");
  checkX(item.x,item.index);
 }
 if(files.all_positive.records.length!==report.all_saved_original_records||files.new_positive.records.length!==report.new_original_records||files.new_attempts.records.length!==report.new_attempt_records||report.all_saved_original_records!==4077+report.new_original_records)throw Error("Record counts");
 return {profile,report,files,certificate_games_replayed:false,complete_source:false};
}
({main24Continuation});
