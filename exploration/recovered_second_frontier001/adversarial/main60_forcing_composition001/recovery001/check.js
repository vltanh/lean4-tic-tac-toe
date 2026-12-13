function checkMain60ForcingComposition(d,u,makeSHA,refs,observed){
 "use strict";
 const {ok,parse,same,pin}=u;
 const expected={run_id:49050590217,job_id:150878471363,head_sha:"9fb0b3b6ed3597cee56748b39bbdf6efece9d61a",run_attempt:1,workflow_path:".github/workflows/main60_full_forcing_composition001.yml"};
 for(const[k,v]of Object.entries(expected))ok(observed[k]===v,"Observed source "+k);
 ok(observed.job_status==="completed"&&typeof observed.job_conclusion==="string","Completed source job");
 ok(d.authenticated_bundle===true&&d.value&&d.header,"Authenticated envelope required");
 const v=d.value,files=v.files,P="exploration/recovered_second_frontier001/adversarial/main60_forcing_composition001";
 const OUT=P+"/runs/actions-49050590217-1";
 ok(v.source_run==="49050590217"&&v.source_attempt==="1"&&v.source_head===expected.head_sha&&v.output===OUT,"Export source identity");
 ok(v.whole_main60_complete===false&&v.native_queries===0&&v.validation_only===true,"Scope");
 const AP={bytes:60566,sha256:"4fc7fad232520e2401ee74f2964909af4e8da286f7e822e011c60e7c2a538b49"};
 u.checked(u.bytes(refs.authority),AP);const a=parse(refs.authority);
 ok(a.format==="MAIN60-FORCING-COMPOSITION-AUTHORITY-V1"&&a.prefix===P&&a.basis==="98030fe93a6437ea7f0ab69c3dd9221345ecd844","Frozen authority");
 ok(same(v.authority,AP)&&Object.keys(a.files).length===134&&a.expected_static_inputs===135,"Authority identity/count");
 const reference=(name,path)=>{ok(typeof refs[name]==="string"&&a.files[path],"Reference role "+name);u.checked(u.bytes(refs[name]),a.files[path]);return parse(refs[name]);};
 const source=reference("sourceMap",a.source_map),plan=reference("plan",a.plan);
 const seed=reference("repairSeed",a.repair.seed),repaired=reference("repairCandidate",a.repair.candidate);
 const repairTargets=reference("repairTargets",a.repair.targets),repairReceipt=reference("repairReceipt",a.repair.receipt);
 const E={parents:2963,batches:24,bindings:328893,old_known_bindings:328763,repair_parents:96,replaced_unknown_aliases:130,actual_repair_boards:74,remaining:0,max_remaining:1,all_H8_quiet:true};
 ok(same(a.expected,E)&&same(source.expected,E),"Exact family expectation");
 ok(same([a.expected_prepared_inputs,a.expected_batch_cold_inputs,a.expected_family_cold_inputs],[136,140,259]),"Closure cardinalities");
 const staticPins=Object.fromEntries(Object.entries(a.files).map(([n,p])=>[n,pin(p)]));staticPins[P+"/authority.json"]=AP;
 const add=(target,items)=>{for(const[n,p]of Object.entries(items)){if(Object.hasOwn(target,n))ok(same(target[n],p),"Conflicting input "+n);target[n]=p;}return target;};
 const memberPin=name=>{ok(Object.hasOwn(files,name),"Missing member "+name);return pin(files[name]);};
 const member=name=>parse(u.plain(files[name]));
 const has=name=>Object.hasOwn(files,name);
 const integer=(n,lo,hi)=>Number.isSafeInteger(n)&&n>=lo&&n<=hi;
 const sorted=(a)=>a.slice().sort((x,y)=>x-y);
 const cells=(x,n)=>{ok(Array.isArray(x)&&(n===undefined||x.length===n)&&x.every(p=>integer(p,0,124))&&same(x,sorted([...new Set(x)])),"Canonical cell list");return x;};
 const BASE=[0,1,120],BEFORE=[4,31,33,60,62,91],used0=new Set([...BASE,...BEFORE]);
 const free=Array.from({length:125},(_,i)=>i).filter(i=>!used0.has(i)),positions=new Map(free.map((p,i)=>[p,i]));
 function choose(n,k){let out=1;for(let j=1;j<=k;j++)out=out*(n-j+1)/j;return n<k?0:out;}
 const rank=x=>{cells(x,7);ok(BASE.every(p=>x.includes(p))&&BEFORE.every(p=>!x.includes(p)),"Actual H7 frame");return x.filter(p=>!BASE.includes(p)).reduce((n,p,j)=>{ok(positions.has(p),"Free cell");return n+choose(positions.get(p),j+1);},0);};
 const lines=[],seenLines=new Set();
 for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
  const dir=[dx,dy,dz];if(!dir.some(Boolean)||dir.find(Boolean)<0)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
   const end=[x+4*dx,y+4*dy,z+4*dz];if(end.some(c=>c<0||c>=5))continue;
   const line=Array.from({length:5},(_,k)=>25*(x+k*dx)+5*(y+k*dy)+z+k*dz),key=sorted(line).join(",");
   ok(!seenLines.has(key),"Unique line");seenLines.add(key);lines.push(line);
  }
 }
 ok(lines.length===109&&free.length===116&&choose(116,4)===7160245,"Independent geometry");
 const holes=(x,o)=>{const xs=new Set(x),os=new Set(o),out=new Set();for(const line of lines){if(line.some(p=>os.has(p)))continue;const count=line.filter(p=>xs.has(p)).length;ok(count<5,"Actual X win");if(count===4)out.add(line.find(p=>!xs.has(p)));}return sorted([...out]);};
 const quietChildren=(x,o)=>{const xs=new Set(x),os=new Set(o);for(const line of lines)if(!line.some(p=>os.has(p)))ok(line.filter(p=>xs.has(p)).length<=2,"All legal H8 arrivals must be quiet");};
 const taskByIndex=new Map(),indices=[];
 ok(plan.remaining_four_parents===2963&&plan.H8_bindings===328893&&same(plan.base_x,BASE)&&same(plan.before_o6,BEFORE),"Plan frame/count");
 for(const t of plan.targets){
  ok(integer(t.index,0,7160244)&&rank(t.x7)===t.index&&!taskByIndex.has(t.index),"Exact colex parent");
  ok(integer(t.reply,0,124)&&!t.x7.includes(t.reply)&&!BEFORE.includes(t.reply)&&same(holes(t.x7,BEFORE),[t.reply]),"Unique forced initial reply");
  quietChildren(t.x7,sorted([...BEFORE,t.reply]));indices.push(t.index);taskByIndex.set(t.index,t);
 }
 ok(indices.length===2963&&same(indices,sorted(indices)),"Complete ordered plan");
 ok(source.batches.length===24&&plan.batches.length===24,"All batches");
 const originalPins={},bundlePins=[];
 for(let k=0;k<24;k++){
  const record=source.batches[k],part=indices.slice(128*k,128*(k+1)),label="batch-"+String(k).padStart(2,"0");
  ok(record.batch===k&&same(record.indices,part)&&same(plan.batches[k].indices,part)&&record.count===part.length&&part.length===(k===23?19:128),"Exact batch partition");
  for(const [local,old]of [["candidate.json","materialized/candidate.json"],["targets.json","targets.json"]])originalPins["source/"+label+"/"+local]=record.members[old];
  bundlePins.push({batch:k,gzip:record.gzip,json:record.json});
 }
 ok(repairReceipt.complete_exact_subset===true&&repairReceipt.root_count===96&&repairReceipt.actual_terminal_occurrences===10656&&repairReceipt.unknown_H8_bindings===0,"Accepted repair receipt");
 ok(same(repairReceipt.complete_indices,source.repair.indices)&&Object.keys(repairReceipt.proof_inputs).length===95,"Repair domain/current closure");
 for(const[n,p]of Object.entries(repairReceipt.proof_inputs))ok(same(staticPins[n],p),"Repair input preserved");
 const repairIndices=source.repair.indices,repairSet=new Set(repairIndices),expectedAliases=[];
 ok(seed.complete_candidate===false&&repaired.complete_candidate===true&&same(seed.target_indices,repairIndices)&&same(repaired.target_indices,repairIndices),"Exact repair candidates");
 for(const group of repairTargets.targets)for(const alias of group.aliases)expectedAliases.push(alias);
 const aliasKey=x=>x.join("/");
 ok(expectedAliases.length===130&&new Set(expectedAliases.map(aliasKey)).size===130&&repairTargets.targets.length===74,"Repair aliases/groups");
 const allRefPins={authority:AP,source_map:pin(a.files[a.source_map]),plan:pin(a.files[a.plan]),repair_candidate:pin(a.files[a.repair.candidate]),repair_receipt:pin(a.files[a.repair.receipt])};
 const baseResult={format:"MAIN60-FORCING-COMPOSITION-STRUCTURAL-RECOVERY-V1",source:observed,reference_pins:allRefPins,
  validation_only:true,whole_main60_complete:false,certificate_or_native_replay:false,source_policy_validity_replayed_in_recovery:false,
  fresh_producer_replay_scope:"Only roots with validated current batch receipts; full family additionally requires the aggregate",
  old48_source_bytes_artifact_only:true,old48_source_byte_replay_in_recovery:false,native_queries:0,
  original_log:d.original_log,gzip:d.header.gzip,json:d.header.json,members:Object.keys(files).length,
  complete_envelopes:d.complete_envelopes,incomplete_envelopes:d.incomplete_envelopes};
 for(const[n,p]of Object.entries(staticPins))ok(same(v.inputs[n],p),"Static input "+n);
 const possiblePins={...staticPins};if(has("bootstrap.json"))possiblePins[OUT+"/bootstrap.json"]=memberPin("bootstrap.json");
 for(const[n,p]of Object.entries(originalPins))possiblePins[OUT+"/"+n]=p;
 for(const[n,p]of Object.entries(v.inputs))ok(same(possiblePins[n],p),"Only expected exported current pins");
 for(const[n,p]of Object.entries(v.original_source_files_artifact_only))ok(same(originalPins[n],p),"Original artifact-only member pin");
 if(v.validation_error!==null){
  ok(v.cold_checked_indices.length===0&&!v.complete_forcing_family&&!v.candidate_family_complete,"No promotion after validation error");
  return {...baseResult,status:"AUTHENTICATED_DIAGNOSTIC_PARTIAL",validation_error:v.validation_error,complete_forcing_family:false,cold_roots:0};
 }
 ok(v.prepared_inputs_valid&&has("bootstrap.json"),"Coherent prepared output");
 const boot=member("bootstrap.json");
 ok(boot.format==="MAIN60-FORCING-COMPOSITION-BOOTSTRAP-V1"&&boot.validation_only===true&&boot.whole_main60_complete===false&&boot.certificate_validity_adopted===false&&boot.source_old_receipts_adopted===false&&boot.native_queries===0,"Bootstrap scope");
 ok(same(boot.static_inputs,staticPins)&&same(boot.source_files,originalPins)&&same(boot.source_bundles,bundlePins)&&same(boot.expected,E)&&boot.source_batches===24,"Exact restored closure");
 ok(same(v.original_source_files_artifact_only,originalPins)&&same(v.inputs,possiblePins)&&Object.keys(v.inputs).length===184,"Exact export closure");
 ok(same(boot.artifact,{id:16644876436,bytes:110453370,sha256:"121d5e4489c16a661ee9be98381398b3e78588903aed373d23813189d09aaaf0"})&&boot.transport.credential_forwarded===false,"Artifact identity/token boundary");
 ok(same(boot.artifact_api,memberPin("artifact_api.json")),"Artifact API evidence");
 const artifactAPI=member("artifact_api.json");
 for(const name of ["id","name","size_in_bytes","digest"])ok(artifactAPI[name]===source.artifact[name],"Exact artifact API "+name);
 ok(artifactAPI.expired===false&&artifactAPI.workflow_run.id===49039922485&&artifactAPI.workflow_run.head_sha===source.observer_head,"Exact observer artifact origin");

 const preparedPins={...staticPins,[OUT+"/bootstrap.json"]:memberPin("bootstrap.json")};
 const rss=n=>ok(integer(n,1,245760),"Unchanged live RSS cap");
 rss(boot.maximum_observed_rss_kib);ok(typeof boot.seconds==="number"&&boot.seconds>=0&&boot.seconds<=600,"Restore time");

 const flat=cert=>Array.isArray(cert)&&cert.length===2&&integer(cert[0],0,2)&&Array.isArray(cert[1])&&cert[1].length===5&&cert[1].every(m=>integer(m,0,33554431));
 const sourceRecords=[],coldRecords=[],coldIndices=[],depths={},graftAliases=[],seenRepair=[],groupValues=new Map();
 const familyPins={...preparedPins},global=makeSHA();let policyParents=0,policyTerminals=0,repairRetained=0,oldKnown=0,candidateBatches=0;
 for(let k=0;k<24;k++){
  const label="batch-"+String(k).padStart(2,"0"),folder="batches/"+label,names={source:folder+"/source.json",receipt:folder+"/verified.json",performance:folder+"/verification_performance.json"};
  const batchIndices=indices.slice(128*k,128*(k+1));
  if(!has(names.source)){ok(!has(names.receipt)&&!has(names.performance),"No receipt without source");continue;}
  const catalog=member(names.source);candidateBatches++;
  ok(catalog.format==="MAIN60-FORCING-COMPOSED-CANDIDATES-V1"&&catalog.candidate_only===true&&catalog.complete_source===false&&catalog.complete_candidate===true&&catalog.batch===k,"Composed shard scope");
  ok(same(catalog.base_x,BASE)&&same(catalog.before_o6,BEFORE)&&same(catalog.target_indices,batchIndices),"Composed exact frame/indices");
  ok(u.object(catalog.entries)&&same(Object.keys(catalog.entries).sort(),batchIndices.map(String).sort()),"Canonical exact root keys");
  const local=makeSHA(),batchAliases=[],batchRepair=[];let localOld=0;
  for(const index of batchIndices){
   const t=taskByIndex.get(index),entry=catalog.entries[String(index)],o=sorted([...BEFORE,t.reply]),x=t.x7,used=new Set([...x,...o]);
   ok(u.object(entry)&&same(Object.keys(entry).sort(),["node","reply"])&&entry.reply===t.reply,"Entry shape/reply");
   const node=entry.node;ok(u.object(node)&&same(Object.keys(node).sort(),["book","o","unknown","x"])&&same(node.x,x)&&same(node.o,o)&&same(node.unknown,[]),"Exact finite node");
   const legal=Array.from({length:125},(_,i)=>i).filter(p=>!used.has(p));
   ok(legal.length===111&&u.object(node.book)&&same(Object.keys(node.book).sort(),legal.map(String).sort()),"All111 legal children exactly");
   let missing=[];
   if(repairSet.has(index)){
    const old=seed.entries[String(index)],fresh=repaired.entries[String(index)];
    ok(same(entry,fresh)&&seed.source_batch_by_index[String(index)]===k,"Accepted repair equality/batch");
    ok(old.reply===entry.reply&&same(old.node.x,x)&&same(old.node.o,o),"Prior repair frame");
    missing=old.node.unknown;ok(Array.isArray(missing)&&same(missing,sorted([...new Set(missing)]))&&missing.every(p=>legal.includes(p)),"Exact prior UNKNOWN keys");
    const oldKeys=Object.keys(old.node.book);ok(oldKeys.length+missing.length===111&&oldKeys.every(q=>legal.includes(Number(q))&&q===String(Number(q))&&!missing.includes(Number(q))),"Prior disjoint child partition");
    for(const[q,value]of Object.entries(old.node.book))ok(same(node.book[q],value),"Unchanged accepted old repair leaf");
    repairRetained+=oldKeys.length;seenRepair.push(index);batchRepair.push(index);
   }
   localOld+=111-missing.length;
   for(const arrival of legal){
    const value=node.book[String(arrival)];ok(Array.isArray(value)&&value.length===2&&integer(value[0],0,124)&&!used.has(value[0])&&value[0]!==arrival&&flat(value[1]),"Legal flat actual H8 reply");
    const xx=sorted([...x,arrival]),oo=sorted([...o,value[0]]),line=JSON.stringify([xx,oo,value[1]])+"\n",raw=u.bytes(line);
    local.update(raw);global.update(raw);policyTerminals++;
    if(missing.includes(arrival)){
     const key=xx.join(",")+"|"+o.join(","),row={batch:k,index,arrival,key,reply:value[0],certificate:value[1]};
     if(groupValues.has(key))ok(same(groupValues.get(key),value),"Identical payload for each actual repair board");else groupValues.set(key,value);
     batchAliases.push(row);graftAliases.push(row);
    }
   }
   depths[String(index)]=1;policyParents++;
  }
  oldKnown+=localOld;
  const digest=local.digest(),record={batch:k,indices:batchIndices,parents:batchIndices.length,source:memberPin(names.source),old_known_bindings:localOld,grafted_bindings:batchAliases.length,repaired_parent_indices:batchRepair};
  sourceRecords.push(record);
  if(!has(names.receipt)){ok(!has(names.performance),"No performance without cold receipt");continue;}
  ok(has("composition.json"),"Cold receipt binds prepared composition");
  const receipt=member(names.receipt),pins={...preparedPins};
  pins[OUT+"/source/"+label+"/candidate.json"]=originalPins["source/"+label+"/candidate.json"];
  pins[OUT+"/source/"+label+"/targets.json"]=originalPins["source/"+label+"/targets.json"];
  pins[OUT+"/"+names.source]=memberPin(names.source);pins[OUT+"/composition.json"]=memberPin("composition.json");
  ok(Object.keys(pins).length===140&&same(receipt.proof_inputs,pins),"Exact140 cold closure");
  ok(receipt.format==="MAIN60-FORCING-COMPOSITION-BATCH-COLD-V1"&&receipt.complete_exact_subset===true&&receipt.batch===k,"Fresh batch receipt");
  ok(same(receipt.complete_indices,batchIndices)&&same(receipt.unknown_indices,[])&&same(receipt.base_x,BASE)&&same(receipt.before_o6,BEFORE),"Cold domain");
  const n=batchIndices.length;
  for(const name of ["root_count","finite_nodes","forced_initial_replies_checked"])ok(receipt[name]===n,"Exact cold root field "+name);
  for(const name of ["root_child_bindings","actual_callbacks","actual_terminal_occurrences"])ok(receipt[name]===111*n,"Exact cold child field "+name);
  ok(receipt.forced_child_replies===0&&receipt.max_reply_remaining===1&&receipt.native_queries===0,"Quiet H8 depth/query scope");
  ok(same(receipt.remaining_by_root,Object.fromEntries(batchIndices.map(i=>[String(i),1]))),"Exact depth map");
  for(const name of ["fresh_every_actual_terminal","all_legal_X_children_checked","all_actual_H8_quiet","no_H9_layer","no_virtual_OWIN_shortcut","runtime_restored_after_normal_and_nested_exception","loaded_repository_python_inputs_bound"])ok(receipt[name]===true,"Cold invariant "+name);
  for(const name of ["whole_main60_complete","old_receipts_expanded","new_opening_claimed"])ok(receipt[name]===false,"Cold scope "+name);
  ok(receipt.terminal_signature_sha256===digest,"Independent local terminal digest");
  ok(same(receipt.source_file,memberPin(names.source))&&same(receipt.old_source_file,originalPins["source/"+label+"/candidate.json"]),"Source pin binding");
  ok(receipt.old_payloads_preserved===localOld&&receipt.grafted_aliases===batchAliases.length&&same(receipt.repaired_parent_indices,batchRepair),"Exact local preservation/graft count");
  const loaded=receipt.loaded_repository_python;ok(Array.isArray(loaded)&&same(loaded,[...new Set(loaded)].sort())&&loaded.every(n=>Object.hasOwn(pins,n))&&[P+"/verify.py",P+"/common.py",P+"/geometry.py"].every(n=>loaded.includes(n)),"Loaded Python current pins");
  const fixtures=receipt.pure_continuation_fixtures;ok(Array.isArray(fixtures)&&fixtures.length===2,"Two pure fixtures");
  for(let q=0;q<2;q++){const f=fixtures[q];ok(f.index===batchIndices[q===0?0:n-1]&&f.reverse===(q===1)&&f.steps===56&&f.result==="DRAW"&&f.continued_checks===55&&integer(f.continued_after_O_wins,0,55),"Full pure DRAW fixture");}
  add(familyPins,pins);familyPins[OUT+"/"+names.receipt]=memberPin(names.receipt);
  const cold={batch:k,indices:batchIndices,parents:n,source:memberPin(names.source),receipt:memberPin(names.receipt),terminals:111*n,terminal_signature_sha256:digest};
  if(has(names.performance)){
   const perf=member(names.performance);
   ok(typeof perf.seconds==="number"&&perf.seconds>=0&&perf.seconds<=1800,"Cold phase bound");
   ok(u.object(perf.performance)&&same(Object.keys(perf.performance).sort(),["current_rss_kib","cyclic_objects_collected"]),"Cold performance schema");
   rss(perf.performance.current_rss_kib);ok(integer(perf.performance.cyclic_objects_collected,0,Number.MAX_SAFE_INTEGER),"GC count");
   cold.performance=memberPin(names.performance);familyPins[OUT+"/"+names.performance]=cold.performance;
  }
  coldRecords.push(cold);coldIndices.push(...batchIndices);
 }
 ok(same(v.cold_checked_indices,coldIndices),"Exact exported cold subset");
 const candidateDigest=global.digest();
 if(candidateBatches===24){
  ok(policyParents===2963&&policyTerminals===328893&&oldKnown===328763&&repairRetained===10526,"Exact complete candidate totals");
  ok(same(sorted(seenRepair),repairIndices)&&graftAliases.length===130&&groupValues.size===74,"Exact complete repair graft");
  ok(same(graftAliases.map(r=>[r.batch,r.index,r.arrival]).map(aliasKey).sort(),expectedAliases.map(aliasKey).sort()),"Exact alias partition");
  for(const group of repairTargets.targets){
   ok(groupValues.has(group.key),"Exact actual group");
   ok(group.key===cells(group.x8,8).join(",")+"|"+cells(group.before_o7,7).join(","),"Actual group board");
   for(const alias of group.aliases){const row=graftAliases.find(r=>r.batch===alias[0]&&r.index===alias[1]&&r.arrival===alias[2]);ok(row&&row.key===group.key,"Actual alias binding");}
  }
 }
 if(has("composition.json")){
  const composition=member("composition.json");
  ok(candidateBatches===24&&composition.format==="MAIN60-FORCING-COMPOSITION-PREPARED-V1"&&composition.complete_candidate===true&&composition.candidate_only===true&&composition.complete_source===false&&composition.whole_main60_complete===false,"Composed family partition");
  ok(same(composition.expected,E)&&same(composition.batches,sourceRecords),"Exact composed24 records");
  ok(composition.parents===2963&&composition.bindings===328893&&composition.old_known_bindings===328763&&composition.grafted_bindings===130&&composition.actual_repair_boards===74,"Composition exact counters");
  ok(composition.all_old_payloads_unchanged===true&&composition.native_queries===0&&composition.every_terminal_still_requires_fresh_cold_replay===true,"Composition validity boundary");
  ok(same(composition.source_map,pin(a.files[a.source_map]))&&same(composition.plan,pin(a.files[a.plan]))&&same(composition.repair_receipt,pin(a.files[a.repair.receipt]))&&same(composition.bootstrap,memberPin("bootstrap.json")),"Composition exact input pins");
  rss(composition.maximum_observed_rss_kib);ok(typeof composition.seconds==="number"&&composition.seconds>=0&&composition.seconds<=600,"Composition phase bound");
  ok(same(composition.grafts,memberPin("grafts.json")),"Graft file pin");
  const grafts=member("grafts.json");
  ok(grafts.format==="MAIN60-FORCING-COMPOSITION-GRAFTS-V1"&&grafts.candidate_only===true&&grafts.complete_source===false&&grafts.actual_boards===74&&same(grafts.source_repair,pin(a.files[a.repair.candidate]))&&same(grafts.aliases,graftAliases),"Exact130 graft records");
  ok(v.candidate_family_complete===true,"Candidate completion identity");
 }else ok(v.candidate_family_complete===false&&coldIndices.length===0,"No cold or candidate completion before composition");

 if(has("source_index.json")){
  ok(candidateBatches===24&&coldRecords.length===24&&coldRecords.every(r=>r.performance),"Index needs all fresh receipts/performance");
  const index=member("source_index.json"),expectedIndex={format:"MAIN60-FORCING-COMPOSITION-INDEX-V1",complete_forcing_family:true,whole_main60_complete:false,base_x:BASE,before_o6:BEFORE,
   scope:"Exact immutable2963-parent forcing complement",root_count:2963,root_indices:indices,shards:coldRecords,max_reply_remaining:1,terminal_signature_sha256:candidateDigest};
  ok(same(index,expectedIndex),"Exact aggregate index and global transcript");
 }
 let completed=false;
 if(has("verified.json")){
  ok(v.complete_forcing_family===true&&has("source_index.json")&&candidateBatches===24&&coldRecords.length===24&&same(coldIndices,indices),"Family needs all24 fresh cold receipts");
  familyPins[OUT+"/composition.json"]=memberPin("composition.json");familyPins[OUT+"/grafts.json"]=memberPin("grafts.json");
  for(const[n,p]of Object.entries(originalPins))familyPins[OUT+"/"+n]=p;
  familyPins[OUT+"/source_index.json"]=memberPin("source_index.json");
  ok(Object.keys(familyPins).length===259,"Exact259 final closure");
  const receipt=member("verified.json"),expectedReceipt={format:"MAIN60-FORCING-COMPOSITION-COLD-FAMILY-V1",complete_exact_subset:true,complete_forcing_family:true,
   scope:"Exact immutable2963-parent forcing complement",base_x:BASE,before_o6:BEFORE,root_count:2963,root_indices:indices,unknown_indices:[],batch_count:24,batches:coldRecords,
   remaining_by_root:depths,max_reply_remaining:1,finite_nodes:2963,actual_callbacks:328893,actual_terminal_occurrences:328893,forced_child_replies:0,
   fresh_every_actual_terminal:true,all_legal_X_children_checked:true,independent_fresh_process_per_batch:true,no_H9_layer:true,no_virtual_OWIN_shortcut:true,
   all_old_payloads_unchanged:true,old_known_bindings:328763,new_repair_aliases:130,new_repair_actual_boards:74,repaired_parent_indices:repairIndices,
   terminal_signature_sha256:candidateDigest,pure_DRAW_fixtures:48,native_queries:0,proof_inputs:familyPins,
   whole_main60_complete:false,old_receipts_expanded:false,new_opening_claimed:false};
  ok(same(receipt,expectedReceipt),"Exact aggregate receipt and every current input");
  completed=true;
 }else ok(v.complete_forcing_family===false,"No family promotion without final receipt");
 if(has("performance.json")){
  ok(completed,"Aggregate performance requires its receipt");
  const perf=member("performance.json");rss(perf.maximum_observed_rss_kib);
  ok(typeof perf.seconds==="number"&&perf.seconds>=0&&perf.seconds<=600,"Aggregate time bound");
  const total=coldRecords.reduce((n,r)=>n+member("batches/batch-"+String(r.batch).padStart(2,"0")+"/verification_performance.json").seconds,0);
  ok(perf.batch_cold_seconds===total,"Exact sum of batch durations");
 }
 if(has("driver_report.json")){
  const r=member("driver_report.json"),names=["restore","compose",...Array.from({length:24},(_,i)=>"cold"+String(i).padStart(2,"0")),"aggregate"];
  ok(r.format==="MAIN60-FORCING-COMPOSITION-DRIVER-V1"&&r.validation_only===true&&r.whole_main60_complete===false&&r.native_queries===0&&typeof r.failed==="boolean"&&r.all_managed_children_stopped_before_export===true,"Driver scope/cleanup");
  ok(Array.isArray(r.phases)&&r.phases.length<=27&&r.phases.every((p,i)=>p.name===names[i]),"Bounded ordered child sequence");
  for(const p of r.phases){
   const limit=p.name.startsWith("cold")?1800:600;ok(typeof p.limit_seconds==="number"&&p.limit_seconds>0&&p.limit_seconds<=limit,"Per-child deadline");
   if(p.log)ok(same(p.log,memberPin(p.name+".log")),"Exact child log");
   if(Object.hasOwn(p,"returncode"))ok(Number.isSafeInteger(p.returncode),"Child exit status");
  }
  ok(typeof r.seconds==="number"&&r.seconds>=0,"Driver duration");
  if(r.complete_forcing_family===true)ok(completed&&r.failed===false&&r.phases.length===27&&r.phases.every(p=>p.returncode===0),"Driver success requires completed aggregate");
 }
 return {...baseResult,status:completed?"COMPLETE_EXACT_FORCING_FAMILY":coldIndices.length?"AUTHENTICATED_EXACT_COLD_SUBSET":"AUTHENTICATED_CANDIDATES_ONLY",
  complete_forcing_family:completed,candidate_family_complete:v.candidate_family_complete,validation_error:null,
  source_batches:24,recovered_policy_batches:candidateBatches,recovered_policy_parents:policyParents,recovered_policy_terminals:policyTerminals,
  cold_batches:coldRecords.length,cold_roots:coldIndices.length,cold_actual_terminals:111*coldIndices.length,
  max_remaining:coldIndices.length?1:null,unreplayed_roots:2963-coldIndices.length,
  exact_current_input_counts:{static:135,prepared:136,export:184,batch:140,family:completed?259:null},
  independent_geometry:{lines:109,forced_parents:2963,all_328893_actual_children_quiet:true},
  independently_preserved_repair_old_leaves:candidateBatches===24?10526:repairRetained,
  producer_preserved_all_old_leaves:completed?328763:null,
  exact_repair_aliases:graftAliases.length,exact_repair_groups:groupValues.size,
  candidate_terminal_signature_sha256:candidateBatches===24?candidateDigest:null,
  terminal_signature_sha256:completed?candidateDigest:null,
  pure_DRAW_fixtures:2*coldRecords.length,
  cold_indices:coldIndices,batches:coldRecords,
  policies_and_receipts_recovered_losslessly:true,original_source_member_pins:originalPins,
  aggregate_receipt:has("verified.json")?memberPin("verified.json"):null};
}
