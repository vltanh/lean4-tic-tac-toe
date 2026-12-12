(function regression(consumer,options) {
"use strict";
const {codec:o,primitives:p}=options;
const need=(v,m)=>{if(!v)throw Error(m);};
const r=consumer.buildReferences(options),C=consumer.context,OUT="exploration/recovered_second_frontier001/components/main60_xy_fresh_check001/runs/actions-"+C.run+"-"+C.attempt;
const meta=b=>({bytes:b.length,sha256:o.sha256Bytes(b)});
function gzipStored(raw){
 const blocks=Math.ceil(raw.length/65535)||1,out=new Uint8Array(10+blocks*5+raw.length+8);
 out.set([31,139,8,0,0,0,0,0,0,255],0);let at=10,off=0;
 for(let n=0;n<blocks;n++){const size=Math.min(65535,raw.length-off);out[at++]=n===blocks-1?1:0;out[at++]=size&255;out[at++]=size>>>8;const inverse=(~size)&65535;out[at++]=inverse&255;out[at++]=inverse>>>8;out.set(raw.subarray(off,off+size),at);at+=size;off+=size;}
 let crc=0xffffffff;for(const byte of raw){crc^=byte;for(let j=0;j<8;j++)crc=(crc>>>1)^((crc&1)?0xedb88320:0);}crc=(crc^0xffffffff)>>>0;
 for(const n of [crc,raw.length>>>0])for(let j=0;j<4;j++)out[at++]=(n>>>(8*j))&255;
 need(at===out.length,"gzip length");return out;
}
const item=text=>{const b=o.utf8Bytes(text);return {...meta(b),encoding:"base64",content:p.bytes64(b)};};
const value={format:"MAIN60-XY-FRESH-CHECK-EXPORT-V1",candidate_only:true,complete_source:false,
 fresh_reconstruction_passed:false,source_or_opening_completion_claim:false,native_queries:0,search_phases_reexecuted:0,
 source_run:String(C.run),source_head:C.head,source_attempt:"1",output:OUT,inputs:r.fixed,
 original_failed_run:49012155102,original_failed_job:150753762903,
 original_failed_head:"516834451056c011452d2bcf6402ddc59f122d4f",original_fresh_final_reconstruction_passed:false,
 original_archive:r.a.bundle.archive,original_archive_pin:r.a.files[r.a.bundle.archive],
 original_journals_reused_byte_identically:false,new_journal_records_created:0,
 files:{"authority/authority.json":item(options.authorityText),
        "authority/gc_delta001.json":item(options.deltaText)},
 diagnostics:{},validation_error:null,original_source_integrity:{all_original_source_records_present_and_unchanged:false},
 artifact_only_reproducible_files:{},new_reports_and_remaining_zero_list_included:true,fresh_candidate:null};
function encoded(v,rawText){
 const raw=o.utf8Bytes(rawText===undefined?JSON.stringify(v):rawText),gz=gzipStored(raw),text=p.bytes64(gz),chunks=Math.ceil(text.length/4096);
 need(p.bytes64(o.gunzip64(text))===p.bytes64(raw),"gzip codec roundtrip");
 const header={format:"MAIN60-XY-FRESH-CHECK-LOG-V1",gzip:meta(gz),json:meta(raw),members:Object.keys(v.files).length,candidate_only:true,complete_source:false,
  fresh_reconstruction_passed:v.fresh_reconstruction_passed,native_queries:0,search_phases_reexecuted:0,chunks};
 const lines=["MAIN60_XY_FRESH_CHECK_BEGIN "+JSON.stringify(header)];
 for(let i=0;i<chunks;i++)lines.push("MAIN60_XY_FRESH_CHECK_CHUNK "+i+" "+text.slice(4096*i,4096*(i+1)));
 lines.push("MAIN60_XY_FRESH_CHECK_END "+header.gzip.sha256);
 return {lines,log:lines.join("\n"),header};
}
const base=encoded(value),passed=[];
function good(name,log,incomplete=0,envelopes=1){const x=consumer.recover(log,options);need(x.summary.fresh_reconstruction_passed===false&&x.summary.partial_status_preserved===true,"Synthetic partial promoted");need(x.summary.complete_envelopes===envelopes&&x.summary.incomplete_attempts.length===incomplete,name);passed.push(name);}
function bad(name,log){let threw=false;try{consumer.recover(log,options);}catch(_){threw=true;}need(threw,"Mutation accepted: "+name);passed.push(name);}
good("partial_exact",base.log);
good("identical_complete_retry",base.log+"\n"+base.log,0,2);
good("diagnostic_delimited_torn_retry",base.lines.slice(0,3).join("\n")+"\n##[error]stopped export\n"+base.log,1,1);
good("trailing_incomplete_attempt",base.log+"\n"+base.lines.slice(0,2).join("\n"),1,1);
good("timestamped_original_log",base.lines.map(s=>"2026-12-12T12:00:00.0000000Z "+s).join("\n"));
bad("orphan_chunk",base.lines[1]+"\n"+base.log);
bad("orphan_end",base.lines[base.lines.length-1]+"\n"+base.log);
bad("missing_first_chunk",[base.lines[0],...base.lines.slice(2)].join("\n"));
bad("duplicate_chunk",[base.lines[0],base.lines[1],...base.lines.slice(1)].join("\n"));
bad("malformed_protocol",base.log+"\nMAIN60_XY_FRESH_CHECK_BAD x");
bad("wrong_end",base.lines.slice(0,-1).join("\n")+"\nMAIN60_XY_FRESH_CHECK_END "+"0".repeat(64));
bad("no_complete_envelope",base.lines.slice(0,-1).join("\n"));
const clone=()=>JSON.parse(JSON.stringify(value));
for(const [name,mutate]of [
 ["changed_run",v=>v.source_run="1"],["changed_head",v=>v.source_head="0".repeat(40)],
 ["changed_attempt",v=>v.source_attempt="2"],["changed_output",v=>v.output+="/other"],
 ["source_claim",v=>v.complete_source=true],["opening_claim",v=>v.source_or_opening_completion_claim=true],
 ["new_query",v=>v.native_queries=1],["new_phase",v=>v.search_phases_reexecuted=1],
 ["new_record",v=>v.new_journal_records_created=1],
 ["failed_source_relabel",v=>v.original_fresh_final_reconstruction_passed=true],
 ["old_source_changed",v=>v.original_failed_run=1],
 ["input_pin_changed",v=>v.inputs[Object.keys(v.inputs)[0]].sha256="0".repeat(64)],
 ["unknown_member",v=>v.files["../escape"]=item("x")],
 ["authority_payload_changed",v=>v.files["authority/authority.json"]=item("{}\n")],
 ["incomplete_promoted",v=>v.fresh_reconstruction_passed=true],
 ["partial_candidate_label",v=>v.fresh_candidate={covered:7151149}],
 ["archive_pin_changed",v=>v.original_archive_pin.sha256="0".repeat(64)]
]){const v=clone();mutate(v);bad(name,encoded(v).log);}
const duplicate='{"format":"wrong",'+JSON.stringify(value).slice(1);
bad("duplicate_json_key",encoded(value,duplicate).log);
const changed=clone();changed.validation_error="different";bad("changed_complete_retry",base.log+"\n"+encoded(changed).log);
return {format:"MAIN60-XY-FRESH-CHECK-CONSUMER-SYNTHETIC-REGRESSION-V1",passed:true,
 cases:passed,case_count:passed.length,synthetic_partial_fixture_only:true,
 actual_fresh_receipt_tested:false,source_or_native_execution:false,
 no_source_completion_claim:true,reference_inputs:consumer.references,context:consumer.context,
 synthetic_envelope:{gzip:base.header.gzip,json:base.header.json,chunks:base.header.chunks}};
})