function checkFiniteRecovery(bundle,options,codec,parser){
 const plain=f=>f.encoding==="utf-8"?f.content:parser.decodeUtf8(f.content?parser.base64Bytes(f.content):new Uint8Array(0));
 const read=n=>JSON.parse(plain(bundle.value.files[n]));
 const normal=v=>v&&typeof v==="object"?Array.isArray(v)?v.map(normal):Object.fromEntries(Object.entries(v).sort(([a],[b])=>a.localeCompare(b)).map(([k,x])=>[k,normal(x)])):v;
 const equal=(a,b)=>JSON.stringify(normal(a))===JSON.stringify(normal(b));
 const pin=p=>({bytes:p.bytes,sha256:p.sha256});
 const lines=[];
 for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){
  if([a,b,c].find(v=>v!==0)!==1)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)if([x+4*a,y+4*b,z+4*c].every(v=>v>=0&&v<5))lines.push(Array.from({length:5},(_,t)=>25*(x+t*a)+5*(y+t*b)+z+t*c));
 }
 if(lines.length!==109)throw Error("Independent geometry");
 const legal=(x,o)=>{const used=new Set([...x,...o]);return Array.from({length:125},(_,i)=>i).filter(i=>!used.has(i));};
 function holes(x,o){const xs=new Set(x),os=new Set(o),hs=new Set();for(const l of lines){if(l.some(i=>os.has(i)))continue;const missing=l.filter(i=>!xs.has(i));if(!missing.length)throw Error("Actual X win");if(missing.length===1)hs.add(missing[0]);}return [...hs].sort((a,b)=>a-b);}
 function flat(c){return Array.isArray(c)&&c.length===2&&[0,1,2].includes(c[0])&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(i=>Number.isInteger(i)&&i>=0&&i<2**25);}
 function choose(n,k){if(n<k)return 0;let result=1;for(let i=1;i<=k;i++)result=result*(n-i+1)/i;return result;}
 const is24=options.kind==="main24",cn=is24?"materialized/candidate.json":"candidate.json",candidate=read(cn),report=read(is24?"materialized/report.json":"report.json");
 const vars=legal(candidate.base_x,candidate.before_o6),complete=[],entries=new Map();let leaves=0,missing=0;
 for(const [key,e]of Object.entries(candidate.entries)){
  const index=Number(key),node=e.node,parts=node.x.filter(x=>!candidate.base_x.includes(x)).map(x=>vars.indexOf(x));
  if(parts.length!==4||parts.some(x=>x<0)||parts.reduce((s,v,i)=>s+choose(v,i+1),0)!==index)throw Error("Parent colex");
  if(node.x.length!==7||!equal(node.o,[...candidate.before_o6,e.reply].sort((a,b)=>a-b)))throw Error("Parent frame");
  if(is24&&!equal(holes(node.x,candidate.before_o6),[e.reply]))throw Error("Parent forced reply");
  const present=Object.keys(node.book).map(Number),unknown=node.unknown,moves=legal(node.x,node.o);
  if(moves.length!==111||new Set([...present,...unknown]).size!==111||!equal([...present,...unknown].sort((a,b)=>a-b),moves))throw Error("Child partition");
  if(unknown.length===0)complete.push(index);
  leaves+=present.length;missing+=unknown.length;entries.set(index,e);
  for(const xp of present){
   const[q,c]=node.book[xp],xx=[...node.x,xp].sort((a,b)=>a-b),hs=holes(xx,node.o);
   if(!legal(xx,node.o).includes(q)||hs.length>1||(hs.length&&hs[0]!==q))throw Error("Actual child reply");
   if(Array.isArray(c)&&!flat(c))throw Error("Certificate shape");
  }
 }
 complete.sort((a,b)=>a-b);
 if(leaves!==(is24?report.actual_H8_bindings:report.actual_H8_leaves)||missing!==report.unknown_H8_bindings||complete.length!==report.complete_roots)throw Error("Report count");
 let previous="0".repeat(64),records=0,bound=0;const groups=new Set(),journal=plain(bundle.value.files[is24?"materialized/positive.jsonl":"positive.jsonl"]);
 if(!journal.endsWith("\n"))throw Error("Torn positive journal");
 for(const line of journal.trimEnd().split("\n")){
  const item=JSON.parse(line),key=is24?item.group_key:item.actual_key;
  if(item.sequence!==records||item.previous_sha256!==previous||item.lease_sha256!==report.lease_sha256||!item.public_checked||!item.candidate_only)throw Error("Journal chain/admission");
  if(key!==item.x8.join(",")+"|"+item.before_o7.join(",")||groups.has(key))throw Error("Actual group");groups.add(key);
  for(const[index,xp]of item.bindings){
   const e=entries.get(index);
   if(!e||!equal([...e.node.x,xp].sort((a,b)=>a-b),item.x8)||!equal(e.node.o,item.before_o7)||!equal(e.node.book[xp],[item.reply,is24?item.child:item.certificate]))throw Error("Journal/candidate binding");
   bound++;
  }
  previous=codec.sha256Bytes(codec.utf8Bytes(line+"\n"));records++;
 }
 if(records!==(is24?report.journal_installed_records:report.installed_positive_records))throw Error("Journal count");
 let result={roots:entries.size,actual_H8_bindings:leaves,unknown_H8_bindings:missing,complete_candidate_roots:complete.length,journal_records:records,journal_bound_children:bound,actual_partitions_and_full_journal_chains_checked:true};
 if(!is24){
  let kept=0;
  for(const[index,e]of Object.entries(options.seed.entries)){
   if(entries.get(Number(index)).reply!==e.reply)throw Error("Changed seed root reply");
   for(const[xp,c]of Object.entries(e.node.book)){if(!equal(entries.get(Number(index)).node.book[xp],c))throw Error("Changed old leaf");kept++;}
  }
  if(kept!==685||leaves!==1105||missing!==5)throw Error("Fork final partition");
  return {...result,old_leaves_unchanged:kept,new_bindings:leaves-kept,independent_cold_gate_pending:true,whole_source_complete:false};
 }
 const targets=read("targets.json"),zeros=read("all_zero_fours.json"),known=new Set(zeros.known64_zero_intersection),eligible=zeros.targets.filter(t=>!known.has(t.index));
 if(zeros.targets.length!==2867||known.size!==64||targets.batch!==options.batch||!equal(targets.targets,eligible.filter((_,i)=>i%23===targets.batch))||!equal(candidate.target_indices,targets.targets.map(t=>t.index)))throw Error("Exact disjoint batch selection");
 const receipt=read("materialized/verified.json");
 if(!equal(complete,receipt.complete_indices)||receipt.root_count!==complete.length||receipt.whole_main24_complete!==false||receipt.complete_exact_subset!==true)throw Error("Cold scope");
 const terminalStrings=[];let callbacks=0,terminals=0,finite=0,forced=0;
 function walk(node,x,o,budget){
  if(flat(node)){terminalStrings.push(JSON.stringify([x,o,node])+"\n");terminals++;return 0;}
  if(budget<=0||!equal(node.x,x)||!equal(node.o,o)||node.unknown.length)throw Error("Cold node");
  const moves=legal(x,o);if(!equal(Object.keys(node.book).map(Number).sort((a,b)=>a-b),moves))throw Error("Cold exhaustive moves");
  finite++;let depth=1;
  for(const xp of moves){
   const[q,c]=node.book[xp],xx=[...x,xp].sort((a,b)=>a-b),oo=[...o,q].sort((a,b)=>a-b),hs=holes(xx,o);
   if(!legal(xx,o).includes(q)||hs.length>1||(hs.length&&hs[0]!==q))throw Error("Cold actual reply");
   forced+=hs.length?1:0;callbacks++;depth=Math.max(depth,1+walk(c,xx,oo,budget-1));
  }return depth;
 }
 for(const i of complete){const n=entries.get(i).node;if(walk(n,n.x,n.o,2)!==receipt.remaining_by_root[i])throw Error("Remaining depth");}
 const digest=codec.sha256Bytes(codec.utf8Bytes(terminalStrings.join("")));
 if(digest!==receipt.terminal_signature_sha256||callbacks!==receipt.actual_callbacks||terminals!==receipt.actual_terminal_occurrences||finite!==receipt.finite_nodes||forced!==receipt.forced_child_replies)throw Error("Exact cold binding digest");
 const expected=Object.fromEntries(Object.entries(options.spec.files).filter(([n])=>n.endsWith(".py")||n.startsWith("ordinary-5x5x5/")).map(([n,p])=>[n,pin(p)]));
 expected[options.prefix+"authority.json"]=options.authorityPin;
 const mf=read("preparation_manifest.json");
 for(const[n,p]of Object.entries(mf.files))expected[bundle.value.output+"/"+n]=p;
 for(const n of ["preparation_manifest.json",cn])expected[bundle.value.output+"/"+n]=pin(bundle.value.files[n]);
 if(!equal(expected,receipt.proof_inputs))throw Error("Cold proof-input closure");
 return {...result,batch:targets.batch,eligible_roots:eligible.length,old64_intersection:known.size,cold_roots:complete.length,cold_callbacks:callbacks,cold_terminals:terminals,cold_terminal_digest:digest,cold_proof_inputs:Object.keys(expected).length,whole_source_complete:false,eligible};
}
