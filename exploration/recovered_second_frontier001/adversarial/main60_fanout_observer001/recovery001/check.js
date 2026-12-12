function checkFanoutObserver(decoded,refs,observed,u,g){
"use strict";
const {ok,same,parse}=u;
const eq=(a,b,m)=>ok(same(a,b),m);
const part=v=>({bytes:v.bytes,sha256:v.sha256}),num=(v,l=0,h=Number.MAX_SAFE_INTEGER)=>Number.isSafeInteger(v)&&v>=l&&v<=h;
const pin=s=>({bytes:u.bytes(s).length,sha256:u.sha(u.bytes(s))});
const expected={authority:{bytes:5132,sha256:"c58fd60d47c7793b150948fab212d21e18c3648bbb672157908b496705cd28c1"},
 plan:{bytes:826805,sha256:"7f3665b5954e6da7c3d0727eb9c1583c0d0dacea60f5d4f21190633193f554b8"},
 jobs:{bytes:2139,sha256:"c5cd0d05ef9c9676b61820006cd441fe209609c3f72171b5c5e347101ffe69ab"}};
eq(Object.keys(refs).sort(),Object.keys(expected).sort(),"Exact references");
for(const[k,v]of Object.entries(expected))eq(pin(refs[k]),v,"Reference "+k);
const spec=parse(refs.authority),plan=parse(refs.plan),jobs=parse(refs.jobs);
eq(observed,{run:49039922485,job:150843610774,attempt:1,head:"b04dbd8a40d8cd0ee7794fdf3e9a97d891ce2ffa",
 status:"completed",conclusion:"success",workflow:".github/workflows/main60_fanout_observer001.yml"},"Observed current job");
const prefix=spec.prefix,out=prefix+"/runs/actions-49039922485-1",source=49033182951,head="65c3b3f51ff6d101e1ced6532d15b6993b129ddb";
const fixed=Object.fromEntries(Object.entries(spec.files).map(([n,p])=>[n,part(p)]));fixed[prefix+"/authority.json"]=pin(refs.authority);
ok(Object.keys(fixed).length===8,"Eight current pins");
const bundle=decoded.bundle,M=decoded.members;
const text=n=>{ok(M[n],"Missing member "+n);return M[n].text;},file=n=>parse(text(n)),meta=n=>part(M[n].pin);
eq(bundle.inputs,fixed,"Export closure");eq(bundle.output,out,"Observer output");
for(const k of ["certificate_or_policy_validity_adopted","coverage_adopted","complete_source","whole_main60_complete"])eq(bundle[k],false,"Unadopted "+k);
ok(bundle.hints_only===true&&bundle.complete_observation===true,"Complete observation only");
const hints=file("missing_hints.json"),run=file("run_result.json"),api=file("source_api_checked.json"),
 sourceRun=file("source_run_api.json"),sourceJobs=file("source_jobs_api.json");
eq(file("inputs.json"),fixed,"Saved input map");
ok(hints.format==="MAIN60-FANOUT-MISSING-HINTS-V1"&&run.format==="MAIN60-FANOUT-OBSERVER-RUN-V1","Current formats");
for(const v of [hints,run]){eq(v.inputs,fixed,"Current map");eq(v.source_run,source,"Source run");eq(v.source_head,head,"Source head");
 ok(v.hints_only===true&&v.certificate_or_policy_validity_adopted===false&&v.coverage_adopted===false&&v.whole_main60_complete===false,"Hints scope");
 if(Object.hasOwn(v,"complete_source"))eq(v.complete_source,false,"No source promotion");
 eq(v.complete_observation,true,"All observed");}
eq(run.error,null,"No observation error");ok(Number.isFinite(run.seconds)&&run.seconds>=0&&run.seconds<=1500,"Observation time");
ok(num(run.downloaded_log_bytes,0,192*1024*1024),"Aggregate download cap");eq(run.missing_hints,meta("missing_hints.json"),"Exact hints");
eq([run.observer_run,run.observer_attempt,run.observer_head],["49039922485","1",observed.head],"Observer identity");
const allBatches=Array.from({length:24},(_,i)=>i);
eq(hints.observed_batches,allBatches,"All batches");eq(run.observed_batches,allBatches,"Run all batches");
eq(hints.unobserved_batches,[],"No unseen batch");eq(hints.failed_batches,[],"No batch failure");
eq(hints.selection_plan,expected.plan,"Exact selection plan");eq(hints.expected_parent_count,2963,"Parent count");
eq(hints.expected_all_H8_bindings,328893,"All alias domain");
eq([sourceRun.id,sourceRun.head_sha,sourceRun.run_attempt,sourceRun.event],[source,head,1,"push"],"Source API identity");
eq(sourceRun.repository.full_name,"vltanh/lean4-tic-tac-toe","Source repository");eq(sourceRun.path,jobs.workflow,"Source workflow");
eq(sourceJobs.total_count,24,"Source API total");ok(sourceJobs.jobs.length===24,"All source jobs");
const byJob=new Map(sourceJobs.jobs.map(j=>[j.id,j]));ok(byJob.size===24,"Unique source API jobs");
for(const v of Object.values(jobs.jobs)){const j=byJob.get(v.id);ok(j,"Source job");eq([j.name,j.run_id,j.run_attempt,j.head_sha,j.status,j.conclusion],
 [v.name,source,1,head,"completed","success"],"Selected source job");}
eq(api,{run:source,head,attempt:1,event:"push",run_status_observed:sourceRun.status,
 run_conclusion_observed:sourceRun.conclusion,all_24_selected_jobs_completed_success:true,aggregate_run_status_not_used_as_child_evidence:true},"Checked API observation");
eq(hints.source_api,Object.fromEntries(["source_run_api.json","source_jobs_api.json","source_api_checked.json"].map(n=>[n,meta(n)])),"API byte pins");
const B=[0,1,120],D=[4,31,33,60,62,91],sorted=a=>Array.isArray(a)&&a.every((p,i)=>num(p,0,124)&&(!i||a[i-1]<p));
const add=(a,p)=>[...new Set([...a,p])].sort((a,b)=>a-b),key=(x,o)=>x.join(",")+"|"+o.join(",");
const vars=Array.from({length:125},(_,i)=>i).filter(i=>!B.includes(i)&&!D.includes(i));
const C=(n,k)=>{if(n<k)return 0;let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return Math.round(v);};
const rank=x=>x.filter(p=>!B.includes(p)).reduce((n,p,j)=>n+C(vars.indexOf(p),j+1),0);
const lines=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){
 const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],y=[Math.floor(z/25),Math.floor(z/5)%5,z%5],d=y.map((v,j)=>v-x[j]);
 if(d.some(v=>v%4!==0))continue;const v=d.map(v=>v/4);if(v.some(t=>t< -1||t>1))continue;
 lines.push(Array.from({length:5},(_,j)=>25*(x[0]+j*v[0])+5*(x[1]+j*v[1])+x[2]+j*v[2]));
}
ok(lines.length===109,"Independent endpoint lines");
const won=x=>lines.some(l=>l.every(v=>x.includes(v))),holes=(x,o)=>[...new Set(lines.filter(l=>!l.some(v=>o.includes(v))&&l.filter(v=>x.includes(v)).length===4).map(l=>l.find(v=>!x.includes(v))))].sort((a,b)=>a-b);
const quiet=(x,o)=>{if(won(x)||holes(x,o).length)return false;const tails=lines.filter(l=>!l.some(v=>o.includes(v))&&l.filter(v=>x.includes(v)).length===3).map(l=>l.filter(v=>!x.includes(v)));
 for(let a=0;a<tails.length;a++)for(let b=a+1;b<tails.length;b++)if(tails[a].some(v=>tails[b].includes(v)))return false;return true;};
