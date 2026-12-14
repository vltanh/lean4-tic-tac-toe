function makeExceptional5ReferenceFixture(u,git,base,refs){
"use strict";
const PINS={"pure":{"bytes":171605,"sha256":"90541722784b4b3934f08ea7709049cd9cc18a7805114a044e170a6017a5f779","git_blob":"26f27d0c4b51f0ccd25a6eecd8e85976f874eabe"},"ordinary":{"bytes":478187,"sha256":"aea8075ee720c6f2338de3794cd6e1ef9d41370e580d09b5cc363ec5b6636348","git_blob":"baeb1d47e1ca61be5e51646f8681f3cd65eb0925"},"audit":{"bytes":1153,"sha256":"2259ba282cfb7e0fc4e8c900af568cc23c9a912843183487bc3891171e85b7b6","git_blob":"ff48403fbb676935d56849df523fbce7d892242d"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s)),digest=rows=>u.sha(u.bytes(rows.map(u.encoded).join("")));
eq(Object.keys(refs).sort(),Object.keys(PINS).sort(),"Exact independently frozen reference inputs");
for(const[k,p]of Object.entries(PINS)){u.checked(u.bytes(refs[k]),p,1<<20);eq(git.gitBlob(u.bytes(refs[k])),p.git_blob,"Exact reference "+k);}
const p=u.parse(refs.pure),o=u.parse(refs.ordinary),a=u.parse(refs.audit);
for(const v of [p,o,a])ok(v.candidate_only===true&&v.complete_source===false&&v.ordinary_source_accepted===false&&v.original_endpoint_reads===0,"Reference execution is not source admission");
ok(a.passed===true&&a.source_execution_claimed===false,"Independent audit scope");
eq([p.plays.length,p.steps.length,o.plays.length,o.steps.length],[119,6661,669,9777],"Complete independent fullplay domains");
eq(digest(p.steps),a.pure_fixture_sha256,"Exact virtual transcript");eq(digest(o.steps),a.ordinary_fixture_sha256,"Exact ordinary transcript");
const f={...base,files:{...base.files},independent_reference_fixture_only:true},binding=u.parse(base.refs.source_binding),P=u.parse(base.refs.authority).prefix,OUT=binding.output,rt=OUT+"/runtime.json",rr=u.parse(f.files[rt]);
eq(rr.initial_H7_sha256,a.initial_H7_sha256,"Exact initial interface digest");eq(rr.counter_H8_sha256,a.counter_H8_sha256,"Exact counter interface digest");
const hashes=Object.fromEntries(["initial_H7_sha256","counter_H8_sha256","pure_fixture_sha256","ordinary_fixture_sha256"].map(k=>[k,a[k]]));
Object.assign(rr,{pure_full_board_fixtures:p.plays,ordinary_root_fixtures:o.plays,ordinary_fixture_steps:9777,ordinary_terminal_kinds:["OWIN"],...hashes});f.files[rt]=u.encoded(rr);
const vp=OUT+"/verified.json",v=u.parse(f.files[vp]);for(const k of ["pure_full_board_fixtures","ordinary_root_fixtures","ordinary_fixture_steps","ordinary_terminal_kinds",...Object.keys(hashes)])v[k]=rr[k];v.proof_inputs[rt]=pin(f.files[rt]);f.files[vp]=u.encoded(v);
const cp=P+"/complete.json",c=u.parse(f.files[cp]);c.verified=pin(f.files[vp]);f.files[cp]=u.encoded(c);
const dp=OUT+"/default_contract.json",d=u.parse(f.files[dp]);d.proof_inputs[rt]=pin(f.files[rt]);d.proof_inputs[vp]=pin(f.files[vp]);d.proof_inputs[cp]=pin(f.files[cp]);f.files[dp]=u.encoded(d);
return f;
}