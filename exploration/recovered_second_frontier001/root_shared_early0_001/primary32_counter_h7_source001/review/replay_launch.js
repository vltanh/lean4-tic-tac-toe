function replayPrimary32Launch(u,ledger,refs){
const outputs={};
for(const[name,record]of Object.entries(ledger.files)){
 let raw=refs[name];u.ok(typeof raw==="string","Baseline "+name);
 const edits=record.edits||record.replacements;
 for(const{from,to,count}of edits){u.ok(raw.split(from).length-1===count,"Exact edit "+name);raw=raw.split(from).join(to);}
 const pin=record.current||record.updated;
 u.ok(u.same(u.rawMeta(u.bytes(raw)),{bytes:pin.bytes,sha256:pin.sha256}),"Final bytes "+name);
 outputs[name]=raw;
}
return outputs;
}
