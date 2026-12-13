function checkMain60AllResidualH8Repair(decoded,references,observed,u){
 "use strict";
 const {ok,same,parse}=u;
 const PREFIX="exploration/recovered_second_frontier001/adversarial/main60_fanout_h8_repair002";
 const SOURCE={run:49045232128,job:150860893804,attempt:1,head:"c942238433d71260242794ecb906a8898216c654",workflow:".github/workflows/main60_all_residual_h8_repair002.yml"};
 const REFS={"authority":{"path":"exploration/recovered_second_frontier001/adversarial/main60_fanout_h8_repair002/authority.json","git_blob":"98d43b99df60d49aa6f8f56d3da84a9694aaadfd","bytes":30499,"sha256":"c21bb0af3fe5ef84c7332b0907073357daf5ae72c1d38fdd4ea7b7778e442b3c"},"source_map":{"path":"exploration/recovered_second_frontier001/adversarial/main60_fanout_h8_repair002/inputs/source_map.json","git_blob":"a990bf3d1d039ff5380e50914b5b5521bba2e4cf","bytes":109181,"sha256":"91a252165b0c64289cce856b9327ac5a2e0c43295f0ec174df00c996f8c23734"},"hints":{"path":"exploration/recovered_second_frontier001/adversarial/main60_fanout_h8_repair002/inputs/observer_missing.json","git_blob":"0862c765dc3eba9c77996430e60aeb8ed63d4a09","bytes":61748,"sha256":"4a8f3cee8a96543dd0e98f121920702bccca10b07963d6741e6bbbda9e8da8f5"},"batch0_positive":{"path":"exploration/recovered_second_frontier001/adversarial/main60_fanout_h8_repair002/inputs/batch0_positive.jsonl","git_blob":"24ac7458bc3347ba69acd1629b06b20185776be1","bytes":2420,"sha256":"6b6178557eece30a640d286a72e36a8753b7324c418703e0bf91d2953b6073bc"}};
 const ROOTS=[2459,2817,2903,2908,6478,6480,6484,6527,6915,120220,149698,558692,636223,690182,690263,854893,1089799,1089868,1089874,1128938,1311418,1466933,1503870,1503939,1503945,2556559,2556628,2556634,2764228,2808583,2810347,2845328,2845421,2851218,2853610,2853633,2913935,3009353,3211988,3254568,3255405,3255423,3323329,3323398,3323404,3338449,3338793,3351982,3355573,3364728,3379389,3379733,3380217,3380218,3380220,3380231,3380242,3380849,3380873,3381154,3381178,3381508,3395872,3396727,3454258,3833231,4422644,4422713,4422719,4552099,5773933,5917169,5918573,5918597,6027582,6914709,6914778,6914784,7037057,7057324,7058728,7058752,7153713,7153729,7153735,7153736,7153767,7153782,7153788,7153792,7153793,7153802,7160139,7160144,7160153,7160228],BASE=[0,1,120],BEFORE=[4,31,33,60,62,91];
 const part=p=>({bytes:p.bytes,sha256:p.sha256});
 const num=(n,min=0,max=Number.MAX_SAFE_INTEGER)=>Number.isSafeInteger(n)&&n>=min&&n<=max;
 const sorted=a=>Array.isArray(a)&&a.every((x,i)=>num(x,0,124)&&(i===0||a[i-1]<x));
 const set=a=>new Set(a),arr=s=>[...s].sort((a,b)=>a-b);
 const add=(a,q)=>arr(new Set([...a,q])),has=(a,q)=>a.includes(q);
 const flat=c=>Array.isArray(c)&&c.length===2&&num(c[0],0,2)&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(m=>num(m,0,33554431));
 const equal=(a,b,label)=>ok(same(a,b),label);
 const requireFields=(v,w,label)=>{ok(u.object(v),label);for(const[k,x]of Object.entries(w))equal(v[k],x,label+"."+k);};
 const refs={};
 equal(Object.keys(references).sort(),Object.keys(REFS).sort(),"Exact reference set");
 for(const[k,p]of Object.entries(REFS)){ok(typeof references[k]==="string","Reference text "+k);u.checked(u.bytes(references[k]),part(p),2*1024*1024);refs[k]=k==="batch0_positive"?references[k]:parse(references[k]);}
 const spec=refs.authority,sourceMap=refs.source_map,hints=refs.hints;
 requireFields(spec,{format:"MAIN60-ALL-RESIDUAL-H8-AUTHORITY-V1",prefix:PREFIX,source_run:49033182951,
  source_head:"65c3b3f51ff6d101e1ced6532d15b6993b129ddb",source_attempt:1,
  observer_run:49039922485,observer_job:150843610774,observer_head:"b04dbd8a40d8cd0ee7794fdf3e9a97d891ce2ffa",
  candidate_only:true,complete_source:false,repair_parent_indices:ROOTS,new_H9_expansion:false,old_receipts_are_not_mathematical_premises:true,
  expected_static_inputs:44,expected_prepared_inputs:87,expected_cold_inputs:95},"Authority");
 ok(Object.keys(spec.files).length===43,"Static input count");
 const staticInputs={};for(const[n,p]of Object.entries(spec.files))staticInputs[n]=part(p);
 staticInputs[PREFIX+"/authority.json"]=part(REFS.authority);
 for(const[k,p]of Object.entries(REFS))if(k!=="authority")equal(staticInputs[p.path],part(p),"Reference current closure");
 for(const[k,v]of Object.entries(SOURCE))equal(observed[k],v,"Observed source "+k);
 ok(observed.status==="completed"&&["success","failure","cancelled","timed_out"].includes(observed.conclusion),"Observed terminal source");
 if(!decoded.authenticated_bundle)return{format:"MAIN60-ALL-RESIDUAL-H8-STRUCTURAL-RECOVERY-V1",status:"RAW_EVIDENCE_ONLY",source:observed,
  reason:"No complete authenticated envelope",complete_source:false,whole_main60_complete:false};
 const b=decoded.value,F=b.files,out=PREFIX+"/runs/actions-"+SOURCE.run+"-"+SOURCE.attempt;
 equal([b.source_run,b.source_attempt,b.source_head],[String(SOURCE.run),String(SOURCE.attempt),SOURCE.head],"Producer source");
 equal(b.output,out,"Output path");equal(b.authority,part(REFS.authority),"Authority bytes");
 requireFields(b,{format:"MAIN60-ALL-RESIDUAL-H8-EXPORT-V1",candidate_only:true,complete_source:false,whole_main60_complete:false,
  source_fanout_run:49033182951,source_zip_artifact_only:true,repair_parent_indices:ROOTS,all_partial_policies_and_full_journals_included:true},"Export scope");
 const fileText=n=>u.utf8decode(u.fileBytes(F[n])),file=n=>parse(fileText(n)),meta=n=>part(F[n]);
 const evidence={format:"MAIN60-ALL-RESIDUAL-H8-STRUCTURAL-RECOVERY-V1",source:observed,original_log:decoded.original_log,
  compressed:decoded.header.gzip,raw:decoded.header.json,members:Object.fromEntries(Object.entries(F).map(([n,p])=>[n,part(p)])),
  complete_source:false,whole_main60_complete:false,native_or_public_certificate_replay:false,old_receipts_expanded:false};
 if(b.prepared_inputs_valid!==true){
  equal(b.inputs,staticInputs,"Incomplete bootstrap static closure");
  ok(b.candidate_subset_complete===false&&b.cold_checked_indices.length===0,"No incomplete preparation promotion");
  return{...evidence,status:"RAW_EVIDENCE_ONLY",reason:"Incomplete source bootstrap",producer_error:b.candidate_validation_error};
 }
 const needed=["bootstrap.json","artifact_api.json","seed.json","targets.json","preflight.json","inputs.json","candidate.json","missing.json","report.json","positive.jsonl","attempts.jsonl","results.jsonl"];
 if(!needed.every(n=>F[n]))return{...evidence,status:"RAW_EVIDENCE_ONLY",reason:"Incomplete stopped phase",missing:needed.filter(n=>!F[n])};
 const bootstrap=file("bootstrap.json"),api=file("artifact_api.json"),inputs={...staticInputs},sourceFiles={},bundlePins=[];
 ok(sourceMap.batches.length===20&&new Set(sourceMap.batches.map(x=>x.batch)).size===20,"Exact source batches");
 for(const rec of sourceMap.batches){
  const folder="source/batch-"+String(rec.batch).padStart(2,"0");
  ok(num(rec.batch,0,23),"Source batch");
  for(const[local,original]of[["candidate.json","materialized/candidate.json"],["targets.json","targets.json"]]){
   const name=folder+"/"+local;ok(F[name],"Missing source data "+name);equal(meta(name),part(rec.members[original]),"Original source bytes "+name);
   sourceFiles[name]=part(rec.members[original]);inputs[out+"/"+name]=meta(name);
  }
  bundlePins.push({batch:rec.batch,gzip:rec.gzip,json:rec.json});
 }
 requireFields(bootstrap,{format:"MAIN60-ALL-RESIDUAL-H8-BOOTSTRAP-V1",candidate_only:true,complete_source:false,
  certificate_validity_adopted:false,native_queries:0,static_inputs:staticInputs,source_files:sourceFiles,source_bundles:bundlePins,
  projected_files:{"seed.json":meta("seed.json"),"targets.json":meta("targets.json")},selected_parent_indices:ROOTS,expected:spec.expected,
  all130_aliases_preserved:true,four_old_hints_unchecked:true,source_old_receipts_adopted:false},"Source bootstrap");
 equal(bootstrap.artifact,{id:16644876436,bytes:110453370,sha256:"121d5e4489c16a661ee9be98381398b3e78588903aed373d23813189d09aaaf0"},"Exact source archive");
 equal(bootstrap.artifact_api,meta("artifact_api.json"),"Artifact API bytes");
 for(const n of ["id","name","size_in_bytes","digest"])equal(api[n],sourceMap.artifact[n],"Artifact API "+n);
 ok(api.expired===false&&api.workflow_run.id===49039922485&&api.workflow_run.head_sha==="b04dbd8a40d8cd0ee7794fdf3e9a97d891ce2ffa","Observer artifact identity");
 equal(bootstrap.transport.zip,{bytes:bootstrap.artifact.bytes,sha256:bootstrap.artifact.sha256},"Downloaded archive pin");
 ok(bootstrap.transport.credential_forwarded===false&&Array.isArray(bootstrap.transport.signed_hosts),"Stopped authenticated transport");
 ok(num(bootstrap.maximum_observed_rss_kib,1,245760)&&Number.isFinite(bootstrap.seconds)&&bootstrap.seconds>=0&&bootstrap.seconds<=600,"Bootstrap bounds");
 for(const name of ["seed.json","targets.json","bootstrap.json"])inputs[out+"/"+name]=meta(name);
 ok(Object.keys(inputs).length===87,"Prepared closure87");equal(b.inputs,inputs,"Exact prepared current inputs");
 if(b.candidate_validation_error!==null)return{...evidence,status:"RAW_EVIDENCE_ONLY",reason:"Producer labels incoherent candidate",producer_error:b.candidate_validation_error,authenticated_current_inputs:87};
 const catalog=file("candidate.json"),targets=file("targets.json"),pre=file("preflight.json"),lease=file("inputs.json"),report=file("report.json"),missing=file("missing.json");
 if(report.seed_fully_rechecked!==true||report.runtime_restored!==true)return{...evidence,status:"RAW_EVIDENCE_ONLY",reason:"Stopped before complete actual sibling/replay boundary",authenticated_current_inputs:87};
 const leaseHash=meta("inputs.json").sha256;
 let seed,sourceTasks;
 const lines=[],lineKeys=new Set();
 for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){
  const p=[Math.floor(a/25),Math.floor(a/5)%5,a%5],q=[Math.floor(z/25),Math.floor(z/5)%5,z%5],d=q.map((v,j)=>v-p[j]);
  if(d.some(v=>v%4!==0))continue;const st=d.map(v=>v/4);if(st.some(v=>v< -1||v>1))continue;
  const line=Array.from({length:5},(_,k)=>25*(p[0]+k*st[0])+5*(p[1]+k*st[1])+p[2]+k*st[2]).sort((x,y)=>x-y),key=line.join(",");
  if(!lineKeys.has(key)){lineKeys.add(key);lines.push(line);}
 }
 ok(lines.length===109,"Independent 109 lines");
 const won=x=>lines.some(l=>l.every(p=>has(x,p)));
 const holes=(x,o)=>arr(new Set(lines.filter(l=>l.every(p=>!has(o,p))&&l.filter(p=>has(x,p)).length===4).map(l=>l.find(p=>!has(x,p)))));
 const tails=(x,o)=>lines.filter(l=>l.every(p=>!has(o,p))&&l.filter(p=>has(x,p)).length===3).map(l=>l.filter(p=>!has(x,p)));
 const quiet=(x,o)=>{if(won(x)||holes(x,o).length)return false;const tt=tails(x,o);for(let j=0;j<tt.length;j++)for(let k=j+1;k<tt.length;k++)if(tt[j].some(p=>tt[k].includes(p)))return false;return true;};
 const legal=(x,o)=>Array.from({length:125},(_,p)=>p).filter(p=>!has(x,p)&&!has(o,p));
 const safe=(x,o,q)=>num(q,0,124)&&!has(x,q)&&!has(o,q)&&!won(x)&&holes(x,o).every(h=>h===q)&&
  (()=>{const tt=tails(x,o);for(let j=0;j<tt.length;j++)for(let k=j+1;k<tt.length;k++)if(tt[j].some(p=>tt[k].includes(p))&&!tt[j].includes(q)&&!tt[k].includes(q))return false;return true;})();
 const variables=legal(BASE,BEFORE),choose=(n,k)=>{if(n<k)return 0;let r=1;for(let j=1;j<=k;j++)r=r*(n-j+1)/j;return Math.round(r);};
 const rank=x=>x.filter(p=>!BASE.includes(p)).reduce((v,p,k)=>v+choose(variables.indexOf(p),k+1),0);
 const projectedEntries={},batchByIndex={};
 sourceTasks=sourceMap.targets;
 equal(sourceTasks.map(t=>t.index),ROOTS,"Exact96 source-map targets");
 equal(sourceMap.repair_parent_indices,ROOTS,"Source-map parent indices");equal(sourceMap.expected,spec.expected,"Source expected counts");
 for(const rec of sourceMap.batches){
  const folder="source/batch-"+String(rec.batch).padStart(2,"0"),prior=file(folder+"/candidate.json"),priorTargets=file(folder+"/targets.json");
  requireFields(priorTargets,{format:"MAIN60-FORCING-FANOUT-TARGETS-V1",batch:rec.batch,all_batch_count:24},"Original target header");
  const ts=priorTargets.targets,ids=ts.map(t=>t.index);
  ok(ids.length===(rec.batch===23?19:128)&&ids.every((n,i)=>num(n,0,7160244)&&(!i||ids[i-1]<n)),"Original batch partition");
  for(const task of ts){ok(sorted(task.x7)&&task.x7.length===7&&BASE.every(p=>has(task.x7,p))&&BEFORE.every(p=>!has(task.x7,p))&&rank(task.x7)===task.index,"Original colex task");equal(holes(task.x7,BEFORE),[task.reply],"Original forced reply");equal(task.before_o6,BEFORE,"Original task frame");}
  requireFields(prior,{format:"MAIN60-FORCING-FANOUT-CANDIDATES-V1",candidate_only:true,complete_source:false,base_x:BASE,before_o6:BEFORE,target_indices:ids},"Original source catalog");
  equal(Object.keys(prior.entries).sort(),ids.map(String).sort(),"Original entry set");
  ok(rec.selected_indices.every((n,i)=>ROOTS.includes(n)&&ids.includes(n)&&(!i||rec.selected_indices[i-1]<n)),"Selected source slice");
  for(const index of rec.selected_indices){ok(!Object.hasOwn(projectedEntries,String(index)),"Unique source parent");projectedEntries[index]=prior.entries[index];batchByIndex[index]=rec.batch;}
 }
 equal(Object.keys(projectedEntries).map(Number).sort((a,b)=>a-b),ROOTS,"All96 projected entries");
 seed={format:"MAIN60-ALL-RESIDUAL-H8-CANDIDATES-V1",candidate_only:true,complete_source:false,complete_candidate:false,
  base_x:BASE,before_o6:BEFORE,target_indices:ROOTS,source_batch_by_index:batchByIndex,entries:projectedEntries};
 equal(file("seed.json"),seed,"Exact independently projected seed");
 const pyJSON=value=>Array.isArray(value)?"["+value.map(pyJSON).join(",")+"]":value&&typeof value==="object"?"{"+Object.keys(value).sort().map(k=>JSON.stringify(k)+":"+pyJSON(value[k])).join(",")+"}":JSON.stringify(value);
 equal(fileText("seed.json"),pyJSON(seed)+"\n","Canonical projected seed bytes");
 requireFields(seed,{format:"MAIN60-ALL-RESIDUAL-H8-CANDIDATES-V1",candidate_only:true,complete_source:false,complete_candidate:false,base_x:BASE,before_o6:BEFORE},"Seed");
 equal(Object.keys(catalog).sort(),Object.keys(seed).sort(),"Candidate exact keys");
 for(const k of Object.keys(seed))if(!["entries","complete_candidate"].includes(k))equal(catalog[k],seed[k],"Preserved seed metadata "+k);
 ok(sourceTasks.length===96&&seed.target_indices.length===96,"96 target parents");
 equal(sourceTasks.map(t=>t.index),seed.target_indices,"Original target identities");
 equal(Object.keys(catalog.entries).sort(),Object.keys(seed.entries).sort(),"All parent entries retained");
 const groups={},added={},oldComplete=[],allComplete=[],unknown=[],allBoards=new Set();let known=0,selectedOld=0,newBindings=0;
 for(const task of sourceTasks){
  const i=task.index,x=task.x7,q=task.reply,o=add(BEFORE,q),old=seed.entries[i],cur=catalog.entries[i];
  ok(num(i)&&sorted(x)&&x.length===7&&BASE.every(p=>has(x,p))&&BEFORE.every(p=>!has(x,p))&&rank(x)===i,"Exact colex parent");
  equal(holes(x,BEFORE),[q],"Unique initial forced reply");equal(task.before_o6,BEFORE,"Task O6");
  equal(Object.keys(old).sort(),["node","reply"],"Seed entry keys");equal(Object.keys(cur).sort(),["node","reply"],"Candidate entry keys");
  equal(old.reply,q,"Seed reply");equal(cur.reply,q,"Candidate reply");
  const oldNode=old.node,node=cur.node,L=legal(x,o);
  ok(L.length===111,"Legal H8 child domain");
  for(const n of [oldNode,node]){
   equal(Object.keys(n).sort(),["book","o","unknown","x"],"Node keys");equal(n.x,x,"Node X");equal(n.o,o,"Node O");
   ok(sorted(n.unknown)&&n.unknown.every(p=>L.includes(p)),"Unknown child set");
   ok(Object.keys(n.book).every(k=>num(Number(k),0,124)&&k===String(Number(k))&&L.includes(Number(k))),"Canonical legal child keys");
   equal([...Object.keys(n.book).map(Number),...n.unknown].sort((a,b)=>a-b),L,"Exact disjoint child partition");
  }
  (oldNode.unknown.length?unknown:oldComplete).push(i);
  if(!node.unknown.length)allComplete.push(i);
  for(const xp of L){
   const xx=add(x,xp),key=xx.join(",")+"|"+o.join(",");allBoards.add(key);ok(quiet(xx,o),"All actual H8 boards quiet");
   const previous=oldNode.book[xp],value=node.book[xp];
   if(previous!==undefined){equal(value,previous,"Original child payload retained");ok(Array.isArray(previous)&&previous.length===2&&flat(previous[1])&&safe(xx,o,previous[0]),"Old leaf geometry");known++;if(ROOTS.includes(i))selectedOld++;}
   else{
    const rec=groups[key]||(groups[key]={key,x8:xx,before_o7:o,bindings:[],aliases:[],tactics:{xwin:false,forced_replies:[],quiet_fork_moves:[]}});
    rec.bindings.push([i,xp]);rec.aliases.push([batchByIndex[i],i,xp]);
    if(value!==undefined){ok(Array.isArray(value)&&value.length===2&&flat(value[1])&&safe(xx,o,value[0]),"New actual flat leaf");if(added[key])equal(added[key],value,"Equal new aliases");else added[key]=value;newBindings++;}
   }
  }
 }
 equal(unknown,ROOTS,"Exact96 old partial parents");ok(oldComplete.length===0&&known===10526&&selectedOld===10526,"Selected seed census");
 const ordered=Object.values(groups).sort((a,b)=>a.key<b.key?-1:a.key>b.key?1:0);
 ok(ordered.length===74&&ordered.reduce((s,g)=>s+g.bindings.length,0)===130,"74 groups/130 aliases");
 for(const g of ordered){g.bindings.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);g.aliases.sort((a,b)=>a[0]-b[0]||a[1]-b[1]||a[2]-b[2]);const values=g.bindings.map(([i,xp])=>catalog.entries[i].node.book[xp]);ok(values.every(v=>same(v,values[0])),"Atomic identical alias installation");}
 requireFields(hints,{complete_observation:true,hints_only:true,distinct_missing_actual_boards:74,missing_aliases:130,
  reported_present_aliases:0,unobserved_batch_aliases:0,source_run:49033182951,source_head:spec.source_head},"Accepted observer shape");
 const observedGroups=Object.fromEntries(hints.boards.map(v=>[v.group_key,v]));
 equal(Object.keys(observedGroups).sort(),Object.keys(groups).sort(),"Observer exact group set");
 for(const rec of ordered){const h=observedGroups[rec.key];equal(h.x8,rec.x8,"Observer X8");equal(h.before_o7,rec.before_o7,"Observer O7");
  equal(h.missing_aliases,rec.aliases,"Every global missing alias");equal(h.reported_present_aliases,[],"No known mixed alias");equal(h.unobserved_batch_aliases,[],"No unobserved alias");}
 equal(targets,{format:"MAIN60-ALL-RESIDUAL-H8-TARGETS-V1",candidate_only:true,complete_source:false,parents:ROOTS,source_map:part(REFS.source_map),targets:ordered},"Exact output targets");
 const newlyComplete=allComplete.filter(i=>ROOTS.includes(i)),unknownRoots=ROOTS.filter(i=>!newlyComplete.includes(i));
 equal(catalog.complete_candidate,unknownRoots.length===0,"Candidate completion");
 const hintRows=[],hintText=refs.batch0_positive;ok(hintText.endsWith("\n"),"Complete old hint journal");
 let hintTip="0".repeat(64);
 for(const [number,line]of hintText.slice(0,-1).split("\n").map(s=>s+"\n").entries()){
  const h=parse(line);equal(line,u.encoded(h),"Canonical old hint line");requireFields(h,{format:"MAIN60-FANOUT-H8-REPAIR-POSITIVE-V1",sequence:number,previous_sha256:hintTip,public_checked:true},"Old hint identity");
  hintTip=u.sha(u.bytes(line));const rec=groups[h.key];ok(rec&&safe(rec.x8,rec.before_o7,h.reply)&&flat(h.certificate),"Old hint geometry");
  equal(h.x8,rec.x8,"Old hint actual X8");equal(h.before_o7,rec.before_o7,"Old hint actual O7");
  hintRows.push({key:h.key,reply:h.reply,certificate:h.certificate,number,source_sha256:REFS.batch0_positive.sha256});
 }
 ok(hintRows.length===4&&new Set(hintRows.map(r=>r.key)).size===4&&hintRows.reduce((s,r)=>s+groups[r.key].bindings.length,0)===8,"Four proposal hints/eight aliases");

 requireFields(pre,{format:"MAIN60-ALL-RESIDUAL-H8-PREFLIGHT-V1",inputs,source_batches:20,parents:96,repair_parents:96,unknown_bindings:130,
  unknown_boards:74,quiet:74,forced:0,all_old_payloads_retained:true,actual_selected_flat_samples_checked:true,fresh_actual_terminal_checks:100,
  four_hint_certificates_fresh_checked:true,
  native_compiled:true,native_queries:0,partial_alias_install_and_unequal_alias_payload_rejected:true,reply_rotation_checked:true,
  retention_mutations_rejected:8,runtime_restored:true,candidate_only:true,complete_source:false},"Fresh preflight");
 const loaded=(names,pins,label)=>{ok(Array.isArray(names)&&same(names,[...new Set(names)].sort()),label+" sorted paths");for(const n of names)ok(Object.hasOwn(pins,n),label+" bound "+n);};
 const rss=(v,label)=>{ok(u.object(v)&&num(v.current_rss_kib,1,245760)&&num(v.cyclic_objects_collected),label+" live RSS");};
 loaded(pre.loaded_repository_python,inputs,"Preflight");rss(pre.performance,"Preflight");
 equal(lease,{format:"MAIN60-ALL-RESIDUAL-H8-LEASE-V1",candidate_only:true,complete_source:false,inputs,
  seed:meta("seed.json"),targets:meta("targets.json"),profiles:spec.profiles,limits:spec.limits,original_bindings:10526,
  original_missing_bindings:130,original_missing_boards:74,repair_parent_indices:ROOTS,selected_old_siblings:10526,
  no_H9_expansion:true,saved_selectors_or_old_validity_used:false},"Exact current lease");
 const journals={};
 function journal(label){
  const text=fileText(label+".jsonl");ok(text===""||text.endsWith("\n"),"No unpreserved torn journal suffix");
  let previous="0".repeat(64),sequence=0;
  const rows=text===""?[]:text.slice(0,-1).split("\n").map(s=>s+"\n");
  const result=rows.map(line=>{ok(u.bytes(line).length<=65536,"Journal line bound");const v=parse(line);equal(line,pyJSON(v)+"\n","Canonical exact journal line");
   requireFields(v,{format:"MAIN60-ALL-RESIDUAL-H8-"+label.toUpperCase()+"-V1",candidate_only:true,lease_sha256:leaseHash,sequence,previous_sha256:previous},"Journal "+label);
   previous=u.sha(u.bytes(line));sequence++;return v;});
  journals[label]={records:result.length,sha256:meta(label+".jsonl").sha256,last_record_sha256:previous};return result;
 }
 const starts=journal("attempts"),positives=journal("positive"),results=journal("results"),tried=new Set(),repliesTried=new Set(),counts={},rootCounts={};
 function groupFields(item){
  const g=groups[item.key];ok(g,"Exact group key");for(const[k,v]of Object.entries(g))equal(item[k],v,"Journal actual group "+k);return g;
 }
 for(const s of starts){
  const g=groupFields(s),pid=s.profile,q=s.reply;
  ok(num(pid,0,2)&&safe(g.x8,g.before_o7,q),"Start actual reply/profile");equal(s.parameters,spec.profiles[pid],"Native parameters");equal(s.status,"STARTED","Durable START");
  const tag=s.key+"|"+pid+"|"+q,old=s.key+"|"+q,local=s.key+"|"+pid;
  ok(!tried.has(tag)&&!repliesTried.has(old),"Distinct quiet reply attempts");tried.add(tag);repliesTried.add(old);
  counts[pid]=(counts[pid]||0)+1;rootCounts[local]=(rootCounts[local]||0)+1;
  ok(counts[pid]<=128&&rootCounts[local]<=8,"Persistent query caps");
 }
 ok(starts.length<=384,"Three bounded profiles of128 starts");
 const seen={};let nativePositive=0,propagationPositive=0,hintPositive=0;
 for(const v of positives){
  const g=groupFields(v);ok(v.public_checked===true&&!Object.hasOwn(seen,v.key),"Unique public-checked original");
  equal([v.reply,v.certificate],added[v.key],"Journal actual candidate bijection");
  ok(flat(v.certificate)&&safe(g.x8,g.before_o7,v.reply),"Positive actual flat");
  const origin=v.origin;ok(u.object(origin),"Origin");
  if(origin.kind==="native"){
   ok(num(origin.attempt,0,starts.length-1),"Native original start");
   const s=starts[origin.attempt];equal([s.key,s.reply,s.profile],[v.key,v.reply,origin.profile],"Start-positive link");nativePositive++;
  }else if(origin.kind==="fresh_seed_hint"){
   ok(num(origin.number,0,3),"Exact old hint number");const hint=hintRows[origin.number];
   equal([v.key,v.reply,v.certificate,origin.source_sha256],[hint.key,hint.reply,hint.certificate,hint.source_sha256],"Fresh checked hint identity");hintPositive++;
  }else{
   ok(origin.kind==="actual_checked_proposal"&&Object.hasOwn(seen,origin.from_key),"Already admitted propagation donor");
   equal(seen[origin.from_key],added[v.key],"Exact propagated allocation");equal(groups[origin.from_key].before_o7,g.before_o7,"Same actual O7 propagation");propagationPositive++;
  }
  seen[v.key]=added[v.key];
 }
 equal(seen,added,"Every added group has exactly one original");
 const finished=new Set();
 for(const r of results){
  ok(num(r.attempt,0,starts.length-1)&&!finished.has(r.attempt)&&["POSITIVE","UNKNOWN"].includes(r.status),"Distinct result start");finished.add(r.attempt);
  ok(u.object(r.statistics),"Native result diagnostics");
  if(r.status==="UNKNOWN")ok(!positives.some(p=>p.origin.kind==="native"&&p.origin.attempt===r.attempt),"UNKNOWN contradicts native-positive original");
  if(r.status==="POSITIVE"){const s=starts[r.attempt];ok(added[s.key]&&added[s.key][0]===s.reply,"Positive result backed by actual admission");
   ok(positives.some(p=>p.origin.kind==="native"&&p.origin.attempt===r.attempt),"Positive result original");}
 }
 const left=Object.keys(groups).sort().filter(k=>!Object.hasOwn(added,k)).map(k=>groups[k]);
 equal(missing,{format:"MAIN60-ALL-RESIDUAL-H8-MISSING-V1",candidate_only:true,complete_source:false,bindings:130-newBindings,tasks:left},"Exact remaining aliases");
 requireFields(report,{format:"MAIN60-ALL-RESIDUAL-H8-REPORT-V1",inputs,lease_sha256:leaseHash,candidate_only:true,complete_source:false,
  original_known_bindings:10526,prior_payloads_unchanged:true,retained_finite_H8_children:0,selected_old_siblings:10526,
  fresh_seed_scope:"all96 selected partial parents only",complete_indices:allComplete,new_complete_indices:newlyComplete,new_complete_parents:newlyComplete.length,
  known_H8_bindings:10526+newBindings,unknown_H8_bindings:130-newBindings,unknown_actual_boards:left.length,max_new_child_remaining:0,
  no_H9_expansion:true,seed_fully_rechecked:true,runtime_restored:true,independent_cold_subset_required:true,whole_main60_complete:false},"Search report");
 ok(num(report.profile,0,2)&&Number.isFinite(report.seconds)&&report.seconds>=0,"Report profile/time");
 equal(report.parameters,spec.profiles[report.profile],"Report parameters");
 equal(report.journal_records,{attempts:starts.length,positive:positives.length,results:results.length},"Journal cardinalities");
 equal(report.queries_by_profile,counts,"Persistent profile counts");
 for(const n of ["attempts","positive","results"])equal(report.journal_files[n],meta(n+".jsonl"),"Report exact journal "+n);
 requireFields(report.statistics,{seed_H8_bindings_checked:10526,finite_callbacks:0},"Setup actual checks");
 for(const[k,v]of Object.entries(report.statistics))ok(num(v),"Nonnegative integer statistic "+k);
 ok(report.statistics.actual_terminal_checks>=10526,"All selected old siblings checked");
 const terminalParts=[],depths={};let callbacks=0;
 for(const i of newlyComplete){
  const node=catalog.entries[i].node;depths[i]=1;
  for(const xp of legal(node.x,node.o)){
   const [q,cert]=node.book[xp],xx=add(node.x,xp),oo=add(node.o,q);
   ok(safe(xx,node.o,q)&&flat(cert)&&!won(xx)&&quiet(xx,node.o),"Actual cold leaf shape");
   terminalParts.push(JSON.stringify([xx,oo,cert])+"\n");callbacks++;
  }
 }
 const signature=u.sha(u.bytes(terminalParts.join("")));
 const proofInputs={...inputs};
 for(const n of ["seed.json","targets.json","preflight.json","inputs.json","candidate.json","positive.jsonl","attempts.jsonl","results.jsonl","report.json","missing.json"])proofInputs[out+"/"+n]=meta(n);
 ok(Object.keys(proofInputs).length===95,"Exact cold proof closure");
 let cold=null;
 if(F["verified.json"]){
  cold=file("verified.json");
  requireFields(cold,{format:"MAIN60-ALL-RESIDUAL-H8-COLD-SUBSET-V1",complete_exact_subset:true,
   selected_parent_count:96,preserved_seed_parent_count:96,seed_complete_indices:oldComplete,candidate_complete_indices:allComplete,
   complete_indices:newlyComplete,unknown_indices:unknownRoots,root_count:newlyComplete.length,new_completed_roots:newlyComplete.length,
   new_actual_H8_boards:Object.keys(added).length,new_H8_bindings:newBindings,unknown_H8_bindings:130-newBindings,
   original_known_bindings_retained:10526,selected_old_siblings:10526,original_finite_H8_children_retained:0,no_new_H9_expansion:true,
   old_receipts_expanded:false,cold_scope:"newly completed original partial parents only",base_x:BASE,before_o6:BEFORE,
   root_child_bindings:callbacks,remaining_by_root:depths,max_reply_remaining:1,forced_initial_replies_checked:newlyComplete.length,
   fresh_every_actual_terminal:true,all_legal_X_children_checked:true,no_virtual_OWIN_shortcut:true,terminal_signature_sha256:signature,
   finite_nodes:newlyComplete.length,actual_callbacks:callbacks,actual_terminal_occurrences:callbacks,forced_child_replies:0,
   journal_candidate_bijection_checked:true,queries_started:starts.length,runtime_restored_after_normal_and_nested_exception:true,
   loaded_repository_python_inputs_bound:true,proof_inputs:proofInputs,whole_main60_complete:false,new_opening_claimed:false},"Fresh cold receipt");
  ok(newlyComplete.length>0&&callbacks===111*newlyComplete.length,"Nonempty complete cold subset");
  const fixtures=cold.pure_continuation_fixtures;ok(Array.isArray(fixtures)&&fixtures.length===2,"Two pure continuation fixtures");
  for(const[f,k,reverse]of[[fixtures[0],newlyComplete[0],false],[fixtures[1],newlyComplete.at(-1),true]]){
   requireFields(f,{index:k,reverse,first:seed.entries[k].node.unknown[0],steps:56,result:"DRAW",continued_checks:55},"Pure DRAW fixture");
   ok(num(f.continued_after_actual_O_wins,0,55),"Actual terminal counter");
  }
  loaded(cold.loaded_repository_python,proofInputs,"Cold runtime");ok(F["verification_performance.json"],"Cold diagnostic");
  const perf=file("verification_performance.json");rss(perf.performance,"Cold");ok(Number.isFinite(perf.seconds)&&perf.seconds>=0&&perf.seconds<=1800,"Bounded cold timing");
  equal(b.cold_checked_indices,newlyComplete,"Export exact cold subset");
 }else{equal(b.cold_checked_indices,[],"No absent cold receipt promoted");}
 equal(b.candidate_subset_complete,catalog.complete_candidate,"Export candidate label");
 if(F["driver_report.json"]){
  const d=file("driver_report.json");
  requireFields(d,{format:"MAIN60-ALL-RESIDUAL-H8-DRIVER-V1",candidate_only:true,complete_source:false,profiles:[0,1,2],
   all_managed_children_stopped_before_export:true},"Stopped driver");
  ok(typeof d.failed==="boolean"&&Number.isFinite(d.seconds)&&d.seconds>=0&&d.seconds<=6075,"Driver deadline plus bounded cleanup");
  if(observed.conclusion==="success")ok(d.failed===false,"Successful source driver");
  ok(Array.isArray(d.phases)&&d.phases.length>=1&&d.phases[0].name==="bootstrap","Phase order");
  let lastProfile=-1,sawCold=false,sawPreflight=false,sawFailed=false;
  for(let j=0;j<d.phases.length;j++){
   const phase=d.phases[j],name=phase.name;
   ok(!sawFailed,"No child after failed phase");
   const phaseOK=phase.returncode===0;
   if(!phaseOK){ok(d.failed===true&&j===d.phases.length-1,"Only the final stopped phase may fail");sawFailed=true;}
   if(phase.returncode!==undefined)ok(num(phase.returncode,-255,255),"Child exit status");
   equal(phase.log,meta(name+".log"),"Original phase log bytes");
   const limit=name==="bootstrap"||name==="preflight"?600:name==="cold"?1800:900;
   ok(Number.isFinite(phase.limit_seconds)&&phase.limit_seconds>0&&phase.limit_seconds<=limit,"Phase cap");
   if(name==="bootstrap")ok(j===0,"Single first bootstrap");
   else if(name==="preflight"){ok(j===1&&!sawPreflight,"Single preflight");sawPreflight=true;}
   else if(name==="cold"){ok(sawPreflight&&lastProfile>=0&&!sawCold,"Single final cold phase");sawCold=true;}
   else{ok(/^repair[0-2]$/.test(name)&&sawPreflight&&!sawCold,"Repair phase");const n=Number(name.slice(6));ok(n===lastProfile+1,"Sequential profile");lastProfile=n;}
   const argv=phase.argv;ok(Array.isArray(argv)&&argv.length>=8&&argv[1]==="-B"&&argv[2]==="-u","File mode CLI");
   const script=name==="bootstrap"?"bootstrap.py":name==="preflight"?"preflight.py":name==="cold"?"verify.py":"repair.py";
   ok(argv[3].endsWith("/"+PREFIX+"/"+script)&&argv[4]==="--authority-sha256"&&argv[5]===REFS.authority.sha256&&argv[6]==="--output"&&argv[7].endsWith("/"+out),"Exact phase source/authority/output");
   if(script==="repair.py")equal(argv.slice(8),["--profile",String(lastProfile)],"Exact profile CLI");else equal(argv.slice(8),[],"No extra CLI");
  }
  if(cold){equal(d.fresh_cold_indices,newlyComplete,"Driver cold subset");ok(d.independent_cold_completed===true&&sawCold&&!sawFailed,"Driver completed cold");}
  if(!d.failed){ok(sawPreflight&&lastProfile>=0,"Completed preparation and search");equal(d.fresh_cold_indices,cold?newlyComplete:[],"Stopped driver scope");equal(d.independent_cold_completed,!!cold,"Independent cold flag");if(newlyComplete.length)ok(cold,"Successful driver requires fresh cold receipt");}
 }
 if(F["termination_preflight.json"])equal(file("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Termination regression");
 return{...evidence,status:"PASS",authenticated_current_inputs:87,cold_proof_inputs:cold?95:0,
  source_batches:20,preserved_seed_parents:96,preserved_old_bindings:10526,old_complete_parents:0,old_receipt_scope_unchanged:true,
  selected_partial_parents:ROOTS,independent_H8_geometry:{bindings:10656,distinct_boards:allBoards.size,all_quiet:true},
  new_actual_boards:Object.keys(added).length,new_child_bindings:newBindings,new_complete_indices:newlyComplete,
  unknown_child_bindings:130-newBindings,unknown_actual_boards:left.length,candidate_all_96_complete:catalog.complete_candidate,
  native_starts:starts.length,native_positive_originals:nativePositive,propagation_positive_originals:propagationPositive,fresh_hint_originals:hintPositive,
  completed_native_results:results.length,pending_native_starts:starts.length-results.length,journals,
  newly_completed_subset_cold_verified:!!cold,actual_cold_callbacks:cold?callbacks:0,terminal_signature_sha256:cold?signature:null,
  pure_fullplays:cold?cold.pure_continuation_fixtures:[],candidate:meta("candidate.json"),cold_receipt:cold?meta("verified.json"):null,
  original_payload_retention_checked:true,all_new_aliases_installed_atomically:true,
  proof_claim:cold?"Only the newly completed subset is backed by the fresh cold receipt; no full main60 or new opening claim.":"Candidate structure only: no fresh cold receipt is present; no subset, full main60 or new opening completion claim."};
}
