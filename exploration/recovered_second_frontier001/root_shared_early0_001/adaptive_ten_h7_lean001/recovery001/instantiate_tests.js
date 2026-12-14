function instantiateAdaptiveTenLeanTests(u,raws){
"use strict";const f=n=>eval("("+raws[n]+")");
return{u,decode:f("decode_log.js"),check:f("consume.js"),make:f("synthetic_fixture.js"),pack:f("synthetic_packet.js"),gzip:f("synthetic_gzip.js"),test:f("test_synthetic.js"),numeric:f("actual_binding_tests.js"),bind:f("bind_source.js"),makeSHA:f("sha256_stream.js")};
}