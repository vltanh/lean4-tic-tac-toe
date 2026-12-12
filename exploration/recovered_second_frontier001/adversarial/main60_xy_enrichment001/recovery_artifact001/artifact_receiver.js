// Exact read-only receiver for the frozen XY failed-artifact relay.
// eval(source) returns makeArtifactReceiver(codec, gitSha1, reviewedXYConsumer).
// Artifact bytes stay distinct from original stdout; no native code or refs.
(function makeArtifactReceiver(codec, git, xy) {
"use strict";
const SOURCE={run:49012155102,job:150753762903,head:"516834451056c011452d2bcf6402ddc59f122d4f",attempt:1};
const ARTIFACT={id:16634810103,name:"main60-xy-enrichment001-49012155102-1",bytes:52742635,sha256:"03d488092acf507050e865f328b766187ee7023a553341a5200f324943afa9e8"};
const RELAY={blob:"9d48a0e84a4fb37d3098af70900fdd19b2e119f6",bytes:23931,sha256:"2aa8083f95f76f73765ac7d52e8e6e281592999a2eb08e118cd8dc729ced9233"};
const PRODUCER="9f7e7c2ee09581065154022b02ae368043604fb5";
const MAX=393216;
function fail(x,s){if(!x)throw Error(s);}
function eq(a,b){return xy.pyencode(a)===xy.pyencode(b);}
function integer(x,a=0,b=Number.MAX_SAFE_INTEGER){return Number.isSafeInteger(x)&&x>=a&&x<=b;}
function pin(b){return {bytes:b.length,sha256:codec.sha256Bytes(b),git_blob:git.gitBlob(b)};}
function partPin(p){return {bytes:p.bytes,sha256:p.sha256};}
function check(b,p,label){
 fail(p&&integer(p.bytes)&&/^[a-f0-9]{64}$/.test(p.sha256),label+" pin");
 const q=pin(b);fail(eq(partPin(q),partPin(p)),label+" hash");
 if(p.git_blob!==undefined)fail(p.git_blob===q.git_blob,label+" Git hash");
 return q;
}
function safe(n){
 fail(typeof n==="string"&&n.length>0&&!n.startsWith("/")&&!n.endsWith("/")&&!n.includes("\\")&&n.split("/").every(p=>p&&p!=="."&&p!==".."),"member path");
 return n;
}
function source(x){
 fail(x.source_run===SOURCE.run&&x.source_job===SOURCE.job&&x.source_head===SOURCE.head&&x.source_attempt===SOURCE.attempt,"source identity");
}
function transport(meta,context,job){
 fail(context&&integer(context.run,1)&&/^[a-f0-9]{40}$/.test(context.head),"trusted relay context");
 fail(meta&&meta.run===context.run&&meta.head===context.head&&meta.job===job&&meta.status==="completed"&&meta.conclusion==="success","observed relay job");
}
function scan(log,prefix){
 fail(typeof log==="string"&&log.length<3*1024*1024,"bounded relay log");
 let active=null;const complete=[],incomplete=[];
 const reset=(reason,line)=>{if(active)incomplete.push({start:active.start,end:line,reason,observed_chunks:active.chunks.length});active=null;};
 for(const [i,raw] of log.split("\n").entries()){
  const line=raw.replace(/\r$/,"").replace(/^\d{4}-\d{2}-\d{2}T[0-9:.]+Z\s+/,"");
  if(line.startsWith(prefix+"_BEGIN ")){
   reset("superseded",i);
   const header=xy.strictJson(line.slice(prefix.length+7));
   fail(integer(header.chunks,1,512),"chunk count");
   active={header,chunks:[],start:i};continue;
  }
  if(line.startsWith(prefix+"_CHUNK ")){
   fail(active,"orphan chunk");
   const m=line.slice(prefix.length+7).match(/^(0|[1-9][0-9]*) ([A-Za-z0-9+/=]{1,4096})$/);
   fail(m&&Number(m[1])===active.chunks.length&&active.chunks.length<active.header.chunks,"chunk order");
   if(active.chunks.length+1<active.header.chunks)fail(m[2].length===4096&&!m[2].includes("="),"interior chunk shape");
   active.chunks.push(m[2]);continue;
  }
  if(line.startsWith(prefix+"_END ")){
   fail(active&&active.chunks.length===active.header.chunks,"incomplete end");
   const bytes=xy.b64decode(active.chunks.join(""),prefix==="MAIN60_XY_OBSERVER"?1<<20:MAX);
   check(bytes,active.header.payload,"relay payload");
   fail(line.slice(prefix.length+5)===active.header.payload.sha256,"end digest");
   complete.push({...active,bytes,end:i});active=null;
  }
 }
 reset("EOF",log.split("\n").length);
 fail(complete.length>=1&&complete.length<=2,"complete relay envelope count");
 for(let i=1;i<complete.length;i++)fail(eq(complete[0].header,complete[i].header),"different complete relay envelopes");
 return {complete,incomplete};
}
function observation(log,observed,context){
 transport(observed,context,context.observer_job);
 const framed=scan(log,"MAIN60_XY_OBSERVER"),item=framed.complete.at(-1),h=item.header;
 fail(h.format==="MAIN60-XY-OBSERVER-LOG-V1"&&h.original_stdout_provenance_separate===true&&h.complete_source===false,"observer header");
 const raw=codec.gunzip64(xy.b64encode(item.bytes));
 const bytes=typeof raw==="string"?codec.utf8Bytes(raw):new Uint8Array(raw);
 check(bytes,h.json,"observation JSON");
 fail(bytes.length<=8<<20,"observation size");
 const value=xy.strictJson(xy.utf8(bytes));
 fail(value.format==="MAIN60-XY-FAILURE-ARTIFACT-OBSERVATION-V1"&&value.repository==="vltanh/lean4-tic-tac-toe","observation format");
 source(value);fail(eq(value.artifact,ARTIFACT),"artifact identity");
 fail(value.source_conclusion==="failure"&&value.candidate_only===true&&value.complete_source===false&&value.whole_zip_authenticated===true&&value.candidate_or_proof_code_executed===false&&value.failure_cause_inferred===false&&value.new_partial_journals_remain_unproved===true&&value.producer_driver===PRODUCER,"observation scope");
 fail(value.files&&value.metadata&&value.logs&&value.directory,"observation shape");
 const decoded={};
 for(const [n,v] of Object.entries(value.files)){
  safe(n);fail(v.encoding==="base64"&&integer(v.bytes,0,1<<20),"observation member");
  const b=xy.b64decode(v.content,1<<20);check(b,v,"observation member "+n);
  decoded[n]={pin:pin(b),text:xy.utf8(b)};
 }
 const rr=xy.strictJson(decoded["run_result.json"].text);
 fail(eq(rr,value.run_result)&&rr.format==="MAIN60-XY-RUN-RESULT-V1"&&rr.candidate_only===true&&rr.complete_source===false,"observed run result");
 for(const [n,v] of Object.entries(value.logs)){
  safe(n);fail(n.endsWith(".log")&&!n.includes("/"),"diagnostic log name");
  fail(decoded["logs/"+n+".tail"]&&eq(partPin(decoded["logs/"+n+".tail"].pin),partPin(v.tail)),"diagnostic tail");
 }
 const selected=value.selected_export;
 fail(value.relay_ready===(selected!==null),"relay readiness");
 if(selected){
  fail(value.available_matching_exports.length===1&&eq(value.available_matching_exports[0],selected),"unique final export");
  fail(integer(value.parts,16,128)&&value.parts===Math.max(16,Math.ceil(selected.gzip.bytes/MAX)),"range count");
  fail(selected.source_payload_format==="MAIN60-XY-EXPORT-V1"&&selected.partial_status_preserved===true&&selected.candidate_or_source_validity_inferred===false,"selection scope");
  fail(selected.zip_member==="exports/"+selected.gzip.sha256+"/bundle.json.gz"&&selected.manifest_member==="exports/"+selected.gzip.sha256+"/manifest.json","selected paths");
 }else fail(value.parts===0,"no selection has no ranges");
 const selection={format:"MAIN60-XY-EXACT-ARTIFACT-SELECTION-V1",source_run:SOURCE.run,source_job:SOURCE.job,source_head:SOURCE.head,source_attempt:1,artifact:ARTIFACT,selected_export:selected,parts:value.parts,candidate_only:true,complete_source:false,no_source_execution:true};
 const selectionText=xy.pyencode(selection);check(codec.utf8Bytes(selectionText),h.selection,"selection record");
 fail(value.original_stdout&&typeof value.original_stdout.original_stdout_downloaded==="boolean"&&value.original_stdout.artifact_envelopes_relabelled_as_stdout===false,"separate original stdout");
 return {header:h,value,files:decoded,selection,selection_pin:pin(codec.utf8Bytes(selectionText)),raw_json:xy.utf8(bytes),gzip_base64:xy.b64encode(item.bytes),envelopes:framed.complete.length,incomplete:framed.incomplete,observed_job:observed,context};
}
function assemble(obs,logs,context){
 fail(obs.value.relay_ready&&eq(obs.context,context),"ready observation/context");
 const sel=obs.selection.selected_export,n=obs.selection.parts;
 fail(Array.isArray(logs)&&logs.length===n,"all parts supplied");
 const map=new Map(),reports=[];
 for(const item of logs){
  fail(integer(item.index,0,n-1)&&!map.has(item.index),"part uniqueness");
  transport(item.observed,context,context.part_jobs[String(item.index)]);
  const framed=scan(item.log,"MAIN60_XY_RELAY"),p=framed.complete.at(-1),h=p.header;
  fail(h.format==="MAIN60-XY-EXACT-GZIP-PART-V1","part format");source(h);
  fail(eq(h.artifact,ARTIFACT)&&h.selection_sha256===obs.selection_pin.sha256,"part authority");
  fail(h.index===item.index&&h.parts===n,"part index");
  const begin=Math.floor(sel.gzip.bytes*item.index/n),end=Math.floor(sel.gzip.bytes*(item.index+1)/n);
  fail(h.begin===begin&&h.end===end&&end-begin===p.bytes.length&&p.bytes.length>0&&p.bytes.length<=MAX,"exact byte interval");
  fail(eq(h.full_gzip,sel.gzip)&&eq(h.full_json,sel.json)&&h.zip_member===sel.zip_member,"full archive pins");
  fail(h.exact_artifact_bytes===true&&h.original_stdout_reconstruction===false&&h.candidate_only===true&&h.complete_source===false,"part scope");
  map.set(item.index,p.bytes);reports.push({index:item.index,job:item.observed.job,begin,end,pin:pin(p.bytes),complete_envelopes:framed.complete.length,incomplete:framed.incomplete});
 }
 const all=new Uint8Array(sel.gzip.bytes);let offset=0;
 for(let i=0;i<n;i++){const b=map.get(i);all.set(b,offset);offset+=b.length;}
 fail(offset===all.length,"full range partition");check(all,sel.gzip,"full selected gzip");
 const b64=xy.b64encode(all),raw=codec.gunzip64(b64),bytes=typeof raw==="string"?codec.utf8Bytes(raw):new Uint8Array(raw);
 check(bytes,sel.json,"full selected JSON");fail(bytes.length<=64<<20,"selected JSON size");
 const value=xy.strictJson(xy.utf8(bytes));
 fail(Object.keys(value.files).length===sel.members,"selected member count");
 const header={format:"MAIN60-XY-LOG-ENVELOPE-V1",json:partPin(sel.json),gzip:partPin(sel.gzip),members:sel.members,candidate_only:true,complete_source:false};
 const m=obs.files[sel.manifest_member];fail(m&&eq(xy.strictJson(m.text),header),"exact producer manifest");
 return {gzip_base64:b64,raw_json:xy.utf8(bytes),header,parts:reports.sort((a,b)=>a.index-b.index),value,transport:{kind:"authenticated GitHub artifact byte ranges",source_artifact:ARTIFACT,source_run:SOURCE.run,source_job:SOURCE.job,source_head:SOURCE.head,source_attempt:1,relay_run:context.run,relay_head:context.head,relay_driver:RELAY,selection_pin:obs.selection_pin,original_stdout_reconstruction:false,original_stdout_bytes_recovered:false,original_stdout_record:obs.value.original_stdout}};
}
function validateSelected(assembled,consumerExpected){
 // A transient API adapter only; never persist or label this framing as source stdout.
 const text="MAIN60_XY_ENRICHMENT001_BEGIN "+xy.pyencode(assembled.header).trim()+"\n"+assembled.gzip_base64.match(/.{1,4096}/g).join("\n")+"\nMAIN60_XY_ENRICHMENT001_END\n";
 const recovered=xy.decode(text,{...consumerExpected,...SOURCE,requireSuccessful:false,expectedCompleteEnvelopes:1,requireIdentical:false});
 fail(recovered.envelopes[0].raw_json===assembled.raw_json,"unchanged selected payload");
 return {format:"MAIN60-XY-ARTIFACT-RECOVERY-V1",transport:assembled.transport,summary:recovered.summary,candidate_only:true,complete_source:false,original_stdout_reconstruction:false,original_stdout_bytes_recovered:false,synthetic_API_framing_is_not_evidence:true,reviewed_consumer_result:recovered};
}
return {scan,observation,assemble,validateSelected,constants:{source:SOURCE,artifact:ARTIFACT,relay:RELAY,part_max:MAX}};
})
