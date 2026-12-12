function checkFreshFlatSubset(bundle,options,codec,parser) {
 const isFork=options.kind==="fork003",prefix=options.prefix,output=options.output;
 const plain=f=>f.encoding==="utf-8"?f.content:parser.decodeUtf8(f.content?parser.base64Bytes(f.content):new Uint8Array(0));
 const full=n=>isFork?n:output+n;
 const read=n=>JSON.parse(plain(bundle.value.files[full(n)]));
 const pin=p=>({bytes:p.bytes,sha256:p.sha256});
 const normal=v=>v&&typeof v==="object"?Array.isArray(v)?v.map(normal):Object.fromEntries(Object.entries(v).sort(([a],[b])=>a.localeCompare(b)).map(([k,x])=>[k,normal(x)])):v;
 const eq=(a,b)=>JSON.stringify(normal(a))===JSON.stringify(normal(b));
 const auth=options.authority,all=Object.fromEntries(Object.entries(auth.files).map(([n,p])=>[n,pin(p)]));all[prefix+"authority.json"]=options.authorityPin;
 const source=read(isFork?"candidate.json":"source.json"),receipt=read("verified.json");
 const base=isFork?[0,1,120]:[1,33,93],before=isFork?[4,31,33,60,62,91]:[0,4,31,62,63,124];
 if(!eq(source.base_x,base)||!eq(source.before_o6,before)||source.complete_source!==false||receipt.whole_main60_complete===true||receipt.whole_main33_complete===true||!receipt.complete_exact_subset||!bundle.value.complete_exact_subset)throw Error("Frame/scope");
 const lines=[],board=Array.from({length:125},(_,i)=>i);
 for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){if([a,b,c].find(v=>v)!==1)continue;for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)if([x+4*a,y+4*b,z+4*c].every(v=>v>=0&&v<5))lines.push(Array.from({length:5},(_,t)=>25*(x+t*a)+5*(y+t*b)+z+t*c));}
 if(lines.length!==109)throw Error("Geometry");
 const legal=(x,o)=>board.filter(i=>!x.includes(i)&&!o.includes(i));
 const holes=(x,o)=>{const hs=new Set();for(const l of lines){if(l.some(i=>o.includes(i)))continue;const m=l.filter(i=>!x.includes(i));if(!m.length)throw Error("X win");if(m.length===1)hs.add(m[0]);}return [...hs].sort((a,b)=>a-b);};
 const choose=(n,k)=>{if(n<k)return 0;let c=1;for(let i=1;i<=k;i++)c=c*(n-i+1)/i;return c;};
 const rank=(x,fixed)=>{const vars=legal(fixed,before),extra=x.filter(i=>!fixed.includes(i)).map(i=>vars.indexOf(i)).sort((a,b)=>a-b);if(x.length!==7||fixed.some(i=>!x.includes(i))||extra.some(i=>i<0))throw Error("Rank frame");return extra.reduce((s,n,j)=>s+choose(n,j+1),0);};
 const flat=c=>Array.isArray(c)&&c.length===2&&[0,1,2].includes(c[0])&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(h=>Number.isInteger(h)&&h>=0&&h<2**25);
 const indices=Object.keys(source.entries).map(Number).sort((a,b)=>a-b),expectedRoots=isFork?10:88,expectedLeaves=expectedRoots*111;
 if(indices.length!==expectedRoots||!eq(receipt.root_indices,indices))throw Error("Exact roots");
 const signature=[];let terminals=0,kept=0;const newly=[];
 for(const i of indices){
  const e=source.entries[i],n=e.node;
  if(rank(n.x,base)!==i||!eq(n.o,[...before,e.reply].sort((a,b)=>a-b))||n.unknown.length||!legal(n.x,before).includes(e.reply))throw Error("Actual root");
  const hs=holes(n.x,before);if(isFork?hs.length!==0:!eq(hs,[e.reply]))throw Error("Initial threat");
  const moves=legal(n.x,n.o);if(moves.length!==111||!eq(Object.keys(n.book).map(Number).sort((a,b)=>a-b),moves))throw Error("All children");
  if(!isFork){const old=options.old.entries[i];if(!old||!eq(e,{reply:old.reply,node:old.node}))throw Error("Unchanged reused policy");}
  for(const xp of moves){
   const[q,c]=n.book[xp],xx=[...n.x,xp].sort((a,b)=>a-b),oo=[...n.o,q].sort((a,b)=>a-b);
   if(!flat(c)||!legal(xx,n.o).includes(q)||holes(xx,n.o).length!==0)throw Error("Pure quiet child");
   if(isFork){const old=options.old.entries[i];if(old.reply!==e.reply)throw Error("Seed parent reply");if(String(xp) in old.node.book){if(!eq(old.node.book[xp],n.book[xp]))throw Error("Changed seed leaf");kept++;}else {if(!old.node.unknown.includes(xp))throw Error("Not old missing");newly.push([i,xp]);}}
   signature.push(JSON.stringify(isFork?[[i,xp,q],xx,oo,c]:[i,xp,q,c])+"\n");terminals++;
  }
 }
 const digest=codec.sha256Bytes(codec.utf8Bytes(signature.join("")));
 if(terminals!==expectedLeaves||receipt.actual_terminal_occurrences!==terminals||receipt.terminal_signature_sha256!==digest||receipt.max_reply_remaining!==1||receipt.forced_child_replies_checked!==0||receipt.unknown.length||receipt.runtime_restored_after_normal_and_nested_exception!==true)throw Error("Cold terminal binding");
 const expected=Object.fromEntries(Object.entries(options.dependencies.files).map(([n,p])=>[n,pin(p)]));
 for(const n of ["cold.py","geometry.py","dependencies.json"])expected[prefix+n]=pin(auth.files[prefix+n]);
 const candidateName=isFork?"candidate.json":"source.json";expected[output+candidateName]=pin(bundle.value.files[full(candidateName)]);
 if(isFork)expected[auth.native_seed.candidate]=pin(auth.files[auth.native_seed.candidate]);
 if(Object.keys(expected).length!==(isFork?22:21)||!eq(receipt.proof_inputs,expected)||receipt.loaded_repository_python.some(n=>!expected[n]))throw Error("Cold input closure");
 if(receipt.pure_full_board_plays.length!==(isFork?3:2)||receipt.pure_full_board_plays.some(p=>p.terminal!=="DRAW"||p.calls!==56||p.continued_actual_checks!==55)||!receipt.no_OWIN_shortcut)throw Error("Full plays");
 const result={roots:expectedRoots,terminals,signature:digest,cold_inputs:Object.keys(expected).length,full_board_draw_plays:receipt.pure_full_board_plays.length,whole_source_complete:false};
 if(isFork){
  if(bundle.value.source_head!=="b513b6f7957b99e0095b1811d3c1f7531b073aff"||Number(bundle.value.source_run)!==48994380261||Number(bundle.value.source_attempt)!==1||bundle.value.output!==output.slice(0,-1)||!eq(bundle.value.inputs,all)||!eq(receipt.original_missing_bindings,newly)||kept!==1105||newly.length!==5||receipt.nested_H8_nodes.length)throw Error("Fork seed/run authority");
  const report=read("report.json");if(!eq(report.inputs,all)||report.actual_H8_leaves!==1110||report.unknown_H8_bindings!==0||!report.seed_fully_rechecked||!report.runtime_restored)throw Error("Candidate completion");
  let positives=0,attempts=0;const newSet=new Set(newly.map(x=>JSON.stringify(x))),installed=new Set(),attemptKeys=new Set(),exclusions=read("preflight.json").old_reply_exclusions;
  for(const name of ["positive.jsonl","attempts.jsonl"]){
   const text=plain(bundle.value.files[name]);if(!text.endsWith("\n"))throw Error("Torn journal");let previous="0".repeat(64),sequence=0;
   for(const line of text.trimEnd().split("\n")){
    const r=JSON.parse(line);if(r.sequence!==sequence||r.previous_sha256!==previous||r.lease_sha256!==report.lease_sha256||r.candidate_only!==true||r.actual_key!==r.x8.join(",")+"|"+r.before_o7.join(","))throw Error("Journal chain");
    for(const[i,xp]of r.bindings){const e=source.entries[i];if(!newSet.has(JSON.stringify([i,xp]))||!eq([...e.node.x,xp].sort((a,b)=>a-b),r.x8)||!eq(e.node.o,r.before_o7))throw Error("Actual journal binding");if(name==="positive.jsonl"){if(!r.public_checked||!eq(e.node.book[xp],[r.reply,r.certificate])||installed.has(JSON.stringify([i,xp])))throw Error("Positive installation");installed.add(JSON.stringify([i,xp]));}}
    if(name==="attempts.jsonl"){const k=r.actual_key+"|"+r.reply;if(attemptKeys.has(k)||(exclusions[r.actual_key]||[]).includes(r.reply)||!legal(r.x8,r.before_o7).includes(r.reply))throw Error("Repeated or illegal query");attemptKeys.add(k);}
    previous=codec.sha256Bytes(codec.utf8Bytes(line+"\n"));sequence++;
   }
   if(name==="positive.jsonl")positives=sequence;else attempts=sequence;
  }
  if(positives!==5||installed.size!==5||attempts!==10||report.statistics.new_native_queries!==10||report.statistics.native_positive_queries!==4||report.statistics.reused_actual_boards!==1)throw Error("New search counts");
  return {...result,preserved_seed_leaves:kept,new_bindings:5,positive_journal_records:positives,native_queries:attempts,native_positive_queries:4,fresh_reuse:1,all_old_and_new_actual_boards_bound:true};
 }
 const geometry=read("geometry.json"),targets=geometry.targets,zero=read("all_zero_fours.json"),intersection=read("intersection.json"),prepared=read("prepared.json"),rebuilt=read("reconstruction.json");
 if(!eq(targets.map(t=>t.index),indices))throw Error("Reused geometry domain");
 const origins=[];for(const t of targets){if(!eq(t.x7,source.entries[t.index].node.x)||rank(t.x7,[...base,t.source_fixed_mark])!==t.source_index)throw Error("Old/new rank");origins.push([t.source_fixed_mark,t.source_index,t.index]);}
 if(!eq(source.origins,origins)||!eq(receipt.origins,origins))throw Error("Origin binding");
 const zeroIds=new Set();for(const t of zero.targets){if(rank(t.x7,base)!==t.index||!eq(holes(t.x7,before),[t.reply])||zeroIds.has(t.index))throw Error("Fresh zero geometry");zeroIds.add(t.index);}
 const closed=targets.filter(t=>zeroIds.has(t.index)),direct=targets.filter(t=>!zeroIds.has(t.index));
 if(zeroIds.size!==3342||closed.length!==80||direct.length!==8||!eq(closed,intersection.rekeyed_zero_tasks)||!eq(direct,intersection.rekeyed_already_direct_tasks)||intersection.other_four_zeros!==3262)throw Error("Exact gap intersection");
 if(!eq(prepared.inputs,all)||!eq(prepared.source,pin(bundle.value.files[full("source.json")]))||prepared.game_search_queries!==0||prepared.old_certificate_validity_adopted!==false)throw Error("Preparation");
 const generated={};for(const[n,p]of Object.entries(auth.kernel_members))generated[output+"candidate/"+n.slice(5)]=pin(p);
 generated[output+"candidate/snapshot_stream001.py"]=pin(auth.files[prefix+"snapshot_stream001.py"]);generated[output+"seed.positive.jsonl"]=pin(auth.successful_pool.seed_positive);
 if(!eq(prepared.generated_inputs,generated))throw Error("Generated original/kernel inputs");
 const expectedRebuild={...all,...generated};for(const n of ["prepared.json","source.json","geometry.json"])expectedRebuild[output+n]=pin(bundle.value.files[full(n)]);
 if(!eq(rebuilt.inputs,expectedRebuild)||rebuilt.originals_consumed!==26020||rebuilt.retained_originals!==26008||rebuilt.covered!==7027207||!eq(rebuilt.remaining_by_flag,auth.expected_reconstruction.remaining_by_flag)||rebuilt.saved_selector_input!==false||!rebuilt.runtime_restored||rebuilt.classification_sha256!=="a0ff4d74b225df3c8d2b6a538a066f0fcaa39edddd6a8260eee002c51ed08da1")throw Error("Fresh reconstruction");
 return {...result,all_88_reused_policies_unchanged:true,all_old_new_colex_keys_checked:true,newly_closed_four_gaps:80,already_direct_roots:8,remaining_four_gaps:3262,originals:26020,retained_originals:26008,candidate_coverage:7027207,identical_export_envelopes:bundle.identical_envelopes};
}
