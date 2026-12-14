function makeExceptional6ReferenceFixture(u,git,base,refs){
"use strict";
const PINS={"pure":{"bytes":61541,"sha256":"a2a488b2e4b1245ec47d5009ef97fdffe66c900f10550d6d748eb69745490c3d","git_blob":"b718eb47a3f3a1a848c82d0ed444798a93b0a4e5"},"ordinary":{"bytes":268961,"sha256":"532c3bfa6f8c334c5e97698ffaa44a53ffcad9123d4e96e337ef687090a61e1c","git_blob":"89b32c3a29a1bff0578a943eeb266fc6f507efc1"},"audit":{"bytes":1040,"sha256":"462c204eb6fef27348f9128da869f21c431c8617c9f792b95399c4c463de3fd3","git_blob":"6ed780dbf64360c57ca71d875e6310b181e4256a"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s)),digest=rows=>u.sha(u.bytes(rows.map(u.encoded).join("")));
eq(Object.keys(refs).sort(),Object.keys(PINS).sort(),"Exact independently frozen reference inputs");
for(const[k,p]of Object.entries(PINS)){u.checked(u.bytes(refs[k]),p,1<<20);eq(git.gitBlob(u.bytes(refs[k])),p.git_blob,"Exact reference "+k);}
const p=u.parse(refs.pure),o=u.parse(refs.ordinary),a=u.parse(refs.audit);
for(const v of [p,a])ok(v.candidate_only===true&&v.ordinary_source_accepted===false&&v.original_endpoint_reads===0&&v.source_execution_claimed===false,"Reference execution is not source admission");
ok(a.complete_source===false&&o.source_outputs_read===false&&o.source_accepted===false,"Ordinary reference has no source admission");
ok(a.passed===true&&a.source_execution_claimed===false,"Independent audit scope");
eq([p.plays.length,p.steps.length,o.plays.length,o.steps.length],[37,2066,773,4181],"Complete independent fullplay domains");
eq(digest(p.steps),a.pure_fixture_sha256,"Exact virtual transcript");eq(digest(o.steps),a.ordinary_fixture_sha256,"Exact ordinary transcript");
const f={...base,files:{...base.files},independent_reference_fixture_only:true},binding=u.parse(base.refs.source_binding),P=u.parse(base.refs.authority).prefix,OUT=binding.output,rt=OUT+"/runtime.json",rr=u.parse(f.files[rt]);
eq(rr.initial_H7_sha256,a.initial_H7_sha256,"Exact initial interface digest");eq(rr.counter_H8_sha256,a.counter_H8_sha256,"Exact counter interface digest");
const hashes=Object.fromEntries(["initial_H7_sha256","counter_H8_sha256","pure_fixture_sha256","ordinary_fixture_sha256"].map(k=>[k,a[k]]));
Object.assign(rr,{pure_full_board_fixtures:p.plays,ordinary_root_fixtures:o.plays,ordinary_fixture_steps:4181,ordinary_terminal_kinds:["OWIN"],...hashes});f.files[rt]=u.encoded(rr);
const vp=OUT+"/verified.json",v=u.parse(f.files[vp]);for(const k of ["pure_full_board_fixtures","ordinary_root_fixtures","ordinary_fixture_steps","ordinary_terminal_kinds",...Object.keys(hashes)])v[k]=rr[k];v.proof_inputs[rt]=pin(f.files[rt]);f.files[vp]=u.encoded(v);
const cp=P+"/complete.json",c=u.parse(f.files[cp]);c.verified=pin(f.files[vp]);f.files[cp]=u.encoded(c);
const dp=OUT+"/default_contract.json",d=u.parse(f.files[dp]);d.proof_inputs[rt]=pin(f.files[rt]);d.proof_inputs[vp]=pin(f.files[vp]);d.proof_inputs[cp]=pin(f.files[cp]);f.files[dp]=u.encoded(d);
return f;
}