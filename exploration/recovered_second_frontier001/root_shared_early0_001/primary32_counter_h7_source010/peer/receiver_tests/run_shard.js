async function runPrimary10PeerReceiptChunk(offset,count){
 const {u,save}=eval("("+load("r172:UtilCode")+")")();
 const indices=load("s10r:Requirements").gates.remaining_receipt_cases.slice(offset,offset+count),completed=load("s10r:Completed")||[];
 u.ok(count<=5&&indices.length===count&&indices.every(i=>!completed.includes(i)),"Bounded fresh receipt shard");
 const modules=load("s10r:Modules"),api=eval("("+modules["test_api.js"]+")")(u,modules,eval("("+load("resume:streamSHA")+")")),state=load("s10r:State")||{};
 const result=await api.receipt(indices,u,api.consume,api.pack,api.gzip,api.make,api.materialize,load("s10r:AuditRefs"),load("s10r:Refs"),state);
 store("s10r:State",state);for(const r of result.cases)store("s10r:Case"+r.index,r);
 const report={...result,production_freeze:"bf9cdc98b670750de07dea1eb30d529513726215",helper_freeze:"54874dfd3d0f480cbd27290a0efa31314696ddd8",requirements:"6949ca2b1f0bad795a0861b55371b00893b711e5"};
 const pin=await save(load("s10:Prefix")+"/receiver_tests/chunk_"+String(offset).padStart(3,"0")+".json",u.encoded(report),"s10r:Chunk"+offset);
 store("s10r:Chunks",[...(load("s10r:Chunks")||[]),pin]);store("s10r:Completed",[...completed,...indices]);
 return{indices,passed:result.passed,total_completed:completed.length+indices.length,pin};
}
