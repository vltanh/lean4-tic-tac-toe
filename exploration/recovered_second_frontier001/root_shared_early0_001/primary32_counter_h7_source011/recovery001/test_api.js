function instantiatePrimary011TestAPI(u,modules,makeSHA){
"use strict";
const mapping={consume:"check_receipt.js",decode:"decode.js",manifest:"manifest.js",stream:"stream.js",make:"synthetic_fixture.js",pack:"synthetic_packet.js",gzip:"synthetic_gzip.js",
materialize:"materialize_data.js",identity:"actual_identity_cases.js",receipt:"receipt_cases.js",scope:"scope_cases.js",focused:"focused_tests.js",current:"current_scope_cases.js",reference:"reference_fixture.js",referenceControls:"reference_controls.js"};
const api={makeSHA};for(const[name,file]of Object.entries(mapping)){u.ok(typeof modules[file]==="string","Exact test module "+file);api[name]=eval("("+modules[file]+")");u.ok(typeof api[name]==="function","Test module function "+file);}return api;
}