function checkMain24FanoutRecovery(bundle,options,codec,helpers,u){
 const PREFIX="exploration/recovered_second_frontier001/winning_attack/main24_h8_repair002";
 const AUTH={bytes:90596,sha256:"d019e3ee11206c155ac1386e8b0e260ba517b53b3666218976b58a7756002264"};
 const RUN=49006650322,HEAD="5b03ac0a40b94fb4e6076db4bced7c2a2094015d",JOBS={"0":150735718439,"1":150735718721,"2":150735718694,"3":150735718774,"4":150735718744,"5":150735718664,"6":150735718639,"7":150735718630,"8":150735718607,"9":150735718633,"10":150735718610,"11":150735718638,"12":150735718628,"13":150735718683,"14":150735719828,"15":150735719885,"16":150735719934,"17":150735719921,"18":150735719933,"20":150735719969,"21":150735720001,"22":150735719932};
 const batch=options.batch;
 u.ok(options.run===RUN&&options.head===HEAD&&options.attempt===1,"Requested run/head");
 u.ok(Number.isInteger(batch)&&Object.hasOwn(JOBS,batch),"Batch");
 const job=options.job;
 u.ok(job&&job.id===JOBS[batch]&&job.run_id===RUN&&job.head_sha===HEAD&&job.run_attempt===options.attempt&&job.name==="Batch "+batch&&job.status==="completed","Completed job identity");
 u.checked(u.bytes(options.authorityText),AUTH);
 const authority=u.parse(options.authorityText),row=authority.seeds[String(batch)];
 u.ok(authority.format==="MAIN24-H8-FANOUT-AUTHORITY-V1"&&authority.prefix===PREFIX&&authority.source_head==="6e5e0eda9cad27a3b1ca6cc3d50f9456f3c7ffa0","Authority");
 u.ok(u.same(authority.batches,Array.from({length:23},(_,i)=>i).filter(i=>i!==19))&&row.source_batch===batch,"Batch authority");
 const expected=row.expected,spec={...authority,...row,files:{...authority.files,...row.files}},source={};
 u.ok(Object.keys(authority.files).length===32&&Object.keys(row.files).length===6&&Object.keys(spec.files).length===38,"Selected input closure");
 u.ok(u.same(Object.keys(options.seedFiles).sort(),["authority","candidate","receipt","recovery","targets","zeros"]),"Six prior files");
 for(const role of Object.keys(options.seedFiles)){
  const path=row.seed_files[role];u.ok(Object.hasOwn(row.files,path),"Prior file role");
  u.checked(u.bytes(options.seedFiles[role]),spec.files[path],16*1024*1024);source[role]=u.parse(options.seedFiles[role]);
 }
 u.checked(u.bytes(options.inventoryText),spec.files[spec.assessment],16*1024*1024);
 const inventory=u.parse(options.inventoryText),assessment=inventory.batches[String(batch)];
 u.ok(inventory.format==="MAIN24-H8-FANOUT-SEED-INVENTORY-V1"&&u.same(assessment.expected,expected),"Exact seed inventory");
 options={...options,prefix:PREFIX,authorityPin:AUTH,spec,assessment,seedText:options.seedFiles.candidate};
 u.ok(bundle.authenticated_bundle===true&&bundle.header.format==="MAIN24-H8-FANOUT-LOG-ENVELOPE-V1","Authenticated envelope");

 const ok=(x,m)=>{if(!x)throw Error(m)};
 const norm=v=>v&&typeof v==="object"?(Array.isArray(v)?v.map(norm):Object.fromEntries(Object.entries(v).sort(([a],[b])=>a<b?-1:a>b?1:0).map(([k,x])=>[k,norm(x)]))):v;
 const eq=(a,b)=>JSON.stringify(norm(a))===JSON.stringify(norm(b)),enc=v=>JSON.stringify(norm(v))+"\n";
 const pin=p=>({bytes:p.bytes,sha256:p.sha256}),value=bundle.value,files=value.files;
 const plain=f=>f.encoding==="utf-8"?f.content:helpers.decodeUtf8(f.content?helpers.base64Bytes(f.content):new Uint8Array(0));
 const read=n=>{ok(files[n],"Missing "+n);return u.parse(plain(files[n]));};
 ok(value.format==="MAIN24-H8-FANOUT-EXPORT-V1"&&value.source_run===String(options.run)&&value.source_attempt===String(options.attempt)&&value.source_head===options.head,"Run identity");
 const output=options.prefix+"/runs/actions-"+options.run+"-"+options.attempt+"-batch"+batch;
 ok(value.output===output&&value.seed_batch===batch&&value.candidate_only===true&&value.complete_source===false&&value.whole_main24_complete===false,"Export scope");
 const fixed=Object.fromEntries(Object.entries(options.spec.files).map(([n,p])=>[n,pin(p)]));
 fixed[options.prefix+"/authority.json"]=pin(options.authorityPin);
 ok(value.all_partial_policies_and_full_journals_included===true&&eq(value.inputs,fixed)&&eq(value.authority,pin(options.authorityPin)),"Authority closure");
 for(const[n,f]of Object.entries(files)){
  ok(n&&!n.includes("/")&&!n.includes("\\")&&n!=="."&&n!=="..","Member path");
  helpers.checkedBytes(f.encoding==="utf-8"?codec.utf8Bytes(f.content):f.content?helpers.base64Bytes(f.content):new Uint8Array(0),f,codec);
 }
 if(!files["candidate.json"]){ok(!files["verified.json"]&&!value.cold_checked_indices.length&&value.candidate_subset_complete===false,"Receipt without candidate");ok(!options.requireCold,"Cold receipt absent");if(files["seed.json"])ok(plain(files["seed.json"])===options.seedText,"Original seed bytes");return{format:"MAIN24-H8-FANOUT-RECOVERY-CHECK-V1",run:options.run,attempt:options.attempt,head:options.head,batch,job_id:job.id,output,authenticated_partial_export:true,coherent_candidate:false,cold:false,source_log:bundle.original_log,whole_main24_complete:false,unvalidated_outputs_preserved:true};}
 ok(plain(files["seed.json"])===options.seedText,"Original seed bytes");
 const seed=u.parse(options.seedText),candidate=read("candidate.json"),report=read("report.json");
 const lines=[];for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){
  if([a,b,c].find(v=>v!==0)!==1)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)if([x+4*a,y+4*b,z+4*c].every(v=>v>=0&&v<5))
   lines.push(Array.from({length:5},(_,k)=>25*(x+k*a)+5*(y+k*b)+z+k*c));
 }ok(lines.length===109,"109 lines");
 const sort=a=>[...a].sort((x,y)=>x-y);
 const cells=(a,n)=>{ok(Array.isArray(a)&&eq(a,sort(a))&&new Set(a).size===a.length&&a.every(v=>Number.isInteger(v)&&v>=0&&v<125)&&(n===undefined||a.length===n),"Cells");return a;};
 const legal=(x,o)=>Array.from({length:125},(_,p)=>p).filter(p=>!x.includes(p)&&!o.includes(p));
 const holes=(x,o)=>{const hs=new Set();for(const l of lines){if(l.some(p=>o.includes(p)))continue;const left=l.filter(p=>!x.includes(p));ok(left.length,"X win");if(left.length===1)hs.add(left[0]);}return sort(hs);};
 const flat=c=>Array.isArray(c)&&c.length===2&&Number.isInteger(c[0])&&[0,1,2].includes(c[0])&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(v=>Number.isInteger(v)&&v>=0&&v<2**25);
 const reply=(x,o,q)=>{const hs=holes(x,o);ok(Number.isInteger(q)&&legal(x,o).includes(q)&&hs.length<=1&&(!hs.length||hs[0]===q),"Actual forced/legal reply");return hs.length;};
 const comb=(n,k)=>{if(n<k)return 0;let v=1;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;return v;};
 const base=[1,91,93],before=[0,24,31,33,62,124],vars=legal(base,before),complete=[],oldComplete=[],partial=[],groups=new Map(),added=new Map();
 let retained=0,nested=0,known=0,missing=0,oldTerminals=0,oldCallbacks=0,maxChild=0;const oldDepths={};
 ok(seed.format==="MAIN24-FOUR-FINITE-CANDIDATES-V1"&&eq(seed.base_x,base)&&eq(seed.before_o6,before),"Frame");
 ok(eq(Object.keys(seed).sort(),Object.keys(candidate).sort()),"Metadata keys");
 for(const k of Object.keys(seed))if(!["entries","complete_candidate"].includes(k))ok(eq(seed[k],candidate[k]),"Changed metadata");
 ok(eq(Object.keys(seed.entries).sort(),Object.keys(candidate.entries).sort())&&seed.target_indices.length===expected.parents,"Exact parent count");
 function shape(c,x,o,budget=Math.floor((125-x.length-o.length)/2)){
  cells(x);cells(o);ok(x.length===o.length&&x.every(p=>!o.includes(p)),"Actual sets");holes(x,o);
  if(flat(c)){oldTerminals++;return 0;}
  ok(budget>0&&c&&eq(Object.keys(c).sort(),["book","o","unknown","x"])&&eq(c.x,x)&&eq(c.o,o)&&eq(c.unknown,[]),"Finite shape");
  const moves=legal(x,o);ok(eq(sort(Object.keys(c.book).map(Number)),moves),"All finite children");
  let depth=1;for(const p of moves){const z=c.book[p];ok(Array.isArray(z)&&z.length===2,"Child");const[q,next]=z,xx=sort([...x,p]);reply(xx,o,q);oldCallbacks++;depth=Math.max(depth,1+shape(next,xx,sort([...o,q]),budget-1));}ok(depth<=budget,"Vacancy depth bound");return depth;
 }

 const zeroTasks=source.zeros.targets;
 ok(source.zeros.format==="MAIN24-FOUR-CANDIDATE-ZEROS-V1"&&zeroTasks.length===2867,"Prior zero set");
 ok(eq(zeroTasks.map(t=>t.index),sort(zeroTasks.map(t=>t.index)))&&new Set(zeroTasks.map(t=>t.index)).size===2867,"Sorted zero set");
 for(const t of zeroTasks){
  const xx=cells(t.x7,7),extra=xx.filter(p=>!base.includes(p)).map(p=>vars.indexOf(p));ok(eq(t.before_o6,before),"Zero O6 frame");
  ok(base.every(p=>xx.includes(p))&&extra.length===4&&extra.every(p=>p>=0),"Zero frame");
  ok(extra.reduce((s,v,k)=>s+comb(v,k+1),0)===t.index&&eq(holes(xx,before),[t.reply]),"Zero colex/unique hole");
  ok(xx.filter(p=>[90,92,94].includes(p)).length!==2,"Required zero was delegated");reply(xx,before,t.reply);
 }
 const old64=source.authority.completed64_indices;
 ok(source.authority.format==="MAIN24-OUTSIDE-FOUR-AUTHORITY-V1"&&old64.length===64&&eq(old64,sort(new Set(old64)))&&old64.every(i=>zeroTasks.some(t=>t.index===i)),"Exact old64 zero intersection");
 const eligible=zeroTasks.filter(t=>!old64.includes(t.index));ok(eligible.length===2803,"Eligible domain");
 const selected=eligible.filter((_,i)=>i%23===batch);
 ok(source.targets.batch===batch&&source.targets.batch_count===23&&eq(source.targets.targets,selected)&&selected.length===expected.parents,"Original batch stride");
 ok(eq(seed.target_indices,selected.map(t=>t.index))&&eq(Object.keys(seed.entries).sort(),seed.target_indices.map(String).sort()),"Selected seed indices");
 ok(seed.candidate_only===true&&seed.complete_source===false&&seed.complete_candidate===false,"Seed scope");

 for(const i of seed.target_indices){
  const a=seed.entries[i],b=candidate.entries[i],x=cells(a.node.x,7),o=cells(a.node.o,7),extra=x.filter(p=>!base.includes(p)).map(p=>vars.indexOf(p));
  ok(base.every(p=>x.includes(p))&&extra.length===4&&extra.every(p=>p>=0)&&extra.reduce((s,v,k)=>s+comb(v,k+1),0)===i,"Colex parent");
  ok(eq(holes(x,before),[a.reply])&&eq(o,sort([...before,a.reply]))&&b.reply===a.reply,"O7 retention");
  ok(x.filter(p=>[90,92,94].includes(p)).length!==2,"Required parent was delegated");
  ok(eq(Object.keys(a).sort(),["node","reply"])&&eq(Object.keys(b).sort(),["node","reply"]),"Root keys");
  for(const n of[a.node,b.node]){
   ok(eq(Object.keys(n).sort(),["book","o","unknown","x"])&&eq(n.x,x)&&eq(n.o,o),"Node frame");cells(n.unknown);
   const present=Object.keys(n.book).map(k=>{ok(String(Number(k))===k,"Book key");return Number(k);});
   ok(eq(sort([...present,...n.unknown]),legal(x,o)),"111-child partition");
  }
  if(!a.node.unknown.length)oldComplete.push(i);(b.node.unknown.length?partial:complete).push(i);
  known+=Object.keys(b.node.book).length;missing+=b.node.unknown.length;let oldDepth=1;
  for(const[p,z]of Object.entries(a.node.book)){
   ok(eq(b.node.book[p],z),"Changed old payload");retained++;nested+=!flat(z[1]);
   const xx=sort([...x,+p]);reply(xx,o,z[0]);const d=shape(z[1],xx,sort([...o,z[0]]));maxChild=Math.max(maxChild,d);oldDepth=Math.max(oldDepth,1+d);
  }
  oldDepths[i]=oldDepth;
  for(const p of a.node.unknown){
   const xx=sort([...x,p]),key=xx.join(",")+"|"+o.join(",");
   if(!groups.has(key))groups.set(key,{key,x8:xx,before_o7:o,bindings:[]});
   groups.get(key).bindings.push([i,p]);
   if(Object.hasOwn(b.node.book,String(p))){
    const z=b.node.book[p];ok(Array.isArray(z)&&z.length===2&&flat(z[1]),"Only new flat H8");reply(xx,o,z[0]);
    ok(!added.has(key)||eq(added.get(key),z),"Duplicate actual board");added.set(key,z);
   }
  }
 }
 ok(retained===expected.known_bindings&&nested===expected.finite_H8_children&&oldComplete.length===expected.complete_parents&&groups.size===expected.unknown_boards,"Derived original counts");
 ok(oldTerminals===expected.known_terminal_occurrences&&oldCallbacks===expected.known_finite_callbacks&&maxChild===expected.max_known_child_remaining,"Retained descendant counts");
 ok(eq(oldDepths,assessment.known_remaining_by_root)&&eq(oldComplete,assessment.complete)&&eq(seed.target_indices.filter(i=>!oldComplete.includes(i)),assessment.partial),"Exact old root depths/partitions");
 const resolvedBindings=[...added.keys()].reduce((n,k)=>n+groups.get(k).bindings.length,0);
 ok(known+missing===expected.parents*111&&known===expected.known_bindings+resolvedBindings&&missing===expected.unknown_bindings-resolvedBindings&&candidate.complete_candidate===(missing===0),"Repair binding partition");
 ok(value.candidate_subset_complete===candidate.complete_candidate,"Export completion flag");
 for(const g of groups.values()){
  g.bindings.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);const tails=[];
  for(const l of lines){if(l.some(p=>g.before_o7.includes(p)))continue;const tail=l.filter(p=>!g.x8.includes(p));if(tail.length===2)tails.push(tail);}
  const fork=new Set();for(let a=0;a<tails.length;a++)for(let b=a+1;b<tails.length;b++)for(const p of tails[a])if(tails[b].includes(p))fork.add(p);
  g.tactics={xwin:false,forced_replies:holes(g.x8,g.before_o7),quiet_fork_moves:sort(fork)};
  ok(g.tactics.forced_replies.length<=1&&!g.tactics.quiet_fork_moves.length,"Unknown-board obstruction");
  for(const[i,xp]of g.bindings){const n=candidate.entries[i].node;
   if(added.has(g.key))ok(eq(n.book[xp],added.get(g.key))&&!n.unknown.includes(xp),"Atomic duplicate bindings");
   else ok(!Object.hasOwn(n.book,String(xp))&&n.unknown.includes(xp),"Unresolved duplicate bindings");
  }
 }
 ok(eq([...groups.values()].sort((a,b)=>a.bindings[0][0]-b.bindings[0][0]||a.bindings[0][1]-b.bindings[0][1]),options.assessment.targets),"Exact actual-board groups");
 ok([...groups.values()].reduce((n,g)=>n+g.bindings.length,0)===expected.unknown_bindings,"Missing binding census");
 ok([...groups.values()].filter(g=>!g.tactics.forced_replies.length).length===expected.quiet_unknown&&[...groups.values()].filter(g=>g.tactics.forced_replies.length).length===expected.forced_unknown,"Tactical census");
 const lease=read("inputs.json"),leaseHash=files["inputs.json"].sha256;
 ok(lease.format==="MAIN24-H8-FANOUT-LEASE-V1"&&eq(lease.inputs,fixed)&&eq(lease.profiles,options.spec.profiles)&&eq(lease.limits,options.spec.limits),"Lease");
 ok(lease.no_H9_expansion===true&&lease.source_batch===batch&&lease.original_bindings===expected.known_bindings&&lease.original_missing_boards===expected.unknown_boards&&lease.original_missing_bindings===expected.unknown_bindings&&lease.original_finite_H8_children===expected.finite_H8_children&&lease.original_max_child_remaining===expected.max_known_child_remaining,"Lease scope");
 ok(eq(lease.seed,pin(files["seed.json"]))&&eq(lease.targets,pin(files["targets.json"])),"Lease data");
 const target=read("targets.json");ok(target.format==="MAIN24-H8-FANOUT-TARGETS-V1"&&target.source_batch===batch&&eq(target.targets,[...groups.values()]),"Target file");
 function records(name){
  const text=plain(files[name+".jsonl"]);ok(!text||text.endsWith("\n"),"Torn installed journal");let previous="0".repeat(64);const result=[];
  for(const line of text?text.slice(0,-1).split("\n"):[]){
   const z=u.parse(line);ok(codec.utf8Bytes(line+"\n").length<=65536,"Journal line size");
   ok(z.format==="MAIN24-H8-FANOUT-"+name.toUpperCase()+"-V1"&&z.candidate_only&&z.sequence===result.length&&z.previous_sha256===previous&&z.lease_sha256===leaseHash,"Journal chain");
   previous=codec.sha256Bytes(codec.utf8Bytes(line+"\n"));result.push(z);
  }return result;
 }
 const starts=records("attempts"),positives=records("positive"),results=records("results"),tried=new Set(),replies=new Set(),per=[0,0,0],board=new Map();
 for(const a of starts){
  const g=groups.get(a.key);ok(g&&Number.isInteger(a.profile)&&[0,1,2].includes(a.profile),"Attempt domain");
  for(const k of Object.keys(g))ok(eq(a[k],g[k]),"Attempt actual key");
  reply(g.x8,g.before_o7,a.reply);ok(a.status==="STARTED"&&eq(a.parameters,options.spec.profiles[a.profile]),"Profile");
  const tag=a.key+"|"+a.profile+"|"+a.reply,qtag=a.key+"|"+a.reply,btag=a.key+"|"+a.profile;
  ok(!tried.has(tag),"Repeated START");tried.add(tag);
  if(!g.tactics.forced_replies.length)ok(!replies.has(qtag),"Quiet repeated reply");replies.add(qtag);
  per[a.profile]++;board.set(btag,(board.get(btag)||0)+1);
 }
 ok(per.every(n=>n<=128)&&starts.length<=384&&[...board.values()].every(n=>n<=8),"Persistent query bounds");
 const seen=new Map();
 for(const z of positives){
  const g=groups.get(z.key);ok(g&&added.has(z.key)&&!seen.has(z.key)&&z.public_checked,"Positive target");
  for(const k of Object.keys(g))ok(eq(z[k],g[k]),"Positive actual key");
  const payload=[z.reply,z.certificate];ok(eq(payload,added.get(z.key)),"Positive/candidate");
  if(z.origin.kind==="native"){
   const a=starts[z.origin.attempt];ok(a&&a.key===z.key&&a.reply===z.reply&&a.profile===z.origin.profile,"Query witness");
  }else ok(z.origin.kind==="actual_checked_proposal"&&seen.has(z.origin.from_key)&&eq(seen.get(z.origin.from_key),payload),"Proposal witness");
  seen.set(z.key,payload);
 }
 ok(seen.size===added.size,"Full admission bijection");
 const finished=new Set();
 for(const r of results){
  const a=starts[r.attempt];ok(a&&Number.isInteger(r.attempt)&&!finished.has(r.attempt)&&["POSITIVE","UNKNOWN"].includes(r.status),"Query result");
  finished.add(r.attempt);if(r.status==="POSITIVE")ok(added.has(a.key)&&added.get(a.key)[0]===a.reply,"Positive result");
 }
 ok(report.format==="MAIN24-H8-FANOUT-REPORT-V1"&&eq(report.inputs,fixed)&&report.lease_sha256===leaseHash&&report.source_batch===batch&&report.candidate_only===true&&report.complete_source===false,"Report binding");
 ok(report.prior_payloads_unchanged===true&&report.original_known_bindings===expected.known_bindings&&report.retained_finite_H8_children===expected.finite_H8_children&&report.max_original_child_remaining===expected.max_known_child_remaining&&report.no_H9_expansion===true,"Report retained payloads");
 ok(eq(report.complete_indices,complete)&&report.new_complete_parents===complete.length-expected.complete_parents&&report.known_H8_bindings===known&&report.unknown_H8_bindings===missing&&report.unknown_actual_boards===expected.unknown_boards-added.size,"Report counts");
 ok(eq(report.journal_records,{positive:positives.length,attempts:starts.length,results:results.length}),"Journal counts");
 ok(eq(report.queries_by_profile,Object.fromEntries(per.map((n,i)=>[String(i),n]).filter(([,n])=>n))),"Per-profile starts");
 ok(report.max_new_child_remaining===0&&report.independent_cold_subset_required===true&&report.whole_main24_complete===false,"Repair proof scope");
 for(const n of["positive","attempts","results"])ok(eq(report.journal_files[n],pin(files[n+".jsonl"])),"Journal file pin");
 const remaining=read("missing.json");ok(remaining.format==="MAIN24-H8-FANOUT-MISSING-V1"&&remaining.candidate_only===true&&remaining.complete_source===false&&remaining.bindings===missing,"Missing scope");
 ok(eq(remaining.tasks,[...groups.keys()].sort().filter(k=>!added.has(k)).map(k=>groups.get(k))),"Remaining actual boards");
 const pre=read("preflight.json");ok(pre.format==="MAIN24-H8-FANOUT-PREFLIGHT-V1"&&eq(pre.inputs,fixed)&&pre.runtime_restored===true&&pre.native_queries===0&&pre.source_batch===batch&&eq(pre.expected,expected),"Preflight");
 const result={format:"MAIN24-H8-FANOUT-RECOVERY-CHECK-V1",run:options.run,attempt:options.attempt,head:options.head,batch,job_id:job.id,output,
  roots:expected.parents,retained_payloads:retained,retained_finite_children:nested,retained_terminal_occurrences:oldTerminals,retained_finite_callbacks:oldCallbacks,initial_missing_bindings:expected.unknown_bindings,initial_missing_actual_boards:expected.unknown_boards,new_actual_H8_boards:added.size,resolved_H8_bindings:resolvedBindings,
  complete_roots:complete.length,new_complete_roots:complete.length-expected.complete_parents,partial_roots:partial.length,unknown_H8_bindings:missing,
  native_starts:starts.length,starts_by_profile:per,all_actual_partitions_checked:true,
  full_journal_candidate_bijection:true,old_payloads_unchanged:true,coherent_candidate:true,unknown_actual_H8_boards:expected.unknown_boards-added.size,complete_indices:complete,partial_indices:partial,source_log:bundle.original_log,gzip:bundle.header.gzip,raw_json:bundle.header.json,static_proof_inputs:Object.keys(fixed).length,job_conclusion:job.conclusion,native_or_local_game_replay:false,whole_main24_complete:false};
 if(!files["verified.json"]){ok(!options.requireCold&&!value.cold_checked_indices.length,"Cold receipt absent");return{...result,cold:false};}
 const r=read("verified.json");ok(r.format==="MAIN24-H8-FANOUT-COLD-SUBSET-V1"&&r.complete_exact_subset===true&&r.source_batch===batch&&r.selected_parent_count===expected.parents,"Cold format");
 ok(report.seed_fully_rechecked===true&&report.runtime_restored===true,"Cold requires complete seed check/restoration");
 ok(r.resolved_H8_bindings===resolvedBindings&&r.unknown_actual_H8_boards===expected.unknown_boards-added.size&&r.root_child_bindings===111*complete.length&&r.forced_initial_replies_checked===complete.length,"Cold binding counts");
 ok(eq(r.base_x,base)&&eq(r.before_o6,before),"Cold actual frame");
 ok(eq(r.complete_indices,complete)&&eq(r.unknown_indices,partial)&&eq(r.seed_complete_indices,oldComplete),"Cold subset");
 ok(r.root_count===complete.length&&r.new_completed_roots===complete.length-expected.complete_parents&&r.new_actual_H8_boards===added.size&&r.unknown_H8_bindings===missing,"Cold counts");
 ok(r.original_known_bindings_retained===expected.known_bindings&&r.original_finite_H8_children_retained===expected.finite_H8_children&&r.original_max_child_remaining===expected.max_known_child_remaining&&r.no_new_H9_expansion===true,"Cold retention");
 const terminalStrings=[];let callbacks=0,terminals=0,finite=0,forced=0;
 function walk(node,x,o,budget=Math.floor((125-x.length-o.length)/2)){
  cells(x);cells(o);ok(x.length===o.length&&x.every(p=>!o.includes(p)),"Cold actual sets");holes(x,o);
  if(flat(node)){terminalStrings.push(JSON.stringify([x,o,node])+"\n");terminals++;return 0;}
  ok(budget>0&&eq(node.x,x)&&eq(node.o,o)&&eq(node.unknown,[]),"Cold actual node");
  const moves=legal(x,o);ok(eq(sort(Object.keys(node.book).map(Number)),moves),"Cold exhaustive X children");
  finite++;let depth=1;for(const xp of moves){const[q,next]=node.book[xp],xx=sort([...x,xp]);forced+=reply(xx,o,q);callbacks++;depth=Math.max(depth,1+walk(next,xx,sort([...o,q]),budget-1));}return depth;
 }
 const depths={};for(const i of complete){const n=candidate.entries[i].node;depths[i]=walk(n,n.x,n.o);}
 const digest=codec.sha256Bytes(codec.utf8Bytes(terminalStrings.join("")));
 ok(eq(depths,r.remaining_by_root)&&Math.max(...Object.values(depths))===r.max_reply_remaining,"Remaining depths");
 ok(digest===r.terminal_signature_sha256&&callbacks===r.actual_callbacks&&terminals===r.actual_terminal_occurrences&&finite===r.finite_nodes&&forced===r.forced_child_replies,"Exact terminal digest");
 const proof={...fixed};for(const n of["seed.json","targets.json","preflight.json","inputs.json","candidate.json","positive.jsonl","attempts.jsonl","results.jsonl","report.json","missing.json"])proof[output+"/"+n]=pin(files[n]);
 ok(Object.keys(proof).length===49&&eq(proof,r.proof_inputs),"Exact 49-input cold closure");
 ok(r.loaded_repository_python_inputs_bound===true&&Array.isArray(r.loaded_repository_python)&&eq(r.loaded_repository_python,[...new Set(r.loaded_repository_python)].sort())&&r.loaded_repository_python.every(n=>n.endsWith(".py")&&Object.hasOwn(proof,n))&&r.loaded_repository_python.includes(options.prefix+"/verify.py")&&r.loaded_repository_python.includes(options.prefix+"/geometry.py"),"Loaded Python closure");
 ok(r.fresh_every_actual_terminal===true&&r.all_legal_X_children_checked===true&&r.no_virtual_OWIN_shortcut===true&&r.runtime_restored_after_normal_and_nested_exception===true&&r.journal_candidate_bijection_checked===true,"Cold contract");
 ok(r.queries_started===starts.length&&r.whole_main24_complete===false&&r.new_opening_claimed===false,"Cold scope");
 
 const deepest=complete.reduce((best,i)=>depths[i]>depths[best]||(depths[i]===depths[best]&&i>best)?i:best,complete[0]);
 const deepnode=candidate.entries[deepest].node;
 const firstFinite=Object.keys(deepnode.book).map(Number).sort((a,b)=>a-b).find(xp=>!flat(deepnode.book[xp][1]))??null;
 const fixtureSpecs=[{index:complete[0],reverse:false,first:null},{index:deepest,reverse:true,first:firstFinite}];
 ok(r.pure_continuation_fixtures.length===2,"Two pure fixtures");
 for(let f=0;f<2;f++){
  const actual=r.pure_continuation_fixtures[f],wanted=fixtureSpecs[f];
  for(const k of Object.keys(wanted))ok(eq(actual[k],wanted[k]),"Exact fixture selector");
  let node=candidate.entries[wanted.index].node,x=node.x,o=node.o,step=0,nonflat=0;
  while(!flat(node)){
   const choices=legal(x,o);if(wanted.reverse)choices.reverse();
   const xp=step===0&&wanted.first!==null?wanted.first:choices[0];
   ok(choices.includes(xp),"Fixture legal prefix");const[q,next]=node.book[xp],xx=sort([...x,xp]);reply(xx,o,q);
   x=xx;o=sort([...o,q]);node=next;step++;if(!flat(node))nonflat++;
   ok(step<=55,"Fixture finite bound");
  }
  ok(actual.result==="DRAW"&&actual.steps===56&&actual.continued_checks===55-nonflat,"Fixture full-board report");
  ok(Number.isInteger(actual.continued_after_actual_O_wins)&&actual.continued_after_actual_O_wins>=0&&actual.continued_after_actual_O_wins<=55,"Actual O-win continuation count");
 }

 ok(eq(value.cold_checked_indices,complete),"Export/cold scope");
 return {...result,cold:true,cold_callbacks:callbacks,cold_terminal_occurrences:terminals,cold_terminal_signature_sha256:digest,cold_proof_inputs:Object.keys(proof).length,remaining:r.max_reply_remaining};
}
