function checkMain24H9Recovery(bundle,options,codec,helpers,u){
 "use strict";
 const PREFIX="exploration/recovered_second_frontier001/winning_attack/main24_h9_complement001";
 const AUTH={bytes:54965,sha256:"80f4cbc4220eb676692bff11b0aa89a5c7ed4278f7dc9290df842e09bcdb7fd5"};
 const SEED={bytes:248270,sha256:"98d93ccb978f76e9b0ce4c4990c2e3f278a1ce16a174caede2b7dd6a2306b7fd"};
 const BASIS="37f5201f66404bd2b53d49f5c6fd50a45bec10e1",SOURCE_HEAD="5b03ac0a40b94fb4e6076db4bced7c2a2094015d";
 const WORKFLOW={git_blob:"d85db628c07a9e4c5420f2e95534ada55849b720",bytes:11334,sha256:"ab65dee52188cbd1ee229da6e175fbf03e63d2504deecdf4e28148441e4e0f0e"};
 const {ok,same:eq,object,parse,plain,pin}=u;
 const int=(v,lo=0,hi=Number.MAX_SAFE_INTEGER)=>Number.isSafeInteger(v)&&v>=lo&&v<=hi;
 const sort=a=>[...a].sort((a,b)=>a-b),keys=o=>Object.keys(o).sort();
 const exactKeys=(v,w,label)=>ok(object(v)&&eq(keys(v),[...w].sort()),label);
 const clone=v=>parse(JSON.stringify(v)),rawPin=f=>pin(f);
 const launch=options.launch,job=options.job,run=options.run;
 ok(object(launch)&&int(launch.run,1)&&int(launch.attempt,1)&&int(launch.job_id,1)&&/^[a-f0-9]{40}$/.test(launch.head),"Pinned launch identity");
 ok(eq(launch.workflow,WORKFLOW),"Pinned corrected workflow");
 u.checked(u.bytes(options.workflowText),WORKFLOW);
 ok(run&&run.id===launch.run&&run.head_sha===launch.head&&run.run_attempt===launch.attempt&&run.status==="completed"&&run.path===".github/workflows/main24_h9_complement001.yml"&&run.event==="push"&&run.head_branch==="research/five-cube-recovery-checkpoint","Observed completed run/workflow");
 ok(job&&job.id===launch.job_id&&job.run_id===launch.run&&job.head_sha===launch.head&&job.run_attempt===launch.attempt&&job.name==="Exact 33-parent H9 complement"&&job.status==="completed","Observed completed job");
 ok(["success","failure","cancelled","timed_out","action_required","neutral","skipped","startup_failure","stale"].includes(job.conclusion),"Observed job conclusion");
 u.checked(u.bytes(options.authorityText),AUTH);u.checked(u.bytes(options.seedText),SEED);
 const spec=parse(options.authorityText),seed=parse(options.seedText);
 const expected={parents:33,known_H8_bindings:3612,missing_H8_bindings:51,pre_O8_boards:27,post_O8_boards:15,
  flat_graft_poststates:3,finite_poststates:12,H9_physical_children:1308,retained_finite_children:0};
 ok(spec.format==="MAIN24-H9-COMPLEMENT-AUTHORITY-V1"&&spec.prefix===PREFIX&&spec.basis_commit===BASIS,"Authority identity");
 ok(spec.candidate_only===true&&spec.complete_source===false&&spec.source_run===49006650322&&spec.source_attempt===1&&spec.source_head===SOURCE_HEAD,"Authority scope");
 ok(eq(spec.expected,expected)&&spec.new_H10_expansion===false,"Authority obligations");
 ok(Object.keys(spec.files).length===105&&spec.basis_files.length===92&&Object.keys(spec.generated).length===13,"Authority closure sizes");
 ok(spec.public_files.length===17&&spec.native_files.length===2&&eq(spec.candidate_pools.map(x=>x.batch),Array.from({length:23},(_,i)=>i)),"Source inputs");
 ok(eq(pin(spec.files[spec.seed_path]),SEED)&&spec.seed_path===PREFIX+"/seed.json","Composite seed authority");
 ok(bundle.authenticated_bundle===true&&bundle.header.format==="MAIN24-H9-COMPLEMENT-LOG-ENVELOPE-V1","Authenticated envelope required");
 const value=bundle.value,files=value.files,output=PREFIX+"/runs/actions-"+launch.run+"-"+launch.attempt;
 const staticPins=Object.fromEntries(Object.entries(spec.files).map(([n,p])=>[n,pin(p)]));
 staticPins[PREFIX+"/authority.json"]=AUTH;
 ok(Object.keys(staticPins).length===106,"Static closure");
 ok(value.format==="MAIN24-H9-COMPLEMENT-EXPORT-V1"&&value.candidate_only===true&&value.complete_source===false,"Export scope");
 ok(value.source_run===String(launch.run)&&value.source_attempt===String(launch.attempt)&&value.source_head===launch.head&&value.output===output,"Export actual run/output");
 ok(value.basis_commit===BASIS&&value.seed_source_run===49006650322&&value.seed_source_head===SOURCE_HEAD,"Export historical basis");
 ok(eq(value.inputs,staticPins)&&eq(value.authority,AUTH),"Export static pins");
 ok(value.whole_main24_complete===false&&value.new_H10_expansion===false&&value.all_partial_policies_and_full_journals_included===true&&value.temporary_proposal_selector_is_not_an_exported_policy===true,"Export scope flags");
 ok(Array.isArray(value.cold_checked_indices)&&bundle.header.cold_checked_roots===value.cold_checked_indices.length,"Cold header");
 for(const f of Object.values(files))u.fileBytes(f);
 if(files["seed.json"])ok(plain(files["seed.json"])===options.seedText,"Unchanged exported seed bytes");
 const basic={format:"MAIN24-H9-COMPLEMENT-RECOVERY-CHECK-V1",run:launch.run,attempt:launch.attempt,head:launch.head,job_id:launch.job_id,
  job_conclusion:job.conclusion,output,source_log:bundle.original_log,gzip:bundle.header.gzip,json:bundle.header.json,
  authority:AUTH,seed:SEED,static_inputs:106,authenticated_original_export:true,all_exported_member_hashes_checked:true,raw_outputs_available_for_lossless_storage:true,
  native_or_certificate_replay:false,whole_main24_complete:false,new_opening_claimed:false};
 if(job.conclusion==="success")ok(files["driver_report.json"]&&files["termination_preflight.json"]&&files["verified.json"],"Successful job requires full driver/cold evidence");
 const read=n=>{ok(files[n],"Missing "+n);return parse(plain(files[n]));};
 const partial=reason=>({...basic,coherent_candidate:false,cold_receipt_structurally_valid:false,completed_subset:[],
  unvalidated_outputs_preserved:true,reason,no_result_inferred_from_interruption:true});
 if(!files["candidate.json"]){
  ok(!files["verified.json"]&&value.cold_checked_indices.length===0&&value.candidate_subset_complete===false,"Receipt without candidate");
  ok(!options.requireCold,"Required cold receipt absent");return partial("No candidate snapshot");
 }
 function coherent(){
  const base=[1,91,93],before=[0,24,31,33,62,124],board=Array.from({length:125},(_,i)=>i),lines=[];
  for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){
   if([a,b,c].find(v=>v!==0)!==1)continue;
   for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
    if([x+4*a,y+4*b,z+4*c].every(v=>v>=0&&v<5))
     lines.push(Array.from({length:5},(_,k)=>25*(x+k*a)+5*(y+k*b)+z+k*c));
   }
  }ok(lines.length===109&&new Set(lines.map(x=>sort(x).join(","))).size===109,"Independent 109 lines");
  const cells=(v,n)=>{ok(Array.isArray(v)&&eq(v,sort(v))&&new Set(v).size===v.length&&v.every(p=>int(p,0,124))&&(n===undefined||v.length===n),"Actual cell set");return v;};
  const add=(x,p)=>sort([...x,p]),free=(x,o)=>board.filter(p=>!x.includes(p)&&!o.includes(p));
  const won=x=>lines.some(l=>l.every(p=>x.includes(p)));
  const geometry=(x,o)=>{
   cells(x);cells(o);ok(x.every(p=>!o.includes(p)),"Disjoint actual sets");
   const hs=new Set(),tails=[];let win=false;
   for(const l of lines){if(l.some(p=>o.includes(p)))continue;const t=l.filter(p=>!x.includes(p));
    if(t.length===0)win=true;else if(t.length===1)hs.add(t[0]);else if(t.length===2)tails.push(t);}
   const forks=[];for(let a=0;a<tails.length;a++)for(let b=a+1;b<tails.length;b++)
    if(tails[a].some(p=>tails[b].includes(p)))forks.push([...new Set([...tails[a],...tails[b]])]);
   const holes=sort(hs);let choices=win||holes.length>1?[]:holes.length?holes:free(x,o);
   choices=choices.filter(p=>forks.every(t=>t.includes(p)));
   return{win,holes,forks,choices};
  };
  const reply=(x,o,q)=>{ok(int(q,0,124)&&geometry(x,o).choices.includes(q),"Actual safe reply");};
  const flat=c=>Array.isArray(c)&&c.length===2&&int(c[0],0,2)&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(m=>int(m,0,2**25-1));
  const key=(x,o)=>x.join(",")+"|"+o.join(",");
  const choose=(n,k)=>{if(n<k)return 0;let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return v;};
  const vars=free(base,before);
  const indexOf=x=>{cells(x,7);ok(base.every(p=>x.includes(p))&&x.every(p=>!before.includes(p)),"H7 frame");
   const extra=x.filter(p=>!base.includes(p)).map(p=>vars.indexOf(p));ok(extra.length===4&&extra.every(v=>v>=0),"H7 variables");
   return extra.reduce((a,p,k)=>a+choose(p,k+1),0);};
  const indices=seed.target_indices;
  ok(seed.format==="MAIN24-H9-COMPLEMENT-SEED-V1"&&seed.candidate_only===true&&seed.complete_source===false&&eq(seed.expected,expected),"Seed scope");
  ok(seed.source_run===49006650322&&seed.source_head===SOURCE_HEAD&&eq(seed.base_x,base)&&eq(seed.before_o6,before),"Seed frame/basis");
  ok(eq(indices,sort(new Set(indices)))&&indices.length===33&&indices.every(i=>int(i,0,7160244)),"Exact selected roots");
  ok(eq(keys(seed.entries),indices.map(String).sort())&&eq(keys(seed.parent_sources),keys(seed.entries)),"Exact seed entries");
  ok(eq(sort(Object.keys(seed.sources).map(Number)),spec.seed_batches),"Seed source batches");
  for(const source of Object.values(seed.sources))for(const role of ["candidate","receipt","recovery"]){
   const item=source[role];ok(eq(pin(item),pin(spec.files[item.path]))&&item.git_blob===spec.files[item.path].git_blob,"Byte-bound prior provenance");
  }
  const posts=Object.create(null),children=Object.create(null),pre=new Set();let retained=0,aliases=0,preflightSignature="";
  for(const i of indices){
   const entry=seed.entries[i],node=entry.node,source=seed.parent_sources[i];
   exactKeys(entry,["reply","node"],"Seed root keys");exactKeys(node,["x","o","book","unknown"],"Seed node keys");
   const x=cells(node.x,7),o=cells(node.o,7),geo=geometry(x,before);
   ok(indexOf(x)===i&&!geo.win&&eq(geo.holes,[entry.reply])&&x.filter(p=>[90,92,94].includes(p)).length!==2,"Required colex single four");
   reply(x,before,entry.reply);ok(eq(o,add(before,entry.reply)),"Actual O7 set");
   ok(int(source.batch,0,22)&&source.batch!==19&&object(seed.sources[source.batch]),"Parent batch");
   for(const role of ["candidate","receipt","recovery"])ok(source[role]===seed.sources[source.batch][role].path,"Parent provenance");
   cells(node.unknown);ok(node.unknown.length>0&&object(node.book),"Partial seed");
   const knownMoves=Object.keys(node.book).map(p=>{ok(String(Number(p))===p&&int(Number(p),0,124),"Child key");return Number(p);});
   ok(eq(sort([...knownMoves,...node.unknown]),free(x,o))&&free(x,o).length===111,"Complete seed X8 partition");
   for(const p of sort(knownMoves)){
    const z=node.book[p];ok(Array.isArray(z)&&z.length===2&&flat(z[1]),"Unchanged flat H8 seed");
    const xx=add(x,p);reply(xx,o,z[0]);const oo=add(o,z[0]);
    preflightSignature+=JSON.stringify([i,p,xx,oo,z[1]])+"\n";retained++;
   }
   for(const p of node.unknown){
    const xx=add(x,p),g=geometry(xx,o);ok(!g.win&&g.holes.length===1&&eq(g.choices,g.holes),"Forced residual X8");
    const q=g.holes[0],oo=add(o,q),pk=key(xx,oo),bk=key(xx,o);
    ok(!won(oo),"No actual O8 win");pre.add(bk);aliases++;
    if(!posts[pk])posts[pk]={key:pk,x8:xx,o8:oo,bindings:[]};
    posts[pk].bindings.push({batch:source.batch,parent:i,arrival:p,reply:q,pre_key:bk});
   }
  }
  ok(retained===3612&&aliases===51&&pre.size===27&&keys(posts).length===15,"Exact retained/residual census");
  const graftKeys=keys(seed.flat_donors);ok(graftKeys.length===3&&graftKeys.every(k=>posts[k]),"Three donor posts");
  for(const pk of keys(posts)){
   const row=posts[pk],graft=Object.hasOwn(seed.flat_donors,pk);row.bindings.sort((a,b)=>a.batch-b.batch||a.parent-b.parent||a.arrival-b.arrival);
   row.mode=graft?"flat_graft":"finite";const moves=free(row.x8,row.o8);ok(moves.length===109,"H9 domain");
   if(graft){const donor=seed.flat_donors[pk];ok(row.bindings.length===1&&flat(donor.payload[1]),"Exact flat graft");
    ok(seed.sources[donor.batch]&&donor.candidate===seed.sources[donor.batch].candidate.path&&donor.receipt===seed.sources[donor.batch].receipt.path,"Graft provenance");
    preflightSignature+=JSON.stringify(["graft",pk,donor.payload[1]])+"\n";
   }
   for(const p of moves){
    const xx=add(row.x8,p),g=geometry(xx,row.o8);ok(!g.win&&!g.holes.length&&!g.forks.length&&g.choices.length>0,"Every prospective H9 child quiet");
    if(graft)continue;const k=key(xx,row.o8);ok(!children[k],"Unique H9 physical board");
    children[k]={key:k,x9:xx,before_o8:row.o8,post_key:pk,arrival:p,bindings:row.bindings.map(a=>[a.parent,a.arrival,p])};
   }
  }
  ok(keys(children).length===1308,"Twelve complete H9 domains");
  const obligations={format:"MAIN24-H9-COMPLEMENT-OBLIGATIONS-V1",candidate_only:true,complete_source:false,expected,
   posts:Object.fromEntries(keys(posts).map(k=>[k,posts[k]])),children:Object.fromEntries(keys(children).map(k=>[k,children[k]]))};
  ok(eq(read("obligations.json"),obligations),"Exact exported obligations");

  const preflight=read("preflight.json");
  ok(preflight.format==="MAIN24-H9-COMPLEMENT-PREFLIGHT-V1"&&preflight.candidate_only===true&&preflight.complete_source===false&&eq(preflight.inputs,staticPins)&&eq(preflight.expected,expected),"Fresh preflight closure");
  ok(preflight.actual_known_payloads_checked===3612&&preflight.actual_flat_grafts_checked===3&&preflight.all_51_forced_aliases_checked===true&&preflight.all_1308_H9_children_quiet===true,"Preflight actual scope");
  ok(preflight.native_compiled===true&&preflight.native_queries===0&&preflight.runtime_restored===true&&preflight.nested_exception_restoration===true,"Preflight completion");
  ok(preflight.terminal_signature_sha256===u.sha(u.bytes(preflightSignature)),"Independent preflight terminal digest");
  const preparedPins={...staticPins};
  for(const[n,p]of Object.entries(spec.generated)){ok(!Object.hasOwn(preparedPins,n),"Generated input overlap");preparedPins[n]=pin(p);}
  for(const n of ["preflight.json","seed.json","obligations.json"])preparedPins[output+"/"+n]=rawPin(files[n]);
  ok(Object.keys(preparedPins).length===122,"Prepared input closure");
  const preparation=read("preparation_manifest.json"),reconstruction=read("reconstruction.json"),hints=read("shadow_hints.json");
  ok(preparation.format==="MAIN24-H9-COMPLEMENT-PREPARATION-V1"&&preparation.candidate_only===true&&preparation.complete_source===false&&eq(preparation.inputs,preparedPins),"Preparation closure");
  ok(eq(preparation.files,{"shadow_hints.json":rawPin(files["shadow_hints.json"]),"reconstruction.json":rawPin(files["reconstruction.json"])}),"Preparation file pins");
  ok(reconstruction.format==="MAIN24-H9-COMPLEMENT-RECONSTRUCTION-V1"&&reconstruction.candidate_only===true&&reconstruction.complete_source===false&&eq(reconstruction.inputs,preparedPins),"Reconstruction closure");
  ok(reconstruction.covered===7075726&&reconstruction.retained_originals===36207&&eq(reconstruction.remaining_by_flag,{"0":62486,"1":123,"2":2867,"3":59,"4":18984}),"Exact unchanged successful pool reconstruction");
  ok(reconstruction.native_game_queries===0&&reconstruction.saved_selectors_used===false&&reconstruction.fresh_original_only_reconstruction===true&&reconstruction.old_local_games_replayed===false&&reconstruction.runtime_restored===true&&reconstruction.temporary_selector_intentionally_discarded===true,"Original-only candidate reconstruction scope");
  const original=reconstruction.originals;
  ok(original.baseline_records===17283&&eq(original.journal_records,[16005,3051])&&int(original.unique_original_rows,36207,36339)&&int(original.identical_rows_deduplicated,0,132)&&original.unique_original_rows+original.identical_rows_deduplicated===36339,"Original input accounting");
  ok(reconstruction.native_statistics.probes===original.unique_original_rows,"Every original row probed");
  u.pinShape(reconstruction.selector_hash_only,28640980);ok(reconstruction.selector_hash_only.bytes===28640980,"Temporary selector bytes");
  ok(/^[a-f0-9]{64}$/.test(reconstruction.classification_sha256),"Classification hash");
  ok(hints.format==="MAIN24-H9-COMPLEMENT-SHADOW-HINTS-V1"&&hints.candidate_only===true&&hints.complete_source===false&&eq(hints.base_x,base)&&eq(hints.before_o6,before)&&hints.all_hints_require_fresh_actual_checks===true,"Candidate hint scope");
  const needed7=new Set(),needed8=new Set();
  for(const row of Object.values(children)){
   const extra=row.x9.filter(p=>!base.includes(p));
   for(let a=0;a<extra.length;a++){
    needed8.add(row.x9.filter(p=>p!==extra[a]).join(","));
    for(let b=a+1;b<extra.length;b++)needed7.add(indexOf(row.x9.filter(p=>p!==extra[a]&&p!==extra[b])));
   }
  }
  const decode=i=>{ok(int(i,0,7160244),"Colex rank");let n=i,maximum=115,extra=[];
   for(let k=4;k>0;k--){let q=maximum;while(choose(q,k)>n)q--;ok(q>=k-1,"Colex unrank");extra.push(vars[q]);n-=choose(q,k);maximum=q-1;}
   const x=sort([...base,...extra]);ok(n===0&&indexOf(x)===i,"Colex roundtrip");return x;};
  exactKeys(hints.h7,["supports","states","uncovered_shadow_indices"],"H7 hint keys");
  ok(Array.isArray(hints.h7.supports)&&object(hints.h7.states)&&Array.isArray(hints.h7.uncovered_shadow_indices),"H7 hints");
  const hitIndices=sort(Object.keys(hints.h7.states).map(k=>{ok(String(Number(k))===k,"H7 state key");return Number(k);}));
  const missed7=hints.h7.uncovered_shadow_indices;
  ok(eq(missed7,sort(new Set(missed7)))&&eq(sort([...hitIndices,...missed7]),sort(needed7)),"All needed H7 shadows classified");
  const tokens=new Set();
  for(const[i,t]of Object.entries(hints.h7.states)){
   ok(int(t,1,hints.h7.supports.length),"Hint token");tokens.add(t);
   const row=hints.h7.supports[t-1];ok(Array.isArray(row)&&row.length===3&&flat(row.slice(1)),"H7 row shape");
   cells(row[0],7);ok(before.every(p=>row[0].includes(p))&&decode(Number(i)).every(p=>!row[0].includes(p)),"Actual H7 hint frame");
  }
  ok(tokens.size===hints.h7.supports.length,"No unreferenced hint originals");
  ok(reconstruction.needed_H7_shadows===needed7.size&&reconstruction.H7_shadow_hits===hitIndices.length&&reconstruction.H7_hint_originals===hints.h7.supports.length,"H7 hint report");
  const poolPaths=new Set(spec.candidate_pools.map(x=>x.path)),h8BySource=new Map(),h8Signatures=new Set();
  ok(Array.isArray(hints.h8)&&reconstruction.H8_hint_boards_and_certificates===hints.h8.length&&int(reconstruction.H8_hint_occurrences,hints.h8.length),"H8 hint count");
  for(const hint of hints.h8){
   exactKeys(hint,["x","o","certificate","source"],"H8 hint fields");cells(hint.x,8);cells(hint.o,8);
   ok(hint.x.every(p=>!hint.o.includes(p))&&base.every(p=>hint.x.includes(p))&&before.every(p=>hint.o.includes(p))&&flat(hint.certificate),"H8 proposal board");
   exactKeys(hint.source,["path","parent","arrival"],"H8 source metadata");
   ok(poolPaths.has(hint.source.path)&&needed8.has(hint.x.join(","))&&int(hint.source.arrival,0,124),"Candidate-pool hint");
   const sx=decode(hint.source.parent),g=geometry(sx,before);
   ok(g.holes.length===1&&!g.win&&eq(hint.x,add(sx,hint.source.arrival))&&hint.o.includes(g.holes[0]),"H8 original parent");
   const so=add(before,g.holes[0]),qq=hint.o.filter(p=>!so.includes(p));ok(qq.length===1,"H8 source O exchange");reply(hint.x,so,qq[0]);
   const sig=JSON.stringify([hint.x,hint.o,hint.certificate]);ok(!h8Signatures.has(sig),"Duplicate H8 hint");h8Signatures.add(sig);
   h8BySource.set(JSON.stringify([hint.source.path,hint.source.parent,hint.source.arrival]),hint);
  }
  const leased={...staticPins};
  for(const n of ["seed.json","obligations.json","preflight.json","shadow_hints.json","reconstruction.json","preparation_manifest.json"])leased[output+"/"+n]=rawPin(files[n]);
  ok(Object.keys(leased).length===112,"Materializer lease closure");
  const lease=read("inputs.json"),leaseHash=files["inputs.json"].sha256;
  ok(lease.format==="MAIN24-H9-COMPLEMENT-LEASE-V1"&&lease.candidate_only===true&&lease.complete_source===false&&eq(lease.inputs,leased)&&eq(lease.expected,expected),"Lease identity");
  ok(eq(lease.seed,rawPin(files["seed.json"]))&&eq(lease.obligations,rawPin(files["obligations.json"]))&&eq(lease.hints,rawPin(files["shadow_hints.json"])),"Lease file pins");
  ok(eq(lease.profiles,spec.profiles)&&eq(lease.limits,spec.limits)&&lease.preserve_every_existing_payload===true&&lease.new_H10_expansion===false&&lease.all_51_forced_aliases===true&&lease.only_actual_flat_admissions===true,"Lease limits/admission");
  const journalMeta={};
  function journal(name){
   const raw=plain(files[name+".jsonl"]),out=[];let previous="0".repeat(64),offset=0;
   while(offset<raw.length){
    const end=raw.indexOf("\n",offset);ok(end>=0,"Torn active journal "+name);
    const line=raw.slice(offset,end+1),bytes=u.bytes(line);ok(bytes.length<=65536&&line.length>1,"Journal line size");
    const rec=parse(line);ok(rec.format==="MAIN24-H9-COMPLEMENT-"+name.toUpperCase()+"-V1"&&rec.candidate_only===true,"Journal scope");
    ok(rec.lease_sha256===leaseHash&&rec.sequence===out.length&&rec.previous_sha256===previous,"Exact raw journal chain");
    previous=u.sha(bytes);out.push(rec);offset=end+1;
   }
   journalMeta[name]={records:out.length,last_sha256:previous,...rawPin(files[name+".jsonl"])};return out;
  }
  const attempts=journal("attempts"),positives=journal("positive"),results=journal("results");
  const tried=new Set(),perProfile={},perBoardProfile={};
  for(const item of attempts){
   const row=children[item.key];ok(row&&int(item.profile,0,2)&&eq(item.actual_x,row.x9)&&eq(item.actual_before_o,row.before_o8),"Attempt actual board");
   ok(eq(item.parameters,spec.profiles[item.profile])&&item.status==="STARTED","Attempt profile");reply(row.x9,row.before_o8,item.reply);
   const t=item.key+";"+item.reply,bp=item.key+";"+item.profile;ok(!tried.has(t),"Repeated actual quiet reply");tried.add(t);
   perProfile[item.profile]=(perProfile[item.profile]||0)+1;perBoardProfile[bp]=(perBoardProfile[bp]||0)+1;
   ok(perProfile[item.profile]<=128&&perBoardProfile[bp]<=8,"Persistent profile/start limits");
  }
  ok(attempts.length<=384,"Whole start cap");
  const entries=clone(seed.entries),postNodes=Object.create(null),installed=new Set(),grafted=new Set(),nativePositive=new Set();
  for(const pk of keys(posts))if(posts[pk].mode==="finite"){
   const row=posts[pk],node={x:row.x8,o:row.o8,book:{},unknown:free(row.x8,row.o8)};postNodes[pk]=node;
   for(const a of row.bindings){const n=entries[a.parent].node;ok(!Object.hasOwn(n.book,a.arrival)&&n.unknown.includes(a.arrival),"Initial finite alias");
    n.book[a.arrival]=[a.reply,node];n.unknown=n.unknown.filter(p=>p!==a.arrival);}
  }
  function shadowOrigin(origin,row){
   const is8=origin.kind==="checked_H8_shadow";
   const fields=["kind","shadow_x","shadow_o","shadow_certificate_sha256","inserted_X_order","virtual_replies","final_virtual_o","actual_before_o","actual_final_certificate_checked_by_caller",...(is8?["source"]:["shadow_index","shadow_token"])];
   exactKeys(origin,fields,"Shadow provenance fields");
   let sx,so,cert;
   if(is8){
    const s=origin.source,h=h8BySource.get(JSON.stringify([s.path,s.parent,s.arrival]));ok(h&&eq(h.source,s),"Exact H8 hint origin");
    sx=h.x;so=h.o;cert=h.certificate;
   }else{
    ok(int(origin.shadow_index,0,7160244)&&int(origin.shadow_token,1,hints.h7.supports.length)&&hints.h7.states[origin.shadow_index]===origin.shadow_token,"Exact H7 shadow token");
    const r=hints.h7.supports[origin.shadow_token-1];sx=decode(origin.shadow_index);so=r[0];cert=r.slice(1);
   }
   ok(eq(origin.shadow_x,sx)&&eq(origin.shadow_o,so)&&origin.shadow_certificate_sha256===u.sha(u.bytes(JSON.stringify(cert)+"\n")),"Shadow certificate identity");
   ok(origin.actual_final_certificate_checked_by_caller===true&&eq(origin.actual_before_o,row.before_o8),"Fresh final actual-boundary claim");
   const arrivals=origin.inserted_X_order,qs=origin.virtual_replies;
   ok(Array.isArray(arrivals)&&Array.isArray(qs)&&arrivals.length===(is8?1:2)&&qs.length===arrivals.length&&new Set(arrivals).size===arrivals.length,"One/two insertion order");
   ok(eq(sort([...sx,...arrivals]),row.x9)&&row.x9.every(p=>!so.includes(p)),"Exact shadow X insertion");
   let x=sx,o=so;
   for(let j=0;j<arrivals.length;j++){
    const p=arrivals[j],q=qs[j];ok(int(p,0,124)&&free(x,o).includes(p),"Legal virtual X arrival");x=add(x,p);
    const g=geometry(x,o);ok(!g.win&&g.holes.length<=1&&int(q,0,124)&&free(x,o).includes(q)&&(!g.holes.length||g.holes[0]===q)&&!row.x9.includes(q),"Legal virtual forced response");
    o=add(o,q);
   }
   ok(eq(x,row.x9)&&eq(o,origin.final_virtual_o)&&row.before_o8.every(p=>o.includes(p)),"Exact final virtual board");
   return o;
  }

  for(const item of positives){
   const level=item.level,k=item.key,q=item.reply,cert=item.certificate,origin=item.origin;
   ok((level===8||level===9)&&flat(cert)&&item.public_checked===true&&object(origin),"Actual flat admission record");
   let x,o;
   if(level===8){
    ok(graftKeys.includes(k)&&!grafted.has(k)&&q===null,"Unique exact flat graft");
    const row=posts[k];x=row.x8;o=row.o8;
    ok(eq(item.aliases,row.bindings)&&eq(cert,seed.flat_donors[k].payload[1])&&eq(origin,{kind:"exact_post_O8_flat_graft",donor:seed.flat_donors[k]}),"Unchanged exact donor graft");
    for(const a of row.bindings){const n=entries[a.parent].node;ok(!Object.hasOwn(n.book,a.arrival)&&n.unknown.includes(a.arrival),"Graft alias vacancy");
     n.book[a.arrival]=[a.reply,cert];n.unknown=n.unknown.filter(p=>p!==a.arrival);}
    grafted.add(k);
   }else{
    const row=children[k];ok(row&&!installed.has(k)&&eq(item.aliases,row.bindings),"One physical H9 admission/all aliases");
    x=row.x9;reply(x,row.before_o8,q);o=add(row.before_o8,q);
    if(origin.kind==="native"){
     exactKeys(origin,["kind","profile","attempt"],"Native origin");
     ok(int(origin.attempt,0,attempts.length-1)&&!nativePositive.has(origin.attempt),"Native attempt link");
     const a=attempts[origin.attempt];ok(a.key===k&&a.reply===q&&a.profile===origin.profile,"Native exact actual attempt");nativePositive.add(origin.attempt);
    }else if(origin.kind==="actual_checked_proposal"){
     exactKeys(origin,["kind","from_key"],"Propagation origin");
     ok(installed.has(origin.from_key),"Earlier actual-checked proposal");
     const prior=children[origin.from_key];
     ok(eq(prior.before_o8,row.before_o8)&&eq(postNodes[prior.post_key].book[prior.arrival],[q,cert]),"Same actual checked payload proposal");
    }else{
     ok(["checked_H8_shadow","checked_H7_two_deletion_shadow"].includes(origin.kind),"Recognized shadow origin");
     ok(eq(shadowOrigin(origin,row),o),"Actual/virtual final O-set equality");
    }
    const n=postNodes[row.post_key];ok(n.unknown.includes(row.arrival)&&!Object.hasOwn(n.book,row.arrival),"Unfilled H9 child");
    n.book[row.arrival]=[q,cert];n.unknown=n.unknown.filter(p=>p!==row.arrival);installed.add(k);
   }
   ok(eq(item.actual_x,x)&&eq(item.actual_o,o),"Journal exact actual sets");
  }
  const finished=new Set();
  for(const item of results){
   const a=item.attempt;ok(int(a,0,attempts.length-1)&&!finished.has(a)&&["POSITIVE","UNKNOWN"].includes(item.status)&&object(item.statistics),"Native result/start identity");
   ok(nativePositive.has(a)===(item.status==="POSITIVE"),"Native result/admission bijection");finished.add(a);
  }
  const allStats={callbacks:0,terminals:0,finite_nodes:0},coldStats={callbacks:0,terminals:0,finite_nodes:0},allStrings=[],coldStrings=[];
  const rootInfo={},complete=[],remaining={},allMissing={value:0};
  function shape(node,x,o,budget){
   cells(x);cells(o);ok(x.length===o.length&&x.every(p=>!o.includes(p))&&!won(x),"Actual node board");
   if(flat(node))return{ready:true,depth:0,terminals:1,missing:0};
   ok(budget>0,"No H10 expansion");exactKeys(node,["x","o","book","unknown"],"Finite node fields");
   ok(eq(node.x,x)&&eq(node.o,o)&&object(node.book),"Board-bound finite node");cells(node.unknown);
   const present=Object.keys(node.book).map(p=>{ok(String(Number(p))===p&&int(Number(p),0,124),"Numeric finite child");return Number(p);});
   ok(eq(sort([...present,...node.unknown]),free(x,o)),"Exhaustive known/UNKNOWN child partition");
   let ready=!node.unknown.length,depth=1,terminals=0,missing=node.unknown.length;
   for(const p of sort(present)){const z=node.book[p];ok(Array.isArray(z)&&z.length===2,"Finite edge payload");const xx=add(x,p);reply(xx,o,z[0]);
    const child=shape(z[1],xx,add(o,z[0]),budget-1);ready=ready&&child.ready;depth=Math.max(depth,1+child.depth);terminals+=child.terminals;missing+=child.missing;}
   ok(depth<=budget,"Finite depth bound");return{ready,depth,terminals,missing};
  }
  for(const i of indices){
   const node=entries[i].node,info=shape(node,node.x,node.o,2);rootInfo[i]=info;allMissing.value+=info.missing;
   if(info.ready){complete.push(i);remaining[i]=info.depth;}
  }
  const expectedCatalog={format:"MAIN24-H9-COMPLEMENT-CANDIDATES-V1",candidate_only:true,complete_source:false,
   complete_candidate:complete.length===33,base_x:base,before_o6:before,target_indices:indices,entries,complete_indices:complete};
  const candidate=read("candidate.json");ok(eq(candidate,expectedCatalog),"Exact journal-to-candidate equality");
  for(const i of indices)for(const[p,z]of Object.entries(seed.entries[i].node.book))ok(eq(candidate.entries[i].node.book[p],z),"Original descendant retained exactly");
  ok(value.candidate_subset_complete===candidate.complete_candidate,"Export candidate completeness");
  const readyPosts=keys(posts).filter(k=>grafted.has(k)||(postNodes[k]&&!postNodes[k].unknown.length)),unknownPosts=keys(posts).filter(k=>!readyPosts.includes(k));
  const remainingBindings=unknownPosts.reduce((n,k)=>n+posts[k].bindings.length,0),missingChildren=keys(children).filter(k=>!installed.has(k)).map(k=>children[k]);
  ok(eq(read("missing.json"),{format:"MAIN24-H9-COMPLEMENT-MISSING-V1",candidate_only:true,complete_source:false,
   poststates:unknownPosts,remaining_H8_bindings:remainingBindings,H9_tasks:missingChildren,all_partial_nodes_retained:true}),"Exact physical residuals and all aliases");
  function replayShape(node,x,o,cold){
   if(flat(node)){const raw=JSON.stringify([x,o,node])+"\n";allStrings.push(raw);allStats.terminals++;
    if(cold){coldStrings.push(raw);coldStats.terminals++;}return;}
   allStats.finite_nodes++;if(cold)coldStats.finite_nodes++;
   for(const p of sort(Object.keys(node.book).map(Number))){const[q,next]=node.book[p];allStats.callbacks++;if(cold)coldStats.callbacks++;
    replayShape(next,add(x,p),add(o,q),cold);}
  }
  for(const i of indices){const n=entries[i].node;replayShape(n,n.x,n.o,complete.includes(i));}
  const allDigest=u.sha(u.bytes(allStrings.join(""))),coldDigest=u.sha(u.bytes(coldStrings.join("")));
  const report=read("report.json");
  ok(report.format==="MAIN24-H9-COMPLEMENT-REPORT-V1"&&report.candidate_only===true&&report.complete_source===false&&eq(report.inputs,leased)&&report.lease_sha256===leaseHash,"Materializer report closure");
  ok(report.phase==="shadow"?report.profile===null:report.phase==="native"&&int(report.profile,0,2),"Final phase profile");
  for(const k of ["seed_fully_checked","journal_replay_complete","setup_budget_stopped","search_budget_stopped","requested_stop","runtime_restored"])ok(typeof report[k]==="boolean","Report boolean "+k);
  ok(report.error===null||typeof report.error==="string","Report error type");
  ok(report.prior_payloads_unchanged===true&&report.original_known_H8_bindings===3612&&report.original_missing_H8_bindings===51,"Original payload accounting");
  ok(eq(report.complete_indices,complete)&&eq(report.remaining_by_complete_root,remaining)&&eq(report.complete_poststates,readyPosts)&&eq(report.unknown_poststates,unknownPosts),"Report complete partitions");
  ok(report.remaining_H8_bindings===remainingBindings&&report.remaining_H9_physical_children===missingChildren.length&&report.known_terminal_occurrences===allStats.terminals&&report.recursive_unknown_occurrences===allMissing.value,"Report exact known/UNKNOWN counts");
  ok(report.H8_flat_grafts===grafted.size&&report.H9_flat_admissions===installed.size&&eq(report.journal_records,{positive:positives.length,attempts:attempts.length,results:results.length})&&eq(report.queries_by_profile,perProfile),"Report journal accounting");
  const expectedJournalPins=Object.fromEntries(["positive","attempts","results"].map(n=>[n,rawPin(files[n+".jsonl"])]));
  ok(eq(report.journal_files,expectedJournalPins),"Current full journal pins");
  ok(report.maximum_new_root_remaining===2&&report.new_H10_expansion===false&&report.independent_cold_completed_subset_required===true&&report.whole_main24_complete===false,"Finite-only report scope");
  ok(Number.isFinite(report.seconds)&&report.seconds>=0&&object(report.statistics),"Report diagnostics");
  const proof={...leased};for(const n of ["inputs.json","candidate.json","positive.jsonl","attempts.jsonl","results.jsonl","report.json","missing.json"])proof[output+"/"+n]=rawPin(files[n]);
  ok(Object.keys(proof).length===119,"Recursive cold input closure");
  if(files["termination_preflight.json"])ok(eq(read("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false}),"Lifecycle regression report");
  if(files["driver_report.json"]){
   const d=read("driver_report.json");ok(d.format==="MAIN24-H9-COMPLEMENT-DRIVER-V1"&&d.candidate_only===true&&d.complete_source===false&&eq(d.run_limits,spec.run_limits)&&eq(d.profiles_requested,[0,1,2]),"Driver report");
   ok(d.whole_main24_complete===false&&d.new_H10_expansion===false&&d.all_managed_children_stopped_before_export===true&&typeof d.failed==="boolean","Stopped driver scope");
   ok(Array.isArray(d.phases)&&d.phases.length<=8&&Number.isFinite(d.seconds)&&d.seconds>=0,"Driver phase bounds");
   const order=["bootstrap","preflight","prepare","shadow","native0","native1","native2","cold"],limits={bootstrap:300,preflight:650,prepare:1100,shadow:1600,native0:900,native1:900,native2:900,cold:1800};let prior=-1;
   for(const p of d.phases){const at=order.indexOf(p.name);ok(at>prior,"Ordered unique driver phases");prior=at;
    ok(Number.isFinite(p.limit_seconds)&&p.limit_seconds>0&&p.limit_seconds<=limits[p.name]&&Number.isFinite(p.seconds)&&p.seconds>=0,"Phase process limit");
    if(p.log){ok(files[p.name+".log"]&&eq(p.log,rawPin(files[p.name+".log"])),"Exact final phase log");}
    if(Object.hasOwn(p,"returncode"))ok(Number.isInteger(p.returncode),"Return code");
   }
   if(!d.failed){ok(d.independent_cold_completed===true&&d.cold_complete_roots===complete.length&&d.remaining_H8_bindings===remainingBindings&&files["verified.json"],"Successful driver cold result");
    ok(d.phases.at(-1).name==="cold"&&d.phases.every(p=>p.returncode===0&&!p.failed),"Successful ordered phases");}
  }
  const result={...basic,coherent_candidate:true,prior_payloads_retained:3612,selected_parents:33,
   complete_candidate_roots:complete.length,complete_indices:complete,unknown_indices:indices.filter(i=>!complete.includes(i)),
   physical_poststates:15,complete_poststates:readyPosts,unknown_poststates:unknownPosts,
   remaining_H8_bindings:remainingBindings,remaining_H9_physical_children:missingChildren.length,
   H8_flat_grafts:grafted.size,H9_flat_admissions:installed.size,starts:attempts.length,finished_attempts:finished.size,
   unfinished_started_attempts:attempts.filter(a=>!finished.has(a.sequence)).map(a=>a.sequence),queries_by_profile:perProfile,
   journals:journalMeta,all_known_terminal_occurrences:allStats.terminals,all_known_terminal_signature_sha256:allDigest,
   prepared_inputs:122,lease_inputs:112,cold_proof_inputs:119,report_error:report.error,
   report_seed_fully_checked:report.seed_fully_checked,report_runtime_restored:report.runtime_restored,
   ordinary_pure_continuation_not_replayed:true,local_certificates_not_replayed:true};
  if(!files["verified.json"]){
   ok(value.cold_checked_indices.length===0&&!options.requireCold,"Cold receipt absent");
   ok(job.conclusion!=="success","Successful job lacks mandatory cold receipt");
   return{...result,cold_receipt_structurally_valid:false,completed_subset:[],candidate_completeness_is_not_a_proof:true};
  }
  const r=read("verified.json");
  ok(complete.length>0&&r.format==="MAIN24-H9-COMPLEMENT-COLD-SUBSET-V1"&&r.complete_exact_subset===true,"Nonempty cold subset");
  ok(report.seed_fully_checked===true&&report.journal_replay_complete===true&&report.runtime_restored===true&&report.error===null,"Cold seed/runtime boundary");
  ok(r.selected_parent_count===33&&r.root_count===complete.length&&eq(r.complete_indices,complete)&&eq(r.unknown_indices,indices.filter(i=>!complete.includes(i)))&&eq(r.base_x,base)&&eq(r.before_o6,before),"Exact cold domain");
  ok(r.original_known_payloads_retained===3612&&r.all_51_aliases_checked===true&&eq(r.complete_poststates,readyPosts)&&eq(r.unknown_poststates,unknownPosts)&&r.remaining_H8_bindings===remainingBindings&&r.remaining_H9_physical_children===missingChildren.length,"Cold retention/residuals");
  ok(r.actual_callbacks===coldStats.callbacks&&r.actual_terminal_occurrences===coldStats.terminals&&r.finite_nodes===coldStats.finite_nodes&&r.terminal_signature_sha256===coldDigest,"Independent completed-subset recursive digest");
  ok(eq(r.all_known_payloads_actual_replay,allStats)&&r.all_known_terminal_signature_sha256===allDigest,"Independent all-known recursive digest");
  ok(eq(r.remaining_by_root,remaining)&&r.max_reply_remaining===Math.max(...Object.values(remaining))&&r.max_reply_remaining<=2,"Finite depth accounting");
  ok(r.H8_flat_grafts===grafted.size&&r.H9_flat_admissions===installed.size&&r.queries_started===attempts.length&&eq(r.proof_inputs,proof),"Cold input closure/admissions");
  for(const k of ["all_legal_X_children_checked_for_completed_roots","all_partial_nodes_retained","fresh_every_known_actual_terminal","journal_candidate_bijection_checked","no_virtual_OWIN_shortcut","runtime_restored_after_normal_and_nested_exception","loaded_repository_python_inputs_bound"])ok(r[k]===true,"Required cold contract "+k);
  ok(r.new_H10_expansion===false&&r.whole_main24_complete===false&&r.new_opening_claimed===false,"Cold mathematical scope");
  const loaded=r.loaded_repository_python;
  ok(Array.isArray(loaded)&&eq(loaded,[...new Set(loaded)].sort())&&loaded.every(p=>p.endsWith(".py")&&Object.hasOwn(proof,p))&&loaded.includes(PREFIX+"/verify.py")&&loaded.includes(PREFIX+"/geometry.py"),"Loaded cold Python closure");
  ok(!loaded.some(p=>[PREFIX+"/materialize.py",PREFIX+"/prepare.py",PREFIX+"/schedule.py",PREFIX+"/driver.py",PREFIX+"/engine/engine.py"].includes(p)),"Cold excludes discovery/native finder imports");
  const cases=[{index:complete[0],reverse:false},{index:complete.at(-1),reverse:true}],deep=complete.find(i=>remaining[i]===2);
  if(deep!==undefined)cases.push({index:deep,reverse:false});
  ok(Array.isArray(r.pure_continuation_fixtures)&&r.pure_continuation_fixtures.length===cases.length,"Exact fixture set");
  for(let j=0;j<cases.length;j++){
   const wanted=cases[j],f=r.pure_continuation_fixtures[j];
   ok(f.index===wanted.index&&f.reverse===wanted.reverse&&f.full_board===true&&f.X_steps===56&&f.no_virtual_OWIN_shortcut===true,"Full-board fixture selector");
   let n=entries[wanted.index].node,x=n.x,o=n.o,depth=0,firstWin=won(o)?0:null;
   while(!flat(n)){
    const choices=free(x,o);if(wanted.reverse)choices.reverse();const p=choices[0],[q,next]=n.book[p];
    x=add(x,p);o=add(o,q);n=next;depth++;if(firstWin===null&&won(o))firstWin=depth;ok(depth<=2,"Fixture finite depth");
   }
   ok(f.continued_pure_checks===55-depth,"Continued pure response count");
   const at=f.first_actual_O_win_step;ok(at===null||int(at,0,55),"Actual O-win report range");
   ok(f.actual_outcome===(at===null?"DRAW":"OWIN"),"Actual terminal distinction");
   if(firstWin!==null)ok(at===firstWin,"Actual finite-prefix O-win timing");else ok(at===null||at>depth,"No invented finite-prefix O-win");
  }
  ok(eq(value.cold_checked_indices,complete),"Export exact cold subset");
  if(complete.length===33)ok(coldStats.terminals===8847&&coldStats.callbacks===8895&&coldStats.finite_nodes===81,"Full finite exhaustion counts");
  return{...result,cold_receipt_structurally_valid:true,completed_subset:complete,remaining:r.max_reply_remaining,
   cold_callbacks:coldStats.callbacks,cold_terminal_occurrences:coldStats.terminals,cold_finite_nodes:coldStats.finite_nodes,
   cold_terminal_signature_sha256:coldDigest,receipt:rawPin(files["verified.json"]),
   all_33_parents_cold_complete:complete.length===33,observed_job_success:job.conclusion==="success"};
 }
 try{return coherent();}
 catch(error){
  if(files["verified.json"]||options.requireCold||!options.allowIncoherentPartial)throw error;
  ok(value.cold_checked_indices.length===0,"Invalid partial claims cold roots");
  return partial("Structural check did not complete: "+String(error&&error.message||error));
 }
}