async function runPrimary9PeerReceiptChunk(offset,count){
 const {u,save}=eval("("+load("r172:UtilCode")+")")();
 const indices=load("s9r:Requirements").gates.remaining_receipt_cases.slice(offset,offset+count),completed=load("s9r:Completed")||[];
 u.ok(count<=5&&indices.length===count&&indices.every(i=>!completed.includes(i)),"Bounded fresh receipt shard");
 const modules=load("s9r:Modules"),api=eval("("+modules["test_api.js"]+")")(u,modules,eval("("+load("resume:streamSHA")+")")),state=load("s9r:State")||{};
 const result=await api.receipt(indices,u,api.consume,api.pack,api.gzip,api.make,api.materialize,load("s9r:AuditRefs"),load("s9r:Refs"),state);
 store("s9r:State",state);for(const r of result.cases)store("s9r:Case"+r.index,r);
 const report={...result,production_freeze:"e9346b715cb91fb2eff6ae5b04a9a628bcfea91b",helper_freeze:"5497d6a1a08e4ffe4d6c3f8b4e8eceaf10894c4e",requirements:"8596d7d8938fd4de6305bcd83680b996c79746a2"};
 const pin=await save(load("s9:Prefix")+"/receiver_tests/chunk_"+String(offset).padStart(3,"0")+".json",u.encoded(report),"s9r:Chunk"+offset);
 store("s9r:Chunks",[...(load("s9r:Chunks")||[]),pin]);store("s9r:Completed",[...completed,...indices]);
 return{indices,passed:result.passed,total_completed:completed.length+indices.length,pin};
}
