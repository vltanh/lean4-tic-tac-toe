function recoverOrdinary633(log,codec,parser,git) {
 const tag="ORDINARY633_RECOVERY",parts=[];let header=null,footer=null,active=false;
 for(const line of parser.logLines(log)){
  if(line.startsWith(tag+"_BEGIN ")){if(header)throw Error("Duplicate envelope");header=JSON.parse(line.slice(tag.length+7));active=true;continue;}
  if(line.startsWith(tag+"_END ")){if(!active)throw Error("Unexpected footer");footer=JSON.parse(line.slice(tag.length+5));active=false;continue;}
  if(!active)continue;
  if(!line.startsWith(tag+"_CHUNK "))throw Error("Unexpected envelope content");
  const p=JSON.parse(line.slice(tag.length+7));if(p.index!==parts.length||Object.keys(p).sort().join(",")!=="base64,index")throw Error("Chunk identity");parts.push(p.base64);
 }
 if(!header||!footer||active||JSON.stringify(header)!==JSON.stringify(footer)||parts.length!==header.chunks)throw Error("Incomplete envelope");
 const compressedBase64=parts.join(""),packed=parser.base64Bytes(compressedBase64);
 parser.checkedBytes(packed,{bytes:header.gzip_bytes,sha256:header.gzip_sha256},codec);
 if(header.raw_bytes>8*1024*1024)throw Error("Expanded size");
 const expanded=codec.gunzip64(compressedBase64);parser.checkedBytes(expanded,{bytes:header.raw_bytes,sha256:header.raw_sha256},codec);
 const value=JSON.parse(parser.decodeUtf8(expanded));let expandedBytes=0;
 for(const[name,f]of Object.entries(value.files)){
  if(!name||name.startsWith("/")||name.includes("\\")||name.split("/").some(p=>p===".."||!p)||typeof f.content!=="string")throw Error("Member path/encoding");
  const bytes=codec.utf8Bytes(f.content);parser.checkedBytes(bytes,f,codec);if(git.gitBlobBytes(bytes,codec)!==f.git_blob)throw Error("Git member identity");expandedBytes+=bytes.length;
 }
 for(const[n,d]of Object.entries(value.diagnostics)){
  const bytes=d.tail_base64?parser.base64Bytes(d.tail_base64):new Uint8Array(0);parser.checkedBytes(bytes,{bytes:d.tail_bytes,sha256:d.tail_sha256},codec);if(bytes.length>65536||bytes.length>d.full_log.bytes)throw Error("Diagnostic tail bound");
 }
 return {header,compressedBase64,value,expandedBytes};
}
