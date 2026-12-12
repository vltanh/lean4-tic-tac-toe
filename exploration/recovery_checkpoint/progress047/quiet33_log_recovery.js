// Recover the exact final candidate bundle from quiet33 Actions logs.
// Requires the checked gzip/SHA codec and the common log parser.
function quiet33Archive(log, codec, parser, requestedJob, requestedLabel="final") {
 const headers=[],chunks=[];
 for(const line of parser.logLines(log)){
  if(line.startsWith("QUIET33_RECOVERY_BUNDLE "))headers.push(JSON.parse(line.slice("QUIET33_RECOVERY_BUNDLE ".length)));
  if(line.startsWith("QUIET33_RECOVERY_CHUNK "))chunks.push(JSON.parse(line.slice("QUIET33_RECOVERY_CHUNK ".length)));
 }
 const found=headers.filter(h=>h.job===requestedJob&&h.label===requestedLabel);
 if(found.length!==1)throw Error("Expected one quiet33 bundle header");
 const h=found[0];
 if(!["main_0","main_1","midpoint_0","midpoint_1"].includes(h.job)||h.candidate_only!==true||h.complete_source!==false)throw Error("Quiet33 scope");
 const parts=chunks.filter(x=>x.job===h.job&&x.label===h.label);
 if(parts.length!==h.chunks)throw Error("Quiet33 chunk count");
 parts.sort((a,b)=>a.index-b.index);
 for(let i=0;i<parts.length;i++)if(parts[i].index!==i||parts[i].total!==parts.length||parts[i].compressed_sha256!==h.compressed.sha256)throw Error("Quiet33 chunk identity");
 const compressedBase64=parts.map(x=>x.base64).join("");
 parser.checkedBytes(parser.base64Bytes(compressedBase64),h.compressed,codec);
 const raw=parser.checkedBytes(codec.gunzip64(compressedBase64),h.uncompressed,codec);
 const bundle=JSON.parse(parser.decodeUtf8(raw));
 if(bundle.format!=="QUIET33-CANDIDATE-RECOVERY-BUNDLE-V1"||bundle.checkpoint!=="5279888b1570ea6da9961609257b2dcfebdc423f"||bundle.job!==h.job||bundle.label!==h.label||
    bundle.candidate_only!==true||bundle.complete_source!==false||bundle.frame!==(h.job.startsWith("main_")?"main":"midpoint"))throw Error("Quiet33 bundle scope");
 if(bundle.covered_candidates!==h.covered_candidates||bundle.import_cursor!==h.import_cursor||bundle.error!==h.error)throw Error("Quiet33 header disagreement");
 if(!Number.isInteger(bundle.import_cursor)||bundle.import_cursor<0||bundle.import_cursor>(bundle.frame==="main"?20932:9556))throw Error("Quiet33 cursor");
 const allowed=new Set(["inputs.json","positive.jsonl","attempts.jsonl","restart.json"]);
 for(const [name,file]of Object.entries(bundle.files)){
  if(!allowed.has(name)||file.encoding!=="utf-8")throw Error("Quiet33 file");
  parser.checkedBytes(codec.utf8Bytes(file.content),file,codec);
 }
 for(const name of ["positive.jsonl","attempts.jsonl"]){
  const f=bundle.files[name];if(!f)throw Error("Missing quiet33 journal");
  if(f.content&&!f.content.endsWith("\n"))throw Error("Partial validated journal");
  const rows=f.content?f.content.trimEnd().split("\n").map(JSON.parse):[];
  if(name==="positive.jsonl"){
   if(rows.some(x=>x.candidate_only!==true||x.public_checked!==true))throw Error("Unadmitted candidate row");
  }else if(rows.some(x=>!["UNKNOWN","POSITIVE"].includes(x.result)))throw Error("Attempt result");
 }
 const lease=bundle.files["inputs.json"],restart=bundle.files["restart.json"];
 if(!!lease!==!!restart)throw Error("Incomplete quiet33 resume lease");
 if(restart){
  const state=JSON.parse(restart.content),p=bundle.files["positive.jsonl"];
  if(state.format!=="QUIET33-CANDIDATE-RESTART-V1"||state.candidate_only!==true||state.complete_source!==false||
     state.import_cursor!==bundle.import_cursor||state.positive_prefix.bytes!==p.bytes||state.positive_prefix.sha256!==p.sha256)throw Error("Quiet33 restart mismatch");
 }
 return {header:h,bundle,compressedBase64};
}
({quiet33Archive});
