function testQuietFanoutAggregate(records,authority,selection,sourceJobs,u,git,aggregate){
 const copy=x=>JSON.parse(JSON.stringify(x)),results=[];
 function test(name,edit,want){const rows=copy(records);edit(rows);let value,error=null;
  try{value=aggregate(rows,authority,selection,sourceJobs,u,git);}catch(e){error=String(e.message||e);}
  if(want?(error!==null):(error===null))throw Error(name+" unexpected "+(error||"success"));
  results.push({name,passed:true,expected:want?"accept":"reject",...(error?{diagnostic:error}:{})});return value;
 }
 const result=test("all62 actual sources",()=>{},true);
 if(result.summary.completed_roots!==3918||result.summary.unknown_indices.length!==0
  ||result.summary.terminal_signature_sha256!=="482f6d63ccd34381916f9b9d92f7fa163685c7e649cf99a2b6b8d5dc071829ad"
  ||result.summary.journal.starts!==4673||result.summary.journal.positives!==3918
  ||result.summary.journal.unknown_results!==755||result.summary.journal.pending!==0
  ||result.inputs.current_inputs!==468)throw Error("Actual aggregate");
 test("missing final batch",r=>r.pop(),false);
 test("swapped batch positions",r=>{[r[0],r[1]]=[r[1],r[0]];},false);
 test("wrong source job",r=>r[0].result.source.job++,false);
 test("modified actual policy",r=>{const first=Object.keys(r[0].entries)[0];r[0].entries[first].policy[1][0]^=1;},false);
 test("changed candidate pin",r=>{const path=Object.keys(r[0].files).find(p=>p.endsWith("/candidate.json"));r[0].files[path].sha256="0".repeat(64);},false);
 test("changed batch digest",r=>r[0].result.terminal_signature_sha256="0".repeat(64),false);
 test("incomplete current cold closure",r=>r[0].result.closures.cold=39,false);
 test("unbound extra entry",r=>{r[0].entries["1"]=r[0].entries[Object.keys(r[0].entries)[0]];},false);
 return{format:"MAIN60-QUIET-H7-FANOUT-AGGREGATE-REGRESSION-V1",cases:results.length,all_passed:true,results,
  actual_terminal_digest:result.summary.terminal_signature_sha256,certificate_or_native_replay:false,
  precondition:"Every input record was produced by the frozen full source consumer; these tests cover assembly only."};
}