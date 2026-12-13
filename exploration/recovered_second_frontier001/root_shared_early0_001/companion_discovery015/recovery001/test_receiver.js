function testCompanion015Recovery(decode,consume,make,u,refs,range,bindingRaw){
"use strict";
range=range||[0,999];const tests=[];let ordinal=0;
const empty=make(u,refs,"empty",bindingRaw),partial=make(u,refs,"partial",bindingRaw),full=make(u,refs,"complete",bindingRaw);
const clone=f=>({decoded:u.parse(u.encoded(f.decoded)),observed:{...f.observed},bindingRaw:f.bindingRaw});
const base="h8_753/",counter="h9_753/";
function update(f,name,fn){const p=f.decoded.bundle.members[name];u.ok(p,"Fixture member");const obj=u.parse(u.utf8decode(p.base64===""?new Uint8Array(0):u.b64decode(p.base64)));fn(obj);setRaw(f,name,u.encoded(obj));}
function setRaw(f,name,text){const b=u.bytes(text);f.decoded.bundle.members[name]={...u.rawMeta(b),base64:u.b64encode(b)};account(f);}
function account(f){const b=f.decoded.bundle;b.member_bytes=Object.values(b.members).reduce((n,p)=>n+p.bytes,0);f.decoded.header.members=Object.keys(b.members).length;f.decoded.header.member_bytes=b.member_bytes;f.decoded.header.skipped_files=b.skipped_files;}
function run(f,obs){return consume(f.decoded,obs||f.observed,refs,u);}
function pass(name,fn){const index=ordinal++;if(index<range[0]||index>=range[1])return;const detail=fn();tests.push({index,name,result:"PASS",...(detail?{detail}: {})});}
function reject(name,fn){const index=ordinal++;if(index<range[0]||index>=range[1])return;let error=null;try{fn();}catch(e){error=String(e);}u.ok(error!==null,"Expected rejection: "+name);tests.push({index,name,result:"REJECTED",reason:error});}
function changed(f,name,fn){const q=clone(f);update(q,name,fn);return run(q);}
function gzipStored(data){const blocks=Math.max(1,Math.ceil(data.length/65535)),out=new Uint8Array(data.length+18+5*blocks);out.set([31,139,8,0,0,0,0,0,0,255]);let at=10,crc=0xffffffff;
for(let p=0;p<data.length||p===0;p+=65535){const n=Math.min(65535,data.length-p);out[at++]=p+n===data.length?1:0;out[at++]=n&255;out[at++]=n>>>8;out[at++]=(~n)&255;out[at++]=((~n)>>>8)&255;out.set(data.subarray(p,p+n),at);at+=n;for(let j=p;j<p+n;j++){crc^=data[j];for(let k=0;k<8;k++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}}
crc=(crc^0xffffffff)>>>0;for(const n of[crc,data.length])for(let i=0;i<4;i++)out[at++]=(n>>>(8*i))&255;u.ok(at===out.length,"Stored gzip size");return out;}
function logOf(f,headerMutation,packedMutation){const b=f.decoded.bundle,raw=u.bytes(u.encoded(b)),packed=gzipStored(raw),header={format:"COMPANION-DISCOVERY-LOG-V1",candidate_only:true,complete_source:false,gzip:u.rawMeta(packed),raw:u.rawMeta(raw),members:Object.keys(b.members).length,member_bytes:b.member_bytes,skipped_files:b.skipped_files,chunk_characters:8192};if(packedMutation)packedMutation(packed,header);if(headerMutation)headerMutation(header);
const text=u.b64encode(packed),lines=["COMPANION_DISCOVERY_BEGIN "+u.encoded(header).trim()];for(let i=0;i<text.length;i+=8192)lines.push("COMPANION_DISCOVERY_CHUNK "+(i/8192)+" "+text.slice(i,i+8192));lines.push("COMPANION_DISCOVERY_END "+header.gzip.sha256);return lines.join("\n")+"\n";}
pass("normal empty selected domains",()=>{const r=run(empty);u.ok(r.unknown_H8===666&&r.unknown_H9===40&&r.complete_candidate_parents===0&&r.status==="RECOVERED_CANDIDATES_ONLY","Empty metadata");});
pass("partial36 counter candidates yields4 complete parents",()=>{const r=run(partial);u.ok(r.candidate_covered_H8===626&&r.candidate_covered_H9===36&&r.unknown_H9===4&&r.complete_candidate_parents===4&&r.complete_candidate_total_callbacks===1534,"Partial metadata");});
pass("synthetic full40 counter candidates yields6 complete parents",()=>{const r=run(full);u.ok(r.complete_candidate_parents===6&&r.complete_candidate_total_callbacks===5026&&r.actual_OWIN_deviations_assembled_including_partial_parents===4320&&!r.complete_source&&!r.matching_coverage_adopted_as_source_validity&&!r.all_local_games_freshly_replayed_by_consumer,"Full metadata remains candidate-only");});
pass("full stored-gzip decoder to receipt including empty logs",()=>{const log=logOf(full),d=decode(log,u,full.observed,full.bindingRaw),r=consume(d,full.observed,refs,u);u.ok(r.complete_candidate_parents===6&&u.same(r.original_log,u.rawMeta(u.bytes(log))),"End-to-end exact original bytes");return{log_bytes:u.bytes(log).length,members:r.files,member_bytes:r.member_bytes};});
pass("failed managed process remains diagnostic",()=>{const f=clone(partial);update(f,"driver_report.json",d=>{d.processes[1].returncode=-15;d.processes[1].stop_reason="process_wall_cap";});const r=run(f);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.complete_source,"Failure classification");});
pass("failed observed job remains diagnostic",()=>{const r=run(partial,{...partial.observed,conclusion:"failure"});u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY","Observed failure");});
pass("unreaped managed process remains diagnostic",()=>{const f=clone(partial);update(f,"driver_report.json",d=>{d.processes[1].all_children_stopped=false;});f.decoded.bundle.all_children_stopped=false;const r=run(f);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&!r.all_managed_processes_normal,"Reap diagnostic");});
pass("missing frame in failed run is explicit",()=>{const f=clone(partial);update(f,"driver_report.json",d=>{d.processes[1].returncode=1;});for(const n of Object.keys(f.decoded.bundle.members))if(n.startsWith(counter)||n==="finite_candidates.json")delete f.decoded.bundle.members[n];account(f);const r=run(f);u.ok(r.status==="RECOVERED_DIAGNOSTICS_ONLY"&&r.absent_frames.includes("h9_753")&&!r.finite_original_present,"Missing frame diagnostic");});
pass("torn positive journal in failed run stays diagnostic",()=>{const f=clone(partial);update(f,"driver_report.json",d=>{d.processes[1].returncode=1;});const raw=u.utf8decode(u.b64decode(f.decoded.bundle.members[base+"positive.jsonl"].base64));setRaw(f,base+"positive.jsonl",raw.slice(0,-1));u.ok(run(f).status==="RECOVERED_DIAGNOSTICS_ONLY","Torn diagnostic");});
reject("normal run missing frame",()=>{const f=clone(partial);delete f.decoded.bundle.members[counter+"candidates.json"];account(f);run(f);});
reject("wrong observed source head",()=>run(full,{...full.observed,head_sha:"f".repeat(40)}));
reject("wrong H9 counter O-set",()=>changed(full,counter+"candidates.json",t=>{t.frame.before_o=t.frame.before_o.filter(p=>p!==32).concat(34).sort((a,b)=>a-b);}));
reject("H9 frame cannot be emitted as an actual partial node",()=>{const f=clone(full);setRaw(f,counter+"partial_child.json","{}\n");run(f);});
reject("wrong historical variable selector token",()=>changed(full,counter+"candidates.json",t=>{t.proposal_selector[8]=t.supports.length+1;}));
reject("unselected H9 bit set",()=>changed(full,counter+"candidates.json",t=>{const b=u.b64decode(t.unknown_bitset.base64);b[0]|=1;t.unknown_bitset={...t.unknown_bitset,...u.rawMeta(b),base64:u.b64encode(b),set_bits:1};}));
reject("H9 padding bit set",()=>changed(full,counter+"candidates.json",t=>{const b=u.b64decode(t.unknown_bitset.base64);b[13]|=128;t.unknown_bitset={...t.unknown_bitset,...u.rawMeta(b),base64:u.b64encode(b),set_bits:1};}));
reject("H8 padding bit set",()=>changed(full,base+"candidates.json",t=>{const b=u.b64decode(t.unknown_bitset.base64);b[13]|=128;t.unknown_bitset={...t.unknown_bitset,...u.rawMeta(b),base64:u.b64encode(b),set_bits:t.unknown_bitset.set_bits+1};}));
reject("H8 queries forbidden by role",()=>changed(full,base+"report.json",r=>{r.queries_this_pass=1;}));
reject("H9 pass query cap",()=>changed(full,counter+"report.json",r=>{r.queries_this_pass=129;}));
reject("H9 deadline must be60seconds",()=>changed(full,counter+"report.json",r=>{r.frame_deadline_seconds=30;}));
reject("stale810 global mask count",()=>changed(full,counter+"report.json",r=>{r.global_local_mask_count=810;}));
reject("wrong import row count",()=>changed(full,counter+"report.json",r=>{r.import_rows++;}));
reject("selected unknown sample must use indices",()=>changed(partial,counter+"report.json",r=>{r.unknown_sample=r.unknown_sample.map(i=>HACK(i));function HACK(i){return i+1;}}));
reject("retained row absent from current positive journal",()=>{const f=clone(full),s=u.utf8decode(u.b64decode(f.decoded.bundle.members[base+"positive.jsonl"].base64));setRaw(f,base+"positive.jsonl",s.slice(s.indexOf("\n")+1));run(f);});
reject("normal torn journal rejected",()=>{const f=clone(full),s=u.utf8decode(u.b64decode(f.decoded.bundle.members[base+"positive.jsonl"].base64));setRaw(f,base+"positive.jsonl",s.slice(0,-1));run(f);});
reject("query outside selected H9 indices",()=>{const f=clone(full),d=u.parse(u.utf8decode(u.b64decode(f.decoded.bundle.members[counter+"candidates.json"].base64))),i=0;setRaw(f,counter+"attempts.jsonl",u.encoded({candidate_only:true,frame_sha256:u.sha(u.bytes(u.encoded(d.frame))),index:i,x:[...d.frame.base_x,d.frame.variables[i]].sort((a,b)=>a-b),reply:20,result:"UNKNOWN",pass:2}));run(f);});
reject("wrong finite O8 counter reply",()=>changed(full,"finite_candidates.json",f=>{const b=f.entries[0].node.book,k=Object.keys(b).find(k=>u.object(b[k][1]));b[k][0]=34;}));
reject("wrong nested actual X8 chronology",()=>changed(full,"finite_candidates.json",f=>{const b=f.entries[0].node.book,k=Object.keys(b).find(k=>u.object(b[k][1]));b[k][1].x=u.parse(refs.h9).entries[0].frame.base_x;}));
reject("forced X9=34 cannot be an OWIN deviation",()=>changed(full,"finite_candidates.json",f=>{const b=f.entries[0].node.book,k=Object.keys(b).find(k=>u.object(b[k][1]));b[k][1].book["34"]=[34,"OWIN"];}));
reject("one missing109th child rejects completion",()=>changed(full,"finite_candidates.json",f=>{const b=f.entries[0].node.book,k=Object.keys(b).find(k=>u.object(b[k][1])),cb=b[k][1].book;delete cb[Object.keys(cb)[0]];}));
reject("one missing111th root callback",()=>changed(full,"finite_candidates.json",f=>{delete f.entries[0].node.book[Object.keys(f.entries[0].node.book)[0]];}));
reject("false OWIN deviation reply",()=>changed(full,"finite_candidates.json",f=>{const b=f.entries[0].node.book,k=Object.keys(b).find(k=>u.object(b[k][1])),cb=b[k][1].book,p=Object.keys(cb).find(k=>k!=="34");cb[p]=[33,"OWIN"];}));
reject("complete claim from partial current selectors",()=>{const f=clone(partial),p=u.parse(u.utf8decode(u.b64decode(full.decoded.bundle.members["finite_candidates.json"].base64)));setRaw(f,"finite_candidates.json",u.encoded(p));run(f);});
reject("unknown cells cannot be colex ordinals",()=>changed(partial,"finite_candidates.json",f=>{const k=Object.keys(f.unknown_X8_by_parent)[0];f.unknown_X8_by_parent[k]=f.unknown_X8_by_parent[k].map((_,i)=>i);}));
reject("wrong counter census",()=>changed(full,"finite_candidates.json",f=>{f.actual_OWIN_deviations_assembled_including_partial_parents++;}));
reject("out-of-scope parent cannot be adopted",()=>changed(full,"finite_candidates.json",f=>{f.entries[0].index=748;}));
reject("source completion promotion",()=>changed(full,"finite_candidates.json",f=>{f.complete_source=true;}));
reject("normal skipped file rejected",()=>{const f=clone(full);f.decoded.bundle.skipped_files=["source.json"];account(f);run(f);});
reject("managed phase order mutation",()=>changed(full,"driver_report.json",d=>{d.processes[1].task="shard3";}));
reject("bad frozen h9 reference",()=>consume(full.decoded,full.observed,{...refs,h9:refs.h9+" "},u));
reject("binding from prior experiment",()=>{const b=u.parse(full.bindingRaw);b.format="COMPANION-DISCOVERY013-SOURCE-V1";decode(logOf(full),u,full.observed,u.encoded(b));});
reject("wrong observed original job",()=>decode(logOf(full),u,{...full.observed,job_id:full.observed.job_id+1},full.bindingRaw));
reject("pre-inflate oversized ISIZE",()=>decode(logOf(empty,null,(p,h)=>{const n=48*1024*1024+1;for(let j=0;j<4;j++)p[p.length-4+j]=(n>>>(8*j))&255;h.gzip=u.rawMeta(p);}),u,empty.observed,empty.bindingRaw));
reject("preallocation declared gzip cap",()=>decode(logOf(empty,h=>{h.gzip.bytes=8*1024*1024+1;}),u,empty.observed,empty.bindingRaw));
reject("preallocation declared member cap",()=>{const f=clone(empty);f.decoded.bundle.members["build.json"].bytes=2*1024*1024+1;account(f);decode(logOf(f),u,f.observed,f.bindingRaw);});
reject("wrong original envelope chunk ordinal",()=>{const s=logOf(empty).replace("COMPANION_DISCOVERY_CHUNK 0 ","COMPANION_DISCOVERY_CHUNK 1 ");decode(s,u,empty.observed,empty.bindingRaw);});
reject("torn snapshot with a surviving producer finite file is conservatively rejected",()=>{const f=clone(full);update(f,"driver_report.json",d=>{d.processes[1].returncode=1;});delete f.decoded.bundle.members[counter+"state.json"];delete f.decoded.bundle.members[counter+"report.json"];account(f);run(f);});
function attemptHistory(f,count){
 const t=u.parse(u.utf8decode(u.b64decode(f.decoded.bundle.members[counter+"candidates.json"].base64))),entry=u.parse(refs.h9).entries[0],i=entry.target_indices.find(i=>!t.proposal_selector[i]),x=[...t.frame.base_x,t.frame.variables[i]].sort((a,b)=>a-b),q=Array.from({length:125},(_,p)=>p).find(p=>!x.includes(p)&&!t.frame.before_o.includes(p));
 u.ok(Number.isInteger(i)&&Number.isInteger(q),"Unknown actual attempt fixture");
 const events=Array.from({length:count},(_,k)=>u.encoded({candidate_only:true,frame_sha256:u.sha(u.bytes(u.encoded(t.frame))),index:i,x,reply:q,result:"UNKNOWN",pass:k<128?1:2}));
 setRaw(f,counter+"attempts.jsonl",events.join(""));
 update(f,counter+"report.json",r=>{r.pass=2;r.queries_this_pass=128;r.positive_queries_this_pass=0;});
}
pass("exact256 history events with128 attempts in each pass are allowed",()=>{const f=clone(partial);attemptHistory(f,256);const r=run(f);u.ok(r.status==="RECOVERED_CANDIDATES_ONLY"&&r.candidate_covered_H9===36&&!r.complete_source,"Exact new history boundary");});
reject("history257 exceeds the new total cap",()=>{const f=clone(partial);attemptHistory(f,257);run(f);});
reject("attempt journal512KiB plus one exceeds producer bound",()=>{const f=clone(partial);setRaw(f,counter+"attempts.jsonl"," ".repeat(512*1024+1));run(f);});
reject("stale013 three-second import slice",()=>changed(full,counter+"report.json",r=>{r.import_slice_seconds=3;}));
reject("stale013 ten-second H8 deadline",()=>changed(full,base+"report.json",r=>{r.frame_deadline_seconds=10;}));
reject("stale013 history128 declaration",()=>changed(full,counter+"report.json",r=>{r.attempt_history_cap=128;}));
reject("old013 input lease cannot bind015 transport",()=>{const f=clone(full);f.decoded.bundle.source.inputs={bytes:33249,sha256:"71adc0081b41eee930775f07db05534851e05f0b4d6d268cd5913348137f89da"};decode(logOf(f),u,f.observed,f.bindingRaw);});
reject("preserved16 candidate sidecar is outside current output admission",()=>{const f=clone(full);setRaw(f,"preserved_candidates.json","{}\n");run(f);});
return{format:"COMPANION-DISCOVERY015-SYNTHETIC-TEST-RESULTS-V1",synthetic_only:true,producer_outputs_read:false,range,total_cases:ordinal,executed:tests.length,tests,all_passed:true,local_or_native_validity_claimed:false};
}
