(function recoverProjection(log,authorityText,screenText,quietText,c,h,g,parse){
"use strict";
const need=(v,m)=>{if(!v)throw Error(m);},canonical=v=>Array.isArray(v)?v.map(canonical):v&&typeof v==="object"?Object.fromEntries(Object.keys(v).sort().map(k=>[k,canonical(v[k])])):v,same=(a,b)=>JSON.stringify(canonical(a))===JSON.stringify(canonical(b));
const pin=raw=>{const b=typeof raw==="string"?c.utf8Bytes(raw):raw;return{bytes:b.length,sha256:c.sha256Bytes(b),git_blob:g.gitBlob(b)};};
need(pin(authorityText).git_blob==="d46754ecc8d4962a6ba12bbcf89b4a552ed2d5af","exact reviewed authority");
const auth=parse(authorityText),prefix=auth.prefix,closure={...auth.files,[prefix+"/authority.json"]:pin(authorityText)};
need(Object.keys(closure).length===10,"ten exact inputs");
need(same(pin(screenText),auth.files[prefix+"/screen.json"])&&same(pin(quietText),auth.files[auth.quiet_screen]),"exact proposal/quiet inputs");
const screen=parse(screenText),quiet=new Set(parse(quietText).remaining_indices.quiet),envelopes=[];let current=null;
for(const [i,raw]of log.split(/\r?\n/).entries()){
 const line=(i===0?raw.replace(/^\uFEFF/,""):raw).replace(/^\d{4}-\d\d-\d\dT\d\d:\d\d:\d\d(?:\.\d+)?Z /,"");
 if(line.startsWith("MAIN60_PILOT_PROJECTION_BEGIN ")){
  need(current===null,"nested envelope");const header=parse(line.slice("MAIN60_PILOT_PROJECTION_BEGIN ".length));
  need(header.format==="MAIN60-PILOT-PROJECTION-ENVELOPE-V1"&&header.candidate_only===true&&header.complete_source===false&&header.cold_complete===true&&header.members===2,"header scope");
  need(header.gzip.bytes<=1048576&&header.json.bytes<=4194304,"envelope limits");current={header,chunks:[]};
 }else if(line.startsWith("MAIN60_PILOT_PROJECTION_CHUNK ")){
  const m=/^MAIN60_PILOT_PROJECTION_CHUNK (0|[1-9][0-9]*) ([A-Za-z0-9+/]+={0,2})$/.exec(line);
  need(current&&m&&Number(m[1])===current.chunks.length&&m[2].length<=4096,"ordered chunk");current.chunks.push(m[2]);
 }else if(line.startsWith("MAIN60_PILOT_PROJECTION_END ")){
  need(current&&line==="MAIN60_PILOT_PROJECTION_END "+current.header.gzip.sha256,"end binding");envelopes.push(current);current=null;
 }else need(!line.startsWith("MAIN60_PILOT_PROJECTION_"),"malformed protocol");
}
need(!current&&envelopes.length===1,"one complete envelope");
const e=envelopes[0],packed64=e.chunks.join(""),packed=h.base64Bytes(packed64);need(same(pin(packed),e.header.gzip),"gzip pin");
const raw=h.decodeUtf8(c.gunzip64(packed64));need(same(pin(raw),e.header.json),"raw pin");
const bundle=parse(raw),source={run:"49035731976",attempt:"1",head:"e918598d8c4b35ef1049cf05f257120f97d1ab13"};
need(bundle.format==="MAIN60-PILOT-PROJECTION-EXPORT-V1"&&bundle.candidate_only===true&&bundle.complete_source===false&&bundle.cold_complete===true,"bundle boundary");
need(same(bundle.source,source)&&same(bundle.inputs,closure),"bundle source and closure");
need(same(Object.keys(bundle.files).sort(),["cold.json","scan.json"]),"two exact members");
const members={},data={};
for(const [name,row]of Object.entries(bundle.files)){
 need(row.encoding==="base64"&&row.bytes<=1048576,"member encoding");
 const text=h.decodeUtf8(h.base64Bytes(row.content)),p=pin(text);need(p.bytes===row.bytes&&p.sha256===row.sha256&&p.git_blob===row.git_blob,"member pin");
 members[name]={text,...p};data[name]=parse(text);
}
const scan=data["scan.json"],cold=data["cold.json"];
const publicFiles=["ordinary-5x5x5/four_round/verify.py","ordinary-5x5x5/three_round/verify.py"];
for(const value of[scan,cold])need(value.candidate_only===true&&value.complete_source===false&&same(value.source,source)&&same(value.inputs,closure)&&same(value.loaded_public_files,publicFiles)&&value.expected_trials===193&&value.expected_targets===65&&value.native_queries===0&&value.finder_queries===0&&value.whole_source_complete===false,"literal checker boundary");
need(scan.format==="MAIN60-PILOT-PROJECTION-SCAN-V1"&&scan.finished===true&&Array.isArray(scan.records)&&scan.records.length===193,"finished scan");
const B=[0,1,120],D=[4,31,33,60,62,91],vars=Array.from({length:125},(_,i)=>i).filter(i=>!B.includes(i)&&!D.includes(i));
function C(n,k){if(n<k)return 0;let s=1;for(let j=1;j<=k;j++)s=s*(n-j+1)/j;return Math.round(s);}
function unrank(i){need(Number.isInteger(i)&&i>=0&&i<C(vars.length,4),"rank range");let rest=i,top=vars.length-1,ex=[];for(let k=4;k>=1;k--){while(C(top,k)>rest)top--;ex.push(vars[top]);rest-=C(top,k);top--;}need(rest===0,"colex residual");const x=[...B,...ex].sort((a,b)=>a-b);need(new Set(x).size===7,"seven X");return x;}
let ordinal=0;const targets=new Set(),outcomes={VALID:0,INVALID:0,UNKNOWN:0},positives=[];
for(let ri=0;ri<screen.rows.length;ri++){
 const item=screen.rows[ri],row=item.row,o=row[0],extra=o.filter(p=>!D.includes(p));need(extra.length===1&&o.length===7,"one actual reply");
 for(const index of item.targets){
  const x=unrank(index),trial={row:ri,index,x,o,reply:extra[0],certificate:[row[1],row[2]]},actual=scan.records[ordinal];
  need(quiet.has(index)&&same(Object.fromEntries(Object.keys(trial).map(k=>[k,actual[k]])),trial)&&actual.ordinal===ordinal,"exact ordered actual binding");
  need(["VALID","INVALID","UNKNOWN"].includes(actual.status),"allowed outcome");outcomes[actual.status]++;targets.add(index);
  if(actual.status==="VALID"){need(actual.reason===null,"valid reason");positives.push(trial);}
  else need(typeof actual.reason==="string"&&actual.reason.length>0,"failure reason");
  ordinal++;
 }
}
need(ordinal===193&&targets.size===65&&same([...targets].sort((a,b)=>a-b),screen.quiet_indices),"exact literal domain");
need(outcomes.VALID===0&&outcomes.INVALID===193&&outcomes.UNKNOWN===0,"observed complete rejection");
need(scan.valid_trials===0&&scan.invalid_trials===193&&scan.unknown_trials===0&&same(scan.certified_indices,[]),"scan counts");
need(scan.records.every(r=>r.reason==="public checker rejected"),"rejected by public assertions");
need(cold.format==="MAIN60-PILOT-PROJECTION-COLD-V1"&&cold.complete===true&&same(cold.scan,pin(members["scan.json"].text)),"cold linked to exact scan");
need(cold.checked_certificates===0&&same(cold.records,[])&&same(cold.certified_indices,[])&&cold.checked_bindings_sha256===c.sha256Bytes(c.utf8Bytes("[]\n")),"empty cold subset");
for(const value of[scan,cold])need(Number.isFinite(value.seconds)&&value.seconds>=0&&Number.isInteger(value.max_rss_kib)&&value.max_rss_kib>0&&value.max_rss_kib<=245760,"runtime bounds");
const result={format:"MAIN60-PILOT-PROJECTION-ROOT-RECOVERY-V1",verdict:"PASS",candidate_only:true,complete_source:false,source,job:150830009183,original_log:pin(log),authority:pin(authorityText),gzip:pin(packed),raw:pin(raw),members:Object.fromEntries(Object.entries(members).map(([n,m])=>[n,{bytes:m.bytes,sha256:m.sha256,git_blob:m.git_blob}])),static_inputs:10,complete_envelopes:1,allocation_rows:169,actual_trials:193,quiet_targets:65,valid:0,invalid:193,unknown:0,positive_cold_checks:0,new_coverage:0,scan_seconds:scan.seconds,scan_rss_kib:scan.max_rss_kib,interpretation:"Every projected allocation failed its actual-board public check. This rejects these proposals only; the 65 positions are not proved lost. Empty cold subset establishes no game coverage.",certificate_replay_by_reader:false,native_execution_by_reader:false,whole_game_claim:false};
return {result,members,raw,gzip_base64:packed64,header:e.header};
})