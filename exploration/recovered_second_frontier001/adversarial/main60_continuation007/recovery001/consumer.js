// Read-only recovery of separate MAIN60_CONTINUATION007 stdout envelopes.
// No network, filesystem, native execution, ref mutation or certificate replay.
// eval(source) returns makeConsumer(codec, gitSha1). Dependencies are pinned below.
(function makeConsumer(codec, gitSha1) {
"use strict";
const BEGIN="MAIN60_CONTINUATION007_BEGIN ",END="MAIN60_CONTINUATION007_END";
const PREFIX="exploration/recovered_second_frontier001/adversarial/main60_continuation007";
const FRAME="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31";
const AUTH={bytes:24208,sha256:"023668cc1195ad08e18f21f7fcaf002583423d49d376c6a0b328000f192084c9",
 blob:"6f83fbb7fc119dc2e43dee3efe9a5d84bcd38b9c"};
const RUN={run:49001137500,attempt:1,head:"0d5d95b12994a611066bd6b4111ff99a24cd10e6",job:150717908125};
// Exact seed hashes were independently reconstructed in audit bd6ce5fdedeec2b89166a3f752b9751f890d2d8c.
const SEED_AUDIT={blob:"bd6ce5fdedeec2b89166a3f752b9751f890d2d8c",bytes:17108,
 sha256:"6ec39b1e4cb27954f6923e65a2519b17c4540c7504bcfed8ab3bbc72b54c68a2"};
const SEED_POS={bytes:10330196,sha256:"44ac592bf198faf17c0d73dcf320515bb5800a027156a104708d43252d9f9335"};
const SEED_ATT={bytes:4656101,sha256:"84e1882f2b2e12075f62cc1b81b8d5f2222676bdf701b439001f6b7dd33bec85"};
const ABC="ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/";
const BASE=[0,1,120],BEFORE=[4,31,33,60,62,91];
const VARIABLES=Array.from({length:125},(_,i)=>i).filter(i=>!BASE.includes(i)&&!BEFORE.includes(i));
function must(ok,why){if(!ok)throw Error(why);}
function integer(x,lo=0,hi=Number.MAX_SAFE_INTEGER){return Number.isSafeInteger(x)&&x>=lo&&x<=hi;}
function object(x){return x!==null&&typeof x==="object"&&!Array.isArray(x);}
function canonical(x){if(Array.isArray(x))return x.map(canonical);if(object(x)){const o={};for(const k of Object.keys(x).sort())Object.defineProperty(o,k,{value:canonical(x[k]),enumerable:true});return o;}return x;}
function same(a,b){return JSON.stringify(canonical(a))===JSON.stringify(canonical(b));}
function pyencode(x){return JSON.stringify(canonical(x)).replace(/[\u007f-\uffff]/g,c=>"\\u"+c.charCodeAt(0).toString(16).padStart(4,"0"))+"\n";}
function meta(bytes){return {bytes:bytes.length,sha256:codec.sha256Bytes(bytes)};}
function textMeta(s){return meta(codec.utf8Bytes(s));}
function pin(p){must(object(p)&&integer(p.bytes)&&typeof p.sha256==="string"&&/^[a-f0-9]{64}$/.test(p.sha256),"pin shape");return {bytes:p.bytes,sha256:p.sha256};}
function keys(o,want,label){must(object(o)&&same(Object.keys(o).sort(),want.slice().sort()),label+" keys");}
function utf8(b) {
 let out="";
 for(let i=0;i<b.length;){
  const c=b[i++];let n,cp,min;
  if(c<128){out+=String.fromCharCode(c);continue;}
  if(c>=194&&c<=223){n=1;cp=c&31;min=128;}
  else if(c>=224&&c<=239){n=2;cp=c&15;min=2048;}
  else if(c>=240&&c<=244){n=3;cp=c&7;min=65536;}
  else throw Error("invalid UTF8 lead");
  must(i+n<=b.length,"partial UTF8");
  while(n--){const z=b[i++];must((z&192)===128,"UTF8 continuation");cp=cp*64+(z&63);}
  must(cp>=min&&cp<=1114111&&!(cp>=55296&&cp<=57343),"invalid UTF8 scalar");
  out+=cp<65536?String.fromCharCode(cp):String.fromCharCode(55296+((cp-65536)>>10),56320+((cp-65536)&1023));
 }
 return out;
}
function b64encode(bytes) {
 let s="";
 for(let i=0;i<bytes.length;i+=3){const a=bytes[i],b=bytes[i+1],c=bytes[i+2];s+=ABC[a>>2]+ABC[((a&3)<<4)|((b||0)>>4)]+(i+1<bytes.length?ABC[((b&15)<<2)|((c||0)>>6)]:"=")+(i+2<bytes.length?ABC[c&63]:"=");}
 return s;
}
function b64decode(s,max) {
 must(typeof s==="string"&&s.length%4===0&&s.length<=4*Math.ceil(max/3),"base64 size");
 must(/^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$/.test(s),"base64 shape");
 const pad=s.endsWith("==")?2:s.endsWith("=")?1:0,out=new Uint8Array(s.length/4*3-pad);
 let j=0;
 for(let i=0;i<s.length;i+=4){const a=ABC.indexOf(s[i]),b=ABC.indexOf(s[i+1]),c=s[i+2]==="="?0:ABC.indexOf(s[i+2]),d=s[i+3]==="="?0:ABC.indexOf(s[i+3]);
  const v=(a<<18)|(b<<12)|(c<<6)|d;if(j<out.length)out[j++]=(v>>16)&255;if(j<out.length)out[j++]=(v>>8)&255;if(j<out.length)out[j++]=v&255;
 }
 must(b64encode(out)===s&&out.length<=max,"noncanonical base64");
 return out;
}
function strictJson(s) {
 must(typeof s==="string","JSON text");
 let p=0;
 const ws=()=>{while(p<s.length&&/[\t\n\r ]/.test(s[p]))p++;};
 function str(){must(s[p]==='"',"string start");const start=p++;while(p<s.length){const c=s[p++];if(c==='"')return JSON.parse(s.slice(start,p));if(c==="\\"){must(p<s.length,"escape EOF");p++;}else must(c.charCodeAt(0)>=32,"control string");}throw Error("string EOF");}
 function value(depth){must(depth<=64,"JSON depth");ws();const c=s[p];
  if(c==='"')return str();
  if(c==="{"){p++;ws();const out=Object.create(null),seen=new Set();if(s[p]==="}"){p++;return out;}while(true){ws();const k=str();must(!seen.has(k),"duplicate JSON key");seen.add(k);ws();must(s[p++]===":","object colon");out[k]=value(depth+1);ws();const q=s[p++];if(q==="}")return out;must(q===",","object delimiter");}}
  if(c==="["){p++;ws();const out=[];if(s[p]==="]"){p++;return out;}while(true){out.push(value(depth+1));ws();const q=s[p++];if(q==="]")return out;must(q===",","array delimiter");}}
  for(const [lit,v] of [["true",true],["false",false],["null",null]])if(s.slice(p,p+lit.length)===lit){p+=lit.length;return v;}
  const m=/^-?(?:0|[1-9]\d*)(?:\.\d+)?(?:[eE][+-]?\d+)?/.exec(s.slice(p));must(m,"JSON value");p+=m[0].length;const v=Number(m[0]);must(Number.isFinite(v),"nonfinite JSON");return v;
 }
 const out=value(0);ws();must(p===s.length,"JSON trailing bytes");return out;
}
function choose(n,k){if(n<k)return 0;let c=1;for(let i=1;i<=k;i++)c=c*(n-k+i)/i;return c;}
function decodeIndex(i){must(integer(i,0,7160244),"colex range");let rest=i,max=115,positions=[];for(let k=4;k>=1;k--){while(choose(max,k)>rest)max--;positions.push(max);rest-=choose(max,k);max--;}must(rest===0,"colex residual");return BASE.concat(positions.reverse().map(p=>VARIABLES[p])).sort((a,b)=>a-b);}
const FRAME_OBJECT={base_x:BASE,before_o6:BEFORE,variables:VARIABLES,degree:4,raw_positions:7160245,nonwinning_positions:7160234,quiet_positions:7154957,single_four_positions:5223,X_win_positions:11,quiet_fork_positions:54};
must(textMeta(pyencode(FRAME_OBJECT)).sha256===FRAME,"independent frame digest");
const LINES=(()=>{
 const result=[],seen=new Set();
 for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  const delta=[dx,dy,dz];if(!delta.some(Boolean)||delta.find(x=>x!==0)<0)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
   const start=[x,y,z],end=start.map((v,j)=>v+4*delta[j]);if(end.some(v=>v<0||v>4))continue;
   const line=Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz).sort((a,b)=>a-b);
   const k=line.join(",");if(!seen.has(k)){seen.add(k);result.push(line);}
  }
 }
 must(result.length===109,"109 independent lines");return result;
})();
function tactics(x){const X=new Set(x),O=new Set(BEFORE),holes=new Set();let won=false;for(const line of LINES){if(line.some(q=>O.has(q)))continue;const n=line.filter(q=>X.has(q)).length;if(n===5)won=true;else if(n===4)for(const q of line)if(!X.has(q))holes.add(q);}return {won,holes:[...holes].sort((a,b)=>a-b)};}
function rowWitness(item) {
 must(item.candidate_only===true&&item.public_checked===true&&item.frame_sha256===FRAME,"positive boundary");
 const x=decodeIndex(item.witness);must(same(x,item.witness_x),"positive colex");
 const row=item.row;must(Array.isArray(row)&&row.length===3&&Array.isArray(row[0])&&row[0].length===7,"row shape");
 must(row[0].every(q=>integer(q,0,124))&&same([...new Set(row[0])].sort((a,b)=>a-b),row[0]),"row O set");
 must(integer(row[1],0,2)&&Array.isArray(row[2])&&row[2].length===5&&row[2].every(m=>integer(m,0,33554431)),"row certificate shape");
 must(BEFORE.every(q=>row[0].includes(q))&&!row[0].some(q=>x.includes(q)),"actual positive board");
 const extra=row[0].filter(q=>!BEFORE.includes(q));must(extra.length===1,"positive reply");const q=extra[0],t=tactics(x);
 must(!t.won&&t.holes.length<=1&&(!t.holes.length||t.holes[0]===q),"mandatory positive reply");
 return {index:item.witness,reply:q,allocation:JSON.stringify(row),forced:t.holes.length===1};
}
function attemptWitness(item) {
 must(item.frame_sha256===FRAME&&["POSITIVE","UNKNOWN"].includes(item.result),"attempt boundary");
 const x=decodeIndex(item.index);must(same(x,item.x)&&integer(item.reply,0,124)&&!x.includes(item.reply)&&!BEFORE.includes(item.reply),"attempt actual board");
 const t=tactics(x);must(!t.won&&t.holes.length<=1&&(!t.holes.length||t.holes[0]===item.reply),"attempt mandatory reply");
 return {index:item.index,reply:item.reply,result:item.result};
}
function cleanLine(line){return line.replace(/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?Z /,"").replace(/\r$/,"");}
function scan(log) {
 must(typeof log==="string"&&codec.utf8Bytes(log).length<=32<<20,"log bound");
 const complete=[],incomplete=[];let active=null,n=0;
 for(const raw of log.split("\n")){n++;const line=cleanLine(raw);
  if(line.startsWith(BEGIN)){if(active)incomplete.push({start_line:active.start,reason:"superseded before END",chunks:active.chunks.length});const header=strictJson(line.slice(BEGIN.length));active={header,start:n,chunks:[],error:null};continue;}
  if(line===END){must(active,"unpaired END");must(!active.error,active.error);must(active.chunks.length>0,"empty envelope");complete.push({...active,end:n});active=null;continue;}
  if(active){if(!/^[A-Za-z0-9+/=]+$/.test(line)||line.length>4096){active.error="unexpected body line at "+n;}else active.chunks.push(line);}
 }
 if(active)incomplete.push({start_line:active.start,reason:active.error||"EOF before END",chunks:active.chunks.length});
 must(complete.length>=1&&complete.length<=4,"complete envelope count");
 return {complete,incomplete};
}
function gapCheck(report,label) {
 must(integer(report.covered,0,7160234)&&integer(report.retained_originals,0),"coverage shape "+label);
 must(object(report.remaining_by_flag),"remaining flags "+label);let total=0;
 for(const [k,n] of Object.entries(report.remaining_by_flag)){must(["0","1","2","3"].includes(k)&&integer(n,0,7160245),"flag count");total+=n;}
 must(report.remaining_by_flag["1"]===11&&total+report.covered===7160245,"coverage partition "+label);
}
function allowedName(name) {
 must(typeof name==="string"&&!name.startsWith("/")&&!name.split("/").some(p=>!p||p==="."||p==="..")&&!name.includes("\\"),"member path");
 const regular=["preparation.json","seed.json","union/report.json","zero_query.json","run_plan.json","run_result.json","progress.json","work/inputs.json","work/latest.json","latest/manifest.json","latest/report.json","new_positive.jsonl","new_attempts.jsonl"];
 must(regular.includes(name)||/^logs\/[A-Za-z0-9_.-]+\.log\.tail$/.test(name),"unexpected member");
}
function priorSummary(spec) {
 const p=spec.prior_006;
 must(p.run_id===48997856076&&p.head==="16b5c9a82541c7310fcc44d7f90e6461433bb8dc","prior run identity");
 return {run_id:p.run_id,head:p.head,
  reports:Object.fromEntries(["authority","preparation","seed","union","zero","worker_inputs","result"].map(k=>[k,pin(spec.files[p[k]])])),
  source_originals:31921,new_actual_originals:361,new_attempt_occurrences:384,
  final_originals:32282,final_covered:7090261,final_retained_originals:32087,
  max_reported_completed_round_rss_kib:211316,rss_ceiling_kib:245760,
  elapsed_driver_seconds:154.54292621900004,old_runtime_or_selector_or_lease_reused:false};
}
function validateEnvelope(piece,expected,spec,fixed) {
 const h=piece.header;keys(h,["json","gzip","members","candidate_only","complete_source"],"header");
 must(h.candidate_only===true&&h.complete_source===false&&integer(h.members,0,40),"header scope");
 pin(h.json);pin(h.gzip);must(h.json.bytes<=16<<20&&h.gzip.bytes<=17<<20,"envelope bounds");
 for(let i=0;i<piece.chunks.length-1;i++)must(piece.chunks[i].length===4096&&!piece.chunks[i].includes("="),"chunk boundary");
 const packed64=piece.chunks.join(""),packed=b64decode(packed64,17<<20);
 must(same(meta(packed),h.gzip),"gzip authentication");
 must(packed.length>=18&&packed[0]===31&&packed[1]===139&&packed[2]===8&&packed[3]===0,"deterministic gzip header");
 const raw=codec.gunzip64(packed64);must(same(meta(raw),h.json),"JSON authentication");
 const jsonText=utf8(raw),value=strictJson(jsonText);
 keys(value,["format","candidate_only","complete_source","source_run","source_head","inputs","files","diagnostics","fresh_union_available","fresh_union","latest_candidate_snapshot","source_or_opening_completion_claim"],"export");
 must(value.format==="MAIN60-CONTINUATION007-EXPORT-V1"&&value.candidate_only===true&&value.complete_source===false&&value.source_or_opening_completion_claim===false,"export scope");
 must(value.source_run===String(expected.run)&&value.source_head===expected.head,"run/head identity");
 must(same(value.inputs,fixed),"exact immutable input closure");
 must(object(value.files)&&Object.keys(value.files).length===h.members,"member count");
 const members={},jsons={};
 for(const [name,entry] of Object.entries(value.files)){
  allowedName(name);keys(entry,["bytes","sha256","encoding","content"],"member");
  must(entry.encoding==="base64"&&integer(entry.bytes,0,4<<20),"member encoding/size");
  const bytes=b64decode(entry.content,4<<20);must(same(meta(bytes),pin(entry)),"member hash "+name);
  members[name]={bytes,pin:meta(bytes)};
  if(name.endsWith(".json"))jsons[name]=strictJson(utf8(bytes));
 }
 const out=PREFIX+"/runs/actions-"+expected.run+"-"+expected.attempt;
 let prepared=null,seed=null,union=null,zero=null,journals={};
 if(jsons["preparation.json"]){
  const p=jsons["preparation.json"];must(p.format==="MAIN60-CONTINUATION007-PREPARATION-V1"&&p.candidate_only===true&&p.complete_source===false&&same(p.inputs,fixed),"preparation closure");
  const copies={};for(const [name,source] of Object.entries(spec.runtime_copies))copies[out+"/runtime/"+name]=pin(spec.files[source]);
  const provenance={format:"MAIN60-CONTINUATION007-PRIVATE-COPIES-V1",candidate_only:true,complete_source:false,mapping:spec.runtime_copies,source_inputs:fixed,old_runtime_or_lease_reused:false};
  copies[out+"/runtime/copied_inputs.json"]=textMeta(pyencode(provenance));must(same(p.copies,copies),"exact private copies");
  must(same(p.operational_premise.receipt,pin(spec.files[spec.operational_receipt]))&&p.operational_premise.historical_runtime_equivalence===true&&p.operational_premise.historical_smoke_originals===31&&p.operational_premise.no_historical_generated_path_or_lease_reused===true,"operational premise");
  must(same(p.prior_candidate_run,priorSummary(spec)),"exact prior candidate evidence");
  prepared={...fixed,[out+"/preparation.json"]:members["preparation.json"].pin,...copies};
 }
 if(jsons["seed.json"]){
  must(prepared,"seed without preparation");seed=jsons["seed.json"];
  must(seed.format==="MAIN60-CONTINUATION007-SEED-V1"&&seed.candidate_only===true&&seed.complete_source===false&&same(seed.inputs,prepared),"seed closure");
  must(seed.original_records===32282&&seed.duplicate_originals===0&&same(seed.positive_prefix,SEED_POS)&&same(seed.positive_checkpoints,spec.positive_checkpoints),"positive seed");
  must(seed.attempt_records===29435&&same(seed.attempt_prefix,SEED_ATT)&&seed.raw_attempt_bytes===12356000&&seed.raw_attempt_sha256==="fb03d10f3de817643fcc703d4d0b69c5b033cf3c4a6e3e018f6ee4d602edd9a1","attempt seed");
  must(same(seed.attempt_checkpoints,spec.attempt_checkpoints)&&seed.attempt_target_count===28358&&seed.attempt_counts_sha256==="2905e1bac47deee51a8a30da25c65ba2fc41faa0bdefff0035bee76b747c09d6","scheduling counts");
  must(seed.attempts_are_scheduling_only===true&&seed.compact_hints_preserve_all_occurrences===true&&seed.worker_lease_or_selector_seeded===false&&seed.union_coverage_claim===false,"seed scope");
 }
 for(const [name,kind,field] of [["new_positive.jsonl","positive","positive_prefix"],["new_attempts.jsonl","attempts","attempt_prefix"]]){
  if(!members[name])continue;must(seed,"journal without seed");const b=members[name].bytes;let cut=b.length;
  if(cut&&b[cut-1]!==10){while(cut&&b[cut-1]!==10)cut--;}
  const complete=utf8(b.slice(0,cut)),lines=complete?complete.slice(0,-1).split("\n"):[];must(lines.length<=1536,"new records bound");
  const rows=[],allocations=new Set();let forced=0;
  for(const line of lines){must(line.length&&codec.utf8Bytes(line).length<=65536,"journal line bound");const item=strictJson(line),v=kind==="positive"?rowWitness(item):attemptWitness(item);rows.push(v);if(kind==="positive"){must(!allocations.has(v.allocation),"duplicate new allocation");allocations.add(v.allocation);if(v.forced)forced++;}}
  const diagnostic=value.diagnostics[kind==="positive"?"positive.jsonl":"attempts.jsonl"];
  if(diagnostic){must(same(diagnostic.seed,seed[field])&&diagnostic.new_bytes===b.length&&diagnostic.complete_new_records===lines.length&&diagnostic.partial_final_bytes===b.length-cut,"journal diagnostics");must(pin(diagnostic.full).bytes===seed[field].bytes+b.length,"full journal length");}
  journals[kind]={bytes:b.length,complete_records:lines.length,partial_final_bytes:b.length-cut,forced_witnesses:forced,positive_attempts:kind==="attempts"?rows.filter(x=>x.result==="POSITIVE").length:undefined,records:rows};
 }
 if(jsons["union/report.json"]){
  union=jsons["union/report.json"];must(seed&&union.format==="MAIN60-CONTINUATION007-FRESH-UNION-V1"&&union.candidate_only===true&&union.complete_source===false,"union scope");
  must(same(union.inputs,prepared)&&same(union.seed,members["seed.json"].pin),"union closure");gapCheck(union,"union");
  must(union.input_originals===32282&&union.covered===7090261&&union.retained_originals===32087&&same(union.smoke_prefix,spec.expected_smoke_prefix)&&same(union.previous_union_prefix,spec.expected_prior_union),"fresh union counts");
  must(union.statistics.probes===32282&&union.rss_ceiling_kib===245760&&union.runtime_restored===true&&union.no_old_selector_or_source_validity_premise===true,"union operational result");
  for(const key of ["before_clear","after_clear","final_rss"])must(integer(union[key].current_rss_kib,0,245760),"union RSS");
  keys(union.files,["selector.bin","flags.bin","retained.json"],"union files");for(const p of Object.values(union.files))pin(p);
  must(union.files["selector.bin"].bytes===28640980&&union.files["flags.bin"].bytes===7160245,"union full-array sizes");
  must(Array.isArray(union.loaded_repository_files)&&same([...new Set(union.loaded_repository_files)].sort(),union.loaded_repository_files)&&union.loaded_repository_files.every(n=>prepared[n]),"loaded union closure");
 }
 must(value.fresh_union_available===(union!==null),"union availability");
 if(union)must(same(value.fresh_union,Object.fromEntries(["input_originals","covered","retained_originals","remaining_by_flag","smoke_prefix"].map(k=>[k,union[k]]))),"union compact summary");else must(value.fresh_union===null,"unexpected compact union");
 if(jsons["work/inputs.json"]){const lease=jsons["work/inputs.json"];must(lease.format==="SHARED-EARLY0-MAIN60-DISCOVERY-INPUTS-V1"&&prepared&&same(lease.frame,FRAME_OBJECT),"worker lease");must(object(lease.inputs)&&Object.entries(lease.inputs).every(([n,p])=>same(prepared[n],p)),"worker fresh pin closure");}
 if(jsons["zero_query.json"]){
  zero=jsons["zero_query.json"];must(union&&jsons["work/inputs.json"],"zero prerequisites");
  must(zero.format==="MAIN60-CONTINUATION007-ZERO-QUERY-PASS-V1"&&zero.candidate_only===true&&zero.complete_source===false&&same(zero.inputs,prepared),"zero closure");
  must(same(zero.union_report,members["union/report.json"].pin)&&same(zero.worker_lease,members["work/inputs.json"].pin)&&zero.covered===union.covered&&zero.retained_originals===union.retained_originals,"zero exact reports");
  must(zero.all_selector_flags_and_rows_equal===true&&zero.original_seed_unchanged===true&&zero.snapshot.startsWith(out+"/work/snapshots/pass"),"zero exact equality");pin(zero.snapshot_manifest);
 }
 if(jsons["run_plan.json"]){const p=jsons["run_plan.json"];must(seed&&p.format==="MAIN60-CONTINUATION007-RUN-PLAN-V1"&&p.candidate_only===true&&p.complete_source===false&&same(p.inputs,prepared)&&same(p.seed,members["seed.json"].pin)&&same(p.limits,spec.limits)&&same(p.profile,spec.profile),"run plan");}
 let latest=null;
 if(jsons["latest/manifest.json"]){
  must(jsons["work/latest.json"]&&jsons["latest/report.json"],"latest prerequisites");
  const m=jsons["latest/manifest.json"],r=jsons["latest/report.json"],ref=jsons["work/latest.json"];
  must(m.candidate_only===true&&m.complete_source===false&&same(ref.manifest,members["latest/manifest.json"].pin),"snapshot manifest");
  keys(m.files,["table.json","table.coverage","classification.bin","report.json"],"snapshot files");for(const p of Object.values(m.files))pin(p);
  must(same(m.files["report.json"],members["latest/report.json"].pin)&&m.files["table.coverage"].bytes===28640980&&m.files["classification.bin"].bytes===7160245,"snapshot payload metadata");
  must(r.candidate_only===true&&r.complete_source===false&&integer(r.current_rss_kib,0,245760)&&ref.snapshot.startsWith(out+"/work/snapshots/pass"),"snapshot scope");
  gapCheck(r,"latest");if(union)must(r.covered>=union.covered,"snapshot monotonic");
  latest={snapshot:ref.snapshot,manifest:ref.manifest,covered:r.covered,retained_originals:r.retained_originals,remaining_by_flag:r.remaining_by_flag};
 }
 must(same(value.latest_candidate_snapshot,latest),"latest compact summary");
 const rr=jsons["run_result.json"];
 if(rr){
  must(rr.format==="MAIN60-CONTINUATION007-RUN-RESULT-V1"&&rr.candidate_only===true&&rr.complete_source===false&&rr.rounds_requested===3&&integer(rr.rounds_passed,0,3)&&Array.isArray(rr.rounds)&&rr.rounds.length===rr.rounds_passed&&same(rr.profile,spec.profile),"run result");
  must(rr.error===null||typeof rr.error==="string","run error");
  let previous=union?union.covered:0;
  for(let i=0;i<rr.rounds.length;i++){const r=rr.rounds[i];gapCheck(r,"round");must(r.round===i+1&&integer(r.queries,0,512)&&integer(r.positive_queries,0,r.queries)&&r.covered>=previous&&integer(r.rss,0,245760),"bounded round");previous=r.covered;
   must(r.parameters.seed===spec.profile.seeds[i]&&same(r.parameters.axes,spec.profile.axes)&&r.parameters.growth===0&&r.parameters.options===256&&r.parameters.local_calls===300000&&r.parameters.per_query===1&&r.parameters.search_budget_seconds===170&&r.parameters.reconstruction_budget_seconds===600,"round parameters");
  }
  if(jsons["progress.json"])must(same(jsons["progress.json"].rounds,rr.rounds),"round progress");
  if(rr.error===null)must(zero&&union,"successful run prerequisites");
 }
 if(expected.requireSuccessful){must(rr&&rr.error===null&&zero&&union&&latest,"successful recovery");must(!Object.keys(value.diagnostics).some(k=>k.endsWith("_validation_error")),"driver diagnostic rejection");}
 return {
  header:h,start_line:piece.start,end_line:piece.end,gzip_base64:packed64,raw_json:jsonText,files:members,value,
  summary:{source_run:value.source_run,source_head:value.source_head,members:h.members,immutable_inputs:Object.keys(fixed).length,
   prepared_inputs:prepared?Object.keys(prepared).length:null,seed_originals:seed?seed.original_records:null,
   fresh_union:union?{covered:union.covered,retained_originals:union.retained_originals,remaining_by_flag:union.remaining_by_flag}:null,
   zero_query_agreement:zero!==null,latest_candidate_snapshot:latest,rounds_passed:rr?rr.rounds_passed:null,
   queries_in_completed_rounds:rr?rr.rounds.reduce((n,r)=>n+r.queries,0):null,
   positives_in_completed_rounds:rr?rr.rounds.reduce((n,r)=>n+r.positive_queries,0):null,
   maximum_completed_round_rss_kib:rr&&rr.rounds.length?Math.max(...rr.rounds.map(r=>r.rss)):null,
   measured_search_gain:union&&latest?latest.covered-union.covered:null,
   final_original_records:seed&&journals.positive?seed.original_records+journals.positive.complete_records:null,
   final_scheduling_occurrences:seed&&journals.attempts?seed.attempt_records+journals.attempts.complete_records:null,
   run_error:rr?rr.error:null,journals:Object.fromEntries(Object.entries(journals).map(([k,v])=>[k,Object.fromEntries(Object.entries(v).filter(([n])=>n!=="records"))])),
   source_completion:false,opening_completion:false,
   coverage_recomputed_by_consumer:false,certificate_replay_by_consumer:false},
  journal_records:journals
 };
}
function decode(log,expected) {
 must(object(expected)&&Number(expected.run)===RUN.run&&expected.attempt===RUN.attempt&&expected.head===RUN.head,"trusted fixed run identity");
 if(expected.job!==undefined)must(expected.job===RUN.job,"trusted job identity");
 must(typeof expected.authorityRaw==="string"&&same(textMeta(expected.authorityRaw),{bytes:AUTH.bytes,sha256:AUTH.sha256}),"external authority SHA");
 must(gitSha1.gitBlob(expected.authorityRaw)===AUTH.blob,"external authority Git blob");
 const spec=strictJson(expected.authorityRaw);must(spec.format==="MAIN60-VERIFIED-MEMORY-CONTINUATION007-AUTHORITY-V1"&&spec.prefix===PREFIX&&Object.keys(spec.files).length===63,"authority shape");
 const fixed=Object.fromEntries(Object.entries(spec.files).map(([n,p])=>[n,pin(p)]));fixed[PREFIX+"/authority.json"]={bytes:AUTH.bytes,sha256:AUTH.sha256};
 const parsed=scan(log),results=parsed.complete.map(p=>validateEnvelope(p,expected,spec,fixed));
 if(expected.expectedCompleteEnvelopes!==undefined)must(results.length===expected.expectedCompleteEnvelopes,"expected separate envelope count");
 const comparisons=[];for(let i=1;i<results.length;i++){
  const a=results[i-1],b=results[i],names=new Set([...Object.keys(a.files),...Object.keys(b.files)]),changed=[];
  for(const n of [...names].sort())if(!a.files[n]||!b.files[n]||!same(a.files[n].pin,b.files[n].pin))changed.push(n);
  comparisons.push({from:i-1,to:i,identical_gzip:same(a.header.gzip,b.header.gzip),identical_json:same(a.header.json,b.header.json),changed_members:changed});
 }
 if(expected.requireIdentical)must(comparisons.every(x=>x.identical_gzip&&x.identical_json&&!x.changed_members.length),"envelope divergence");
 return {format:"MAIN60-CONTINUATION007-RECOVERY-V1",complete_envelopes:results.length,incomplete_envelopes:parsed.incomplete,
  envelope_comparisons:comparisons,selected_envelope:results.length-1,envelopes:results,
  summary:results[results.length-1].summary,candidate_only:true,complete_source:false};
}
return {decode,strictJson,b64decode,b64encode,utf8,scan,decodeIndex,rowWitness,attemptWitness,independent_lines:LINES.map(x=>x.slice()),
 constants:{authority:AUTH,run:RUN,seed_audit:SEED_AUDIT,frame:FRAME,prefix:PREFIX,seed_positive:SEED_POS,seed_attempts:SEED_ATT}};
})
