(function runCrossRecoveryRegression(api,codec,log,expected){
"use strict";
const ok=(v,m)=>{if(!v)throw Error(m);},cases=[],clone=x=>JSON.parse(JSON.stringify(x));
function pass(name,fn){fn();cases.push({name,accepted:true});}
function reject(name,fn){let failed=false;try{fn();}catch(e){failed=true;}ok(failed,"Mutation accepted: "+name);cases.push({name,rejected:true});}
const meta=b=>({bytes:b.length,sha256:codec.sha256Bytes(b)}),bytes=s=>codec.utf8Bytes(s),json=api.pyencode;
const ctx=api.context(expected),transport=api.decodeTransport(log);
ok(transport.complete_envelopes===1,"one original envelope");
const actual=api.validateEnvelope(transport.envelopes[0],ctx);
cases.push({name:"actual_lossless_bundle_and_candidate_semantics",accepted:true});
const files=actual.files,values={};
for(const[n,f]of Object.entries(files))if(n.endsWith(".json"))values[n]=api.strictJson(api.utf8(f.bytes));
const state=api.preparedState(ctx,files,values),lease=files["work/inputs.json"].pin.sha256;
const positives=api.readJournal(api.utf8(files["work/positive.jsonl"].bytes),"positive",lease),events=api.readJournal(api.utf8(files["work/events.jsonl"].bytes),"event",lease);
const original=positives.rows[0],sourceStart=events.rows.find(z=>z.sequence===original.origin.start);
ok(original&&sourceStart,"actual positive fixture");
const ZERO="0".repeat(64);
function chain(role,records){
 let previous=ZERO;
 return records.map((body,sequence)=>{const z={...body,format:"MAIN33-TO-MAIN60-"+role.toUpperCase()+"-V1",candidate_only:true,sequence,previous_sha256:previous,lease_sha256:lease},line=json(z);previous=meta(bytes(line)).sha256;return line;}).join("");
}
const start={...clone(sourceStart),targets:[original.origin.actual_target]};
const positive={...clone(original),origin:{...clone(original.origin),start:0}};
const trial={kind:"TRY",start:0,row_sha256:sourceStart.row_sha256,target:original.origin.actual_target,status:"ACCEPTED"};
const done={kind:"DONE",start:0,row_sha256:sourceStart.row_sha256,status:"ACCEPTED"};
const js=chain("positive",[positive]),es=chain("event",[start,trial,done]);
const indexes=[...new Set([positive.witness,positive.origin.actual_target])].sort((a,b)=>a-b);
const mini={U:new Set(indexes),indices:indexes,targets:indexes.map(index=>({index,x:api.decodeIndex(index),hole:api.classification(index).holes[0]??null}))};
const check=(j,e)=>api.validateJournals(api.readJournal(j,"positive",lease),api.readJournal(e,"event",lease),mini,ctx.data);
pass("one_actual_transported_positive",()=>check(js,es));
pass("durable_positive_before_TRY_and_DONE",()=>check(js,chain("event",[start])));
pass("durable_positive_before_DONE",()=>check(js,chain("event",[start,trial])));
pass("UNKNOWN_stays_candidate_evidence",()=>check("",chain("event",[start,{...trial,status:"UNKNOWN"},{...done,status:"UNKNOWN"}])));
reject("UNKNOWN_actual_target_cannot_accept",()=>check(js,chain("event",[start,{...trial,status:"UNKNOWN"}])));
reject("wrong_catalog_origin",()=>{const z=clone(positive);z.origin.source_row=(z.origin.source_row+1)%26020;check(chain("positive",[z]),es);});
reject("wrong_actual_target_board",()=>{const z=clone(positive);z.origin.actual_target_x[0]=2;check(chain("positive",[z]),es);});
reject("false_actual_target_checked_flag",()=>{const z=clone(positive);z.origin.actual_target_public_checked=false;check(chain("positive",[z]),es);});
reject("native_witness_wrong_colex",()=>{const z=clone(positive);z.witness_x[0]=2;check(chain("positive",[z]),es);});
reject("wrong_transformed_mask",()=>{const z=clone(positive);z.row[2][0]^=1;check(chain("positive",[z]),es);});
reject("wrong_motion_on_START",()=>check(js,chain("event",[{...start,motion:(start.motion+1)%4},trial,done])));
reject("out_of_range_proposal_ordinal",()=>check(js,chain("event",[{...start,ordinal:46297},trial,done])));
reject("more_than_four_targets",()=>check(js,chain("event",[{...start,targets:[1,2,3,4,5]},trial,done])));
reject("ACCEPTED_TRY_without_positive",()=>check("",es));
reject("accepted_DONE_without_TRY",()=>check(js,chain("event",[start,done])));
reject("UNKNOWN_DONE_conflicts_positive",()=>check(js,chain("event",[start,trial,{...done,status:"UNKNOWN"}])));
reject("duplicate_positive",()=>check(chain("positive",[positive,positive]),es));
reject("wrong_lease_hash",()=>api.readJournal(js,"positive","1".repeat(64)));
reject("broken_previous_hash",()=>api.readJournal(js.replace(ZERO,"1".repeat(64)),"positive",lease));
reject("duplicate_JSON_key",()=>api.strictJson('{"a":1,"a":2}'));
reject("escaped_duplicate_JSON_key",()=>api.strictJson('{"a":1,"\\u0061":2}'));
reject("nonfinite_JSON_number",()=>api.strictJson("1e999"));
reject("trailing_JSON_content",()=>api.strictJson("{} []"));
pass("torn_journal_retained_not_accepted",()=>{const j=api.readJournal(js+"incomplete","positive",lease);ok(j.rows.length===1&&j.torn_final_bytes===10,"torn retention");});
function crc32(b){let x=0xffffffff;for(const q of b){x^=q;for(let i=0;i<8;i++)x=(x>>>1)^((x&1)?0xedb88320:0);}return (x^0xffffffff)>>>0;}
function gzipStored(b){
 ok(b.length<65536,"synthetic block bound");const out=new Uint8Array(10+5+b.length+8);
 out.set([31,139,8,0,0,0,0,0,0,255]);out[10]=1;out[11]=b.length&255;out[12]=b.length>>>8;out[13]=(~b.length)&255;out[14]=((~b.length)>>>8)&255;out.set(b,15);
 const crc=crc32(b),at=15+b.length;for(let i=0;i<4;i++){out[at+i]=(crc>>>(8*i))&255;out[at+4+i]=(b.length>>>(8*i))&255;}return out;
}
function envelope(value,damage){
 const raw=bytes(json(value)),packed=gzipStored(raw);if(damage)damage(packed);
 const h={format:"MAIN33-TO-MAIN60-LOG-ENVELOPE-V1",candidate_only:true,complete_source:false,json:meta(raw),gzip:meta(packed),members:Object.keys(value.files).length},b64=api.b64encode(packed);
 let log="MAIN33_TO_MAIN60_BEGIN "+JSON.stringify(h)+"\n";
 for(let i=0;i<b64.length;i+=4096)log+="MAIN33_TO_MAIN60_CHUNK "+i/4096+" "+b64.slice(i,i+4096)+"\n";
 return log+"MAIN33_TO_MAIN60_END "+h.gzip.sha256+"\n";
}
const sample={format:"MAIN33-TO-MAIN60-EXPORT-V1",candidate_only:true,complete_source:false,source_run:String(expected.run),source_attempt:"1",source_head:expected.head,output:ctx.out,inputs:{},files:{},diagnostics:{},latest_fresh_candidate:null,native_queries:0,all_partial_new_journals_included:true,large_selectors_and_retained_tables_in_artifact:true,source_or_opening_completion_claim:false};
const valid=envelope(sample),withoutEnd=valid.slice(0,valid.lastIndexOf("MAIN33_TO_MAIN60_END "));
pass("single_complete_transport",()=>ok(api.decodeTransport(valid).complete_envelopes===1,"single"));
pass("identical_complete_retry",()=>ok(api.decodeTransport(valid+valid).complete_envelopes===2,"retry"));
pass("torn_then_complete_retry",()=>{const r=api.decodeTransport(withoutEnd+valid);ok(r.complete_envelopes===1&&r.incomplete_envelopes.length===1,"torn retry");});
pass("diagnostic_delimited_retry",()=>{const r=api.decodeTransport(withoutEnd+"##[error] export interrupted\n"+valid);ok(r.complete_envelopes===1&&r.incomplete_envelopes[0].reason==="diagnostic_boundary","diagnostic retry");});
pass("complete_then_torn",()=>{const r=api.decodeTransport(valid+withoutEnd);ok(r.complete_envelopes===1&&r.incomplete_envelopes.length===1,"complete/torn");});
pass("torn_only_requires_recovery",()=>{const r=api.decodeTransport(withoutEnd);ok(r.complete_envelopes===0&&r.needs_artifact_or_complete_retry,"torn only");});
pass("timestamp_and_transport_BOM",()=>{const stamped=valid.trimEnd().split("\n").map((s,i)=>(i===0?"\ufeff":"")+"2026-12-12T00:00:00.0000000Z "+s).join("\n")+"\n";const r=api.decodeTransport(stamped);ok(r.complete_envelopes===1&&r.transport_bom_lines.length===1,"BOM transport");});
reject("orphan_CHUNK",()=>api.scan("MAIN33_TO_MAIN60_CHUNK 0 YQ==\n"));
reject("orphan_END",()=>api.scan("MAIN33_TO_MAIN60_END "+ZERO+"\n"));
reject("wrong_chunk_index",()=>api.scan(valid.replace("CHUNK 0 ","CHUNK 1 ")));
reject("wrong_END_digest",()=>api.scan(valid.replace(/END [a-f0-9]{64}/,"END "+ZERO)));
reject("malformed_protocol_tag",()=>api.scan(valid+"MAIN33_TO_MAIN60_BROKEN x\n"));
reject("truncated_base64_chunk",()=>api.scan(valid.replace(/(CHUNK 0 )([A-Za-z0-9+/=]+)/,(m,a,b)=>a+b.slice(0,-1))));
reject("corrupt_gzip_CRC_with_rehashed_wrapper",()=>api.decodeTransport(envelope(sample,b=>{b[b.length-8]^=1;})));
reject("unsafe_member_path",()=>{const z=clone(sample),b=bytes("x");z.files["../outside"]={...meta(b),encoding:"base64",content:api.b64encode(b)};api.decodeTransport(envelope(z));});
reject("wrong_member_SHA",()=>{const z=clone(sample),b=bytes("x");z.files["logs/probe.log.tail"]={bytes:1,sha256:ZERO,encoding:"base64",content:api.b64encode(b)};api.decodeTransport(envelope(z));});
reject("different_protected_retry",()=>{const b={...actual,files:{...actual.files,"seed.json":{...actual.files["seed.json"],pin:{...actual.files["seed.json"].pin,sha256:ZERO}}}};api.compareEnvelopes(actual,b,0);});
const fullJ=api.validateJournals(positives,events,state.census,ctx.data);
function mutateFinal(name,change){
 reject(name,()=>{const vals={...values,"check001/report.json":clone(values["check001/report.json"]),"check001/remaining.json":clone(values["check001/remaining.json"])};change(vals);api.finalCandidate(ctx,state,files,vals,fullJ,positives,events,actual.value.diagnostics);});
}
mutateFinal("wrong_final_gain",v=>v["check001/report.json"].new_candidate_positions++);
mutateFinal("wrong_final_covered",v=>v["check001/report.json"].covered++);
mutateFinal("wrong_final_input_count",v=>v["check001/report.json"].input_originals++);
mutateFinal("wrong_prepared_closure",v=>{delete v["check001/report.json"].inputs[Object.keys(v["check001/report.json"].inputs)[0]];});
mutateFinal("missing_actual_target_check",v=>v["check001/report.json"].actual_target_and_native_witness_both_checked=false);
mutateFinal("screen_adopted_as_validity",v=>v["check001/report.json"].screen_used_as_acceptance=true);
mutateFinal("wrong_final_native_counter",v=>v["check001/report.json"].statistics.fresh_native_witnesses++);
mutateFinal("wrong_final_tactical_flag",v=>v["check001/report.json"].remaining_by_flag["2"]++);
mutateFinal("over_RSS_cap",v=>v["check001/report.json"].final_rss.current_rss_kib=245761);
mutateFinal("remaining_duplicate",v=>v["check001/remaining.json"].indices.push(v["check001/remaining.json"].indices[0]));
mutateFinal("remaining_new_witness",v=>{const a=v["check001/remaining.json"].indices;a.push(positives.rows[0].witness);a.sort((x,y)=>x-y);});
return{format:"MAIN33-TO-MAIN60-RECOVERY-REGRESSION-V1",verdict:"PASS",run:expected.run,job:expected.job,head:expected.head,
 original_log:transport.original_log,complete_envelopes:transport.complete_envelopes,member_count:actual.header.members,
 cases:cases.length,positive_cases:cases.filter(x=>x.accepted).length,negative_cases:cases.filter(x=>x.rejected).length,checks:cases,
 actual_summary:actual.summary,certificate_replay:false,native_execution:false,refs_changed:false};
})
