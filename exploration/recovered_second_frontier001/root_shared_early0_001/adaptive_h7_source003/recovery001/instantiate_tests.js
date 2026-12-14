function instantiateAdaptiveH7Source003TestAPI(u,raws){
"use strict";
const get=name=>{u.ok(typeof raws[name]==="string","Missing frozen module "+name);return raws[name];};
const fixture=new Function(get("fixture_tools.js")+";return {make:makeAdaptiveH7Source003Fixture,pack:packAdaptiveH7Source003Fixture};")();
const api={...fixture,consume:eval("("+get("check_receipts.js")+")"),decode:eval("("+get("decode_log.js")+")"),manifest:eval("("+get("check_manifest.js")+")"),stream:eval("("+get("stream_files.js")+")"),reconstruct:eval("("+get("reconstruct_candidates.js")+")"),compare:eval("("+get("compare_actual_references.js")+")"),makeSHA:eval("("+get("sha256_stream.js")+")"),test:eval("("+get("tests.js")+")"),numeric:eval("("+get("actual_binding_tests.js")+")"),referencePlays:u.parse(get("expected_ordinary_plays.json")),expectedRaw:get("expected_data.json")};
api.check=api.consume;return api;
}