eq(plan.base_x,B,"Plan BASE");eq(plan.before_o6,D,"Plan O");ok(plan.targets.length===2963&&plan.H8_bindings===328893,"Plan scope");
const parentMap=new Map();
for(const t of plan.targets){ok(sorted(t.x7)&&t.x7.length===7&&B.every(p=>t.x7.includes(p))&&D.every(p=>!t.x7.includes(p))&&!won(t.x7),"Parent board");
 ok(num(t.index)&&rank(t.x7)===t.index&&!parentMap.has(t.index),"Parent colex");eq(t.before_o6,D,"Parent O");eq(holes(t.x7,D),[t.reply],"Unique initial hole");parentMap.set(t.index,t);}
const records=[],missing=new Map(),expectedBoards=new Map(),statuses=[];let sumLogs=0,aliasCount=0;
for(const batch of allBatches){
 const folder="batch-"+String(batch).padStart(2,"0"),status=file(folder+"/status.json"),transport=file(folder+"/transport.json"),r=file(folder+"/hints.json");
 const selected=plan.targets.slice(batch*128,(batch+1)*128),ids=selected.map(x=>x.index),idSet=new Set(ids);
 eq(status.format,"MAIN60-FANOUT-OBSERVER-BATCH-STATUS-V1","Batch status format");
 eq(transport.format,"MAIN60-FANOUT-OBSERVER-BATCH-TRANSPORT-V1","Batch transport format");
 eq(status.batch,batch,"Batch status");eq(status.inputs,fixed,"Batch current pins");eq(status.job,jobs.jobs[batch].id,"Batch job");
 eq([status.source_run,status.source_head,status.transport_and_shape_complete,status.certificate_or_policy_validity_adopted,status.coverage_adopted],[source,head,true,false,false],"Batch status scope");
 eq(Object.keys(status.files).sort(),["hints.json","source.log","source_bundle.json.gz","transport.json"],"Batch exact files");
 for(const n of ["transport.json","hints.json"])eq(status.files[n],meta(folder+"/"+n),"Batch file pin");
 eq(transport.source_log,status.files["source.log"],"Original source log pin");eq(transport.download.log,transport.source_log,"Download pin");
 eq(transport.download.credential_forwarded,false,"No credential forwarding");
 ok(transport.download.signed_hosts.every(h=>h.endsWith(".blob.core.windows.net")||h.endsWith(".actions.githubusercontent.com")),"Allowed signed hosts");
 ok(num(transport.source_log.bytes,0,16*1024*1024),"Source log bound");sumLogs+=transport.source_log.bytes;
 eq(transport.header.gzip,status.files["source_bundle.json.gz"],"Source compressed pin");
 eq(transport.batch,batch,"Transport batch");eq(transport.source_job,jobs.jobs[batch].id,"Transport job");
 eq(transport.source_output,"exploration/recovered_second_frontier001/winning_attack/main60_forcing_fanout001/runs/actions-"+source+"-1/batch-"+String(batch).padStart(2,"0"),"Source output");
 ok(transport.complete_envelopes>=1&&transport.all_complete_envelopes_identical===true,"Authenticated source envelope");
 eq(transport.producer_preparation_valid,true,"Prepared source");eq(transport.producer_preparation_error,null,"No prepare error");eq(transport.producer_candidate_validation_error,null,"Coherent source candidate");
 eq(transport.certificate_or_policy_validity_adopted,false,"No producer proof adoption");
 eq(r.batch,batch,"Batch hints");eq(r.parent_count,ids.length,"Batch parent count");
 const joined=[...r.reported_complete_parent_indices,...r.reported_unknown_parent_indices].sort((a,b)=>a-b);eq(joined,ids,"Parent partition");
 ok(r.policy_validity_adopted===false&&r.coverage_adopted===false,"Hint scope");
 const groups=new Set(),parents=new Set();let n=0;
 for(const v of r.missing_groups){
  const x=v.x8,o=v.before_o7;ok(sorted(x)&&x.length===8&&sorted(o)&&o.length===7&&!x.some(p=>o.includes(p))&&quiet(x,o),"Quiet residual actual board");
  eq(v.group_key,key(x,o),"Exact actual group");ok(v.missing===true&&!groups.has(v.group_key),"Distinct missing group");groups.add(v.group_key);
  if(!expectedBoards.has(v.group_key))expectedBoards.set(v.group_key,{group_key:v.group_key,x8:x,before_o7:o,missing_aliases:[],reported_present_aliases:[],unobserved_batch_aliases:[]});
  for(const alias of v.aliases){
   ok(Array.isArray(alias)&&alias.length===3&&alias.every(Number.isSafeInteger),"Alias shape");
   const [bb,i,xp]=alias,t=parentMap.get(i);ok(bb===batch&&idSet.has(i)&&t&&!t.x7.includes(xp)&&!o.includes(xp),"Alias domain");
   eq(add(t.x7,xp),x,"Alias X");eq(add(D,t.reply),o,"Alias O");
   const ak=alias.join(",");ok(!missing.has(ak),"Unique missing alias");missing.set(ak,v.group_key);expectedBoards.get(v.group_key).missing_aliases.push(alias);n++;parents.add(i);
  }
 }
 eq(n,r.missing_bindings,"Batch missing bindings");eq(groups.size,r.distinct_missing_boards,"Batch groups");
 eq([...parents].sort((a,b)=>a-b),r.reported_unknown_parent_indices,"Exact partial parent set");
 const summary={...r};delete summary.missing_groups;records.push(summary);aliasCount+=n;
 statuses.push({batch,status:meta(folder+"/status.json"),source_job:status.job,files:status.files});
}
eq(hints.batch_summaries,records,"All batch summaries");eq(hints.batch_evidence,statuses,"All batch evidence pins");
eq(sumLogs,run.downloaded_log_bytes,"All downloaded bytes retained");
let count=0;
for(let position=0;position<plan.targets.length;position++){
 const t=plan.targets[position],batch=Math.floor(position/128),o=add(D,t.reply);
 for(let xp=0;xp<125;xp++)if(!t.x7.includes(xp)&&!o.includes(xp)){
  count++;const k=key(add(t.x7,xp),o),v=expectedBoards.get(k);if(!v)continue;
  const alias=[batch,t.index,xp],ak=alias.join(",");
  if(missing.has(ak))eq(missing.get(ak),k,"Missing alias equality");
  else v.reported_present_aliases.push(alias);
 }
}
eq(count,328893,"Exhaustive original alias domain");
const cmp=(a,b)=>a[0]-b[0]||a[1]-b[1]||a[2]-b[2];
const boards=[...expectedBoards.keys()].sort().map(k=>{const v=expectedBoards.get(k);v.missing_aliases.sort(cmp);v.reported_present_aliases.sort(cmp);return v;});
eq(hints.boards,boards,"Independent full alias partition");
eq(hints.distinct_missing_actual_boards,boards.length,"Deduplicated boards");eq(hints.missing_aliases,aliasCount,"Missing alias total");
eq(hints.reported_present_aliases,boards.reduce((s,v)=>s+v.reported_present_aliases.length,0),"Present alias total");eq(hints.unobserved_batch_aliases,0,"No unobserved aliases");
eq(bundle.distinct_missing_actual_boards,boards.length,"Export boards");eq(bundle.missing_aliases,aliasCount,"Export aliases");
const paths=["inputs.json","missing_hints.json","run_result.json","source_run_api.json","source_jobs_api.json","source_api_checked.json"];
for(let b=0;b<24;b++)for(const n of ["status.json","transport.json","hints.json"])paths.push("batch-"+String(b).padStart(2,"0")+"/"+n);
eq(Object.keys(M).sort(),paths.sort(),"Exact78 compact members");
return {format:"MAIN60-FANOUT-OBSERVER-STRICT-RECOVERY-V1",status:"PASS",source:observed,source_fanout:{run:source,head,attempt:1},
 complete_observation:true,member_count:Object.keys(M).length,identical_envelopes:decoded.envelopes,
 current_inputs:8,parents:2963,independently_enumerated_aliases:count,
 distinct_missing_actual_boards:boards.length,missing_aliases:aliasCount,reported_present_aliases:hints.reported_present_aliases,unobserved_aliases:0,
 all_missing_boards_quiet:true,selected_source_jobs_completed_success:24,
 downloaded_log_bytes:sumLogs,seconds:run.seconds,
 missing_hints:meta("missing_hints.json"),run_result:meta("run_result.json"),source_log:decoded.source_log,
 raw:decoded.raw_pin,gzip:decoded.header.gzip,
 original_source_logs_and_gzips_artifact_only:true,
 hints_only:true,certificate_or_policy_validity_adopted:false,coverage_adopted:false,whole_main60_complete:false};
}