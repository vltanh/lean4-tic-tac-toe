function selectPrimaryExportedHashes(transport,u,refs,receipt){
 const out=u.parse(refs.source_binding).output,read=name=>{const path=out+"/"+name,raw=transport.captured[path];u.ok(typeof raw==="string"&&transport.filePins[path],"Authenticated phase capture");u.checked(u.bytes(raw),transport.filePins[path]);return u.parse(raw);};
 u.ok(receipt.sourceCompletionAccepted===true&&receipt.public_support_fixtures===2&&receipt.phases===6&&receipt.files===22,"Reviewed single-batch primary source");
 const pub=read("public-000.json"),runtime=read("runtime-000.json");
 u.ok(pub.batch===0&&runtime.batch===0&&runtime.binding_sha256===receipt.binding_sha256,"Bound batch and common binding");
 const actual={binding_sha256:receipt.binding_sha256,certificate_transcript_sha256:pub.certificate_transcript_sha256,public_fixture_step_sha256:pub.fixture_step_sha256,sample_callback_sha256:runtime.sample_callback_sha256};
 u.ok(Object.values(actual).every(s=>typeof s==="string"&&/^[0-9a-f]{64}$/.test(s)),"Four exported digest shapes");return actual;
}
