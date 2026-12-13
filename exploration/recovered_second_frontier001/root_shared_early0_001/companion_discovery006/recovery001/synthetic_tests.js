function testCompanion006Candidates(make,check,u,E,targets){
"use strict";const results=[],get=(f,n)=>u.parse(u.utf8decode(u.b64decode(f.decoded.bundle.members[n].base64)));
function put(f,n,v){const bytes=u.bytes(u.encoded(v)),b=f.decoded.bundle;b.members[n]={...u.rawMeta(bytes),base64:u.b64encode(bytes)};b.member_bytes=Object.values(b.members).reduce((s,p)=>s+p.bytes,0);f.decoded.header.member_bytes=b.member_bytes;f.decoded.header.members=Object.keys(b.members).length;}
function test(name,complete,mutate,expect){const f=make(u,E,targets,complete);if(mutate)mutate(f);let r,error=null;try{r=check(f.decoded,u,f.observed);}catch(e){error=String(e.message||e);}u.ok(expect==="reject"?!!error:!error&&r.classification===expect&&r.source_completion_accepted===false&&r.native_or_public_certificate_replay===false,name+": "+(error||JSON.stringify(r)));results.push({name,expected:expect,pass:true,...(error?{rejection:error}:{classification:r.classification})});}
test("synthetic_complete_shape_only",true,null,"complete_candidate_pools");
test("synthetic_partial_all_targets_unknown",false,null,"partial_candidate_pools");
test("primary_excluded_bit_cannot_be_unknown",true,f=>{const n="counter32/candidates.json",v=get(f,n),bits=u.b64decode(v.unknown_bitset.base64),i=targets.selection.excluded_indices[0];bits[i>>3]|=1<<(i&7);v.unknown_bitset={...v.unknown_bitset,...u.rawMeta(bits),base64:u.b64encode(bits),set_bits:1};put(f,n,v);},"reject");
test("owned90_bit_cannot_be_unknown",true,f=>{const n="counter32/candidates.json",v=get(f,n),bits=u.b64decode(v.unknown_bitset.base64),r=targets.frame.variables.indexOf(90),i=r*(r-1)*(r-2)/6;bits[i>>3]|=1<<(i&7);v.unknown_bitset={...v.unknown_bitset,...u.rawMeta(bits),base64:u.b64encode(bits),set_bits:1};put(f,n,v);},"reject");
test("changed_compact_filter",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.target_selection.excluded_indices.shift();put(f,n,v);},"reject");
test("old_narrow_frame_rejected",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.frame.base_x.push(90);put(f,n,v);},"reject");
test("oversized_bitset_rejected_before_decode",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.unknown_bitset.bytes++;put(f,n,v);},"reject");
test("bit_count_mismatch_rejected",true,f=>{const n="counter32/candidates.json",v=get(f,n);v.unknown_bitset.set_bits=1;put(f,n,v);},"reject");
test("changed_import_lease",true,f=>{const n="counter32/inputs.json",v=get(f,n);v.import_pool_sha256="0".repeat(64);put(f,n,v);},"reject");
test("mismatched_report_coverage",true,f=>{const n="counter32/report.json",v=get(f,n);v.candidate_covered_targets++;put(f,n,v);},"reject");
test("failed_process_stays_diagnostic",true,f=>{const n="driver_report.json",v=get(f,n);v.processes[2].returncode=1;put(f,n,v);},"diagnostic_partial");
test("failed_job_stays_diagnostic",true,f=>{f.observed.conclusion="failure";},"diagnostic_partial");
test("missing_required_file_stays_diagnostic",true,f=>{delete f.decoded.bundle.members["counter32-2.log"];const b=f.decoded.bundle;b.member_bytes=Object.values(b.members).reduce((s,p)=>s+p.bytes,0);f.decoded.header.member_bytes=b.member_bytes;f.decoded.header.members=Object.keys(b.members).length;},"diagnostic_partial");
test("explicit_finite_books_not_in_pool_export",true,f=>put(f,"finite_candidates.json",{candidate_only:true,complete_source:false,entries:[]}),"reject");
function putRaw(f,n,raw){const bytes=u.bytes(raw),b=f.decoded.bundle;b.members[n]={...u.rawMeta(bytes),base64:u.b64encode(bytes)};b.member_bytes=Object.values(b.members).reduce((s,p)=>s+p.bytes,0);f.decoded.header.member_bytes=b.member_bytes;f.decoded.header.members=Object.keys(b.members).length;}
test("512_query_cap_shape_allowed",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=512;put(f,n,v);},"complete_candidate_pools");
test("513_query_count_rejected",true,f=>{const n="counter32/report.json",v=get(f,n);v.queries_this_pass=513;put(f,n,v);},"reject");
test("positive_row_byte_cap",true,f=>putRaw(f,"counter32/positive.jsonl","x".repeat(512)+"\n"),"reject");
test("attempt_row_byte_cap",true,f=>putRaw(f,"counter32/attempts.jsonl","x".repeat(2048)+"\n"),"reject");
test("1025_attempt_lines_rejected",true,f=>putRaw(f,"counter32/attempts.jsonl","{}\n".repeat(1025)),"reject");
test("torn_journal_stays_diagnostic",true,f=>putRaw(f,"counter32/positive.jsonl","{"),"diagnostic_partial");
return{format:"COMPANION-DISCOVERY006-CONSUMER-SYNTHETIC-TESTS-V1",passed:results.length,total:results.length,synthetic_only:true,transport_authentication_assumed:true,native_or_public_certificate_replay:false,source_completion_accepted:false,fixture_note:"Zero masks are intentional shape-only data. These tests verify metadata and partial boundaries, not game certificates or actual execution.",results};
}