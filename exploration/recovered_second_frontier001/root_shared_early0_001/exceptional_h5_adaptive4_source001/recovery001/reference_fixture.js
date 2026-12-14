function makeExceptional4ReferenceFixture(u,git,base,refs){
"use strict";
const PINS={"pure":{"bytes":59016,"sha256":"ee984465e247c1b1f518b4d1d57a3441bb6012cb03cc6d82b97359fec591a2f5","git_blob":"f98a3d01262490bda0a69f336da3c3e7e9c3e860"},"ordinary":{"bytes":163280,"sha256":"a6d024bfd50ac7a252542bdc74167d04049c08c19368f667818aee9b0f22c9f3","git_blob":"6f09ddd0969b7d1c2cd0cd0aade6ffcfe436694f"},"audit":{"bytes":3529,"sha256":"9d7fa9b475a13305f6a1156bb4ba919bee7e453b727e64b2237361e304139b8a","git_blob":"782c7db5a2279a07b23858b1b2bcd948a9845a4b"}};
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pin=s=>u.rawMeta(u.bytes(s));
eq(Object.keys(refs).sort(),Object.keys(PINS).sort(),"Exact reference evidence");
for(const[k,p]of Object.entries(PINS)){u.checked(u.bytes(refs[k]),p,1<<20);eq(git.gitBlob(u.bytes(refs[k])),p.git_blob,"Git reference "+k);}
const p=u.parse(refs.pure),o=u.parse(refs.ordinary),audit=u.parse(refs.audit),f={...base,files:{...base.files},independent_reference_fixture_only:true},binding=u.parse(base.refs.source_binding),P=u.parse(base.refs.authority).prefix,OUT=binding.output;
ok(p.candidate_only===true&&p.complete_source===false&&o.candidate_only===true&&o.complete_source===false&&audit.source_admission_performed===false,"Independent references are not source admission");
const digest=rows=>u.sha(u.bytes(rows.map(u.encoded).join("")));
eq([p.plays.length,p.steps.length,o.plays.length,o.steps.length],[41,2295,223,3106],"Complete independent fullplay rosters");
eq(digest(p.steps),audit.transcript_hashes.pure_fixture_sha256,"Exact pure transcript");eq(digest(o.steps),audit.transcript_hashes.ordinary_fixture_sha256,"Exact ordinary transcript");
eq(digest(o.initial_H7_records),audit.transcript_hashes.initial_H7_sha256,"Exact initial transcript");eq(digest(o.counter_H8_records),audit.transcript_hashes.counter_H8_sha256,"Exact counter transcript");
const rt=OUT+"/runtime.json",rr=u.parse(f.files[rt]);
eq(rr.initial_H7_records,o.initial_H7_records,"Reference initial domain");eq(rr.counter_H8_records,o.counter_H8_records,"Reference counter domain");
Object.assign(rr,{pure_full_board_fixtures:p.plays,ordinary_root_fixtures:o.plays,ordinary_fixture_steps:3106,ordinary_terminal_kinds:["OWIN"],...audit.transcript_hashes});f.files[rt]=u.encoded(rr);
const vp=OUT+"/verified.json",v=u.parse(f.files[vp]);for(const k of ["pure_full_board_fixtures","ordinary_root_fixtures","ordinary_fixture_steps","ordinary_terminal_kinds",...Object.keys(audit.transcript_hashes)])v[k]=rr[k];v.proof_inputs[rt]=pin(f.files[rt]);f.files[vp]=u.encoded(v);
const cp=P+"/complete.json",c=u.parse(f.files[cp]);c.verified=pin(f.files[vp]);f.files[cp]=u.encoded(c);
const dp=OUT+"/default_contract.json",d=u.parse(f.files[dp]);d.proof_inputs[rt]=pin(f.files[rt]);d.proof_inputs[vp]=pin(f.files[vp]);d.proof_inputs[cp]=pin(f.files[cp]);f.files[dp]=u.encoded(d);
return f;
}
