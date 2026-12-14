function collectFamily19FurtherRows(u,g,search,pool,weighted,target,state,options){
 const startTime=Date.now(),limit=options.maxMillis||35000,maxCalls=options.maxCalls||8,bytes=u.b64decode(target.target_mask.base64),f=target.frame,vars=f.variables,boards=[];
 u.checked(bytes,target.target_mask,1<<20);let rank=0;
 for(let k=2;k<vars.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++,rank++)if(bytes[rank>>3]&(1<<(rank&7)))boards.push({index:rank,x:g.sort([...f.base_x,vars[i],vars[j],vars[k]])});
 u.ok(boards.length===170,"Exact current170 candidate domain");const covered=new Set(state.covered),before=[...covered].sort((a,b)=>a-b),results=[],novel=[];
 let next=state.next;
 for(let c=0;c<maxCalls&&Date.now()-startTime<limit;c++){
  const result=search(u,g,pool,weighted,{start:next,count:4096,attempts:4,maxMillis:Math.min(12000,Math.max(1000,limit-(Date.now()-startTime))),seed:17});next=result.next;results.push(result);
  if(result.found){const rows=[result.found.row,g.transform(result.found.row)],valid=rows.map(r=>g.prepare(r,f.base_x,f.before_o)),hits=[];
   for(const b of boards){const which=valid.map((p,i)=>g.match(p,b.x)?i:-1).filter(i=>i>=0);if(which.length)hits.push({index:b.index,rows:which,x:b.x});}
   const added=hits.filter(h=>!covered.has(h.index));if(added.length){novel.push({rows,hits,new_indices:added.map(h=>h.index),ordinal:result.found.ordinal});for(const h of added)covered.add(h.index);}
  }
  if(result.stop==="time"||next>=result.total_fixed_combinations)break;
 }
 return{format:"FAMILY19-ADDITIONAL-CANDIDATE-ROW-SEARCH-V1",candidate_only:true,start:state.next,next,search_calls:results.length,results,novel,candidate_covered_before:before,candidate_covered_after:[...covered].sort((a,b)=>a-b),additional_candidate_positions:covered.size-before.length,accepted_primary_positions:60225,source_admission:false,local_masks_still_require_fresh_literal_replay:true,original_endpoint_reads:0};
}
