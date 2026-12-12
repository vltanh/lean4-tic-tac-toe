function checkMain60Continuation008Root(bundle, authority, authorityRaw, codec) {
 const normalize=v=>v&&typeof v==="object"?(Array.isArray(v)?v.map(normalize):Object.fromEntries(Object.entries(v).sort(([a],[b])=>a < b ? -1 : a > b ? 1 : 0).map(([k,x])=>[k,normalize(x)]))):v;
 const eq=(a,b)=>JSON.stringify(normalize(a))===JSON.stringify(normalize(b)),pin=v=>({bytes:v.bytes,sha256:v.sha256});
 const need=(ok,m)=>{if(!ok)throw Error(m);},read=n=>JSON.parse(bundle.files[n].raw);
 const v=bundle.value,pre="exploration/recovered_second_frontier001/adversarial/main60_continuation008",out=pre+"/runs/actions-49006422744-1";
 need(v.source_run==="49006422744"&&v.source_head==="0b4c9eece4527ab67aedbe751df92c9901e9ae55"&&v.candidate_only===true&&v.complete_source===false&&v.source_or_opening_completion_claim===false,"run scope");
 const expected=Object.fromEntries(Object.entries(authority.files).map(([n,p])=>[n,pin(p)]));
 expected[pre+"/authority.json"]={bytes:codec.utf8Bytes(authorityRaw).length,sha256:codec.sha256Bytes(codec.utf8Bytes(authorityRaw))};
 need(Object.keys(expected).length===75&&eq(v.inputs,expected),"fixed75");
 const preparation=read("preparation.json"),seed=read("seed.json"),union=read("union/report.json"),zero=read("zero_query.json"),result=read("run_result.json"),latest=read("latest/report.json"),lease=read("work/inputs.json"),manifest=read("latest/manifest.json"),pointer=read("work/latest.json");
 need(eq(preparation.inputs,expected),"preparation inputs");
 const copies=Object.fromEntries(Object.entries(authority.runtime_copies).map(([name,source])=>[out+"/runtime/"+name,pin(authority.files[source])]));
 const copied={format:"MAIN60-CONTINUATION008-PRIVATE-COPIES-V1",candidate_only:true,complete_source:false,mapping:authority.runtime_copies,source_inputs:expected,old_runtime_or_lease_reused:false};
 const encoded=JSON.stringify(normalize(copied))+"\n";
 copies[out+"/runtime/copied_inputs.json"]={bytes:codec.utf8Bytes(encoded).length,sha256:codec.sha256Bytes(codec.utf8Bytes(encoded))};
 need(eq(copies,preparation.copies)&&Object.keys(copies).length===12,"private exact copies");
 const prepared={...expected,...copies,[out+"/preparation.json"]:pin(bundle.files["preparation.json"])};
 need(Object.keys(prepared).length===88,"prepared88");
 for(const r of [seed,union,zero,read("run_plan.json")])need(eq(r.inputs,prepared),"prepared closure");
 for(const[n,p]of Object.entries(lease.inputs))need(eq(prepared[n],p),"lease subset");
 for(const n of union.loaded_repository_files)need(!!prepared[n],"loaded input");
 need(seed.original_records===33723&&seed.duplicate_originals===0&&seed.attempt_records===30971&&seed.attempts_are_scheduling_only===true&&seed.compact_hints_preserve_all_occurrences===true&&!seed.union_coverage_claim&&!seed.worker_lease_or_selector_seeded,"seed scope");
 need(eq(seed.positive_prefix,{bytes:10790607,sha256:"9d70f7d92f995d50232536f43f8396f6733d18e7259369ab733b79b842affb38"})&&eq(seed.attempt_prefix,{bytes:4899332,sha256:"e9dee4993d22e9d14608cdca0afd063cf43ca63094c0ef845aecb646872bb767"}),"seed pins");
 need(union.input_originals===33723&&union.covered===7102469&&union.retained_originals===33528&&eq(union.smoke_prefix,authority.expected_smoke_prefix)&&union.runtime_restored&&union.no_old_selector_or_source_validity_premise,"union");
 need(eq(union.seed,pin(bundle.files["seed.json"]))&&eq(zero.union_report,pin(bundle.files["union/report.json"]))&&eq(zero.worker_lease,pin(bundle.files["work/inputs.json"])),"report bindings");
 need(zero.all_selector_flags_and_rows_equal&&zero.original_seed_unchanged&&zero.covered===union.covered&&zero.retained_originals===union.retained_originals&&!zero.complete_source,"zero");
 need(result.error===null&&result.rounds_passed===3&&result.rounds_requested===3&&!result.complete_source&&result.candidate_only,"round result");
 need(eq(result.rounds,read("progress.json").rounds)&&eq(result.profile,authority.profile),"round plan");
 need(pointer.snapshot===result.rounds[result.rounds.length-1].snapshot&&eq(pointer.manifest,pin(bundle.files["latest/manifest.json"]))&&eq(manifest.files["report.json"],pin(bundle.files["latest/report.json"])),"last snapshot");
 const base=[0,1,120],before=[4,31,33,60,62,91],variables=Array.from({length:125},(_,i)=>i).filter(i=>!base.includes(i)&&!before.includes(i));
 const choose=(n,k)=>{let v=1;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;return n<k?0:v;};
 const lines=[];for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){if([a,b,c].find(x=>x!==0)!==1)continue;for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)if([x+4*a,y+4*b,z+4*c].every(i=>i>=0&&i<5))lines.push(Array.from({length:5},(_,t)=>25*(x+t*a)+5*(y+t*b)+z+t*c));}
 need(lines.length===109,"geometry");
 function board(x,index,q){need(x.length===7&&eq([...new Set(x)].sort((a,b)=>a-b),x)&&base.every(i=>x.includes(i))&&x.every(i=>Number.isInteger(i)&&i>=0&&i<125&&!before.includes(i)),"board");const parts=x.filter(i=>!base.includes(i)).map(i=>variables.indexOf(i));need(parts.length===4&&parts.reduce((s,i,k)=>s+choose(i,k+1),0)===index,"colex");need(Number.isInteger(q)&&q>=0&&q<125&&!x.includes(q)&&!before.includes(q),"reply");const holes=new Set();for(const line of lines){if(line.some(i=>before.includes(i)))continue;const free=line.filter(i=>!x.includes(i));need(free.length>0,"actual X win");if(free.length===1)holes.add(free[0]);}need(holes.size===0||(holes.size===1&&holes.has(q)),"forced reply");}
 const parseJournal=n=>{const raw=bundle.files[n].raw;need(!raw||raw.endsWith("\n"),"complete journal");return raw?raw.trimEnd().split("\n").map(JSON.parse):[];};
 const positives=parseJournal("new_positive.jsonl"),attempts=parseJournal("new_attempts.jsonl"),seen=new Set(),bindings=new Set();
 let gains=0;for(const r of positives){need(r.candidate_only&&r.public_checked&&r.frame_sha256==="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31","positive");const row=r.row;need(row.length===3&&row[0].length===7&&eq([...new Set(row[0])].sort((a,b)=>a-b),row[0])&&before.every(i=>row[0].includes(i))&&[0,1,2].includes(row[1])&&row[2].length===5&&row[2].every(i=>Number.isInteger(i)&&i>=0&&i<2**25),"allocation");const q=row[0].find(i=>!before.includes(i));board(r.witness_x,r.witness,q);const key=JSON.stringify(row);need(!seen.has(key),"duplicate new original");seen.add(key);need(Number.isInteger(r.origin.index)&&r.origin.index>=0&&r.origin.index<7160245&&r.origin.kind==="native"&&Number.isInteger(r.candidate_gain)&&r.candidate_gain>0,"origin");gains+=r.candidate_gain;bindings.add(r.origin.index+":"+q);}
 let pos=0,unknown=0;for(const r of attempts){need(r.frame_sha256==="960fe8dbe1d9d637abd6f27e9c6e95fef6d6dd7af25a18130d3e410852c05e31","attempt frame");board(r.x,r.index,r.reply);if(r.result==="POSITIVE"){pos++;need(bindings.has(r.index+":"+r.reply),"attempt binding");}else{need(r.result==="UNKNOWN","attempt result");unknown++;}}

 need(positives.length<=1536&&attempts.length<=1536&&pos===positives.length&&bindings.size===positives.length&&unknown+pos===attempts.length,"journal totals");
 need(eq(union.previous_union_prefix,authority.expected_prior_union)&&eq(union.remaining_by_flag,{"0":54457,"1":11,"2":3299,"3":9}),"fresh exact prior/current union");
 need(union.statistics.probes===33723&&union.statistics.committed_originals===33528&&union.rss_ceiling_kib===245760,"fresh union evidence");
 const prior=preparation.prior_candidate_run;
 need(prior.run_id===49001137500&&prior.head==="0d5d95b12994a611066bd6b4111ff99a24cd10e6"&&prior.source_originals===32282&&prior.new_actual_originals===1441&&prior.new_attempt_occurrences===1536&&prior.final_originals===33723&&prior.final_covered===7102469&&prior.final_retained_originals===33528&&prior.max_reported_completed_round_rss_kib===215572&&prior.rss_ceiling_kib===245760&&!prior.old_runtime_or_selector_or_lease_reused,"prior007 report");
 for(const name of ["authority","preparation","seed","union","zero","worker_inputs","result"])need(eq(prior.reports[name],pin(authority.files[authority.prior_007[name]])),"prior007 pinned report "+name);
 const plan=read("run_plan.json");need(eq(plan.limits,authority.limits)&&eq(plan.profile,authority.profile)&&eq(plan.seed,pin(bundle.files["seed.json"])),"run plan");
 need(preparation.candidate_only&&!preparation.complete_source&&Object.keys(lease.inputs).length===29,"private reconstruction lease");
 let previous=union.covered,retained=union.retained_originals,queries=0,natives=0,maxRss=0,attemptCursor=0,positiveCursor=0,previousFlags=union.remaining_by_flag,snapshotOrdinal=1;
 need(zero.snapshot===out+"/work/snapshots/pass001","zero snapshot");
 const rounds=[];
 for(let i=0;i<3;i++){
  const row=result.rounds[i],params={axes:authority.profile.axes,growth:authority.profile.growth,local_calls:authority.profile.local_calls,options:authority.profile.options,per_query:authority.profile.per_query,reconstruction_budget_seconds:600,search_budget_seconds:170,seed:authority.profile.seeds[i]};
  need(row.round===i+1&&Number.isInteger(row.queries)&&0<=row.queries&&row.queries<=512&&Number.isInteger(row.positive_queries)&&0<=row.positive_queries&&row.positive_queries<=row.queries&&Number.isInteger(row.covered)&&row.covered>=previous&&row.covered<=7160234&&row.rss<=245760&&row.rss>0&&eq(row.parameters,params),"bounded round");
  const aa=attempts.slice(attemptCursor,attemptCursor+row.queries),pp=positives.slice(positiveCursor,positiveCursor+row.positive_queries);
  need(aa.length===row.queries&&pp.length===row.positive_queries&&aa.filter(x=>x.result==="POSITIVE").length===row.positive_queries,"per-round journals");
  const bb=new Set(pp.map(p=>p.origin.index+":"+p.row[0].find(x=>!before.includes(x))));
  for(const a of aa)if(a.result==="POSITIVE")need(bb.has(a.index+":"+a.reply),"per-round origin binding");
  const gain=pp.reduce((s,p)=>s+p.candidate_gain,0);
  need(row.covered===previous+gain&&row.retained_originals===retained+pp.length,"per-round gain");
  need(eq(Object.keys(row.remaining_by_flag).sort(),["0","1","2","3"])&&row.remaining_by_flag["1"]===11,"classification keys");
  for(const key of ["0","2","3"])need(Number.isInteger(row.remaining_by_flag[key])&&row.remaining_by_flag[key]>=0&&row.remaining_by_flag[key]<=previousFlags[key],"nonincreasing gap");
  need(row.covered+row.remaining_by_flag["0"]+row.remaining_by_flag["2"]+row.remaining_by_flag["3"]===7160234,"exhaustive round count");
  snapshotOrdinal+=1+Math.floor(row.queries/512);
  need(row.snapshot===out+"/work/snapshots/pass"+String(snapshotOrdinal).padStart(3,"0"),"round snapshot");
  attemptCursor+=row.queries;positiveCursor+=row.positive_queries;queries+=row.queries;natives+=row.positive_queries;
  previous=row.covered;retained=row.retained_originals;previousFlags=row.remaining_by_flag;maxRss=Math.max(maxRss,row.rss);
  rounds.push({round:i+1,queries:row.queries,positives:row.positive_queries,gain,covered:row.covered,retained:row.retained_originals,rss:row.rss});
 }
 need(queries===attempts.length&&natives===positives.length&&positiveCursor===positives.length&&attemptCursor===attempts.length&&previous===union.covered+gains,"journal/result equality");
 need(latest.covered===previous&&latest.retained_originals===retained&&eq(latest.remaining_by_flag,previousFlags)&&latest.candidate_only&&!latest.complete_source,"latest totals");
 need(eq(result.rounds[2].manifest,pin(bundle.files["latest/manifest.json"]))&&eq(result.rounds[2].remaining_by_flag,latest.remaining_by_flag)&&eq(latest.parameters,result.rounds[2].parameters)&&latest.queries===result.rounds[2].queries&&latest.positive_queries===result.rounds[2].positive_queries,"latest binding");
 return {format:"MAIN60-CONTINUATION008-ROOT-RECOVERY-CHECK-V1",source_run:49006422744,source_head:v.source_head,identical_authenticated_envelopes:2,all18_member_hashes_and_git_blobs:true,fixed_inputs:75,prepared_inputs:88,exact_private_copy_pins:true,prior007_reports_bound:true,originals:33723,fresh_union_covered:7102469,zero_query_full_equality_report_bound:true,native_queries:queries,new_originals:natives,unknown_attempts:unknown,new_actual_boards_and_colex_checked:natives,new_candidate_positions:gains,final_covered:previous,final_retained_originals:retained,remaining_quiet:previousFlags["0"],remaining_four:previousFlags["2"],remaining_fork:previousFlags["3"],max_reported_round_rss_kib:maxRss,rounds,all_source_completion_claims_false:true,certificate_replay_performed_by_root:false};
}
