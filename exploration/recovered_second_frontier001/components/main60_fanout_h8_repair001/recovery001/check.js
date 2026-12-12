function checkMain60H8Repair(decoded,references,observed,u){
 "use strict";
 const {ok,same,parse}=u;
 const PREFIX="exploration/recovered_second_frontier001/components/main60_fanout_h8_repair001";
 const SOURCE={run:49039145810,job:150841102316,attempt:1,head:"2179cac58914c946143963805084cd7c0fab5c2b",workflow:".github/workflows/main60_fanout_h8_repair001.yml"};
 const REFS={"authority":{"path":"exploration/recovered_second_frontier001/components/main60_fanout_h8_repair001/authority.json","git_blob":"426d4e7c3d24c70b4640ce4ce38cac8709425730","bytes":16007,"sha256":"f225bfd36c91f06974ad8e7bbd7575226ed1f1cbd1f54fbb8659006354bd340e"},"seed":{"path":"exploration/recovered_second_frontier001/components/main60_fanout_h8_repair001/inputs/source_candidate.json","git_blob":"1b4cdd6b5cd638405ea6580a707f7adac2248f83","bytes":865268,"sha256":"d9675e76612fc0bb2a4ac08e95f8bc4c6fde6588012b62e32c99df4789c92e51"},"source_targets":{"path":"exploration/recovered_second_frontier001/components/main60_fanout_h8_repair001/inputs/source_targets.json","git_blob":"e7ec5078d9c57cf4e9c4d5c439bb3a1edc80a78c","bytes":12975,"sha256":"af5b650427f2c266fa350d91f56403e5d29d3cefa4997580f726d13a74d70308"},"assessment":{"path":"exploration/recovered_second_frontier001/components/main60_fanout_h8_repair001/assessment001/geometry.json","git_blob":"8e1af05ba28bfe5d32c5d06aff9f252c1debe269","bytes":3871,"sha256":"bdca1e613f22a515cc10cfe803a669fd15335f9dc320f1602144af9c5753e527"},"source_receipt":{"path":"exploration/recovered_second_frontier001/components/main60_fanout_h8_repair001/inputs/source_receipt.json","git_blob":"b60884bde06dd744da54ae105a4feca9d648ee4c","bytes":20205,"sha256":"b5d006e1f4194d4d8942e87784cf3f5ef10db7386b964a6484cd233e830db5df"}};
 const ROOTS=[2459,2817,2903,2908,6478,6480],BASE=[0,1,120],BEFORE=[4,31,33,60,62,91];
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
 for(const[k,p]of Object.entries(REFS)){ok(typeof references[k]==="string","Reference text "+k);u.checked(u.bytes(references[k]),part(p),2*1024*1024);refs[k]=parse(references[k]);}
 const spec=refs.authority,seed=refs.seed,sourceTasks=refs.source_targets.targets,assessment=refs.assessment;
 requireFields(spec,{format:"MAIN60-FANOUT-H8-REPAIR-AUTHORITY-V1",prefix:PREFIX,source_run:49033182951,source_job:150821770573,
  source_head:"65c3b3f51ff6d101e1ced6532d15b6993b129ddb",source_attempt:1,source_batch:0,
  candidate_only:true,complete_source:false,repair_parent_indices:ROOTS,new_H9_expansion:false,old_receipts_are_not_mathematical_premises:true},"Authority");
 ok(Object.keys(spec.files).length===36,"Static input count");
 const inputs={};for(const[n,p]of Object.entries(spec.files))inputs[n]=part(p);
 inputs[PREFIX+"/authority.json"]=part(REFS.authority);
 for(const[k,p]of Object.entries(REFS))if(k!=="authority")equal(inputs[p.path],part(p),"Reference is in current closure");
 for(const[k,v]of Object.entries(SOURCE))equal(observed[k],v,"Observed source "+k);
 ok(observed.status==="completed"&&["success","failure","cancelled","timed_out"].includes(observed.conclusion),"Observed terminal source");
 if(!decoded.authenticated_bundle)return{format:"MAIN60-FANOUT-H8-REPAIR-STRUCTURAL-RECOVERY-V1",status:"RAW_EVIDENCE_ONLY",source:observed,
  reason:"No complete authenticated envelope",complete_source:false,whole_main60_complete:false};
 const b=decoded.value,F=b.files,out=PREFIX+"/runs/actions-"+SOURCE.run+"-"+SOURCE.attempt;
 equal([b.source_run,b.source_attempt,b.source_head],[String(SOURCE.run),String(SOURCE.attempt),SOURCE.head],"Producer source");
 equal(b.output,out,"Output path");equal(b.inputs,inputs,"Exact 37 current inputs");equal(b.authority,part(REFS.authority),"Authority bytes");
 requireFields(b,{format:"MAIN60-FANOUT-H8-REPAIR-EXPORT-V1",candidate_only:true,complete_source:false,whole_main60_complete:false,
  seed_batch:0,repair_parent_indices:ROOTS,all_partial_policies_and_full_journals_included:true},"Export scope");
 const fileText=n=>u.utf8decode(u.fileBytes(F[n])),file=n=>parse(fileText(n)),meta=n=>part(F[n]);
 const evidence={format:"MAIN60-FANOUT-H8-REPAIR-STRUCTURAL-RECOVERY-V1",source:observed,original_log:decoded.original_log,
  compressed:decoded.header.gzip,raw:decoded.header.json,members:Object.fromEntries(Object.entries(F).map(([n,p])=>[n,part(p)])),
  complete_source:false,whole_main60_complete:false,native_or_public_certificate_replay:false,old_122_receipt_expanded:false};
 if(b.candidate_validation_error!==null)return{...evidence,status:"RAW_EVIDENCE_ONLY",reason:"Producer labels incoherent candidate",producer_error:b.candidate_validation_error};
 const needed=["seed.json","targets.json","preflight.json","inputs.json","candidate.json","missing.json","report.json","positive.jsonl","attempts.jsonl","results.jsonl"];
 if(!needed.every(n=>F[n]))return{...evidence,status:"RAW_EVIDENCE_ONLY",reason:"Incomplete stopped phase",missing:needed.filter(n=>!F[n])};
 equal(meta("seed.json"),part(REFS.seed),"Unchanged source seed bytes");equal(file("seed.json"),seed,"Seed text identity");
 const catalog=file("candidate.json"),targets=file("targets.json"),pre=file("preflight.json"),lease=file("inputs.json"),report=file("report.json"),missing=file("missing.json");
 const leaseHash=meta("inputs.json").sha256;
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
 requireFields(seed,{format:"MAIN60-FORCING-FANOUT-CANDIDATES-V1",candidate_only:true,complete_source:false,complete_candidate:false,base_x:BASE,before_o6:BEFORE},"Seed");
 equal(Object.keys(catalog).sort(),Object.keys(seed).sort(),"Candidate exact keys");
 for(const k of Object.keys(seed))if(!["entries","complete_candidate"].includes(k))equal(catalog[k],seed[k],"Preserved seed metadata "+k);
 ok(sourceTasks.length===128&&seed.target_indices.length===128,"128 target parents");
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
    const rec=groups[key]||(groups[key]={key,x8:xx,before_o7:o,bindings:[],tactics:{xwin:false,forced_replies:[],quiet_fork_moves:[]}});
    rec.bindings.push([i,xp]);
    if(value!==undefined){ok(Array.isArray(value)&&value.length===2&&flat(value[1])&&safe(xx,o,value[0]),"New actual flat leaf");if(added[key])equal(added[key],value,"Equal new aliases");else added[key]=value;newBindings++;}
   }
  }
 }
 equal(unknown,ROOTS,"Exact six old partial parents");ok(oldComplete.length===122&&known===14202&&selectedOld===660&&allBoards.size===13529,"Whole seed census");
 const ordered=Object.values(groups).sort((a,b)=>a.bindings[0][0]-b.bindings[0][0]||a.bindings[0][1]-b.bindings[0][1]);
 ok(ordered.length===4&&ordered.reduce((s,g)=>s+g.bindings.length,0)===6,"Four groups/six aliases");
 for(const g of ordered){g.bindings.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);const values=g.bindings.map(([i,xp])=>catalog.entries[i].node.book[xp]);ok(values.every(v=>same(v,values[0])),"Atomic identical alias installation");}
 equal(assessment.targets,ordered,"Independent assessment groups");equal(assessment.complete_seed_parents,oldComplete,"Old complete inventory");
 equal(targets,{format:"MAIN60-FANOUT-H8-REPAIR-TARGETS-V1",candidate_only:true,complete_source:false,source_batch:0,seed:part(REFS.seed),targets:ordered},"Exact output targets");
 const newlyComplete=allComplete.filter(i=>ROOTS.includes(i)),unknownRoots=ROOTS.filter(i=>!newlyComplete.includes(i));
 equal(catalog.complete_candidate,unknownRoots.length===0,"Candidate completion");
 requireFields(refs.source_receipt,{format:"MAIN60-FORCING-FANOUT-COLD-SUBSET-V1",complete_exact_subset:true,complete_indices:oldComplete,root_count:122,
  unknown_indices:ROOTS,actual_callbacks:13542,actual_terminal_occurrences:13542,max_reply_remaining:1,whole_main60_complete:false},"Historical receipt provenance");

 requireFields(pre,{format:"MAIN60-FANOUT-H8-REPAIR-PREFLIGHT-V1",inputs,source_batch:0,parents:128,repair_parents:6,unknown_bindings:6,
  unknown_boards:4,quiet:4,forced:0,all_old_payloads_retained:true,actual_selected_flat_samples_checked:true,fresh_actual_terminal_checks:6,
  native_compiled:true,native_queries:0,partial_alias_install_and_unequal_alias_payload_rejected:true,reply_rotation_checked:true,
  retention_mutations_rejected:8,runtime_restored:true,candidate_only:true,complete_source:false},"Fresh preflight");
 const loaded=(names,pins,label)=>{ok(Array.isArray(names)&&same(names,[...new Set(names)].sort()),label+" sorted paths");for(const n of names)ok(Object.hasOwn(pins,n),label+" bound "+n);};
 const rss=(v,label)=>{ok(u.object(v)&&num(v.current_rss_kib,1,245760)&&num(v.cyclic_objects_collected),label+" live RSS");};
 loaded(pre.loaded_repository_python,inputs,"Preflight");rss(pre.performance,"Preflight");
 equal(lease,{format:"MAIN60-FANOUT-H8-REPAIR-LEASE-V1",candidate_only:true,complete_source:false,inputs,
  seed:meta("seed.json"),targets:meta("targets.json"),profiles:spec.profiles,limits:spec.limits,original_bindings:14202,
  original_missing_bindings:6,original_missing_boards:4,repair_parent_indices:ROOTS,selected_old_siblings:660,
  no_H9_expansion:true,saved_selectors_or_old_validity_used:false},"Exact current lease");
 const journals={};
 function journal(label){
  const text=fileText(label+".jsonl");ok(text===""||text.endsWith("\n"),"No unpreserved torn journal suffix");
  let previous="0".repeat(64),sequence=0;
  const rows=text===""?[]:text.slice(0,-1).split("\n").map(s=>s+"\n");
  const result=rows.map(line=>{ok(u.bytes(line).length<=65536,"Journal line bound");const v=parse(line);
   requireFields(v,{format:"MAIN60-FANOUT-H8-REPAIR-"+label.toUpperCase()+"-V1",candidate_only:true,lease_sha256:leaseHash,sequence,previous_sha256:previous},"Journal "+label);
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
 ok(starts.length<=96,"Four groups times eight starts times three profiles");
 const seen={};let nativePositive=0,propagationPositive=0;
 for(const v of positives){
  const g=groupFields(v);ok(v.public_checked===true&&!Object.hasOwn(seen,v.key),"Unique public-checked original");
  equal([v.reply,v.certificate],added[v.key],"Journal actual candidate bijection");
  ok(flat(v.certificate)&&safe(g.x8,g.before_o7,v.reply),"Positive actual flat");
  const origin=v.origin;ok(u.object(origin),"Origin");
  if(origin.kind==="native"){
   ok(num(origin.attempt,0,starts.length-1),"Native original start");
   const s=starts[origin.attempt];equal([s.key,s.reply,s.profile],[v.key,v.reply,origin.profile],"Start-positive link");nativePositive++;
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
 equal(missing,{format:"MAIN60-FANOUT-H8-REPAIR-MISSING-V1",candidate_only:true,complete_source:false,bindings:6-newBindings,tasks:left},"Exact remaining aliases");
 requireFields(report,{format:"MAIN60-FANOUT-H8-REPAIR-REPORT-V1",inputs,lease_sha256:leaseHash,candidate_only:true,complete_source:false,
  original_known_bindings:14202,prior_payloads_unchanged:true,retained_finite_H8_children:0,selected_old_siblings:660,
  fresh_seed_scope:"six partial parents only",complete_indices:allComplete,new_complete_indices:newlyComplete,new_complete_parents:newlyComplete.length,
  known_H8_bindings:14202+newBindings,unknown_H8_bindings:6-newBindings,unknown_actual_boards:left.length,max_new_child_remaining:0,
  no_H9_expansion:true,seed_fully_rechecked:true,runtime_restored:true,independent_cold_subset_required:true,whole_main60_complete:false},"Search report");
 ok(num(report.profile,0,2)&&Number.isFinite(report.seconds)&&report.seconds>=0,"Report profile/time");
 equal(report.parameters,spec.profiles[report.profile],"Report parameters");
 equal(report.journal_records,{attempts:starts.length,positive:positives.length,results:results.length},"Journal cardinalities");
 equal(report.queries_by_profile,counts,"Persistent profile counts");
 for(const n of ["attempts","positive","results"])equal(report.journal_files[n],meta(n+".jsonl"),"Report exact journal "+n);
 requireFields(report.statistics,{seed_H8_bindings_checked:660,finite_callbacks:0},"Setup actual checks");
 for(const[k,v]of Object.entries(report.statistics))ok(num(v),"Nonnegative integer statistic "+k);
 ok(report.statistics.actual_terminal_checks>=660,"All selected old siblings checked");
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
 ok(Object.keys(proofInputs).length===47,"Exact cold proof closure");
 let cold=null;
 if(F["verified.json"]){
  cold=file("verified.json");
  requireFields(cold,{format:"MAIN60-FANOUT-H8-REPAIR-COLD-SUBSET-V1",complete_exact_subset:true,
   selected_parent_count:6,preserved_seed_parent_count:128,seed_complete_indices:oldComplete,candidate_complete_indices:allComplete,
   complete_indices:newlyComplete,unknown_indices:unknownRoots,root_count:newlyComplete.length,new_completed_roots:newlyComplete.length,
   new_actual_H8_boards:Object.keys(added).length,new_H8_bindings:newBindings,unknown_H8_bindings:6-newBindings,
   original_known_bindings_retained:14202,selected_old_siblings:660,original_finite_H8_children_retained:0,no_new_H9_expansion:true,
   old_122_receipt_expanded:false,cold_scope:"newly completed original partial parents only",base_x:BASE,before_o6:BEFORE,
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
  requireFields(d,{format:"MAIN60-FANOUT-H8-REPAIR-DRIVER-V1",candidate_only:true,complete_source:false,profiles:[0,1,2],
   all_managed_children_stopped_before_export:true},"Stopped driver");
  ok(Number.isFinite(d.seconds)&&d.seconds>=0&&d.seconds<=5500,"Driver bound");
  if(observed.conclusion==="success")ok(d.failed===false,"Successful source driver");
  ok(Array.isArray(d.phases)&&d.phases.length>=1&&d.phases[0].name==="preflight","Phase order");
  let lastProfile=-1,sawCold=false;
  for(const phase of d.phases){
   ok(num(phase.returncode,0,255)&&phase.returncode===0,"Phase success");
   equal(phase.log,meta(phase.name+".log"),"Original phase log bytes");
   const limit=phase.name==="preflight"?600:phase.name==="cold"?1800:900;
   ok(Number.isFinite(phase.limit_seconds)&&phase.limit_seconds>0&&phase.limit_seconds<=limit,"Phase cap");
   if(phase.name==="cold"){ok(!sawCold,"Unique cold phase");sawCold=true;}
   else if(phase.name!=="preflight"){ok(/^repair[0-2]$/.test(phase.name)&&!sawCold,"Repair phase");const n=Number(phase.name.slice(6));ok(n===lastProfile+1,"Sequential profile");lastProfile=n;}
   const argv=phase.argv;ok(Array.isArray(argv)&&argv.length>=8&&argv[1]==="-B"&&argv[2]==="-u","File mode CLI");
   const script=phase.name==="preflight"?"preflight.py":phase.name==="cold"?"verify.py":"repair.py";
   ok(argv[3].endsWith("/"+PREFIX+"/"+script)&&argv[4]==="--authority-sha256"&&argv[5]===REFS.authority.sha256&&argv[6]==="--output"&&argv[7].endsWith("/"+out),"Exact phase source/authority/output");
   if(script==="repair.py")equal(argv.slice(8),["--profile",String(lastProfile)],"Exact profile CLI");else equal(argv.slice(8),[],"No extra CLI");
  }
  if(cold){equal(d.fresh_cold_indices,newlyComplete,"Driver cold subset");ok(d.independent_cold_completed===true&&sawCold,"Driver completed cold");}
 }
 if(F["termination_preflight.json"])equal(file("termination_preflight.json"),{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"Termination regression");
 return{...evidence,status:"PASS",authenticated_current_inputs:37,cold_proof_inputs:cold?47:0,
  preserved_seed_parents:128,preserved_old_bindings:14202,old_complete_parents:122,old_receipt_scope_unchanged:true,
  selected_partial_parents:ROOTS,independent_H8_geometry:{bindings:14208,distinct_boards:13529,all_quiet:true},
  new_actual_boards:Object.keys(added).length,new_child_bindings:newBindings,new_complete_indices:newlyComplete,
  unknown_child_bindings:6-newBindings,unknown_actual_boards:left.length,candidate_all_128_complete:catalog.complete_candidate,
  native_starts:starts.length,native_positive_originals:nativePositive,propagation_positive_originals:propagationPositive,
  completed_native_results:results.length,pending_native_starts:starts.length-results.length,journals,
  newly_completed_subset_cold_verified:!!cold,actual_cold_callbacks:cold?callbacks:0,terminal_signature_sha256:cold?signature:null,
  pure_fullplays:cold?cold.pure_continuation_fixtures:[],candidate:meta("candidate.json"),cold_receipt:cold?meta("verified.json"):null,
  original_payload_retention_checked:true,all_new_aliases_installed_atomically:true,
  proof_claim:cold?"Only the newly completed subset is backed by the fresh cold receipt; no full main60 or new opening claim.":"Candidate structure only: no fresh cold receipt is present; no subset, full main60 or new opening completion claim."};
}
