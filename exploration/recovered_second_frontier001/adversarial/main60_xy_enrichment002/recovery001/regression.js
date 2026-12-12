// Read-only recovery regression. No native, certificate, coverage or source replay.
// The metadata fixture is deliberately partial and never earns a completion claim.
(function regression(consumerText,codec,gitSha1,authorityText,priorTexts,baselineText,actualTexts){
 "use strict";
 const q=eval(consumerText)(codec,gitSha1),spec=q.strictJson(authorityText),prior=q.priorFresh(spec,priorTexts),baseline=q.baselineSet(q.strictJson(baselineText));
 const results=[],expect=(ok,m)=>{if(!ok)throw Error(m)},clone=x=>JSON.parse(JSON.stringify(x));
 const pin=s=>({bytes:codec.utf8Bytes(s).length,sha256:codec.sha256Bytes(codec.utf8Bytes(s))});
 const fixed=Object.fromEntries(Object.entries(spec.files).map(([n,p])=>[n,{bytes:p.bytes,sha256:p.sha256}]));
 fixed[spec.prefix+"/authority.json"]=pin(authorityText);
 const crcTable=Array.from({length:256},(_,n)=>{for(let k=0;k<8;k++)n=(n&1)?0xedb88320^(n>>>1):n>>>1;return n>>>0;});
 function gzip(bytes){
  const out=[31,139,8,0,0,0,0,0,2,3];let pos=0;
  do{const n=Math.min(65535,bytes.length-pos),last=pos+n===bytes.length;out.push(last?1:0,n&255,n>>>8,(~n)&255,((~n)>>>8)&255);for(let j=0;j<n;j++)out.push(bytes[pos+j]);pos+=n;}while(pos<bytes.length);
  let crc=0xffffffff;for(const b of bytes)crc=crcTable[(crc^b)&255]^(crc>>>8);crc=(crc^0xffffffff)>>>0;
  for(const n of [crc,bytes.length>>>0])for(let j=0;j<4;j++)out.push((n>>>(8*j))&255);
  return out;
 }
 function member(raw){return {...pin(raw),encoding:"base64",content:q.b64encode(codec.utf8Bytes(raw))};}
 function envelope(value){
  const raw=q.pyencode(value),packed=gzip(codec.utf8Bytes(raw)),b64=q.b64encode(packed);
  return {header:{format:"MAIN60-XY002-LOG-ENVELOPE-V1",candidate_only:true,complete_source:false,json:pin(raw),gzip:{bytes:packed.length,sha256:codec.sha256Bytes(packed)},members:Object.keys(value.files).length},chunks:Array.from({length:Math.ceil(b64.length/4096)},(_,i)=>b64.slice(i*4096,(i+1)*4096)),start:1,end:Math.ceil(b64.length/4096)+2};
 }
 function emit(p,bomLine=-1){
  const lines=["MAIN60_XY_ENRICHMENT002_BEGIN "+JSON.stringify(p.header),...p.chunks.map((v,i)=>"MAIN60_XY_ENRICHMENT002_CHUNK "+i+" "+v),"MAIN60_XY_ENRICHMENT002_END "+p.header.gzip.sha256];
  return lines.map((s,i)=>(i===bomLine?"\uFEFF":"")+"2026-12-12T21:04:05.0000000Z "+s).join("\n")+"\n";
 }
 const output=spec.prefix+"/runs/actions-49024954626-1",partial={format:"MAIN60-XY002-EXPORT-V1",candidate_only:true,complete_source:false,source_run:"49024954626",source_attempt:"1",source_head:"66acf82e78fc5e21da665c7fed861545e12162fb",output,inputs:fixed,files:{},diagnostics:{},latest_fresh_candidate:null,native_queries:0,all_partial_new_journals_included:true,large_selectors_and_retained_tables_in_artifact:true,source_or_opening_completion_claim:false};
 const checked=p=>q.validateEnvelope(p,{requireSuccessful:false},spec,fixed,prior,baseline);
 function pass(name,fn){fn();results.push({name,passed:true});}
 function reject(name,fn){let error=null;try{fn();}catch(e){error=String(e.message||e);}expect(error!==null,name+" unexpectedly accepted");results.push({name,rejected:true,error});}
 const minimal=envelope(partial),wire=emit(minimal);
 pass("valid partial metadata",()=>{const r=checked(minimal);expect(r.summary.latest_fresh_candidate===null&&r.summary.source_completion===false,"partial promoted");});
 pass("two numbered envelopes",()=>expect(q.scan(wire+wire).complete.length===2,"numbered duplicates"));
 pass("single BOM before timestamp",()=>{const p=q.scan(emit(minimal,2));expect(p.complete.length===1&&p.transport_bom_lines.join(",")==="3","transport BOM");});
 pass("CRLF timestamp lines",()=>expect(q.scan(wire.replace(/\n/g,"\r\n")).complete.length===1,"CRLF"));
 pass("truncated retry retained as incomplete",()=>{const p=q.scan(wire+wire.slice(0,wire.indexOf("MAIN60_XY_ENRICHMENT002_END")));expect(p.complete.length===1&&p.incomplete.length===1,"partial retry");});
 reject("duplicate numbered chunk",()=>q.scan(wire.replace("CHUNK 1 ","CHUNK 0 ")));
 reject("missing numbered chunk",()=>q.scan(wire.split("\n").filter(s=>!s.includes("CHUNK 1 ")).join("\n")));
 reject("numbered chunk jump",()=>q.scan(wire.replace("CHUNK 1 ","CHUNK 2 ")));
 reject("END digest contradiction",()=>q.scan(wire.replace("END "+minimal.header.gzip.sha256,"END "+"0".repeat(64))));
 reject("BOM inside payload marker",()=>q.scan(wire.replace("CHUNK 0 ","CHUNK \uFEFF0 ")));
 reject("BOM after timestamp",()=>q.scan(wire.replace("Z MAIN60_XY_ENRICHMENT002_CHUNK 0","Z \uFEFFMAIN60_XY_ENRICHMENT002_CHUNK 0")));
 reject("two leading BOMs",()=>q.scan(emit(minimal,2).replace("\uFEFF2026","\uFEFF\uFEFF2026")));
 reject("untimestamped BOM",()=>q.scan(wire.replace("2026-12-12T21:04:05.0000000Z MAIN60_XY_ENRICHMENT002_CHUNK 0","\uFEFFMAIN60_XY_ENRICHMENT002_CHUNK 0")));
 reject("gzip hash mutation",()=>{const p=clone(minimal);p.header.gzip.sha256="0".repeat(64);checked(p);});
 reject("raw hash mutation",()=>{const p=clone(minimal);p.header.json.sha256="0".repeat(64);checked(p);});
 reject("member count mutation",()=>{const p=clone(minimal);p.header.members++;checked(p);});
 for(const [name,change] of [
  ["wrong run",v=>v.source_run="49024954627"],["wrong head",v=>v.source_head="0".repeat(40)],
  ["wrong output",v=>v.output+="/other"],["static pin omitted",v=>delete v.inputs[Object.keys(v.inputs)[0]]],
  ["source promotion",v=>v.complete_source=true],["native query promotion",v=>v.native_queries=1],
  ["invented fresh summary",v=>v.latest_fresh_candidate={covered:7153147}],["unsafe member path",v=>v.files["../bad"]=member("{}\n")]
 ])reject(name,()=>{const v=clone(partial);change(v);checked(envelope(v));});
 reject("partial cannot satisfy successful request",()=>q.validateEnvelope(minimal,{requireSuccessful:true},spec,fixed,prior,baseline));
 const meta=clone(partial);
 for(const n of ["preparation.json","historical_bootstrap/bootstrap.json","seed.json"])meta.files[n]=member(actualTexts[n]);
 pass("actual preparation and seed as partial",()=>{const r=checked(envelope(meta));expect(r.summary.prepared_inputs===175&&r.summary.latest_fresh_candidate===null,"seed-only scope");});
 for(const [name,filename,change] of [
  ["preparation copy pin", "preparation.json",v=>v.copies[Object.keys(v.copies)[0]].sha256="0".repeat(64)],
  ["historical closure omitted","preparation.json",v=>delete v.history_inputs[Object.keys(v.history_inputs)[0]]],
  ["historical bootstrap rewritten","historical_bootstrap/bootstrap.json",v=>v.native_queries=1],
  ["seed original count","seed.json",v=>v.original_records--],
  ["seed source order","seed.json",v=>v.pieces.reverse()],
  ["seed old selector premise","seed.json",v=>v.saved_selector_or_worker_lease_seeded=true],
  ["seed source hash","seed.json",v=>v.pieces[13].pin.sha256="0".repeat(64)]
 ])reject(name,()=>{const v=clone(meta),j=q.strictJson(actualTexts[filename]);change(j);v.files[filename]=member(q.pyencode(j));checked(envelope(v));});
 reject("seed without preparation",()=>{const v=clone(meta);delete v.files["preparation.json"];checked(envelope(v));});
 const fake=(name,text)=>({files:{[name]:{bytes:codec.utf8Bytes(text),pin:pin(text)}},header:{gzip:pin("g"),json:pin("j")}});
 for(const name of ["preparation.json","historical_bootstrap/bootstrap.json","seed.json","geometry.json","census.json","work/inputs.json","run_plan.json","work/positive.jsonl","work/events.jsonl"])
  reject("later deletion "+name,()=>q.compareEnvelopes(fake(name,"a\n"),{files:{},header:{gzip:pin("g"),json:pin("j")}},0));
 reject("journal prefix changed",()=>q.compareEnvelopes(fake("work/events.jsonl","a\n"),fake("work/events.jsonl","b\n"),0));
 pass("journal complete prefix extended",()=>q.compareEnvelopes(fake("work/events.jsonl","a\n"),fake("work/events.jsonl","a\nb\n"),0));
 reject("duplicate JSON key",()=>q.strictJson('{"a":1,"a":2}'));
 reject("unsafe colex integer",()=>q.decodeIndex(9007199254740993));
 reject("missing historical reference",()=>{const z=clone(priorTexts);delete z.lease;q.priorFresh(spec,z);});
 reject("historical receipt bytes changed",()=>{const z=clone(priorTexts);z.verified+=" ";q.priorFresh(spec,z);});
 const census=q.strictJson(actualTexts["census.json"]);
 pass("actual9085 census and7087 intersection",()=>{const x=q.validateCensus(census,prior);expect(x.U.size===9085&&x.I.length===7087&&x.donors.size===1998,"census");});
 reject("census mirror contradiction",()=>{const z=clone(census);z.zeros[0][1]^=1;q.validateCensus(z,prior);});
 reject("intersection entry dropped",()=>{const z=clone(census);z.intersection.pop();q.validateCensus(z,prior);});
 const lease=pin(actualTexts["work/inputs.json"]).sha256;
 pass("actual journal hash chains",()=>{const p=q.readJournal(actualTexts["work/positive.jsonl"],"positive",lease),e=q.readJournal(actualTexts["work/events.jsonl"],"event",lease);expect(p.rows.length===1859&&e.rows.length===3997,"journal counts");});
 reject("journal hash chain mutation",()=>q.readJournal(actualTexts["work/positive.jsonl"].replace('"sequence":1,','"sequence":2,'),"positive",lease));
 return {format:"MAIN60-XY002-CONSUMER-REGRESSION-V1",candidate_only:true,complete_source:false,consumer:{bytes:codec.utf8Bytes(consumerText).length,sha256:codec.sha256Bytes(codec.utf8Bytes(consumerText)),git_blob:gitSha1.gitBlob(consumerText)},tests:results.length,positive_tests:results.filter(r=>r.passed).length,negative_tests:results.filter(r=>r.rejected).length,results,actual_input_members:["preparation.json","historical_bootstrap/bootstrap.json","seed.json","census.json","work/inputs.json","work/positive.jsonl","work/events.jsonl"].map(n=>({name:n,...pin(actualTexts[n])})),partial_metadata_fixture_only:true,native_or_certificate_replay:false,source_or_opening_completion_claim:false};
})
