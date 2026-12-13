async function regressionMain60ForcingComposition(decoder,checker,makeSHA,u,refs,progress){
 "use strict"; progress=progress||async function(){};
 const results=[],ok=u.ok,clone=x=>JSON.parse(JSON.stringify(x)),a=JSON.parse(refs.authority),s=JSON.parse(refs.sourceMap),P=a.prefix,OUT=P+"/runs/actions-49050590217-1",TAG="MAIN60_FORCING_COMPOSITION_BUNDLE";
 const observed={run_id:49050590217,job_id:150878471363,head_sha:"9fb0b3b6ed3597cee56748b39bbdf6efece9d61a",run_attempt:1,workflow_path:".github/workflows/main60_full_forcing_composition001.yml",job_status:"completed",job_conclusion:"failure",synthetic:true};
 const staticPins=Object.fromEntries(Object.entries(a.files).map(([n,p])=>[n,u.pin(p)]));staticPins[P+"/authority.json"]=u.rawMeta(u.bytes(refs.authority));
 const file=raw=>({...u.rawMeta(raw),encoding:"base64",content:u.b64encode(raw)}),jsonFile=value=>file(u.bytes(u.encoded(value)));
 const diagnostic=()=>({format:"MAIN60-FORCING-COMPOSITION-EXPORT-V1",validation_only:true,whole_main60_complete:false,
  source_run:"49050590217",source_attempt:"1",source_head:observed.head_sha,source_fanout_run:49033182951,repair_run:49045232128,output:OUT,
  authority:u.rawMeta(u.bytes(refs.authority)),inputs:clone(staticPins),prepared_inputs_valid:false,validation_error:"Synthetic interrupted restore",
  candidate_family_complete:false,complete_forcing_family:false,cold_checked_indices:[],files:{"failure.txt":file(u.bytes("Synthetic partial fixture; no source execution.\n"))},
  all_available_composed_policies_included:true,original_source_files_artifact_only:{},original_source_zip_artifact_only:true,native_queries:0});
 function prepared(){
  const v=diagnostic(),old={},bundles=[];
  for(const b of s.batches){const label="batch-"+String(b.batch).padStart(2,"0");for(const[local,prior]of[["candidate.json","materialized/candidate.json"],["targets.json","targets.json"]])old["source/"+label+"/"+local]=b.members[prior];bundles.push({batch:b.batch,gzip:b.gzip,json:b.json});}
  v.files={"artifact_api.json":jsonFile(s.artifact)};
  const b={format:"MAIN60-FORCING-COMPOSITION-BOOTSTRAP-V1",validation_only:true,whole_main60_complete:false,certificate_validity_adopted:false,native_queries:0,
   static_inputs:staticPins,artifact:{id:16644876436,bytes:110453370,sha256:"121d5e4489c16a661ee9be98381398b3e78588903aed373d23813189d09aaaf0"},
   transport:{zip:{bytes:110453370,sha256:"121d5e4489c16a661ee9be98381398b3e78588903aed373d23813189d09aaaf0"},signed_hosts:[],credential_forwarded:false},
   artifact_api:u.pin(v.files["artifact_api.json"]),source_files:old,source_bundles:bundles,source_batches:24,expected:a.expected,
   source_old_receipts_adopted:false,seconds:0.125,maximum_observed_rss_kib:20000};
  v.files["bootstrap.json"]=jsonFile(b);v.inputs[OUT+"/bootstrap.json"]=u.pin(v.files["bootstrap.json"]);
  for(const[n,p]of Object.entries(old))v.inputs[OUT+"/"+n]=p;
  v.original_source_files_artifact_only=old;v.prepared_inputs_valid=true;v.validation_error=null;return v;
 }
 function changeBoot(v,change){
  const b=JSON.parse(u.plain(v.files["bootstrap.json"]));change(b);
  v.files["bootstrap.json"]=jsonFile(b);v.inputs[OUT+"/bootstrap.json"]=u.pin(v.files["bootstrap.json"]);
 }
 function gzipStored(raw){
  const blocks=Math.max(1,Math.ceil(raw.length/65535)),out=new Uint8Array(10+5*blocks+raw.length+8);
  out.set([31,139,8,0,0,0,0,0,0,255]);let p=10,at=0;
  for(let k=0;k<blocks;k++){const n=Math.min(65535,raw.length-at);out[p++]=k===blocks-1?1:0;out[p++]=n&255;out[p++]=n>>>8;out[p++]=(~n)&255;out[p++]=((~n)>>>8)&255;out.set(raw.subarray(at,at+n),p);p+=n;at+=n;}
  let crc=0xffffffff;for(const byte of raw){crc^=byte;for(let k=0;k<8;k++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
  for(let k=0;k<4;k++)out[p++]=(crc>>>(8*k))&255;for(let k=0;k<4;k++)out[p++]=(raw.length>>>(8*k))&255;return out;
 }
 function envelope(value,mutate=()=>{}){
  const raw=u.bytes(u.encoded(value));let packed=gzipStored(raw);
  const h={format:"MAIN60-FORCING-COMPOSITION-LOG-V1",gzip:u.rawMeta(packed),json:u.rawMeta(raw),members:Object.keys(value.files).length,
   complete_forcing_family:value.complete_forcing_family,cold_checked_roots:value.cold_checked_indices.length,validation_error:value.validation_error,
   whole_main60_complete:false,native_queries:0};
  const ctx={header:h,packed};mutate(ctx);packed=ctx.packed;h.gzip=u.rawMeta(packed);
  const encoded=u.b64encode(packed);h.chunks=Math.ceil(encoded.length/4096);
  const lines=[TAG+"_BEGIN "+u.encoded(h).trimEnd()];for(let i=0;i<h.chunks;i++)lines.push(TAG+"_CHUNK "+i+" "+encoded.slice(i*4096,(i+1)*4096));lines.push(TAG+"_END "+h.gzip.sha256);return lines.join("\n")+"\n";
 }
 async function accept(name,fn){const value=await fn();results.push({name,status:"PASS"});await progress({completed:results.length,name});return value;}
 async function reject(name,fn,match){
  let error=null;try{await fn();}catch(e){error=String(e.message||e);}
  ok(error!==null&&(!match||error.includes(match)),"Expected rejection "+name+"; got "+error);
  results.push({name,status:"PASS",rejected:error});await progress({completed:results.length,name});
 }
 const decode=log=>decoder(log,u),check=(v,context=observed,r=refs)=>checker(decode(envelope(v)),u,makeSHA,r,context);
 const good=envelope(diagnostic()),parts=good.trimEnd().split("\n");
 await accept("one complete numbered envelope",()=>{const d=decode(good);ok(d.complete_envelopes===1&&d.authenticated_bundle,"one");});
 await accept("identical complete retry",()=>{const d=decode(good+good);ok(d.complete_envelopes===2&&d.all_complete_envelopes_identical,"retry");});
 await accept("timestamp BOM transport",()=>{const d=decode(parts.map((x,i)=>(i===0?"\uFEFF":"")+"2026-12-13T12:00:00.0000000Z "+x).join("\r\n"));ok(d.authenticated_bundle,"BOM");});
 await accept("unfinished attempt then complete retry",()=>{const d=decode(parts.slice(0,2).join("\n")+"\n"+good);ok(d.complete_envelopes===1&&d.incomplete_envelopes===1,"retry partial");});
 await accept("diagnostic boundary then retry",()=>{const d=decode(parts.slice(0,2).join("\n")+"\nSynthetic diagnostic\n"+good);ok(d.complete_envelopes===1&&d.incomplete_envelopes===1,"diagnostic");});
 await accept("truncated envelope remains unauthenticated",()=>ok(decode(parts.slice(0,-1).join("\n")).authenticated_bundle===false,"torn"));
 await reject("out-of-order chunk",()=>decode(good.replace(TAG+"_CHUNK 0 ",TAG+"_CHUNK 1 ")),"Chunk order");
 await reject("missing chunk",()=>decode([parts[0],...parts.slice(2)].join("\n")),"Chunk order");
 await reject("orphan END",()=>decode(parts[parts.length-1]),"Envelope END");
 await reject("unknown protocol record",()=>decode(TAG+"_OTHER x"),"Malformed envelope");
 await reject("changed complete retry",()=>decode(good+envelope({...diagnostic(),validation_error:"different"})),"Conflicting export headers");
 await reject("source file excluded from stdout",()=>{const v=diagnostic();v.files["source/batch-00/candidate.json"]=jsonFile({});decode(envelope(v));},"Unexpected export member");
 await reject("scope escalation",()=>decode(envelope({...diagnostic(),whole_main60_complete:true})),"Export format/scope");
 await reject("native query escalation",()=>decode(envelope({...diagnostic(),native_queries:1})),"Export format/scope");
 await reject("false family completion",()=>decode(envelope({...diagnostic(),complete_forcing_family:true})),"No promotion");
 for(const [name,mutate]of[
  ["ISIZE versus header mismatch",c=>{c.header.json.bytes++;}],
  ["ISIZE exceeds96MiB",c=>{const n=97*1024*1024,z=c.packed.length;for(let k=0;k<4;k++)c.packed[z-4+k]=(n>>>(8*k))&255;}],
  ["short gzip",c=>{c.packed=new Uint8Array(17);}]
 ]){
  let calls=0;const blocked={...u,gunzip64:()=>{calls++;throw Error("Inflate unexpectedly invoked");}};
  await reject(name,()=>decoder(envelope(diagnostic(),mutate),blocked),name==="short gzip"?"GZIP minimum":"GZIP ISIZE");
  ok(calls===0,"Pre-inflate rejection "+name);
 }
 await accept("diagnostic partial never promoted",()=>ok(check(diagnostic()).status==="AUTHENTICATED_DIAGNOSTIC_PARTIAL","diagnostic state"));
 await accept("prepared partial has no cold roots",()=>{const r=check(prepared());ok(r.complete_forcing_family===false&&r.cold_roots===0&&r.exact_current_input_counts.export===184,"prepared state");});
 await reject("wrong source job",()=>check(diagnostic(),{...observed,job_id:1}),"Observed source");
 await reject("wrong actual head",()=>check({...diagnostic(),source_head:"0".repeat(40)}),"Export source identity");
 await reject("changed frozen authority",()=>check(diagnostic(),observed,{...refs,authority:refs.authority+" "}),"Exact byte/hash mismatch");
 await reject("omitted static input",()=>{const v=diagnostic();delete v.inputs[Object.keys(staticPins)[0]];check(v);},"Static input");
 await reject("added current input",()=>{const v=diagnostic();v.inputs["unbound.py"]={bytes:0,sha256:"0".repeat(64)};check(v);},"Only expected");
 await reject("incoherent prepared flag",()=>{const v=prepared();v.prepared_inputs_valid=false;check(v);},"Coherent prepared");
 await reject("missing original member pin",()=>{const v=prepared();delete v.original_source_files_artifact_only[Object.keys(v.original_source_files_artifact_only)[0]];check(v);},"Exact export closure");
 await reject("missing bootstrap static input",()=>{const v=prepared();changeBoot(v,b=>delete b.static_inputs[Object.keys(b.static_inputs)[0]]);check(v);},"Exact restored closure");
 await reject("credential forwarding",()=>{const v=prepared();changeBoot(v,b=>b.transport.credential_forwarded=true);check(v);},"Artifact identity/token");
 await reject("wrong artifact API identity",()=>{const v=prepared(),api=clone(s.artifact);api.id++;v.files["artifact_api.json"]=jsonFile(api);changeBoot(v,b=>b.artifact_api=u.pin(v.files["artifact_api.json"]));check(v);},"Exact artifact API");
 await reject("false candidate family completion",()=>{const v=prepared();v.candidate_family_complete=true;check(v);},"No cold or candidate completion");
 await reject("cold receipt without source",()=>{const v=prepared();v.files["batches/batch-00/verified.json"]=jsonFile({});check(v);},"No receipt without source");
 await reject("index without all cold receipts",()=>{const v=prepared();v.files["source_index.json"]=jsonFile({});check(v);},"Index needs");
 await reject("aggregate receipt without all cold receipts",()=>{const v=prepared();v.files["verified.json"]=jsonFile({});check(v);},"Family needs");
 let streamCases=0;
 for(const len of[0,1,2,3,7,55,56,57,63,64,65,127,128,129,1023,1024,4097,65536]){
  const raw=Uint8Array.from({length:len},(_,i)=>(i*197+(i>>>3))&255),expected=u.sha(raw);
  for(const step of[1,7,63,64,65,511,65536]){
   const h=makeSHA();for(let i=0;i<len;i+=step)h.update(raw.subarray(i,Math.min(len,i+step)));ok(h.digest()===expected,"Stream hash equality");streamCases++;
  }
 }
 await reject("hash update after final",()=>{const h=makeSHA();h.digest();h.update(new Uint8Array());},"input/state");
 await reject("hash digest twice",()=>{const h=makeSHA();h.digest();h.digest();},"already finalized");
 await reject("hash input type",()=>makeSHA().update([1]),"input/state");
 return{format:"MAIN60-FORCING-COMPOSITION-RECOVERY-REGRESSION-V1",status:"PASS",synthetic_partial_only:true,actual_result_tested:false,
  certificate_or_source_or_native_replay:false,protocol_and_partial_cases:results.length,stream_hash_comparisons:streamCases,all_preinflate_guards_blocked_decoder:true,tests:results};
}
