// Authenticate bounded relay envelopes; never infer a new source proof.
function canonicalJson(value) {
 if(Array.isArray(value))return "["+value.map(canonicalJson).join(",")+"]";
 if(value&&typeof value==="object")return "{"+Object.keys(value).sort().map(k=>JSON.stringify(k)+":"+canonicalJson(value[k])).join(",")+"}";
 return JSON.stringify(value);
}
function relayLog(log,codec,parser) {
 const lines=parser.logLines(log);
 function records(tag){return lines.filter(l=>l.startsWith(tag+" ")).map(l=>JSON.parse(l.slice(tag.length+1)));}
 const headers=records("QUIET33_FINAL_RELAY_MANIFEST"),done=records("QUIET33_FINAL_RELAY_DONE");
 if(headers.length!==1||done.length!==1||records("QUIET33_FINAL_RELAY_ERROR").length)throw Error("Incomplete relay log");
 const {manifest:pin,...manifest}=headers[0],raw=canonicalJson(manifest)+"\n";
 parser.checkedBytes(codec.utf8Bytes(raw),pin,codec);
 if(done[0].manifest.sha256!==pin.sha256||done[0].source_gates_replayed!==false)throw Error("Relay completion mismatch");
 if(manifest.format!=="QUIET33-FINAL-READONLY-ARTIFACT-RELAY-MANIFEST-V1"||manifest.source_run!==48959622353||manifest.source_run_attempt!==1||manifest.source_head!=="ca5f4e1035a1e90b63aef933835c6f62bf39add3"||manifest.source_artifact!==16611201940||manifest.repository!=="vltanh/lean4-tic-tac-toe")throw Error("Wrong relay authority");
 if(manifest.artifact_zip.bytes!==25851259||manifest.artifact_zip.sha256!=="05c6c24ff0dc09b017253f0e25ebe52666f28b5e67d46fa7ab9e1529d8d17402"||manifest.zip_member!=="final/recovery.json.gz")throw Error("Wrong archive");
 if(manifest.summary_member!=="final/summary.json"||manifest.source_job!==150585555460||manifest.candidate_observation.candidate_only!==true||manifest.candidate_observation.complete_source!==false||manifest.source_gates_replayed!==false||manifest.git_refs_changed!==false||manifest.publication_performed!==false||manifest.gzip_bytes_recompressed!==false)throw Error("Wrong provenance");
 if(manifest.part_count<1||manifest.part_count>64||manifest.parts.length!==manifest.part_count)throw Error("Part count");
 let offset=0;
 for(let i=0;i<manifest.parts.length;i++){const p=manifest.parts[i];if(p.index!==i||p.offset!==offset||!Number.isInteger(p.bytes)||p.bytes<=0||p.bytes>393216)throw Error("Part partition");offset+=p.bytes;}
 if(offset!==manifest.compressed.bytes)throw Error("Partition length");
 const heads=records("QUIET33_FINAL_RELAY_PART"),chunks=records("QUIET33_FINAL_RELAY_CHUNK");
 if(done[0].mode==="inspect"){if(heads.length||chunks.length||done[0].part!==null)throw Error("Inspection has data");return{manifest,pin,raw,part:null};}
 if(done[0].mode!=="part"||heads.length!==1)throw Error("Part completion");
 const head=heads[0],part=manifest.parts[head.index];
 if(!part||done[0].part!==head.index||head.manifest_sha256!==pin.sha256||head.compressed_sha256!==manifest.compressed.sha256||head.part_count!==manifest.part_count)throw Error("Part header");
 for(const key of ["bytes","sha256","git_blob","offset"])if(head[key]!==part[key])throw Error("Part pin");
 chunks.sort((a,b)=>a.index-b.index);
 if(chunks.length!==head.chunks||!chunks.length)throw Error("Missing chunks");
 for(let i=0;i<chunks.length;i++){const x=chunks[i];if(x.part!==head.index||x.index!==i||x.total!==chunks.length||x.part_sha256!==part.sha256)throw Error("Chunk binding");}
 const base64=chunks.map(x=>x.base64).join("");
 parser.checkedBytes(parser.base64Bytes(base64),part,codec);
 return {manifest,pin,raw,part:{...part,base64}};
}
function bytes64(bytes) {
 const alphabet="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
 let out=[],chunk="";
 for(let i=0;i<bytes.length;i+=3){
  const n=(bytes[i]<<16)|((bytes[i+1]||0)<<8)|(bytes[i+2]||0);
  chunk+=alphabet[n>>>18]+alphabet[(n>>>12)&63]+(i+1<bytes.length?alphabet[(n>>>6)&63]:"=")+(i+2<bytes.length?alphabet[n&63]:"=");
  if(chunk.length>=32768){out.push(chunk);chunk="";}
 }
 out.push(chunk);return out.join("");
}
function reassembleRelay(parts,codec,parser) {
 if(!parts.length)throw Error("Missing relay set");
 const base=parts[0],manifest=base.manifest;
 if(parts.length!==manifest.part_count||parts.some(p=>p.pin.sha256!==base.pin.sha256||p.raw!==base.raw||!p.part))throw Error("Incomplete manifest-bound set");
 const sorted=parts.slice().sort((a,b)=>a.part.index-b.part.index),bytes=new Uint8Array(manifest.compressed.bytes);
 for(let i=0;i<sorted.length;i++){const p=sorted[i].part;if(p.index!==i)throw Error("Duplicate/missing part");bytes.set(parser.checkedBytes(parser.base64Bytes(p.base64),p,codec),p.offset);}
 parser.checkedBytes(bytes,manifest.compressed,codec);
 const base64=bytes64(bytes),raw=parser.checkedBytes(codec.gunzip64(base64),manifest.raw,codec);
 return {manifest,pin:base.pin,compressedBase64:base64,raw:parser.decodeUtf8(raw)};
}
({canonicalJson,relayLog,bytes64,reassembleRelay});
