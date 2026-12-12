// Read-only recovery of separate MAIN60_XY_ENRICHMENT001 stdout envelopes.
// No network, filesystem, native execution, ref mutation or certificate replay.
// eval(source) returns makeConsumer(codec, gitSha1). Dependencies are pinned below.
(function makeConsumer(codec, gitSha1) {
"use strict";
const BEGIN="MAIN60_XY_ENRICHMENT002_BEGIN ",CHUNK="MAIN60_XY_ENRICHMENT002_CHUNK ",END="MAIN60_XY_ENRICHMENT002_END ";
const PREFIX="exploration/recovered_second_frontier001/adversarial/main60_xy_enrichment002";
const FRAME="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31";
const AUTH={bytes:43388,sha256:"6df2f28bf1719db65a101b5b10c2f395820c72634dc6cde46ff92393dcba4ee6",blob:"ef4e5e5abb9e719287bceb91cdcb91242b957159"};
const RUN={run:49024954626,attempt:1,head:"66acf82e78fc5e21da665c7fed861545e12162fb",job:150795200511};
const BASELINE_ROWS={bytes:2522336,sha256:"c4560cc7de4f9a44a405aa2ea1eeb75c3bdbf547f1da9caf2d6277bfc2d3d2ad"};
const LIMITS={rss_kib:245760,rebuild_seconds:600,proposal_seconds:170,donor_proposals_per_pass:4096,passes:3,native_queries:0,child_timeout_seconds:900,run_budget_seconds:3900};
const DONOR_SEED_POS={bytes:11242455,sha256:"2153c6ab1b12484a9be400519d50066cdf0c636a28a839e22e45f99364e088f5"};
const SELECTOR={bytes:28640980,sha256:"69961df8ede97f1e2e1b8e98869cbc1cfa6d4cbdfc2ae1854b37d7daed1e83c3"};
const RETAINED={bytes:3132634,sha256:"71a3034361728d31f6451afd0408af6a79edfa9ed368b554e8f97a6945f2188b"};
const FLAGS={bytes:7160245,sha256:"1fb670d62cdf6d7c043e8c466bd3c16fa062f0db29fb47b3652871670d33fb58"};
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
 const shapePad=s.endsWith("==")?2:s.endsWith("=")?1:0;let shapeOK=true;
 for(let i=0;i<s.length;i++){const c=s.charCodeAt(i);if(i<s.length-shapePad){if(!((c>=65&&c<=90)||(c>=97&&c<=122)||(c>=48&&c<=57)||c===43||c===47))shapeOK=false;}else if(c!==61)shapeOK=false;}
 must(shapeOK,"base64 shape");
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

const RANK=new Map(VARIABLES.map((p,i)=>[p,i]));
const LIVE=LINES.filter(e=>e.every(p=>!BEFORE.includes(p)));
const memo=new Map();
function xy(p){must(integer(p,0,124),"XY cell");return 25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;}
function indexOf(x){const q=x.filter(p=>!BASE.includes(p)).sort((a,b)=>a-b);must(q.length===4&&q.every(p=>RANK.has(p)),"colex frame");return q.reduce((n,p,k)=>n+choose(RANK.get(p),k+1),0);}
function mirrorIndex(i){return indexOf(decodeIndex(i).map(xy));}
function transpose(m){let n=0;for(let u=0;u<5;u++)for(let v=0;v<5;v++)if(m&(1<<(5*u+v)))n|=1<<(5*v+u);return n;}
function image(row){return [row[0].map(xy).sort((a,b)=>a-b),[1,0,2][row[1]],row[2].map(m=>row[1]===2?transpose(m):m)];}
function classification(i){
 if(memo.has(i))return memo.get(i);
 const x=decodeIndex(i),X=new Set(x),holes=new Set(),tails=[];let won=false;
 for(const e of LIVE){const t=e.filter(p=>!X.has(p));if(!t.length)won=true;else if(t.length===1)holes.add(t[0]);else if(t.length===2)tails.push(t);}
 must(holes.size<=1||won,"multiple-hole frame");
 let kind=won?1:holes.size?2:0,allowed=null;
 if(!kind)for(let a=0;a<tails.length;a++)for(let b=0;b<a;b++){
  const u=tails[a],v=tails[b];if(same(u,v)||!u.some(p=>v.includes(p)))continue;
  kind=3;const set=new Set([...u,...v]);allowed=allowed===null?set:new Set([...allowed].filter(p=>set.has(p)));
 }
 const r={kind,holes:[...holes].sort((a,b)=>a-b),allowed:allowed===null?null:[...allowed].sort((a,b)=>a-b)};
 memo.set(i,r);return r;
}
function actualWitness(z){
 const basic=rowWitness(z),c=classification(z.witness),X=new Set(z.witness_x),O=new Set(z.row[0]);
 must(c.kind!==1&&(!c.allowed||c.allowed.includes(basic.reply)),"fork-safe actual reply");
 for(let p=0;p<125;p++){
  const x=Math.floor(p/25),y=Math.floor(p/5)%5,t=p%5;
  const slot=z.row[1]===0?25*y+5*t+x:z.row[1]===1?25*x+5*t+y:p;
  if(z.row[2][slot%5]&(1<<Math.floor(slot/5)))must(!X.has(p)&&!O.has(p),"reserved support intersects actual board");
 }
 return {...basic,kind:c.kind};
}
function baselineSet(rows){
 must(Array.isArray(rows)&&rows.length===35137,"baseline original count");
 const raw=JSON.stringify(rows)+"\n";
 must(same(textMeta(raw),BASELINE_ROWS),"exact ordered baseline allocations");
 const set=new Set(rows.map(row=>JSON.stringify(row)));must(set.size===35137,"baseline allocation uniqueness");
 return set;
}
function baselineFromPieces(spec,texts){
 must(Array.isArray(texts)&&texts.length===13&&spec.positive_pieces.length===14,"historical donor piece count");
 const rows=[],seen=new Set();
 for(let k=0;k<texts.length;k++){
  const raw=texts[k],name=spec.positive_pieces[k];
  must(typeof raw==="string"&&same(textMeta(raw),pin(spec.files[name]))&&gitSha1.gitBlob(raw)===spec.files[name].git_blob,"baseline piece authentication");
  must(raw.endsWith("\n"),"complete baseline journal");
  for(const line of raw.slice(0,-1).split("\n")){
   const z=strictJson(line);const w=actualWitness(z);must(!seen.has(w.allocation),"duplicate baseline original");seen.add(w.allocation);rows.push(z.row);
  }
 }
 baselineSet(rows);return rows;
}
function scope(x,format,label){
 must(object(x)&&x.candidate_only===true&&x.complete_source===false&&(!format||x.format===format),label+" scope");
 if("source_or_opening_completion_claim" in x)must(x.source_or_opening_completion_claim===false,label+" no source claim");
}
function shapePinMap(x){must(object(x),"pin map");for(const [n,p] of Object.entries(x)){safePath(n);pin(p);}}
function safePath(name){must(typeof name==="string"&&name&&!name.startsWith("/")&&!name.includes("\\")&&!name.split("/").some(p=>!p||p==="."||p===".."),"safe path");}
function loaded(list,prepared){
 must(Array.isArray(list)&&same(list,[...new Set(list)].sort()),"loaded modules unique/sorted");
 must(list.every(n=>n.endsWith(".py")&&prepared[n]),"loaded module closure");
}
function rss(z){must(object(z)&&integer(z.current_rss_kib,0,245760),"live RSS bound");}
function stream(z){
 must(object(z)&&z.bytes===28640980&&z.chunk_tokens===16384&&z.max_buffer_bytes===65536&&z.rss_interval_tokens===1048576,"bounded selector buffer");
 must(Array.isArray(z.live_chunk_rss_samples)&&z.live_chunk_rss_samples.length===8,"full selector live RSS samples");
 z.live_chunk_rss_samples.forEach(rss);
}
function baseReport(b){
 must(object(b)&&b.input_originals===43826&&b.covered===7151149&&b.retained_originals===43631,"fresh baseline counts");
 must(same(b.selector,SELECTOR)&&same(b.retained_rows,RETAINED)&&same(b.classification,FLAGS)&&same(b.remaining_by_flag,{"0":5915,"1":11,"2":3165,"3":5}),"fresh baseline exact payloads");
 stream(b.stream);
 must(b.statistics.probes===43826&&b.statistics.committed_originals===43631&&b.statistics.fresh_native_witnesses===43631&&b.statistics.fresh_public_witnesses===0,"baseline original-only statistics");
}
function mergePins(...values){
 const r={};for(const value of values){shapePinMap(value);for(const [n,p] of Object.entries(value)){must(!r[n]||same(r[n],pin(p)),"contradictory closure "+n);r[n]=pin(p);}}return r;
}
function priorFresh(spec,rawRefs){
 keys(rawRefs,["fresh_authority","bootstrap","lease","verified","manifest","completion","remaining"],"historical reference texts");
 const previous=spec.prior_xy,refs={};
 for(const [role,raw] of Object.entries(rawRefs)){
  const path=previous[role],p=spec.files[path];
  must(typeof raw==="string"&&p&&same(textMeta(raw),pin(p))&&gitSha1.gitBlob(raw)===p.git_blob,"exact historical "+role);
  refs[role]=strictJson(raw);
 }
 const fp="exploration/recovered_second_frontier001/components/main60_xy_fresh_check001",fr=fp+"/runs/actions-49020563251-1";
 const sp="exploration/recovered_second_frontier001/adversarial/main60_xy_enrichment001/runs/actions-49012155102-1";
 must(previous.fresh_run===fr&&previous.fresh_authority===fp+"/authority.json"&&previous.fresh_checker===fp+"/check.py","historical namespace");
 const aliases={bootstrap:"bootstrap.json",lease:"inputs.json",verified:"verified.json",manifest:"manifest.json",completion:"completion.json",remaining:"check/remaining.json"};
 for(const [role,suffix] of Object.entries(aliases))must(previous[role]===fr+"/"+suffix,"historical role path");
 must(previous.source_census===sp+"/census.json"&&previous.source_positive===sp+"/work/positive.jsonl"&&previous.source_events===sp+"/work/events.jsonl","historical source roles");
 const a=refs.fresh_authority,b=refs.bootstrap,l=refs.lease,r=refs.verified,m=refs.manifest,c=refs.completion,rem=refs.remaining;
 scope(a,"MAIN60-XY-FRESH-CHECK-AUTHORITY-V1","historical authority");
 must(Object.keys(a.files).length===117&&a.prefix===fp,"historical static closure");
 const oldFixed=mergePins(a.files,{[previous.fresh_authority]:textMeta(rawRefs.fresh_authority)});
 must(Object.keys(oldFixed).length===118&&same(textMeta(rawRefs.fresh_authority),pin(spec.files[previous.fresh_authority])),"historical118");
 for(const [n,p] of Object.entries(oldFixed))must(spec.files[n]&&same(pin(spec.files[n]),p),"historical pin retained");
 scope(b,"MAIN60-XY-FRESH-CHECK-BOOTSTRAP-V1","historical bootstrap");
 must(same(b.inputs,oldFixed)&&Object.keys(b.original_source_inputs).length===105&&Object.keys(b.source_records).length===18&&Object.keys(b.restored_generated).length===13,"historical bootstrap closures");
 must(b.failed_output_and_lease_preserved===true&&b.worker_or_saved_selector_resumed===false&&b.native_queries===0&&b.search_passes===0,"historical bootstrap boundary");
 must(b.original_failure.original_run_failed===true&&b.original_failure.original_fresh_final_reconstruction_passed===false&&b.original_failure.original_source_run===49012155102&&b.original_failure.original_source_job===150753762903&&b.original_failure.original_source_head==="516834451056c011452d2bcf6402ddc59f122d4f"&&b.original_failure.observed_timeout_seconds===600&&b.original_failure.new_rows_requiring_fresh_replay===8689,"original failure preserved");
 const prelease=mergePins(oldFixed,b.original_source_inputs,b.source_records,b.restored_generated,{[previous.bootstrap]:textMeta(rawRefs.bootstrap)});
 must(Object.keys(prelease).length===150,"historical150");
 scope(l,"MAIN60-XY-RECOVERY-FRESH-CHECK-LEASE-V1","historical lease");
 must(same(l.inputs,prelease)&&same(l.original_failed_run,b.original_failure)&&same(l.original_lease,b.original_lease)&&same(l.limits,a.limits),"historical exact lease");
 must(l.no_saved_selector_input===true&&l.no_search_phase===true&&l.original_lease_authenticated_not_resumed===true,"historical lease boundary");
 const oldCurrent=mergePins(prelease,{[previous.lease]:textMeta(rawRefs.lease)});
 must(Object.keys(oldCurrent).length===151,"historical151");
 scope(r,"MAIN60-XY-RECOVERY-FRESH-CHECK-V1","successful historical receipt");
 must(same(r.inputs,oldCurrent)&&same(r.original_source_inputs,b.original_source_inputs)&&same(r.original_failure,b.original_failure)&&same(r.original_lease,b.original_lease),"historical receipt closure");
 for(const key of ["complete_fresh_candidate_reconstruction","original_failed_result_unchanged","original_failed_lease_unchanged","all_new_originals_freshly_rechecked","original_candidate_gain_claim_freshly_reproduced","runtime_restored","loaded_repository_python_inputs_bound","live_RSS_check_after_each_accepted_row","final_full_gc"])must(r[key]===true,"historical "+key);
 must(r.saved_selectors_used===false&&r.source_or_opening_completion_claim===false&&r.native_queries===0&&r.search_phases_reexecuted===0,"historical no search/claim");
 must(r.input_originals===43826&&r.retained_originals===43631&&r.covered===7151149&&r.new_originals===8689&&r.new_candidate_positions===39897&&r.remaining_required===9085,"historical counts");
 must(same(r.remaining_by_flag,{"0":5915,"1":11,"2":3165,"3":5})&&r.initial_required_zeros===48982&&r.intersection_count===7087&&r.possible_exact_gain===41895&&r.useful_donor_count===14305,"historical census");
 must(r.resolved_donors===10636&&r.donor_proposals_started===10637&&r.selected_donors_exhausted===false&&r.symmetry_target_reached===false,"historical unfinished donor set");
 must(r.gc_cadence===64&&r.rss_ceiling_kib===245760&&r.setup_deadline_seconds===600&&r.child_timeout_seconds===900,"historical bounds");rss(r.final_rss);
 must(same(r.statistics,{Hall_rows:45773,committed_originals:43631,fallback_matchings:0,fresh_native_witnesses:43631,fresh_public_witnesses:8689,probes:45773}),"historical counters");
 const journals={"positive.jsonl":pin(b.source_records[previous.source_positive]),"events.jsonl":pin(b.source_records[previous.source_events])};
 must(same(l.journals,journals)&&same(r.journals,journals)&&same(r.fresh_check_lease,textMeta(rawRefs.lease))&&same(r.census,b.source_records[previous.source_census])&&same(r.seed,b.source_records[sp+"/seed.json"]),"historical byte links");
 must(same(journals["positive.jsonl"],{bytes:5760370,sha256:"2a4e08fdc90ebae6366c8a3f9f74e4e61a0afefc484ffff37211d50ed6dcd3e0"}),"historical new prefix");
 must(same(r.journal_chain_tips,{positive:"1a2b52bf564d3c6891601a6b9b6d5cf46bb376cfb34584b09f97327d4e649fd4",events:"6e73faef35e9c7614642257c710545b5f59c11c6708aecab948d0c9131c46f67"}),"historical chain tips");
 must(r.baseline.input_originals===35137&&r.baseline.covered===7111252&&r.baseline.retained_originals===34942,"historical donor prefix");
 keys(r.files,["baseline_selector.bin","baseline_retained.json","selector.bin","classification.bin","retained.json","remaining.json"],"historical array pins");
 must(same(r.files["selector.bin"],SELECTOR)&&same(r.files["classification.bin"],FLAGS)&&same(r.files["retained.json"],RETAINED)&&same(r.files["remaining.json"],textMeta(rawRefs.remaining)),"historical full array pins");
 loaded(r.loaded_repository_python,oldCurrent);
 scope(m,"MAIN60-XY-RECOVERY-FRESH-CHECK-MANIFEST-V1","historical manifest");
 must(same(m.files,{...Object.fromEntries(Object.entries(r.files).map(([n,p])=>["check/"+n,p])),"verified.json":textMeta(rawRefs.verified)}),"historical exact manifest");
 scope(c,"MAIN60-XY-RECOVERY-FRESH-CHECK-COMPLETION-V1","historical completion");
 must(same(c.inputs,oldFixed)&&c.output===fr&&c.fresh_reconstruction_passed===true&&c.successful_check_step_required_by_workflow===true&&c.source_or_opening_completion_claim===false&&c.native_queries===0&&c.search_phases_reexecuted===0,"historical completion boundary");
 must(String(c.new_source_run)==="49020563251"&&String(c.new_source_attempt)==="1"&&c.new_source_head==="9d5c826fe8e45a7f7f7035d1b983c7fa408360a9"&&c.original_fresh_final_reconstruction_passed===false&&c.original_source_run===49012155102&&c.original_source_job===150753762903&&c.original_source_head==="516834451056c011452d2bcf6402ddc59f122d4f","historical run identities");
 must(same(c.verified,textMeta(rawRefs.verified))&&same(c.manifest,textMeta(rawRefs.manifest))&&same(c.fresh_candidate,{input_originals:43826,retained_originals:43631,covered:7151149,remaining_required:9085,remaining_by_flag:{"0":5915,"1":11,"2":3165,"3":5}}),"historical completion links");
 scope(rem,null,"historical remaining");
 for(const [key,count] of [["indices",9085],["intersection",7087],["selected_donors_not_resolved",3669]])must(Array.isArray(rem[key])&&rem[key].length===count&&same(rem[key],[...new Set(rem[key])].sort((a,b)=>a-b)),"historical sorted "+key);
 const u=new Set(rem.indices);must(rem.indices.every(i=>integer(i,0,7160244))&&rem.intersection.every(i=>u.has(i)),"historical remaining subset");
 const summary={original_failed_source_preserved:true,successful_fresh_run:49020563251,successful_fresh_job:150780937624,successful_fresh_head:"9d5c826fe8e45a7f7f7035d1b983c7fa408360a9",fresh_receipt:textMeta(rawRefs.verified),old_inputs:105,fresh_inputs:151,input_originals:43826,retained_originals:43631,covered:7151149,remaining_required:9085,possible_new_self_XY_gain:1998,old_fresh_output_modified:false,historical_check_or_search_reexecuted:false,saved_selector_or_retained_arrays_loaded:false,source_or_opening_completion_claim:false};
 return {summary,inputs:oldCurrent,bootstrap_pin:textMeta(rawRefs.bootstrap),bootstrap_raw:rawRefs.bootstrap,remaining:rem,positive_pin:journals["positive.jsonl"]};
}
function geometry(g){
 const expected={format:"MAIN60-XY-GEOMETRY-V1",candidate_only:true,complete_source:false,base_x:BASE,before_o6:BEFORE,raw_positions:7160245,counts_by_flag:[7154957,11,5223,54],motion:Array.from({length:125},(_,p)=>xy(p)),axis_map:[1,0,2],lines:109,planar_slots:375,pointwise_fixed_frame:true,tactical_classification_equivariant:true,actual_public_certificate_replay:false};
 must(same(g,expected),"exact geometry report");
 const all=new Set(LINES.map(e=>e.join(",")));must(LINES.every(e=>all.has(e.map(xy).sort((a,b)=>a-b).join(","))),"independent 109-line motion");
}
function validateCensus(c,prior){
 scope(c,"MAIN60-XY002-FRESH-CENSUS-V1","census");
 must(c.baseline_originals===43826&&c.baseline_covered===7151149&&c.baseline_retained===43631&&c.native_queries===0&&c.source_or_opening_completion_claim===false,"census boundary");
 must(Array.isArray(c.zeros)&&c.zeros.length===9085,"all initial zeros");
 const U=new Set(),donors=new Map(),counts={0:0,2:0,3:0},mirrors=new Map();
 let prev=-1;
 for(const z of c.zeros){must(Array.isArray(z)&&z.length===3&&integer(z[0],0,7160244)&&z[0]>prev&&integer(z[2],0,34942),"census zero order/token");prev=z[0];const j=mirrorIndex(z[0]);must(z[1]===j&&mirrorIndex(j)===z[0],"independent colex involution");U.add(z[0]);mirrors.set(z[0],z);const kind=classification(z[0]).kind;must(kind!==1,"excluded win not zero");counts[kind]++;must(classification(j).kind===kind,"tactical equivariance");}
 const I=[];
 for(const [i,j,t] of c.zeros){
  must((t===0)===U.has(j),"mirror zero membership");if(t===0)I.push(i);else {let z=donors.get(t);if(!z){z=[t,0,i];donors.set(t,z);}z[1]++;}
 }
 const ordered=[...donors.values()].sort((a,b)=>b[1]-a[1]||a[2]-b[2]||a[0]-b[0]);
 must(same(counts,{"0":5915,"2":3165,"3":5})&&same(c.remaining_by_flag,counts),"independent zero flags");
 must(same(c.intersection,I)&&same(c.donors,ordered),"exact intersection/donor census");
 must(c.possible_exact_gain===9085-I.length&&c.useful_donor_count===ordered.length,"exact possible gain");
 must(I.length===7087&&ordered.length<=1998&&c.possible_exact_gain===1998,"exact continuation target");
 if(prior)must(same([...U],prior.remaining.indices)&&same(I,prior.remaining.intersection),"census equals accepted100 remaining set");
 return {U,I,donors,mirrors,counts};
}
function readJournal(raw,role,lease){
 must(typeof raw==="string"&&codec.utf8Bytes(raw).length<=16<<20,"journal size");
 const end=raw.endsWith("\n")?raw.length:raw.lastIndexOf("\n")+1,full=raw.slice(0,end),tail=raw.slice(end);
 const rows=[];let previous="0".repeat(64);let lineBytes=0;
 if(full)for(const bare of full.slice(0,-1).split("\n")){
  const line=bare+"\n",z=strictJson(line);must(pyencode(z)===line&&codec.utf8Bytes(line).length<=65536,"canonical journal line");
  must(z.format==="MAIN60-XY002-"+role.toUpperCase()+"-V1"&&z.candidate_only===true&&z.sequence===rows.length&&z.previous_sha256===previous&&z.lease_sha256===lease,"journal hash-chain/lease");
  previous=textMeta(line).sha256;rows.push(z);lineBytes+=codec.utf8Bytes(line).length;
 }
 return {rows,complete_records:rows.length,complete_bytes:lineBytes,torn_final_bytes:codec.utf8Bytes(tail).length,last_record_sha256:previous,full_pin:textMeta(raw),raw};
}
function validateJournals(j,events,census,baseline){
 const starts=new Map(),done=new Map(),phaseCounts={},donorHashes=new Map();
 for(const e of events.rows){
  const donor=census.donors.get(e.donor_token);must(donor&&e.selected_gap===donor[2]&&/^[a-f0-9]{64}$/.test(e.row_sha256),"event selected donor");
  if(donorHashes.has(e.donor_token))must(donorHashes.get(e.donor_token)===e.row_sha256,"consistent donor row");else donorHashes.set(e.donor_token,e.row_sha256);
  if(e.kind==="START"){
   keys(e,["format","candidate_only","sequence","previous_sha256","lease_sha256","kind","phase","donor_token","row_sha256","selected_gap","native_queries"],"START");
   must(integer(e.phase,1,3)&&e.native_queries===0,"START bound");starts.set(e.sequence,e);phaseCounts[e.phase]=(phaseCounts[e.phase]||0)+1;
  }else{
   keys(e,["format","candidate_only","sequence","previous_sha256","lease_sha256","kind","start","donor_token","row_sha256","selected_gap","status"],"DONE");
   const a=starts.get(e.start);must(e.kind==="DONE"&&a&&!done.has(e.start)&&a.donor_token===e.donor_token&&a.row_sha256===e.row_sha256&&a.selected_gap===e.selected_gap&&["ACCEPTED","ZERO_GAIN"].includes(e.status),"DONE exact START");done.set(e.start,e);
  }
 }
 must(starts.size<=12288&&Object.values(phaseCounts).every(n=>n<=4096),"persistent donor proposal limits");
 const accepted=new Map(),allocations=new Set(),witnesses=new Set();let gains=0,forced=0,forks=0;
 for(const z of j.rows){
  keys(z,["format","candidate_only","sequence","previous_sha256","lease_sha256","frame_sha256","row","witness","witness_x","candidate_gain","public_checked","origin"],"positive");
  const checked=actualWitness(z),o=z.origin;
  keys(o,["kind","start","donor_token","selected_gap","donor_row_sha256"],"positive origin");
  const start=starts.get(o.start);must(start&&o.kind==="xy_image"&&o.donor_token===start.donor_token&&o.selected_gap===start.selected_gap&&!accepted.has(o.donor_token),"positive exact START");
  must(integer(z.candidate_gain,1,1998)&&textMeta(pyencode(z.row)).sha256===start.row_sha256,"positive row/gain");
  const donor=image(z.row);must(same(image(donor),z.row)&&textMeta(pyencode(donor)).sha256===o.donor_row_sha256&&baseline.has(JSON.stringify(donor)),"exact old-original XY donor");
  must(!baseline.has(checked.allocation)&&!allocations.has(checked.allocation)&&!witnesses.has(z.witness)&&census.U.has(z.witness)&&!census.I.includes(z.witness),"new original/witness");
  allocations.add(checked.allocation);witnesses.add(z.witness);accepted.set(o.donor_token,z);gains+=z.candidate_gain;
  if(checked.kind===2)forced++;if(checked.kind===3)forks++;
 }
 const resolved=new Set(accepted.keys());let zeroDone=0;
 for(const [startId,e] of done){
  if(e.status==="ACCEPTED")must(accepted.has(e.donor_token)&&accepted.get(e.donor_token).origin.start===startId,"accepted DONE/positive bijection");
  else {must(!accepted.has(e.donor_token),"zero-gain cannot accept");zeroDone++;}
  resolved.add(e.donor_token);
 }
 must(j.rows.length<=1998&&gains<=9085-census.I.length,"gain cannot cross symmetry intersection");
 return {starts,done,phaseCounts,accepted,resolved,zeroDone,gains,forced,forks,unresolved:[...census.donors.keys()].filter(t=>!resolved.has(t)).sort((a,b)=>a-b),pending_starts:[...starts.keys()].filter(k=>!done.has(k)&&![...accepted.values()].some(z=>z.origin.start===k))};
}
function cleanLine(line){return line.replace(/^\uFEFF(?=\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?Z )/,"").replace(/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?Z /,"").replace(/\r$/,"");}
function scan(log){
 must(typeof log==="string"&&codec.utf8Bytes(log).length<=64<<20,"log bound");
 const complete=[],incomplete=[],transport_bom_lines=[];let active=null,n=0;
 for(const raw of log.split("\n")){n++;if(/^\uFEFF(?=\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?Z )/.test(raw))transport_bom_lines.push(n);const line=cleanLine(raw);
  if(line.startsWith(BEGIN)){if(active)incomplete.push({start_line:active.start,reason:active.error||"superseded before END",chunks:active.chunks.length});active={header:strictJson(line.slice(BEGIN.length)),start:n,chunks:[],error:null};continue;}
  if(line.startsWith(CHUNK)){
   if(!active){incomplete.push({start_line:n,reason:"orphan numbered CHUNK",chunks:0});continue;}
   const tail=line.slice(CHUNK.length),m=/^(0|[1-9][0-9]*) ([A-Za-z0-9+/]+={0,2})$/.exec(tail);
   if(!m||Number(m[1])!==active.chunks.length||m[2].length>4096){active.error="numbered chunk sequence/body at "+n;continue;}
   active.chunks.push(m[2]);continue;
  }
  if(line.startsWith(END)){
   if(!active){incomplete.push({start_line:n,reason:"orphan numbered END",chunks:0});continue;}
   must(line.slice(END.length)===active.header.gzip.sha256,"END gzip binding");
   if(active.error)incomplete.push({start_line:active.start,end_line:n,reason:active.error,chunks:active.chunks.length});
   else{must(active.chunks.length,"empty envelope");complete.push({...active,end:n});}
   active=null;continue;
  }
  if(active)active.error="unexpected envelope body line at "+n;
 }
 if(active)incomplete.push({start_line:active.start,reason:active.error||"EOF before END",chunks:active.chunks.length});
 must(complete.length>=1&&complete.length<=4,"complete envelope count");return {complete,incomplete,transport_bom_lines};
}
function allowedName(name){
 safePath(name);
 const fixed=["preparation.json","historical_bootstrap/bootstrap.json","seed.json","geometry.json","census.json","run_plan.json","run_result.json","progress.json","last_pass.json","latest.json","work/inputs.json","work/positive.jsonl","work/events.jsonl"];
 must(fixed.includes(name)||/^phase\d{3}(?:_resume\d{3})?\/report\.json$/.test(name)||/^check\d{3}\/(?:report|manifest|remaining)\.json$/.test(name)||/^work\/(?:positive|events)\.jsonl\.torn\.[0-9a-f]{64}$/.test(name)||/^logs\/[A-Za-z0-9_.-]+\.log\.tail$/.test(name),"unexpected member");
}
function validateEnvelope(piece,expected,spec,fixed,prior,baseline){
 const h=piece.header;keys(h,["format","json","gzip","members","candidate_only","complete_source"],"header");
 scope(h,"MAIN60-XY002-LOG-ENVELOPE-V1","header");pin(h.json);pin(h.gzip);
 must(integer(h.members,0,100)&&h.json.bytes<=64<<20&&h.gzip.bytes<=65<<20,"envelope size/member bounds");
 for(let i=0;i<piece.chunks.length-1;i++)must(piece.chunks[i].length===4096&&!piece.chunks[i].includes("="),"chunk boundary");
 const packed64=piece.chunks.join(""),packed=b64decode(packed64,65<<20);
 must(same(meta(packed),h.gzip),"gzip SHA/size");
 must(packed.length>=18&&packed[0]===31&&packed[1]===139&&packed[2]===8&&packed[3]===0&&packed.slice(4,8).every(x=>x===0),"deterministic gzip header");
 const raw=codec.gunzip64(packed64);must(same(meta(raw),h.json),"raw JSON SHA/size");
 const jsonText=utf8(raw),v=strictJson(jsonText);scope(v,"MAIN60-XY002-EXPORT-V1","export");
 keys(v,["format","candidate_only","complete_source","source_run","source_attempt","source_head","output","inputs","files","diagnostics","latest_fresh_candidate","native_queries","all_partial_new_journals_included","large_selectors_and_retained_tables_in_artifact","source_or_opening_completion_claim"],"export");
 const out=PREFIX+"/runs/actions-"+RUN.run+"-"+RUN.attempt;
 must(v.source_run===String(RUN.run)&&v.source_attempt===String(RUN.attempt)&&v.source_head===RUN.head&&v.output===out,"run/head/output identity");
 must(same(v.inputs,fixed)&&v.native_queries===0&&v.all_partial_new_journals_included===true&&v.large_selectors_and_retained_tables_in_artifact===true&&v.source_or_opening_completion_claim===false,"export exact scope/closure");
 must(object(v.files)&&Object.keys(v.files).length===h.members&&object(v.diagnostics),"export member count");
 const members={},jsons={};
 for(const [name,entry] of Object.entries(v.files)){
  allowedName(name);keys(entry,["bytes","sha256","encoding","content"],"member");
  must(entry.encoding==="base64"&&integer(entry.bytes,0,16<<20),"member encoding/size");
  const bytes=b64decode(entry.content,16<<20);must(same(meta(bytes),pin(entry)),"member SHA/size "+name);
  members[name]={bytes,pin:meta(bytes),git_blob:gitSha1.gitBlob(bytes)};
  if(name.endsWith(".json"))jsons[name]=strictJson(utf8(bytes));
  if(name.includes(".torn."))must(name.endsWith(meta(bytes).sha256),"torn bytes filename digest");
 }
 let prepared=null,census=null,lease=null,journalState=null,positive=null,events=null,latest=null,finalReport=null;
 if(jsons["historical_bootstrap/bootstrap.json"])must(utf8(members["historical_bootstrap/bootstrap.json"].bytes)===prior.bootstrap_raw,"exact immutable bootstrap copy");
 if(jsons["preparation.json"]){
  const p=jsons["preparation.json"];scope(p,"MAIN60-XY002-PREPARATION-V1","preparation");
  must(same(p.inputs,fixed)&&same(p.prior_xy,prior.summary)&&same(p.history_inputs,prior.inputs),"preparation/historical closure");
  const history={[out+"/historical_bootstrap/bootstrap.json"]:prior.bootstrap_pin};
  must(same(p.history_bootstrap,history)&&members["historical_bootstrap/bootstrap.json"]&&same(members["historical_bootstrap/bootstrap.json"].pin,prior.bootstrap_pin),"private historical bootstrap bytes");
  const copies=Object.fromEntries(Object.entries(spec.runtime_copies).map(([n,original])=>[out+"/runtime/"+n,pin(spec.files[original])]));
  copies[out+"/runtime/copied_inputs.json"]=textMeta(pyencode({format:"MAIN60-XY002-PRIVATE-COPIES-V1",candidate_only:true,complete_source:false,mapping:spec.runtime_copies,source_inputs:fixed,old_runtime_or_lease_reused:false,Finder_is_not_instantiated:true}));
  must(same(p.copies,copies)&&Object.keys(copies).length===12,"private copy bytes");
  prepared=mergePins(fixed,prior.inputs,history,copies,{[out+"/preparation.json"]:members["preparation.json"].pin});
  must(Object.keys(prepared).length===175,"175 prepared inputs");
 }
 const seed=jsons["seed.json"];
 if(seed){
  must(prepared,"seed prep");scope(seed,"MAIN60-XY002-SEED-V1","seed");
  must(same(seed.inputs,prepared)&&seed.original_records===43826&&seed.duplicate_originals===0&&seed.positive_seed.bytes===17002825&&same(seed.checkpoints,spec.positive_checkpoints),"exact seed");
  pin(seed.positive_seed);
  must(seed.saved_selector_or_worker_lease_seeded===false&&seed.attempts_seeded===false&&seed.native_queries===0&&seed.union_coverage_claim===false&&seed.ordered_authenticated_piece_concatenation===true,"seed boundary");
  must(same(seed.successful_fresh_receipt,prior.summary.fresh_receipt),"successful100 seed premise");
  must(Array.isArray(seed.pieces)&&seed.pieces.length===14&&same(seed.pieces.map(z=>z.path),spec.positive_pieces),"ordered seed source paths");
  const counts=[10295,1429,3413,8409,4093,423,222,1425,31,2181,361,1441,1414,8689];
  for(let i=0;i<14;i++){const z=seed.pieces[i];keys(z,["path","pin","records"],"seed source");must(z.records===counts[i]&&same(z.pin,prepared[z.path])&&same(z.pin,i===13?prior.positive_pin:pin(spec.files[z.path])),"exact source piece");}
  must(counts.reduce((a,b)=>a+b,0)===43826&&same(pin(seed.checkpoints["13"]),DONOR_SEED_POS)&&seed.checkpoints["13"].records===35137,"exact historical donor prefix");
 }
 if(jsons["geometry.json"])geometry(jsons["geometry.json"]);
 if(jsons["census.json"])census=validateCensus(jsons["census.json"],prior);
 if(jsons["work/inputs.json"]){
  must(prepared&&seed&&jsons["geometry.json"]&&census,"lease prerequisites");const q=jsons["work/inputs.json"];scope(q,"MAIN60-XY002-LEASE-V1","lease");
  must(same(q.inputs,prepared)&&same(q.seed,members["seed.json"].pin)&&same(q.positive_seed,seed.positive_seed)&&same(q.census,members["census.json"].pin)&&same(q.geometry,members["geometry.json"].pin)&&same(q.limits,LIMITS)&&q.original_only_reconstruction===true&&q.saved_selectors_used===false&&q.native_queries===0,"exact fresh lease");
  lease=members["work/inputs.json"].pin.sha256;
 }
 if(members["work/positive.jsonl"]||members["work/events.jsonl"]){
  must(lease&&members["work/positive.jsonl"]&&members["work/events.jsonl"],"both leased journals");
  positive=readJournal(utf8(members["work/positive.jsonl"].bytes),"positive",lease);events=readJournal(utf8(members["work/events.jsonl"].bytes),"event",lease);
  journalState=validateJournals(positive,events,census,baseline);
  for(const [name,j] of [["positive.jsonl",positive],["events.jsonl",events]]){
   const d=v.diagnostics[name];must(d&&same(d.full,j.full_pin)&&d.complete_records===j.complete_records&&d.torn_final_bytes===j.torn_final_bytes,"lossless journal diagnostics");
  }
 }
 const phaseReports=[];
 for(const name of Object.keys(jsons).filter(n=>/^phase/.test(n)).sort()){
  const p=jsons[name];scope(p,"MAIN60-XY002-PASS-V1","phase");
  must(prepared&&same(p.inputs,prepared)&&integer(p.phase,1,3)&&name.startsWith("phase"+String(p.phase).padStart(3,"0"))&&p.native_queries===0&&p.proposal_cap===4096&&p.proposal_seconds===170&&p.rss_ceiling_kib===245760&&p.runtime_restored===true,"phase contract");
  must(integer(p.donor_proposals_this_pass,0,4096)&&integer(p.new_originals_this_pass,0,p.donor_proposals_this_pass)&&integer(p.fresh_replayed_originals,0,12288)&&typeof p.setup_complete==="boolean"&&typeof p.budget_stopped==="boolean"&&(p.error===null||typeof p.error==="string"),"phase counters");
  if(p.setup_complete){baseReport(p.baseline);rss(p.before_clear);rss(p.after_clear);rss(p.after_replay);must(same(p.census,members["census.json"].pin)&&same(p.lease,members["work/inputs.json"].pin),"phase bound reports");loaded(p.loaded_repository_files,prepared);}
  for(const [name,pin0] of Object.entries(p.journals)){must(["positive.jsonl","events.jsonl"].includes(name),"phase journal name");pin(pin0);const data=members["work/"+name];must(data&&pin0.bytes<=data.bytes.length&&same(meta(data.bytes.slice(0,pin0.bytes)),pin0),"phase journal exact prefix");}
  phaseReports.push({name,report:p,pin:members[name].pin});
 }
 if(jsons["last_pass.json"]){
  const p=jsons["last_pass.json"],name=p.report.slice(out.length+1);
  must(p.report.startsWith(out+"/")&&members[name]&&same(p.pin,members[name].pin)&&jsons[name].phase===p.phase,"last phase pointer");
 }
 const plan=jsons["run_plan.json"];
 if(plan){scope(plan,"MAIN60-XY002-PLAN-V1","plan");must(prepared&&seed&&same(plan.inputs,prepared)&&same(plan.limits,LIMITS)&&same(plan.seed,members["seed.json"].pin)&&plan.no_Finder===true,"bounded no-Finder plan");}
 if(jsons["latest.json"]){
  const point=jsons["latest.json"];must(typeof point.snapshot==="string"&&point.snapshot.startsWith(out+"/check")&&/^check\d{3}$/.test(point.snapshot.slice(out.length+1)),"fresh snapshot path");
  const folder=point.snapshot.slice(out.length+1),m=jsons[folder+"/manifest.json"],r=jsons[folder+"/report.json"],rem=jsons[folder+"/remaining.json"];
  if(m||r||rem){
   must(m&&r&&rem&&journalState&&positive.torn_final_bytes===0&&events.torn_final_bytes===0,"complete fresh snapshot");
   scope(m,null,"manifest");scope(r,"MAIN60-XY002-FRESH-RECONSTRUCTION-V1","fresh final");scope(rem,null,"remaining");
   must(same(point.manifest,members[folder+"/manifest.json"].pin),"snapshot manifest pin");
   keys(m.files,["selector.bin","classification.bin","retained.json","remaining.json","report.json"],"final files");shapePinMap(m.files);
   must(same(m.files["report.json"],members[folder+"/report.json"].pin)&&same(m.files["remaining.json"],members[folder+"/remaining.json"].pin)&&same(r.files,Object.fromEntries(Object.entries(m.files).filter(([n])=>n!=="report.json"))),"final member pins");
   must(m.files["selector.bin"].bytes===28640980&&same(m.files["classification.bin"],FLAGS),"full final selector/flags");
   must(same(r.inputs,prepared)&&same(r.lease,members["work/inputs.json"].pin)&&same(r.census,members["census.json"].pin)&&same(r.seed,members["seed.json"].pin),"final exact current closure");
   must(same(r.journals,{"positive.jsonl":members["work/positive.jsonl"].pin,"events.jsonl":members["work/events.jsonl"].pin}),"final exact journals");
   baseReport(r.baseline);rss(r.before_clear);rss(r.after_clear);rss(r.final_rss);stream(r.stream);loaded(r.loaded_repository_files,prepared);
   must(r.runtime_restored===true&&r.rss_ceiling_kib===245760&&r.all_new_originals_freshly_rechecked===true&&r.saved_selectors_used===false&&r.native_queries===0&&r.source_or_opening_completion_claim===false,"final boundary");
   must(r.input_originals===43826+positive.rows.length&&r.retained_originals===43631+positive.rows.length&&r.new_originals===positive.rows.length&&r.covered===7151149+journalState.gains&&r.new_candidate_positions===journalState.gains,"final original/gain counts");
   must(r.initial_required_zeros===9085&&r.possible_exact_gain===9085-census.I.length&&r.intersection_count===census.I.length&&r.useful_donor_count===census.donors.size&&r.resolved_donors===journalState.resolved.size&&r.donor_proposals_started===journalState.starts.size&&same(r.proposals_by_phase,journalState.phaseCounts),"final census/proposal totals");
   must(Array.isArray(rem.indices)&&same(rem.indices,[...new Set(rem.indices)].sort((a,b)=>a-b))&&rem.indices.every(i=>census.U.has(i)),"remaining sorted subset U");
   const finalSet=new Set(rem.indices);must(census.I.every(i=>finalSet.has(i))&&same(rem.intersection,census.I)&&same(rem.selected_donors_not_resolved,journalState.unresolved),"intersection lower bound/unresolved donors");
   must(positive.rows.every(z=>!finalSet.has(z.witness)),"new actual witnesses covered");
   const exhausted=journalState.unresolved.length===0,target=same(rem.indices,census.I);
   must(r.selected_donors_exhausted===exhausted&&r.symmetry_target_reached===target&&(!exhausted||target),"exact final U intersection when exhausted");
   must(r.remaining_required===rem.indices.length&&r.covered+rem.indices.length===7160234,"required position partition");
   const flags={1:11};for(const i of rem.indices){const k=classification(i).kind;flags[k]=(flags[k]||0)+1;}
   must(same(r.remaining_by_flag,flags),"independent final flags");
   const st=r.statistics;must(st.probes===43826+positive.rows.length+journalState.zeroDone&&st.committed_originals===43631+positive.rows.length&&st.fresh_native_witnesses===43631+positive.rows.length&&st.fresh_public_witnesses===positive.rows.length,"fresh final probe/check/commit counts");
   latest={covered:r.covered,retained_originals:r.retained_originals,new_originals:r.new_originals,remaining_by_flag:r.remaining_by_flag,possible_exact_gain:r.possible_exact_gain,selected_donors_exhausted:r.selected_donors_exhausted,symmetry_target_reached:r.symmetry_target_reached,snapshot:point.snapshot,manifest:point.manifest};
   finalReport=r;
  }else must(object(v.diagnostics)&&typeof v.diagnostics.fresh_snapshot_error==="string","unexported invalid snapshot diagnostic");
 }
 must(same(v.latest_fresh_candidate,latest),"compact fresh candidate summary");
 const rr=jsons["run_result.json"];
 if(rr){
  scope(rr,"MAIN60-XY002-RUN-RESULT-V1","run");
  must(rr.passes_requested===3&&integer(rr.passes_finished,0,3)&&Array.isArray(rr.passes)&&rr.passes.length===rr.passes_finished&&rr.native_queries===0&&same(rr.limits,LIMITS)&&(rr.error===null||typeof rr.error==="string")&&typeof rr.budget_stopped==="boolean","bounded run result");
  let proposals=0,positives=0;
  for(let i=0;i<rr.passes.length;i++){
   const p=rr.passes[i],name=p.report.slice(out.length+1),report=jsons[name];must(p.phase===i+1&&p.report.startsWith(out+"/")&&report&&same(p.pin,members[name].pin)&&report.phase===p.phase&&report.error===null,"run phase binding");
   must(p.donor_proposals===report.donor_proposals_this_pass&&p.new_originals===report.new_originals_this_pass&&p.setup_complete===report.setup_complete&&p.budget_stopped===report.budget_stopped&&p.selected_donors_exhausted===report.selected_donors_exhausted_before_snapshot,"phase summary equality");proposals+=p.donor_proposals;positives+=p.new_originals;
  }
  if(jsons["progress.json"]){scope(jsons["progress.json"],null,"progress");must(same(jsons["progress.json"].passes,rr.passes),"progress/run equality");}
  must(rr.fresh_final_reconstruction_passed===!!finalReport,"fresh final availability");
  if(finalReport&&rr.error===null){must(proposals===journalState.starts.size&&positives===positive.rows.length,"successful pass/journal totals");}
 }
 if(expected.requireSuccessful)must(rr&&rr.error===null&&rr.fresh_final_reconstruction_passed===true&&latest&&!v.diagnostics.fresh_snapshot_error,"successful bounded result");
 const journals=positive?{positive:{...positive,rows:undefined,raw:undefined},events:{...events,rows:undefined,raw:undefined}}:null;
 return {header:h,start_line:piece.start,end_line:piece.end,gzip_base64:packed64,raw_json:jsonText,files:members,value:v,
  summary:{source_run:RUN.run,source_job:RUN.job,source_head:RUN.head,members:h.members,immutable_inputs:130,prepared_inputs:prepared?175:null,baseline_originals:43826,baseline_covered:7151149,baseline_retained:43631,initial_required_zeros:census?9085:null,intersection:census?census.I.length:null,possible_exact_gain:census?9085-census.I.length:null,useful_donors:census?census.donors.size:null,new_originals:positive?positive.rows.length:null,new_actual_four_witnesses:journalState?journalState.forced:null,new_actual_fork_witnesses:journalState?journalState.forks:null,donor_proposals:journalState?journalState.starts.size:null,native_queries:0,resolved_donors:journalState?journalState.resolved.size:null,unresolved_donors:journalState?journalState.unresolved.length:null,latest_fresh_candidate:latest,measured_gain:finalReport?finalReport.new_candidate_positions:null,final_input_originals:finalReport?finalReport.input_originals:null,final_rss_kib:finalReport?finalReport.final_rss.current_rss_kib:null,passes_finished:rr?rr.passes_finished:null,run_error:rr?rr.error:null,journals,source_completion:false,opening_completion:false,coverage_recomputed_by_consumer:false,certificate_replay_by_consumer:false},
  journal_records:positive?{positive:positive.rows,events:events.rows}:null};
}
function compareEnvelopes(a,b,from){
 const names=new Set([...Object.keys(a.files),...Object.keys(b.files)]),changed=[];
 for(const n of [...names].sort())if(!a.files[n]||!b.files[n]||!same(a.files[n].pin,b.files[n].pin))changed.push(n);
 for(const n of ["preparation.json","historical_bootstrap/bootstrap.json","seed.json","geometry.json","census.json","work/inputs.json","run_plan.json"]){
  if(a.files[n]){must(b.files[n],"prior protected member disappeared: "+n);must(same(a.files[n].pin,b.files[n].pin),"immutable export state changed");}
 }
 for(const n of ["work/positive.jsonl","work/events.jsonl"]){
  if(a.files[n]){must(b.files[n],"prior journal disappeared: "+n);const x=utf8(a.files[n].bytes),y=utf8(b.files[n].bytes);const end=x.endsWith("\n")?x.length:x.lastIndexOf("\n")+1;must(y.startsWith(x.slice(0,end)),"later journal lost complete records");}
 }
 return {from,to:from+1,identical_gzip:same(a.header.gzip,b.header.gzip),identical_json:same(a.header.json,b.header.json),changed_members:changed};
}
function decode(log,expected){
 must(object(expected)&&expected.run===RUN.run&&expected.attempt===RUN.attempt&&expected.head===RUN.head&&expected.job===RUN.job,"trusted fixed job identity");
 must(typeof expected.authorityRaw==="string"&&same(textMeta(expected.authorityRaw),pin(AUTH))&&gitSha1.gitBlob(expected.authorityRaw)===AUTH.blob,"external exact authority");
 const spec=strictJson(expected.authorityRaw);
 must(spec.format==="MAIN60-XY002-ENRICHMENT-AUTHORITY-V1"&&spec.prefix===PREFIX&&spec.source_checkpoint==="9ecab291a6d2570f346a71c80432beb516c20c49"&&Object.keys(spec.files).length===129&&same(spec.limits,LIMITS),"authority identity/scope");
 const fixed=Object.fromEntries(Object.entries(spec.files).map(([n,p])=>[n,pin(p)]));fixed[PREFIX+"/authority.json"]=pin(AUTH);must(Object.keys(fixed).length===130,"130 static files");
 const prior=priorFresh(spec,expected.priorFreshRaw),baseline=baselineSet(expected.baselineRows);
 const parsed=scan(log),results=[];
 for(const piece of parsed.complete){
  const packed=piece.chunks.join("");
  const at=results.findIndex(r=>same(r.header,piece.header)&&r.gzip_base64===packed);
  // Exact repeated compressed bytes inherit the already checked raw/member hashes;
  // avoid materializing a second large raw buffer for an identical envelope.
  if(at>=0)results.push({...results[at],start_line:piece.start,end_line:piece.end,identical_payload_of:at});
  else results.push(validateEnvelope(piece,expected,spec,fixed,prior,baseline));
 }
 if(expected.expectedCompleteEnvelopes!==undefined)must(results.length===expected.expectedCompleteEnvelopes,"expected envelope count");
 const comparisons=[];for(let i=1;i<results.length;i++)comparisons.push(compareEnvelopes(results[i-1],results[i],i-1));
 if(expected.requireIdentical)must(comparisons.every(c=>c.identical_gzip&&c.identical_json&&!c.changed_members.length),"envelope divergence");
 return {format:"MAIN60-XY002-RECOVERY-V1",candidate_only:true,complete_source:false,complete_envelopes:results.length,incomplete_envelopes:parsed.incomplete,transport_bom_lines:parsed.transport_bom_lines,envelope_comparisons:comparisons,selected_envelope:results.length-1,envelopes:results,summary:results.at(-1).summary,source_or_opening_completion_claim:false};
}
return {decode,validateEnvelope,compareEnvelopes,strictJson,b64decode,b64encode,utf8,scan,decodeIndex,indexOf,mirrorIndex,image,classification,actualWitness,validateCensus,readJournal,validateJournals,baselineFromPieces,baselineSet,priorFresh,geometry,pyencode,independent_lines:LINES.map(e=>e.slice()),constants:{authority:AUTH,run:RUN,frame:FRAME,prefix:PREFIX,baseline_rows:BASELINE_ROWS,donor_seed_positive:DONOR_SEED_POS,selector:SELECTOR,classification:FLAGS,limits:LIMITS}};
})
