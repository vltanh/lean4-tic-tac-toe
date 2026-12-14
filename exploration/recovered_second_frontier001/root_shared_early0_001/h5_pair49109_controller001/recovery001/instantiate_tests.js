function instantiateH5Pair49109TestAPI(u,raws){
"use strict";const get=n=>{u.ok(typeof raws[n]==="string","Missing frozen module "+n);return raws[n];};
const fixture=new Function(get("synthetic_fixture.js")+";return {make:makeH5Pair49109Fixture,pack:packH5Pair49109Fixture};")();
return{...fixture,decode:eval("("+get("decode_log.js")+")"),manifest:eval("("+get("check_manifest.js")+")"),stream:eval("("+get("stream_files.js")+")"),check:eval("("+get("check_receipts.js")+")"),test:eval("("+get("focused_tests.js")+")"),numeric:eval("("+get("binding_tests.js")+")"),makeSHA:eval("("+get("sha256_stream.js")+")"),git:eval(get("git.js"))};
}
