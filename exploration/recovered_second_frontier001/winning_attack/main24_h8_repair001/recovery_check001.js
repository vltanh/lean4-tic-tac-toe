function checkBatch19Recovery(bundle,options,codec,helpers){
 const ok=(x,m)=>{if(!x)throw Error(m)};
 const norm=v=>v&&typeof v==="object"?(Array.isArray(v)?v.map(norm):Object.fromEntries(Object.entries(v).sort(([a],[b])=>a<b?-1:a>b?1:0).map(([k,x])=>[k,norm(x)]))):v;
 const eq=(a,b)=>JSON.stringify(norm(a))===JSON.stringify(norm(b)),enc=v=>JSON.stringify(norm(v))+"\n";
 const pin=p=>({bytes:p.bytes,sha256:p.sha256}),value=bundle.value,files=value.files;
 const plain=f=>f.encoding==="utf-8"?f.content:helpers.decodeUtf8(f.content?helpers.base64Bytes(f.content):new Uint8Array(0));
 const read=n=>{ok(files[n],"Missing "+n);return JSON.parse(plain(files[n]));};
 ok(value.format==="MAIN24-BATCH19-H8-EXPORT-V1"&&value.source_run===String(options.run)&&value.source_attempt===String(options.attempt)&&value.source_head===options.head,"Run identity");
 const output=options.prefix+"/runs/actions-"+options.run+"-"+options.attempt;
 ok(value.output===output&&value.seed_batch===19&&value.candidate_only&&value.complete_source===false&&value.whole_main24_complete===false,"Export scope");
 const fixed=Object.fromEntries(Object.entries(options.spec.files).map(([n,p])=>[n,pin(p)]));
 fixed[options.prefix+"/authority.json"]=pin(options.authorityPin);
 ok(eq(value.inputs,fixed)&&eq(value.authority,pin(options.authorityPin)),"Authority closure");
 for(const[n,f]of Object.entries(files)){
  ok(n&&!n.includes("/")&&!n.includes("\\")&&n!=="."&&n!=="..","Member path");
  helpers.checkedBytes(f.encoding==="utf-8"?codec.utf8Bytes(f.content):f.content?helpers.base64Bytes(f.content):new Uint8Array(0),f,codec);
 }
 if(!files["candidate.json"]){ok(!files["verified.json"]&&!value.cold_checked_indices.length,"Receipt without candidate");return{authenticated_partial_export:true,candidate:false,cold:false,whole_main24_complete:false};}
 ok(plain(files["seed.json"])===options.seedText,"Original seed bytes");
 const seed=JSON.parse(options.seedText),candidate=read("candidate.json"),report=read("report.json");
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
 let retained=0,nested=0,known=0,missing=0;
 ok(seed.format==="MAIN24-FOUR-FINITE-CANDIDATES-V1"&&eq(seed.base_x,base)&&eq(seed.before_o6,before),"Frame");
 ok(eq(Object.keys(seed).sort(),Object.keys(candidate).sort()),"Metadata keys");
 for(const k of Object.keys(seed))if(!["entries","complete_candidate"].includes(k))ok(eq(seed[k],candidate[k]),"Changed metadata");
 ok(eq(Object.keys(seed.entries).sort(),Object.keys(candidate.entries).sort())&&seed.target_indices.length===122,"122 parents");
 function shape(c,x,o,budget){
  cells(x);cells(o);ok(x.length===o.length&&x.every(p=>!o.includes(p)),"Actual sets");holes(x,o);
  if(flat(c))return 0;
  ok(budget>0&&c&&eq(Object.keys(c).sort(),["book","o","unknown","x"])&&eq(c.x,x)&&eq(c.o,o)&&eq(c.unknown,[]),"Finite shape");
  const moves=legal(x,o);ok(eq(sort(Object.keys(c.book).map(Number)),moves),"All finite children");
  let depth=1;for(const p of moves){const z=c.book[p];ok(Array.isArray(z)&&z.length===2,"Child");const[q,next]=z,xx=sort([...x,p]);reply(xx,o,q);depth=Math.max(depth,1+shape(next,xx,sort([...o,q]),budget-1));}return depth;
 }
 for(const i of seed.target_indices){
  const a=seed.entries[i],b=candidate.entries[i],x=cells(a.node.x,7),o=cells(a.node.o,7),extra=x.filter(p=>!base.includes(p)).map(p=>vars.indexOf(p));
  ok(base.every(p=>x.includes(p))&&extra.length===4&&extra.every(p=>p>=0)&&extra.reduce((s,v,k)=>s+comb(v,k+1),0)===i,"Colex parent");
  ok(eq(holes(x,before),[a.reply])&&eq(o,sort([...before,a.reply]))&&b.reply===a.reply,"O7 retention");
  ok(eq(Object.keys(a).sort(),["node","reply"])&&eq(Object.keys(b).sort(),["node","reply"]),"Root keys");
  for(const n of[a.node,b.node]){
   ok(eq(Object.keys(n).sort(),["book","o","unknown","x"])&&eq(n.x,x)&&eq(n.o,o),"Node frame");cells(n.unknown);
   const present=Object.keys(n.book).map(k=>{ok(String(Number(k))===k,"Book key");return Number(k);});
   ok(eq(sort([...present,...n.unknown]),legal(x,o)),"111-child partition");
  }
  if(!a.node.unknown.length)oldComplete.push(i);(b.node.unknown.length?partial:complete).push(i);
  known+=Object.keys(b.node.book).length;missing+=b.node.unknown.length;
  for(const[p,z]of Object.entries(a.node.book)){
   ok(eq(b.node.book[p],z),"Changed old payload");retained++;nested+=!flat(z[1]);
   const xx=sort([...x,+p]);reply(xx,o,z[0]);shape(z[1],xx,sort([...o,z[0]]),1);
  }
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
 ok(retained===13449&&nested===1&&oldComplete.length===78&&groups.size===93,"Fixed retained/target counts");
 ok(known+missing===13542&&known===13449+added.size&&missing===93-added.size&&candidate.complete_candidate===(missing===0),"Repair partition");
 for(const g of groups.values()){
  g.bindings.sort((a,b)=>a[0]-b[0]||a[1]-b[1]);const tails=[];
  for(const l of lines){if(l.some(p=>g.before_o7.includes(p)))continue;const tail=l.filter(p=>!g.x8.includes(p));if(tail.length===2)tails.push(tail);}
  const fork=new Set();for(let a=0;a<tails.length;a++)for(let b=a+1;b<tails.length;b++)for(const p of tails[a])if(tails[b].includes(p))fork.add(p);
  g.tactics={xwin:false,forced_replies:holes(g.x8,g.before_o7),quiet_fork_moves:sort(fork)};
 }
 ok(eq([...groups.values()].sort((a,b)=>a.bindings[0][0]-b.bindings[0][0]||a.bindings[0][1]-b.bindings[0][1]),options.assessment.targets),"Exact93 targets");
 const lease=read("inputs.json"),leaseHash=codec.sha256Bytes(codec.utf8Bytes(enc(lease)));
 ok(lease.format==="MAIN24-BATCH19-H8-LEASE-V1"&&eq(lease.inputs,fixed)&&eq(lease.profiles,options.spec.profiles)&&eq(lease.limits,options.spec.limits),"Lease");
 ok(lease.no_H9_expansion&&lease.original_bindings===13449&&lease.original_missing_boards===93&&lease.original_missing_bindings===93,"Lease scope");
 ok(eq(lease.seed,pin(files["seed.json"]))&&eq(lease.targets,pin(files["targets.json"])),"Lease data");
 const target=read("targets.json");ok(target.format==="MAIN24-BATCH19-H8-TARGETS-V1"&&target.source_batch===19&&eq(target.targets,[...groups.values()]),"Target file");
 function records(name){
  const text=plain(files[name+".jsonl"]);ok(!text||text.endsWith("\n"),"Torn installed journal");let previous="0".repeat(64);const result=[];
  for(const line of text.split("\n").filter(Boolean)){
   const z=JSON.parse(line);ok(enc(z)===line+"\n","Journal encoding");
   ok(z.format==="MAIN24-BATCH19-H8-"+name.toUpperCase()+"-V1"&&z.candidate_only&&z.sequence===result.length&&z.previous_sha256===previous&&z.lease_sha256===leaseHash,"Journal chain");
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
 ok(report.format==="MAIN24-BATCH19-H8-REPORT-V1"&&eq(report.inputs,fixed)&&report.lease_sha256===leaseHash,"Report binding");
 ok(report.prior_payloads_unchanged&&report.original_known_bindings===13449&&report.retained_finite_H8_children===1&&report.no_H9_expansion,"Report retained payloads");
 ok(eq(report.complete_indices,complete)&&report.new_complete_parents===complete.length-78&&report.known_H8_bindings===known&&report.unknown_H8_bindings===missing&&report.unknown_actual_boards===missing,"Report counts");
 ok(eq(report.journal_records,{positive:positives.length,attempts:starts.length,results:results.length}),"Journal counts");
 for(const n of["positive","attempts","results"])ok(eq(report.journal_files[n],pin(files[n+".jsonl"])),"Journal file pin");
 const remaining=read("missing.json");ok(remaining.format==="MAIN24-BATCH19-H8-MISSING-V1"&&remaining.bindings===missing,"Missing scope");
 ok(eq(remaining.tasks,[...groups.keys()].sort().filter(k=>!added.has(k)).map(k=>groups.get(k))),"Remaining actual boards");
 const pre=read("preflight.json");ok(pre.format==="MAIN24-BATCH19-H8-PREFLIGHT-V1"&&eq(pre.inputs,fixed)&&pre.runtime_restored&&pre.native_queries===0,"Preflight");
 const result={format:"MAIN24-BATCH19-H8-RECOVERY-CHECK-V1",run:options.run,attempt:options.attempt,head:options.head,
  roots:122,retained_payloads:retained,retained_finite_children:1,initial_missing:93,new_actual_H8_boards:added.size,
  complete_roots:complete.length,new_complete_roots:complete.length-78,partial_roots:partial.length,unknown_H8_bindings:missing,
  native_starts:starts.length,starts_by_profile:per,all_actual_partitions_checked:true,
  full_journal_candidate_bijection:true,old_payloads_unchanged:true,native_or_local_game_replay:false,whole_main24_complete:false};
 if(!files["verified.json"]){ok(!options.requireCold&&!value.cold_checked_indices.length,"Cold receipt absent");return{...result,cold:false};}
 const r=read("verified.json");ok(r.format==="MAIN24-BATCH19-H8-COLD-SUBSET-V1"&&r.complete_exact_subset,"Cold format");
 ok(eq(r.complete_indices,complete)&&eq(r.unknown_indices,partial)&&eq(r.seed_complete_indices,oldComplete),"Cold subset");
 ok(r.root_count===complete.length&&r.new_completed_roots===complete.length-78&&r.new_actual_H8_boards===added.size&&r.unknown_H8_bindings===missing,"Cold counts");
 ok(r.original_known_bindings_retained===13449&&r.original_finite_H8_children_retained===1&&r.no_new_H9_expansion,"Cold retention");
 const terminalStrings=[];let callbacks=0,terminals=0,finite=0,forced=0;
 function walk(node,x,o,budget){
  cells(x);cells(o);ok(x.length===o.length&&x.every(p=>!o.includes(p)),"Cold actual sets");holes(x,o);
  if(flat(node)){terminalStrings.push(JSON.stringify([x,o,node])+"\n");terminals++;return 0;}
  ok(budget>0&&eq(node.x,x)&&eq(node.o,o)&&eq(node.unknown,[]),"Cold actual node");
  const moves=legal(x,o);ok(eq(sort(Object.keys(node.book).map(Number)),moves),"Cold exhaustive X children");
  finite++;let depth=1;for(const xp of moves){const[q,next]=node.book[xp],xx=sort([...x,xp]);forced+=reply(xx,o,q);callbacks++;depth=Math.max(depth,1+walk(next,xx,sort([...o,q]),budget-1));}return depth;
 }
 const depths={};for(const i of complete){const n=candidate.entries[i].node;depths[i]=walk(n,n.x,n.o,2);}
 const digest=codec.sha256Bytes(codec.utf8Bytes(terminalStrings.join("")));
 ok(eq(depths,r.remaining_by_root)&&Math.max(...Object.values(depths))===r.max_reply_remaining,"Remaining depths");
 ok(digest===r.terminal_signature_sha256&&callbacks===r.actual_callbacks&&terminals===r.actual_terminal_occurrences&&finite===r.finite_nodes&&forced===r.forced_child_replies,"Exact terminal digest");
 const proof={...fixed};for(const n of["seed.json","targets.json","preflight.json","inputs.json","candidate.json","positive.jsonl","attempts.jsonl","results.jsonl","report.json","missing.json"])proof[output+"/"+n]=pin(files[n]);
 ok(eq(proof,r.proof_inputs),"Exact cold proof closure");
 ok(r.loaded_repository_python_inputs_bound&&r.loaded_repository_python.every(n=>n.endsWith(".py")&&Object.hasOwn(proof,n)),"Loaded Python closure");
 ok(r.fresh_every_actual_terminal&&r.all_legal_X_children_checked&&r.no_virtual_OWIN_shortcut&&r.runtime_restored_after_normal_and_nested_exception&&r.journal_candidate_bijection_checked,"Cold contract");
 ok(r.queries_started===starts.length&&r.whole_main24_complete===false&&r.new_opening_claimed===false,"Cold scope");
 ok(r.pure_continuation_fixtures.length===2&&r.pure_continuation_fixtures.every(f=>f.result==="DRAW"&&f.steps===56)&&r.pure_continuation_fixtures.some(f=>f.index===3020966&&f.first===90),"Pure finite/full-board fixtures");
 ok(eq(value.cold_checked_indices,complete),"Export/cold scope");
 return {...result,cold:true,cold_callbacks:callbacks,cold_terminal_occurrences:terminals,cold_terminal_signature_sha256:digest,cold_proof_inputs:Object.keys(proof).length,remaining:r.max_reply_remaining};
}
