function receiptMutationFixture(f,u,name,edit){
 const copy=JSON.parse(JSON.stringify(f));const P="exploration/recovered_second_frontier001/winning_attack/main60_whole_source001",OUT=P+"/runs/actions-49058286663-1",path=name.startsWith(P+"/")?name:OUT+"/"+name;
 const obj=u.parse(copy.transport.captured[path]);edit(obj);
 copy.transport.captured[path]=u.encoded(obj);const pin=u.rawMeta(u.bytes(copy.transport.captured[path]));copy.transport.filePins[path]=pin;copy.transport.manifest.value.files[path].raw=pin;
 copy.transport.manifest.rawText=u.encoded(copy.transport.manifest.value);copy.transport.manifest.pin=u.rawMeta(u.bytes(copy.transport.manifest.rawText));return copy;
}
