function decodeParent106Log(log,u,makeSHA){
"use strict";
const TAG="EARLIER_PARENT106_EARLY104_DURABLE",M=1024*1024,L={log:16*M,part:M,gzipPart:M+4096,gzip:4*M,raw:16*M,stdout:8*M,manifest:2*M,objects:64,files:32,attempts:256};
const {ok,parse,same}=u;ok(typeof log==="string"&&log.length<=L.log,"Whole log text bound");
const digest=makeSHA();let byteCount=0;
for(let at=0;at<log.length;){let end=Math.min(at+65536,log.length);if(end<log.length&&log.charCodeAt(end-1)>=0xd800&&log.charCodeAt(end-1)<=0xdbff)end--;const block=u.bytes(log.slice(at,end));byteCount+=block.length;ok(byteCount<=L.log,"Whole log UTF8 bound");digest.update(block);at=end;}
const originalLog={bytes:byteCount,sha256:digest.digest()},objects=Object.create(null),attempts=[];let active=null,manifest=null,gzipBytes=0,rawBytes=0,applicationBytes=0,lineNumber=0;
const keys=(o,ks,label)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),label);
function headerCheck(h){
 ok(u.object(h)&&h.format==="EARLIER-PARENT106-EARLY104-DURABLE-LOG-V1","Durable envelope format");
 ok(h.kind==="gzip-part"||h.kind==="manifest","Durable envelope kind");
 const bound=h.kind==="gzip-part"?L.gzipPart:L.manifest;u.pinShape(h,bound);ok(h.bytes>0,"Nonempty envelope");
 const size=4*Math.ceil(h.bytes/3),chunks=Math.ceil(size/4096);
 ok(Number.isSafeInteger(h.chunks)&&h.chunks===chunks&&chunks<=Math.ceil(4*Math.ceil(L.manifest/3)/4096),"Exact envelope chunk count");
 if(h.kind==="gzip-part"){
  keys(h,["format","kind","bytes","sha256","chunks","raw","file"],"Gzip header keys");
  keys(h.raw,["bytes","sha256"],"Raw part pin keys");u.pinShape(h.raw,L.part);ok(h.raw.bytes>0,"Raw part positive");
  ok(h.file==="objects/"+h.sha256+".gz","Content-addressed gzip name");
 }else{
  keys(h,["format","kind","bytes","sha256","chunks","complete_source","raw_files"],"Manifest header keys");
  ok(typeof h.complete_source==="boolean"&&Number.isSafeInteger(h.raw_files)&&h.raw_files>=0&&h.raw_files<=L.files,"Manifest header scope/count");
 }
}
function partial(reason,lastLine){
 attempts.push({kind:active.header.kind,sha256:active.header.sha256,complete:false,reason,begin_line:active.begin,last_line:lastLine,chunks_received:active.parts.length,expected_chunks:active.header.chunks});active=null;
 ok(attempts.length<=L.attempts,"Envelope attempt bound");
}
for(let at=0;at<=log.length;lineNumber++){
 const next=log.indexOf("\n",at),end=next<0?log.length:next;
 let line=log.slice(at,end);at=next<0?log.length+1:next+1;
 if(line.endsWith("\r"))line=line.slice(0,-1);
 line=line.replace(/^\uFEFF(?=\d{4}-\d{2}-\d{2}T)/,"").replace(/^\d{4}-\d{2}-\d{2}T\S+\s/,"").replace(/^[\t ]+|[\t ]+$/g,"");
 if(line.startsWith(TAG+"_BEGIN ")){
  if(active)partial("restarted_before_END",lineNumber);
  ok(line.length<=8192,"Envelope header line bound");
  const h=parse(line.slice(TAG.length+7));headerCheck(h);
  active={header:h,parts:[],begin:lineNumber,framedBytes:u.bytes(line).length+1};continue;
 }
 if(line.startsWith(TAG+"_CHUNK ")){
  ok(active,"Chunk outside durable envelope");const body=line.slice(TAG.length+7),space=body.indexOf(" ");
  ok(space>0&&body.slice(0,space)===String(active.parts.length),"Exact durable chunk order");
  const part=body.slice(space+1),n=active.parts.length;
  ok(n<active.header.chunks&&part.length>0&&part.length<=4096&&part.length%4===0&&/^[A-Za-z0-9+/]+={0,2}$/.test(part),"Durable chunk shape");
  if(n<active.header.chunks-1)ok(part.length===4096&&!part.includes("="),"Full intermediate chunk");
  const expected=Math.min(4096,4*Math.ceil(active.header.bytes/3)-4096*n);ok(part.length===expected,"Exact last chunk length");
  active.parts.push(part);active.framedBytes+=u.bytes(line).length+1;continue;
 }
 if(line.startsWith(TAG+"_END")){
  ok(active&&line===TAG+"_END "+active.header.sha256,"Exact durable END");
  ok(active.parts.length===active.header.chunks,"Complete durable chunk set");
  const h=active.header,base64=active.parts.join(""),packed=u.b64decode(base64);
  ok(u.b64encode(packed)===base64,"Canonical envelope base64");u.checked(packed,h,h.kind==="gzip-part"?L.gzipPart:L.manifest);
  active.framedBytes+=u.bytes(line).length+1;applicationBytes+=active.framedBytes;
  ok(applicationBytes<=L.log,"Observed application retry bound");
  if(h.kind==="gzip-part"){
   ok(packed.length>=18&&packed[0]===31&&packed[1]===139&&packed[2]===8,"Gzip minimum/header");
   const z=packed.length,isize=(packed[z-4]|packed[z-3]<<8|packed[z-2]<<16|packed[z-1]<<24)>>>0;
   ok(isize===h.raw.bytes&&isize<=L.part,"Exact bounded raw ISIZE before inflate");
   const record={gzip:u.pin(h),raw:u.pin(h.raw),file:h.file,compressedBase64:base64,framedBytes:active.framedBytes};
   if(Object.hasOwn(objects,h.file))ok(same(objects[h.file],record),"Conflicting repeated gzip object");
   else{objects[h.file]=record;gzipBytes+=h.bytes;rawBytes+=h.raw.bytes;ok(Object.keys(objects).length<=L.objects&&gzipBytes<=L.gzip&&rawBytes<=L.raw,"Unique object/gzip bounds");}
  }else{
   const text=u.utf8decode(packed),value=parse(text);
   ok(u.object(value)&&value.format==="EARLIER-PARENT106-EARLY104-DURABLE-RESTORE-V1","Manifest body format");
   ok(value.complete_source===h.complete_source&&value.raw_file_count===h.raw_files,"Manifest/header identity");
   const record={pin:u.pin(h),rawText:text,value,framedBytes:active.framedBytes};
   if(manifest)ok(same(manifest,record),"Conflicting repeated complete manifest");else manifest=record;
  }
  attempts.push({kind:h.kind,sha256:h.sha256,complete:true,begin_line:active.begin,end_line:lineNumber,chunks_received:active.parts.length});
  active=null;ok(attempts.length<=L.attempts,"Envelope attempt bound");continue;
 }
 if(line.startsWith(TAG+"_"))ok(false,"Malformed durable protocol line");
 if(active&&line!=="")partial("diagnostic_boundary",lineNumber);
}
if(active)partial("log_ended_before_END",lineNumber);
return{format:"EARLIER-PARENT106-EARLY104-TRANSPORT-ENVELOPES-V1",original_log:originalLog,objects,manifest,envelope_attempts:attempts,complete_envelopes:attempts.filter(x=>x.complete).length,incomplete_envelopes:attempts.filter(x=>!x.complete).length,unique_objects:Object.keys(objects).length,unique_gzip_bytes:gzipBytes,unique_declared_raw_part_bytes:rawBytes,observed_application_bytes_including_retries:applicationBytes,has_manifest:manifest!==null,objects_inflated:false,source_completion_accepted:false};
}