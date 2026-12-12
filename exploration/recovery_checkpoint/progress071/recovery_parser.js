(function recoverFinalBundle(log, tag, mode, codec, parser) {
 const lines=parser.logLines(log), parts=[]; let header=null, footer=null, active=false;
 for (const line of lines) {
  if (line.startsWith(tag+"_BEGIN ")) {
   if (header) throw Error("Duplicate or nested envelope: "+tag);
   header=JSON.parse(line.slice(tag.length+7)); active=true; continue;
  }
  if (line===tag+"_END" || line.startsWith(tag+"_END ")) {
   if (!active || footer!==null) throw Error("Unexpected end: "+tag);
   footer=line===tag+"_END" ? true : line.slice(tag.length+5);
   active=false; continue;
  }
  if (!active) continue;
  if (mode==="plain") {
   if (!/^[A-Za-z0-9+/]+={0,2}$/.test(line)) throw Error("Unexpected base64 line");
   parts.push(line); continue;
  }
  if (!line.startsWith(tag+"_CHUNK ")) throw Error("Unexpected chunk line");
  const raw=line.slice(tag.length+7);
  if (mode==="numbered") {
   const split=raw.indexOf(" ");
   if (split<1 || String(parts.length)!==raw.slice(0,split)) throw Error("Numbered chunk index");
   parts.push(raw.slice(split+1));
  } else {
   const part=JSON.parse(raw);
   if (part.index!==parts.length) throw Error("Chunk order");
   if (mode==="structured") {
    if (part.total!==header.chunks || part.gzip_sha256!==header.gzip.sha256) throw Error("Chunk binding");
    parts.push(part.base64);
   } else if (mode==="parts") parts.push(part.data);
   else throw Error("Unknown envelope mode");
  }
 }
 if (!header || footer===null || active) throw Error("Incomplete envelope: "+tag);
 const gzipPin=mode==="parts"?header.bundle.gzip:header.gzip;
 const rawPin=mode==="parts"?header.bundle.raw:(header.raw||header.json);
 if (mode==="structured" || mode==="parts") {
  if (JSON.stringify(header)!==JSON.stringify(JSON.parse(footer))) throw Error("Footer mismatch");
  if (parts.length!==(mode==="parts"?header.parts:header.chunks)) throw Error("Chunk count");
 } else if (mode==="numbered") {
  if (footer!==gzipPin.sha256 || parts.length!==header.chunks) throw Error("Numbered footer");
 } else if (footer!==true) throw Error("Plain footer");
 const compressedBase64=parts.join("");
 const packed=parser.base64Bytes(compressedBase64);
 parser.checkedBytes(packed,gzipPin,codec);
 if (rawPin.bytes>64*1024*1024) throw Error("Oversized decoded bundle");
 const bytes=codec.gunzip64(compressedBase64);
 parser.checkedBytes(bytes,rawPin,codec);
 const value=JSON.parse(parser.decodeUtf8(bytes));
 if (!value.files || Array.isArray(value.files)) throw Error("Missing file map");
 let expandedBytes=0;
 for (const [name,file] of Object.entries(value.files)) {
  if (!name || name.startsWith("/") || name.split("/").some(p=>p===".."||!p) || name.includes("\\")) throw Error("Unsafe member path");
  let data;
  if (file.encoding==="utf-8") data=codec.utf8Bytes(file.content);
  else if (file.encoding==="base64") data=file.content===""?new Uint8Array(0):parser.base64Bytes(file.content);
  else throw Error("Member encoding");
  parser.checkedBytes(data,file,codec);expandedBytes+=data.length;
 }
 const expectedMembers=header.files===undefined?header.members:header.files;
 if (expectedMembers!==undefined && expectedMembers!==Object.keys(value.files).length) throw Error("Member count");
 return {header,compressedBase64,value,expandedBytes};
})
