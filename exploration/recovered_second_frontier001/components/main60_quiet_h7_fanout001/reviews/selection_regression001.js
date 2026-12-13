function regressMain60QuietFanoutSelection(select,remaining,receipt,pilot,frequencies,reference,u){
 "use strict";
 const clone=x=>JSON.parse(JSON.stringify(x)),ok=(v,m)=>{if(!v)throw Error(m);},results=[];
 const fresh=()=>({remaining:clone(remaining),receipt:clone(receipt),pilot:clone(pilot),frequencies:clone(frequencies)});
 function test(name,change,reject=true){
  const x=fresh();change(x);let value,error;
  try{value=select(x.remaining,x.receipt,x.pilot,x.frequencies);}catch(e){error=String(e.message||e);}
  if(reject)ok(error,name+" did not reject");
  else{
   ok(!error,name+" rejected: "+error);
   ok(value.batch_count===62&&value.remaining_actual_quiet_count===3918,"Exact overall scope");
   ok(u.same(value.batches,reference.batches),"Every batch exact");
   ok(u.same(value.target_batches.map((a,batch)=>({batch,targets:a.length,...u.rawMeta(u.bytes(u.encoded(a)))})),reference.target_batch_pins),"Every target/reply-order hash exact");
   const flat=value.batches.flat();ok(new Set(flat).size===3918&&flat.every((n,i)=>i===0||flat[i-1]<n),"One sorted disjoint partition");
   ok(!flat.some(n=>pilot.complete_indices.includes(n)),"No already completed pilot target");
   ok(value.target_batches.every((a,i)=>a.length===(i===61?14:64)),"Exact per-batch sizes");
  }
  results.push({name,expected:reject?"REJECT":"PASS",passed:true,...(error?{diagnostic:error}:{})});
 }
 test("accepted all actual quiet partition",()=>{},false);
 test("duplicate required rank",x=>x.remaining.indices[1]=x.remaining.indices[0]);
 test("boolean required rank",x=>x.remaining.indices[0]=true);
 test("missing required rank",x=>x.remaining.indices.pop());
 test("wrong measured coverage",x=>x.receipt.covered++);
 test("wrong quiet count",x=>{x.receipt.remaining_by_flag["0"]--;x.remaining.remaining_by_flag["0"]--;});
 test("pilot root omitted",x=>x.pilot.complete_indices.pop());
 test("pilot foreign root",x=>x.pilot.complete_indices[0]=0);
 test("pilot UNKNOWN retained",x=>x.pilot.unknown_indices=[99]);
 test("pilot frame changed",x=>x.pilot.before_o6[0]=3);
 test("pilot whole-family promotion",x=>x.pilot.whole_main60_complete=true);
 test("pilot not cold complete",x=>x.pilot.complete_exact_subset=false);
 test("pilot finite scope substituted",x=>x.pilot.finite_nodes=1);
 test("negative frequency",x=>x.frequencies["24"]=-1);
 test("noncanonical reply key",x=>x.frequencies["024"]=1);
 test("fractional frequency",x=>x.frequencies["24"]=1.5);
 return{format:"MAIN60-QUIET-H7-FANOUT-SELECTION-REGRESSION-V1",cases:results.length,passed:results.length,
  all3918_actual_targets_checked:true,all62_batch_hashes_checked:true,source_or_native_replay:false,results};
}