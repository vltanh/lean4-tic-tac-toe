function reproducePrimary11Peer(u,raw,pins){
"use strict";const eq=(a,b,m)=>u.ok(u.same(a,b),m),sha=a=>u.sha(u.bytes(a.map(r=>u.encoded(r)).join("")));
eq(Object.keys(raw).sort(),Object.keys(pins).sort(),"Exact peer reproduction inputs");
for(const[k,p]of Object.entries(pins)){const b=u.bytes(raw[k]);u.ok(b.length===p.bytes&&u.sha(b)===p.sha256,"Pinned input "+k);}
u.ok(raw.source_baseline.split("5-board").length===4&&raw.source_baseline.replaceAll("5-board","2-board")===raw.source,"Whole inherited source mechanics");
function extract(s,name){const a=s.indexOf("def "+name+"(");u.ok(a>=0,"Required verifier function");const b=s.indexOf("\ndef ",a+1);return s.slice(a,b<0?s.length:b);}
for(const n of ["pure_payloads","inspect","authenticated_public_phase","public_batch","runtime_batch","guards"])eq(extract(raw.verify,n),extract(raw.verify_baseline,n),"Accepted verifier unit "+n);
const g=eval("("+raw.geometry+")")(),literal=eval("("+raw.literal_solver+")"),seeds=u.parse(raw.seeds);
const math=eval("("+raw.row_verifier+")")(u,g,literal,u.parse(raw.targets),u.parse(raw.historical_addresses),seeds.rows[0],u.parse(raw.prior_targets),u.parse(raw.accepted009),u.parse(raw.accepted010));eq(math,u.parse(raw.row_expected),"Fresh current160/local/timing result");
eq(seeds.rows,math.rows,"Exact two rows");
const selected=math.covered.map(v=>({H8_index:v.H8_index,index:v.H7_index,reply:v.reply_O8,token:v.selected_token}));
eq(u.parse(raw.prepared_index).bindings,selected,"Fresh prepared bindings");
u.ok(seeds.rows.map(r=>u.encoded(r)).join("")===raw.prepared_rows,"Exact prepared row bytes");
eq(seeds.root_order.map(r=>[r.H7_index,r.H8_index,r.token,r.forced_O8]),selected.map(v=>[v.index,v.H8_index,v.token,v.reply]),"Reference source order");
const domain=u.parse(raw.domain),authority=u.parse(raw.authority),a9=u.parse(raw.accepted009),a10=u.parse(raw.accepted010);
function indices(mask){const b=u.b64decode(mask.base64);u.checked(b,{bytes:mask.bytes,sha256:mask.sha256},1<<20);const out=[];for(let i=0;i<mask.universe;i++)if(b[i>>3]&(1<<(i&7)))out.push(i);u.ok(out.length===mask.set_bits&&mask.encoding==="LSB0-COLEX-BITSET-V1","Exact scope mask");return out;}
const H7=selected.map(v=>v.index),H8=selected.map(v=>v.H8_index),excludedH7=[...a9.selected_H7,...a10.selected_H7].sort((a,b)=>a-b),excludedH8=[...a9.forced_H8,...a10.forced_H8].sort((a,b)=>a-b),exclusion=authority.accepted009010_exclusion;
eq(indices(domain.H7_mask),H7,"Exact fresh H7 domain");eq(indices(domain.H8_mask),H8,"Exact fresh H8 domain");eq(exclusion,domain.disjoint_from_accepted009010,"Authority-domain exclusion");
eq(exclusion.H7_indices,excludedH7,"Frozen excluded H7 roster");eq(exclusion.H8_indices,excludedH8,"Frozen excluded H8 roster");u.ok(!exclusion.source_validity_inherited&&!H7.some(i=>excludedH7.includes(i))&&!H8.some(i=>excludedH8.includes(i)),"Scope disjointness without validity inheritance");
const headerBytes=Uint8Array.from((raw.selected_mask.match(/0x[0-9a-f]{2}/g)||[]).map(x=>parseInt(x.slice(2),16)));u.ok(headerBytes.length===domain.H8_mask.bytes&&u.sha(headerBytes)===domain.H8_mask.sha256&&u.b64encode(headerBytes)===domain.H8_mask.base64,"Exact compiled selected mask");
const factory=eval("("+raw.reference+")"),engine=eval("("+raw.engine+")"),api=factory(u,seeds,engine,literal,{maxNodes:80000000,maxMillis:45000});
const freshPublic=api.publicFixtures(1,2),savedPublic=u.parse(raw.public);
for(const k of ["plays","steps","certificate_records","fixture_step_sha256","certificate_transcript_sha256","opaque_public_payloads"])eq(freshPublic[k],savedPublic[k],"Fresh full public fixture "+k);
const freshRuntime=api.runtimeSamples();eq(freshRuntime,u.parse(raw.runtime),"Fresh runtime samples");
const freshOrdinary=api.run(0,222),savedOrdinary=u.parse(raw.ordinary);
eq(freshOrdinary.plays,savedOrdinary.plays,"All fresh supplemental ordinary plays");eq(freshOrdinary.steps,savedOrdinary.steps,"All fresh supplemental ordinary steps");
const audit=eval("("+raw.audit_code+")")(u,g,seeds,freshPublic,freshRuntime,freshOrdinary);
eq(audit,u.parse(raw.expected_audit),"Fresh complete independent reference audit");
const expected=u.parse(raw.expected_transcripts);
u.ok(expected.public_fixture_step_sha256===audit.public_fixture_sha256&&expected.public_certificate_transcript_sha256===audit.public_certificate_sha256&&expected.binding_sha256===audit.binding_sha256&&expected.runtime_sample_callback_sha256===audit.runtime_sample_sha256,"Expected source comparison hashes");
const derived=u.parse(raw.producer_expected);u.ok(derived.public_batches.length===1&&derived.runtime_batches.length===1,"Exact producer batch domain");u.ok(derived.public_batches[0].certificate_transcript_sha256===audit.public_certificate_sha256&&derived.runtime_batches[0].binding_sha256===audit.binding_sha256&&derived.runtime_batches[0].sample_callback_sha256===audit.runtime_sample_sha256,"Fresh producer expected hashes");
const pubAggregate=sha([[0,audit.public_certificate_sha256,audit.public_fixture_sha256]]),runAggregate=sha([[0,audit.binding_sha256,audit.runtime_sample_sha256]]);
u.ok(expected.aggregate_public_batch_transcript_sha256===pubAggregate&&expected.aggregate_runtime_batch_transcript_sha256===runAggregate,"Aggregate transcript hashes");
return{format:"PRIMARY011-INDEPENDENT-REFERENCE-REPRODUCTION-V1",passed:true,selected_H7:selected.map(v=>v.index),selected_H8:selected.map(v=>v.H8_index),fresh_row_board_checks:320,fresh_literal_slices:10,fresh_actual_prefixes:222,fresh_earlier_prefix_histories:12,accepted009010_scope_disjoint:true,public_fixtures:2,public_steps:110,public_steps_after_actual_terminal:audit.public_steps_after_actual_terminal,opaque_public_payloads:audit.opaque_public_payloads,supplemental_ordinary_fixtures:222,supplemental_ordinary_steps:audit.supplemental_ordinary_steps,public_fixture_sha256:audit.public_fixture_sha256,public_certificate_sha256:audit.public_certificate_sha256,binding_sha256:audit.binding_sha256,runtime_sample_sha256:audit.runtime_sample_sha256,aggregate_public_sha256:pubAggregate,aggregate_runtime_sha256:runAggregate,supplemental_ordinary_sha256:audit.supplemental_ordinary_sha256,finite_source_rank:[1,0],source_admission:false,Python_or_native_executed:false,original_endpoint_reads:0,refs_changed:false};
}
