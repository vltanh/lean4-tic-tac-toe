// Extract and authenticate gzip/base64 blocks from completed GitHub job logs.
// The supplied codec must validate gzip CRC/size and SHA256.
function logLines(raw) {
 return raw.split(/\r?\n/).map(line=>line.replace(/^\uFEFF/,"").replace(/^\d{4}-\d\d-\d\dT\S+\s/,"").trim());
}
function decodeUtf8(bytes) {
 let binary="";
 for(let i=0;i<bytes.length;i+=8192)binary+=String.fromCharCode(...bytes.subarray(i,i+8192));
 return decodeURIComponent(escape(binary));
}
function base64Bytes(text) {
 const abc="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
 const s=text.replace(/\s/g,"");
 if(s.length%4||! /^[A-Za-z0-9+/]*={0,2}$/.test(s))throw Error("Invalid base64");
 const padding=s.endsWith("==")?2:s.endsWith("=")?1:0;
 const out=new Uint8Array(s.length/4*3-padding);let buffer=0,bits=0,n=0;
 for(const c of s){if(c==="=")break;buffer=(buffer<<6)|abc.indexOf(c);bits+=6;if(bits>=8){bits-=8;out[n++]=(buffer>>>bits)&255;}}
 if(n!==out.length)throw Error("Base64 size mismatch");
 return out;
}
function checkedBytes(bytes,pin,codec) {
 if(bytes.length!==pin.bytes||codec.sha256Bytes(bytes)!==pin.sha256)throw Error("Byte/hash mismatch");
 return bytes;
}
function namedBlocks(log,begin,end,codec) {
 const lines=logLines(log),blocks=[];
 for(let i=0;i<lines.length;i++){
  if(lines[i]!==begin)continue;
  let last=i+1;while(last<lines.length&&lines[last]!==end)last++;
  if(last===lines.length)throw Error("Incomplete log block");
  const pin=JSON.parse(lines[i+1]),payload=lines.slice(i+2,last).join("");
  const compressed=base64Bytes(payload),bytes=codec.gunzip64(payload);
  blocks.push({pin,compressed,bytes,text:decodeUtf8(bytes)});
  i=last;
 }
 return blocks;
}
function canonicalArchive(log,codec) {
 const lines=logLines(log),headers=[],chunks=[];
 for(const line of lines){
  if(line.startsWith("FIVECUBE_CANONICAL_ARCHIVE "))headers.push(JSON.parse(line.slice("FIVECUBE_CANONICAL_ARCHIVE ".length)));
  if(line.startsWith("FIVECUBE_CANONICAL_ARCHIVE_CHUNK "))chunks.push(JSON.parse(line.slice("FIVECUBE_CANONICAL_ARCHIVE_CHUNK ".length)));
 }
 if(headers.length!==1)throw Error("Expected one canonical bundle header");
 const header=headers[0];
 if(header.encoding!=="gzip+base64"||chunks.length!==header.chunks)throw Error("Bundle count mismatch");
 chunks.sort((a,b)=>a.index-b.index);
 for(let i=0;i<chunks.length;i++)if(chunks[i].index!==i||chunks[i].total!==chunks.length||
    chunks[i].compressed_sha256!==header.compressed.sha256)throw Error("Chunk identity mismatch");
 const payload=chunks.map(x=>x.base64).join("");
 checkedBytes(base64Bytes(payload),header.compressed,codec);
 const raw=checkedBytes(codec.gunzip64(payload),header.raw,codec);
 const bundle=JSON.parse(decodeUtf8(raw));
 if(!["SECOND30-RECOVERY-TEXT-BUNDLE-V1","SECOND30-CONTINUATION-TEXT-BUNDLE-V1"].includes(bundle.format))throw Error("Canonical format");
 if(bundle.summary.complete_canonical_replay!==header.complete)throw Error("Completion label mismatch");
 const seen=new Set();
 for(const file of bundle.files){
  if(seen.has(file.path)||!file.path.startsWith("ordinary-5x5x5/recovered_second_1_30/")||
     file.path.split("/").some(p=>p===".."||p==="."||p===""))throw Error("Canonical path");
  seen.add(file.path);
  const bytes=file.encoding==="utf-8"?codec.utf8Bytes(file.content):
              file.encoding==="base64"?base64Bytes(file.content):null;
  if(!bytes)throw Error("File encoding");
  checkedBytes(bytes,file,codec);
  const pin=bundle.summary.files[file.path];
  if(!pin||pin.bytes!==file.bytes||pin.sha256!==file.sha256||pin.git_blob!==file.git_blob)throw Error("Summary pin mismatch");
 }
 if(seen.size!==Object.keys(bundle.summary.files).length)throw Error("Summary path mismatch");
 for(const [path,file]of Object.entries(bundle.recovery_files)){
  if(file.encoding!=="utf-8"||path.startsWith("/")||path.split("/").includes(".."))throw Error("Recovery path");
  checkedBytes(codec.utf8Bytes(file.content),file,codec);
 }
 if(bundle.format==="SECOND30-CONTINUATION-TEXT-BUNDLE-V1"){
  if(!bundle.diagnostic_logs||typeof bundle.diagnostic_logs!=="object")throw Error("Missing continuation diagnostics");
  for(const [path,file] of Object.entries(bundle.diagnostic_logs)){
   if(file.encoding!=="base64"||path.startsWith("/")||path.split("/").some(p=>p===".."||p==="."||p===""))throw Error("Diagnostic path");
   const bytes=base64Bytes(file.content);
   checkedBytes(bytes,file.exported_tail,codec);
   if(file.full_file.bytes<bytes.length||file.truncated_to_last_bytes!==(file.full_file.bytes!==bytes.length))throw Error("Diagnostic truncation label");
   if(!file.truncated_to_last_bytes)checkedBytes(bytes,file.full_file,codec);
  }
 }
 return {header,bundle};
}
({logLines,decodeUtf8,base64Bytes,checkedBytes,namedBlocks,canonicalArchive});
