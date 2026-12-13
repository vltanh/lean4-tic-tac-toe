function testCompanion011Consumers(decode,consume,seedRaw,pinsRaw,preservedRaw,u,range){
"use strict";
range=range||[0,999];
const ok=u.ok,tests=[],seed=u.parse(seedRaw),inputs=u.rawMeta(u.bytes(pinsRaw)),seedPin=u.rawMeta(u.bytes(seedRaw));
const binding={format:"COMPANION-DISCOVERY011-SOURCE-V1",run_id:1,job_id:2,run_attempt:1,head_sha:"0".repeat(40),workflow_path:".github/workflows/companion_discovery011.yml",output:"exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery011/runs/actions-1-1"};
const preservedPin=u.rawMeta(u.bytes(preservedRaw)),knownComplete=[494,897,55798,108053,127881,203837];
const bindingRaw=u.encoded(binding),observed={...binding,status:"completed",conclusion:"success"};
const plans=[["prepare",1],...Array.from({length:2},(_,p)=>Array.from({length:4},(_,i)=>["shard"+i,p+1])).flat(),["finalize",1]];
const clone=x=>u.parse(u.encoded(x)),pop=n=>{let k=0;for(;n;n&=n-1)k++;return k;};
function cmp(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const z=cmp(a[i],b[i]);if(z)return z;}return a.length-b.length;}return a-b;}
function gzipStored(data){
 let crc=0xffffffff;for(const b of data){crc^=b;for(let k=0;k<8;k++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 const out=[31,139,8,0,0,0,0,0,0,255];
 for(let p=0;p<data.length||p===0;p+=65535){const n=Math.min(65535,data.length-p),last=p+n===data.length;out.push(last?1:0,n&255,n>>>8,(~n)&255,((~n)>>>8)&255);for(let i=0;i<n;i++)out.push(data[p+i]);}
 for(const n of [crc,data.length])for(let i=0;i<4;i++)out.push((n>>>(8*i))&255);
 return new Uint8Array(out);
}
function member(s){const b=u.bytes(s);return {...u.rawMeta(b),base64:u.b64encode(b)};}

function fixture(){
 const source={run_id:1,run_attempt:1,head_sha:binding.head_sha,workflow_path:binding.workflow_path,inputs,candidate_only:true,complete_source:false};
 const processes=plans.map(([task,pass])=>({task,pass,returncode:0,stop_reason:null,all_children_stopped:true,seconds:1,peak_process_group_rss_kib:1,wall_cap_seconds:task==="prepare"?120:task==="finalize"?30:210,rss_cap_kib:task==="prepare"?393216:245760}));
 const driver={format:"COMPANION-DISCOVERY-DRIVER-V1",candidate_only:true,complete_source:false,source,processes,error:null,plan:plans};
 const data={"source.json":source,"driver_report.json":driver,"build.json":{candidate_only:true,complete_source:false,inputs,compiled:{}}};
 for(const e of seed.entries){
  const f=e.frame,name="forced_"+e.H7_index,p=name+"/",imports=clone(e.supports).sort((a,b)=>a[2].reduce((s,n)=>s+pop(n),0)-b[2].reduce((s,n)=>s+pop(n),0)||cmp(a,b));
  const identity={candidate_only:true,complete_source:false,frame:f,fixed_reply:null,inputs,target_selection:{mode:"all"},target_count:111,seed_file:seedPin,H7_index:e.H7_index,forced_O7:e.forced_O7,import_pool_sha256:u.sha(u.bytes(u.encoded(imports)))};
  const bits=new Uint8Array(14);bits.fill(255);bits[13]=127;const bp=u.rawMeta(bits);
  data[p+"inputs.json"]=identity;data[p+"state.json"]={identity,import_cursor:imports.length};
  data[p+"candidates.json"]={format:"COMPANION-PURE-COMPACT-CANDIDATES-V1",candidate_only:true,complete_source:false,frame:f,fixed_reply:null,supports:[],target_count:111,target_selection:{mode:"all"},seed_file:seedPin,H7_index:e.H7_index,forced_O7:e.forced_O7,domain_coverage:{raw:111,required:111,covered:0},candidate_covered_targets:0,unknown_bitset:{encoding:"LSB0-COLEX-UNKNOWN-BITSET-V1",universe:111,...bp,set_bits:111,base64:u.b64encode(bits)},inputs,saved_selectors_used:false,proposal_selector:Array(111).fill(0),finite_books_materialized:false};
  data[p+"partial_child.json"]={format:"ALTERNATE30-FORCED52-PARTIAL-CHILD-V1",candidate_only:true,complete_source:false,H7_index:e.H7_index,forced_O7:e.forced_O7,frame:f,node:{x:f.base_x,o:f.before_o,book:{},unknown:f.variables},all_children_have_candidates:false,inputs,saved_selectors_used:false};
  data[p+"report.json"]={candidate_only:true,complete_source:false,frame:name,pass:2,target_count:111,raw:111,excluded_actual_x_wins:0,candidate_covered_targets:0,unknown:111,retained_originals:0,all_targets_have_candidates:false,finite_books_materialized:false,unknown_bitset:bp,unknown_sample:Array.from({length:32},(_,i)=>i),target_selection_sha256:u.sha(u.bytes(u.encoded({mode:"all"}))),queries_this_pass:0,import_slice_seconds:3,frame_deadline_seconds:10,public_check_cap_seconds:3,global_local_mask_count:544,query_cap_per_frame_pass:64,attempt_history_cap:128,support_cap:111,import_cursor:imports.length,import_rows:imports.length,budget_stopped:false};
 }
 const base=[0,1,60,120],before=[4,30,31,33,62,91];
 data["finite_candidates.json"]={format:"ALTERNATE30-FORCED-FINITE-CANDIDATES-V1",candidate_only:true,complete_source:false,frame:{name:"alternate30_h7",base_x:base,before_o:before,degree:3,variables:Array.from({length:125},(_,i)=>i).filter(i=>!base.includes(i)&&!before.includes(i)),raw:246905},target_indices:seed.entries.map(e=>e.H7_index),entries:[],unknown:seed.entries.map(e=>e.H7_index),absent_frames:[],inputs,saved_selectors_used:false,preserved_candidate_file:preservedPin,preserved_candidate_roots:knownComplete,ordinary_opening_complete:false,concrete_Lean_instance:false};
 return {source,data,logs:{...Object.fromEntries(plans.map(([n,p])=>[n+"-"+p+".log",""])),"preserved_finite_candidates.json":preservedRaw}};
}

function bundle(f){
 const members={};for(const [n,v]of Object.entries(f.data))members[n]=member(u.encoded(v));
 for(const [n,v]of Object.entries(f.logs))members[n]=member(v);
 return {format:"COMPANION-DISCOVERY-BUNDLE-V1",candidate_only:true,complete_source:false,ordinary_opening_complete:false,output:binding.output,source:f.source,members,member_bytes:Object.values(members).reduce((n,p)=>n+p.bytes,0),skipped_files:[],all_children_stopped:f.data["driver_report.json"].processes.every(p=>p.all_children_stopped)};
}
function logOf(b,mutateHeader=null,mutatePacked=null){
 const raw=u.bytes(u.encoded(b)),packed=gzipStored(raw),header={format:"COMPANION-DISCOVERY-LOG-V1",candidate_only:true,complete_source:false,gzip:u.rawMeta(packed),raw:u.rawMeta(raw),members:Object.keys(b.members).length,member_bytes:b.member_bytes,skipped_files:b.skipped_files,chunk_characters:8192};
 if(mutatePacked)mutatePacked(packed,header);if(mutateHeader)mutateHeader(header);
 const text=u.b64encode(packed),lines=["COMPANION_DISCOVERY_BEGIN "+u.encoded(header).trim()];
 for(let i=0;i<text.length;i+=8192)lines.push("COMPANION_DISCOVERY_CHUNK "+(i/8192)+" "+text.slice(i,i+8192));
 lines.push("COMPANION_DISCOVERY_END "+header.gzip.sha256);return lines.join("\n")+"\n";
}
function run(f,obs=observed){return consume(decode(logOf(bundle(f)),u,obs,bindingRaw),obs,seedRaw,pinsRaw,u);}
let ordinal=0;
function pass(name,fn){const index=ordinal++;if(index<range[0]||index>=range[1])return;fn();tests.push({index,name,result:"PASS"});}
function reject(name,fn){const index=ordinal++;if(index<range[0]||index>=range[1])return;let error=null;try{fn();}catch(e){error=String(e);}ok(error!==null,"Expected rejection "+name);tests.push({index,name,result:"REJECTED",reason:error});}
const basic=fixture();
pass("normal 52 unknown frames",()=>{const r=run(basic);ok(r.status==="RECOVERED_CANDIDATES_ONLY"&&r.candidate_covered_H8===0&&r.unknown_H8===5772&&r.complete_candidate_parents===0&&r.preserved_input_callbacks===666&&r.preserved_input_books_used_as_current_coverage===false,"Normal diagnostic counts");});

const full=fixture(),first=seed.entries[0],pre="forced_"+first.H7_index+"/",f=first.frame;
const row=q=>[[...f.before_o,q].sort((a,b)=>a-b),0,[0,0,0,0,0]];
const rows=[row(f.variables[0]),row(f.variables[1])],values=Array(111).fill(1);values[0]=2;
const zero=new Uint8Array(14),zp=u.rawMeta(zero),book={};
for(let i=0;i<111;i++){const r=rows[values[i]-1],q=r[0].find(p=>!f.before_o.includes(p));book[String(f.variables[i])]=[q,r.slice(1)];}
Object.assign(full.data[pre+"candidates.json"],{supports:rows,domain_coverage:{raw:111,required:111,covered:111},candidate_covered_targets:111,unknown_bitset:{encoding:"LSB0-COLEX-UNKNOWN-BITSET-V1",universe:111,...zp,set_bits:0,base64:u.b64encode(zero)},proposal_selector:values,finite_books_materialized:true});
Object.assign(full.data[pre+"partial_child.json"],{node:{x:f.base_x,o:f.before_o,book,unknown:[]},all_children_have_candidates:true});
Object.assign(full.data[pre+"report.json"],{candidate_covered_targets:111,unknown:0,retained_originals:2,all_targets_have_candidates:true,finite_books_materialized:true,unknown_bitset:zp,unknown_sample:[]});
const fh=u.sha(u.bytes(u.encoded(f)));
full.logs[pre+"positive.jsonl"]=rows.map((r,i)=>u.encoded({candidate_only:true,public_checked:true,frame_sha256:fh,row:r,witness:i?0:1,witness_x:[...f.base_x,f.variables[i?0:1]].sort((a,b)=>a-b),candidate_gain:i?1:110,origin:{kind:"synthetic_metadata_only"}})).join("");
full.data["finite_candidates.json"].entries=[{index:first.H7_index,reply:first.forced_O7,node:full.data[pre+"partial_child.json"].node}];
full.data["finite_candidates.json"].unknown.shift();
pass("one literal complete candidate parent",()=>{const r=run(full);ok(r.complete_candidate_parents===1&&r.exact_complete_parent_callbacks===111&&r.candidate_covered_H8===111,"Literal counts");});
function changed(base,fn){const f=clone(base);fn(f);return run(f);}
reject("occupied O8 selector",()=>changed(full,f=>{f.data[pre+"candidates.json"].proposal_selector[0]=1;}));
reject("missing legal child",()=>changed(full,f=>{delete f.data[pre+"partial_child.json"].node.book[String(first.frame.variables[5])];}));
reject("changed leaf value",()=>changed(full,f=>{f.data[pre+"partial_child.json"].node.book[String(first.frame.variables[5])][0]=124;}));
reject("finite unknown overlap",()=>changed(full,f=>{f.data["finite_candidates.json"].unknown.unshift(first.H7_index);}));
reject("wrong frame",()=>changed(full,f=>{f.data[pre+"candidates.json"].frame.raw=110;}));
reject("false report coverage",()=>changed(full,f=>{f.data[pre+"report.json"].candidate_covered_targets=110;}));
reject("unissued positive row",()=>changed(full,f=>{delete f.logs[pre+"positive.jsonl"];}));
reject("normal frame missing",()=>changed(full,f=>{delete f.data[pre+"state.json"];}));

pass("interrupted process is diagnostic only",()=>{const f=fixture();f.data["driver_report.json"].processes[0].stop_reason="process_wall_cap";const r=run(f);ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY","Diagnostic status");});
reject("wrong observed source",()=>{decode(logOf(bundle(basic)),u,{...observed,head_sha:"1".repeat(40)},bindingRaw);});
reject("wrong source input pin",()=>{const f=fixture();f.source.inputs={bytes:1,sha256:"0".repeat(64)};decode(logOf(bundle(f)),u,observed,bindingRaw);});
reject("interrupted envelope",()=>{decode(logOf(bundle(basic)).replace(/COMPANION_DISCOVERY_END[^\n]*\n$/,""),u,observed,bindingRaw);});
reject("oversize declared gzip",()=>{decode(logOf(bundle(basic),h=>h.gzip.bytes=8*1024*1024+1),u,observed,bindingRaw);});
pass("ISIZE rejected before inflate",()=>{
 let inflated=0,failed=false;const spy={...u,gunzip64:(x)=>{inflated++;return u.gunzip64(x);}};
 const text=logOf(bundle(basic),null,(packed,h)=>{packed[packed.length-4]^=1;h.gzip=u.rawMeta(packed);});
 try{decode(text,spy,observed,bindingRaw);}catch(e){failed=String(e).includes("ISIZE");}
 ok(failed&&inflated===0,"Preinflate guard");
});
reject("oversize member before decoding",()=>{const b=bundle(basic);b.members["source.json"].bytes=2*1024*1024+1;decode(logOf(b),u,observed,bindingRaw);});
reject("member declared length mismatch",()=>{const b=bundle(basic);b.members["source.json"].base64+="AAAA";decode(logOf(b),u,observed,bindingRaw);});
reject("duplicate chunk ordinal",()=>{const text=logOf(bundle(basic)).replace("COMPANION_DISCOVERY_CHUNK 1 ","COMPANION_DISCOVERY_CHUNK 0 ");decode(text,u,observed,bindingRaw);});
pass("preserved six books do not fill current gaps",()=>{const r=run(basic);ok(r.complete_candidate_parents===0&&r.candidate_covered_H8===0&&r.preserved_input_file_present&&r.preserved_input_callbacks===666&&u.same(r.preserved_input_candidate_roots,knownComplete),"Retained-only sidecar");});
reject("changed preserved original bytes",()=>changed(basic,f=>{f.logs["preserved_finite_candidates.json"]+=" ";}));
reject("missing normal preserved input",()=>changed(basic,f=>{delete f.logs["preserved_finite_candidates.json"];}));
reject("retained book substituted for fresh coverage",()=>changed(basic,f=>{const p=u.parse(preservedRaw);f.data["finite_candidates.json"].entries=[p.entries[0]];f.data["finite_candidates.json"].unknown=f.data["finite_candidates.json"].unknown.filter(i=>i!==p.entries[0].index);}));
reject("final sidecar pin changed",()=>changed(basic,f=>{f.data["finite_candidates.json"].preserved_candidate_file.sha256="0".repeat(64);}));
reject("final retained-root roster changed",()=>changed(basic,f=>{f.data["finite_candidates.json"].preserved_candidate_roots.pop();}));
function early(preserve){
 const q=fixture(),d=q.data["driver_report.json"];
 d.processes=[];d.error={type:"SyntheticPreparationFailure",message:"metadata fixture only"};
 return {source:q.source,data:{"source.json":q.source,"driver_report.json":d},logs:preserve?{"preserved_finite_candidates.json":preservedRaw}:{}};
}
pass("failure before preserving input remains diagnostic",()=>{const r=run(early(false),{...observed,conclusion:"failure"});ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&r.absent_frames.length===52&&r.preserved_input_callbacks===0&&r.candidate_covered_H8===0,"Early failure");});
pass("preserved input survives later preparation failure",()=>{const r=run(early(true),{...observed,conclusion:"failure"});ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&r.preserved_input_callbacks===666&&r.complete_candidate_parents===0&&r.unknown_H8===5772,"Retained diagnostic only");});
function attemptHistory(count){
 return Array.from({length:count},(_,i)=>u.encoded({candidate_only:true,frame_sha256:fh,index:i%111,x:[...f.base_x,f.variables[i%111]].sort((a,b)=>a-b),pass:i<64?1:2,result:"UNKNOWN",synthetic_padding:"x".repeat(900)})).join("");
}
const history128=attemptHistory(128);
ok(u.bytes(history128).length>65536&&u.bytes(history128).length<=262144,"Exercise expanded byte cap");
pass("128 bounded attempts and 64 queries accepted as metadata",()=>{const q=fixture();q.logs[pre+"attempts.jsonl"]=history128;q.data[pre+"report.json"].queries_this_pass=64;const r=run(q);ok(r.status==="RECOVERED_CANDIDATES_ONLY"&&r.candidate_covered_H8===0,"New history limits");});
reject("129 attempts rejected",()=>changed(basic,f=>{f.logs[pre+"attempts.jsonl"]=attemptHistory(129);}));
reject("65 queries rejected",()=>changed(basic,f=>{f.data[pre+"report.json"].queries_this_pass=65;}));
reject("wrong local-mask hint count",()=>changed(basic,f=>{f.data[pre+"report.json"].global_local_mask_count=543;}));

reject("attempt journal byte cap",()=>changed(basic,f=>{f.logs[pre+"attempts.jsonl"]=" ".repeat(262145);}));
reject("changed history-cap report",()=>changed(basic,f=>{f.data[pre+"report.json"].attempt_history_cap=24;}));
reject("unknown-bitset padding",()=>changed(basic,f=>{const t=f.data[pre+"candidates.json"],b=u.b64decode(t.unknown_bitset.base64);b[13]|=128;t.unknown_bitset={...t.unknown_bitset,...u.rawMeta(b),base64:u.b64encode(b)};}));
pass("empty managed log is preserved exactly",()=>{const r=decode(logOf(bundle(basic)),u,observed,bindingRaw),p=r.bundle.members["prepare-1.log"];ok(p.bytes===0&&p.base64==="","Empty original member");});
reject("declared raw envelope exceeds 48 MiB",()=>{decode(logOf(bundle(basic),h=>h.raw.bytes=48*1024*1024+1),u,observed,bindingRaw);});
pass("48 MiB envelope declaration reaches preinflate size guard",()=>{
 let calls=0,reason="";const spy={...u,gunzip64:x=>{calls++;return u.gunzip64(x);}};
 try{decode(logOf(bundle(basic),h=>h.raw.bytes=48*1024*1024),spy,observed,bindingRaw);}catch(e){reason=String(e);}
 ok(reason.includes("ISIZE")&&calls===0,"New envelope cap and preinflate guard");
});
reject("normal truncated attempt journal",()=>changed(basic,f=>{f.logs[pre+"attempts.jsonl"]="{";
}));
pass("interrupted truncated journal stays diagnostic",()=>{const f=fixture();f.logs[pre+"attempts.jsonl"]="{";f.data["driver_report.json"].processes[1].stop_reason="process_wall_cap";const r=run(f);ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&r.candidate_covered_H8===0,"Truncated diagnostic only");});

pass("ten seed-complete flags fill no current frames",()=>{const r=run(basic);ok(u.same(r.input_seed_candidate_complete_roots,[317,494,897,902,51129,55798,108053,127881,127903,203837])&&r.input_seed_proposal_rows===1450&&r.input_seed_complete_flags_used_as_current_coverage===false&&r.complete_candidate_parents===0&&r.unknown_H8===5772,"Seed census has no current authority");});
reject("ten seed roots cannot replace six preserved books",()=>changed(basic,f=>{f.data["finite_candidates.json"].preserved_candidate_roots=seed.complete_roots;}));

return {format:"COMPANION-DISCOVERY011-SYNTHETIC-TESTS-V1",synthetic_metadata_only:true,original_outputs_read:false,total_cases:ordinal,range,tests};
}
