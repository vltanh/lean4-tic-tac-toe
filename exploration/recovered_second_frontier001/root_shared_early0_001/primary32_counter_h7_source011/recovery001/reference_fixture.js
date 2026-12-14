function makePrimary011ReferenceFixture(u,refs,data,makeFixture,publicRaw){
"use strict";
const PUBLIC_PIN={"bytes":3758,"sha256":"edf8effe0ac75b2e60865a3b7e966c981168b8efe320358add542cae5ef51e1f"};
u.ok(u.same(u.rawMeta(u.bytes(publicRaw)),PUBLIC_PIN),"Frozen independent Source011 public reference");
const reference=u.parse(publicRaw),fixture=makeFixture(refs,u,data,{}),files=fixture.files,OUT=u.parse(refs.source_binding).output,P=OUT.split("/runs/")[0];
u.ok(reference.format==="PRIMARY011-INDEPENDENT-PUBLIC-REFERENCE-V1"&&reference.source_admission===false&&reference.plays.length===2&&reference.steps.length===110,"Exact independent public reference scope");
const digest=rows=>u.sha(u.bytes(rows.map(u.encoded).join("")));
u.ok(digest(reference.steps)===reference.fixture_step_sha256,"Independent public step digest");
u.ok(digest(reference.certificate_records)===reference.certificate_transcript_sha256,"Independent public certificate digest");
const get=n=>u.parse(files[OUT+"/"+n]),put=(n,v)=>files[OUT+"/"+n]=u.encoded(v),pin=n=>u.rawMeta(u.bytes(files[n]));
const batch=get("public-000.json");u.ok(batch.certificate_transcript_sha256===reference.certificate_transcript_sha256,"Same first selected support witnesses");
batch.virtual_full_board_plays=reference.plays;batch.fixture_step_sha256=reference.fixture_step_sha256;batch.ordinary_terminal_kinds=["OWIN"];batch.opaque_public_payloads=reference.opaque_public_payloads;
put("public-000.json",batch);
const verified=get("verified.json");verified.virtual_full_board_plays=reference.plays;verified.ordinary_terminal_kinds=["OWIN"];
verified.public_batch_transcript_sha256=digest([[0,reference.certificate_transcript_sha256,reference.fixture_step_sha256]]);
verified.proof_inputs[OUT+"/public-000.json"]=pin(OUT+"/public-000.json");put("verified.json",verified);
const descriptor=u.parse(files[P+"/complete.json"]);descriptor.verified=pin(OUT+"/verified.json");files[P+"/complete.json"]=u.encoded(descriptor);
const defaults=get("default_contract.json");for(const path of[OUT+"/public-000.json",OUT+"/verified.json",P+"/complete.json"])defaults.proof_inputs[path]=pin(path);put("default_contract.json",defaults);
return{...fixture,independent_public_reference:PUBLIC_PIN,fixture_step_sha256:reference.fixture_step_sha256,source_admission:false};
}