function reproducePrimary9Peer(u,raw,pins){
"use strict";const eq=(a,b,m)=>u.ok(u.same(a,b),m),sha=a=>u.sha(u.bytes(a.map(r=>u.encoded(r)).join("")));
eq(Object.keys(raw).sort(),Object.keys(pins).sort(),"Exact peer reproduction inputs");
for(const[k,p]of Object.entries(pins)){const b=u.bytes(raw[k]);u.ok(b.length===p.bytes&&u.sha(b)===p.sha256,"Pinned input "+k);}
u.ok(raw.source_baseline.split("34-board").length===4&&raw.source_baseline.replaceAll("34-board","5-board")===raw.source,"Whole inherited source mechanics");
function extract(s,name){const a=s.indexOf("def "+name+"(");u.ok(a>=0,"Required verifier function");const b=s.indexOf("\ndef ",a+1);return s.slice(a,b<0?s.length:b);}
for(const n of ["pure_payloads","inspect","authenticated_public_phase","public_batch","runtime_batch","guards"])eq(extract(raw.verify,n),extract(raw.verify_baseline,n),"Accepted verifier unit "+n);
const g=eval("("+raw.geometry+")")(),literal=eval("("+raw.literal_solver+")"),seeds=u.parse(raw.seeds);
const math=eval("("+raw.row_verifier+")")(u,g,literal,u.parse(raw.targets),u.parse(raw.historical_addresses),seeds.rows[0]);eq(math,u.parse(raw.row_expected),"Fresh current170/local/timing result");
eq(seeds.rows,math.rows,"Exact two rows");
const selected=math.covered.map(v=>({H8_index:v.H8_index,index:v.H7_index,reply:v.reply_O8,token:v.selected_token}));
eq(u.parse(raw.prepared_index).bindings,selected,"Fresh prepared bindings");
u.ok(seeds.rows.map(r=>u.encoded(r)).join("")===raw.prepared_rows,"Exact prepared row bytes");
eq(seeds.root_order.map(r=>[r.H7_index,r.H8_index,r.token,r.forced_O8]),selected.map(v=>[v.index,v.H8_index,v.token,v.reply]),"Reference source order");
const factory=eval("("+raw.reference+")"),engine=eval("("+raw.engine+")"),api=factory(u,seeds,engine,literal,{maxNodes:80000000,maxMillis:45000});
const freshPublic=api.publicFixtures(1,2),savedPublic=u.parse(raw.public);
for(const k of ["plays","steps","certificate_records","fixture_step_sha256","certificate_transcript_sha256","opaque_public_payloads"])eq(freshPublic[k],savedPublic[k],"Fresh full public fixture "+k);
const freshRuntime=api.runtimeSamples();eq(freshRuntime,u.parse(raw.runtime),"Fresh runtime samples");
const freshOrdinary=api.run(0,555),savedOrdinary=u.parse(raw.ordinary);
eq(freshOrdinary.plays,savedOrdinary.plays,"All fresh supplemental ordinary plays");eq(freshOrdinary.steps,savedOrdinary.steps,"All fresh supplemental ordinary steps");
const audit=eval("("+raw.audit_code+")")(u,g,seeds,freshPublic,freshRuntime,freshOrdinary);
eq(audit,u.parse(raw.expected_audit),"Fresh complete independent reference audit");
const expected=u.parse(raw.expected_transcripts);
u.ok(expected.public_fixture_step_sha256===audit.public_fixture_sha256&&expected.public_certificate_transcript_sha256===audit.public_certificate_sha256&&expected.binding_sha256===audit.binding_sha256&&expected.runtime_sample_callback_sha256===audit.runtime_sample_sha256,"Expected source comparison hashes");
const pubAggregate=sha([[0,audit.public_certificate_sha256,audit.public_fixture_sha256]]),runAggregate=sha([[0,audit.binding_sha256,audit.runtime_sample_sha256]]);
u.ok(expected.aggregate_public_batch_transcript_sha256===pubAggregate&&expected.aggregate_runtime_batch_transcript_sha256===runAggregate,"Aggregate transcript hashes");
return{format:"PRIMARY009-INDEPENDENT-PEER-REPRODUCTION-V1",passed:true,selected_H7:selected.map(v=>v.index),selected_H8:selected.map(v=>v.H8_index),fresh_row_board_checks:340,fresh_literal_slices:10,fresh_actual_prefixes:555,public_fixtures:2,public_steps:110,public_steps_after_actual_terminal:audit.public_steps_after_actual_terminal,opaque_public_payloads:58,supplemental_ordinary_fixtures:555,supplemental_ordinary_steps:audit.supplemental_ordinary_steps,public_fixture_sha256:audit.public_fixture_sha256,public_certificate_sha256:audit.public_certificate_sha256,binding_sha256:audit.binding_sha256,runtime_sample_sha256:audit.runtime_sample_sha256,aggregate_public_sha256:pubAggregate,aggregate_runtime_sha256:runAggregate,supplemental_ordinary_sha256:audit.supplemental_ordinary_sha256,finite_source_rank:[1,0],source_admission:false,Python_or_native_executed:false,original_endpoint_reads:0,refs_changed:false};
}
