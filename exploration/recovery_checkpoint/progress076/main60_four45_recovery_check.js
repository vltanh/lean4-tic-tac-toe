function checkFour45Recovery(bundle,donorRaw,authority,dependencies,geometryReference,codec,parser) {
 const prefix="exploration/recovered_second_frontier001/adversarial/main60_fours_reuse001/";
 const output=prefix+"runs/actions-48992652040-1/";
 const names=["all_zero_fours.json","geometry.json","intersection.json","projection.json","reconstruction.json","source.json","verification_performance.json","verified.json"];
 const normal=v=>v&&typeof v==="object"?Array.isArray(v)?v.map(normal):Object.fromEntries(Object.entries(v).sort(([a],[b])=>a.localeCompare(b)).map(([k,x])=>[k,normal(x)])):v;
 const eq=(a,b)=>JSON.stringify(normal(a))===JSON.stringify(normal(b));
 const pin=p=>({bytes:p.bytes,sha256:p.sha256});
 if(!eq(Object.keys(bundle.value.files).sort(),names.map(n=>output+n).sort()))throw Error("Exact output set");
 const read=n=>{const f=bundle.value.files[output+n];return JSON.parse(f.encoding==="utf-8"?f.content:parser.decodeUtf8(parser.base64Bytes(f.content)));};
 const source=read("source.json"),receipt=read("verified.json"),geometry=read("geometry.json"),intersection=read("intersection.json"),zeros=read("all_zero_fours.json"),rebuild=read("reconstruction.json"),projection=read("projection.json"),donor=JSON.parse(donorRaw);
 if(!bundle.value.complete_exact_subset||bundle.value.error!==null||bundle.value.whole_main60_complete||bundle.value.new_opening_claimed||bundle.value.rekeyed_zero_count!==31)throw Error("Exact subset scope");
 for(const[k,v]of Object.entries(geometry))if(k!=="format"&&!eq(geometryReference[k],v))throw Error("Geometry reference");
 const lines=[];
 for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){if([a,b,c].find(v=>v)!==1)continue;for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)if([x+4*a,y+4*b,z+4*c].every(v=>v>=0&&v<5))lines.push(Array.from({length:5},(_,t)=>25*(x+t*a)+5*(y+t*b)+z+t*c));}
 if(lines.length!==109)throw Error("Geometry");
 const base=[0,1,120],before=[4,31,33,60,62,91],board=Array.from({length:125},(_,i)=>i);
 const legal=(x,o)=>board.filter(i=>!x.includes(i)&&!o.includes(i));
 const holes=(x,o)=>{const hs=new Set();for(const l of lines){if(l.some(i=>o.includes(i)))continue;const m=l.filter(i=>!x.includes(i));if(!m.length)throw Error("X win");if(m.length===1)hs.add(m[0]);}return [...hs].sort((a,b)=>a-b);};
 const choose=(n,k)=>{if(n<k)return 0;let c=1;for(let i=1;i<=k;i++)c=c*(n-i+1)/i;return c;};
 function rank(x,fixed){const vars=legal(fixed,before),extra=x.filter(i=>!fixed.includes(i)).map(i=>vars.indexOf(i)).sort((a,b)=>a-b);if(extra.some(i=>i<0))throw Error("Rank domain");return extra.reduce((sum,n,j)=>sum+choose(n,j+1),0);}
 const targets=geometry.targets,indices=targets.map(t=>t.index),allZeros=new Set(zeros.targets.map(t=>t.index));
 if(targets.length!==45||allZeros.size!==3331||!eq(Object.keys(source.entries).map(Number).sort((a,b)=>a-b),indices)||!eq(receipt.root_indices,indices))throw Error("Root domain");
 let terminals=0,forced=0;const signature=[];
 for(const t of targets){
  const e=source.entries[t.index],n=e.node;
  if(!eq(e,donor.entries[t.old_index])||rank(t.x7,base)!==t.index||rank(t.x7,[0,1,30,120])!==t.old_index||!eq(n.x,t.x7)||!eq(holes(n.x,before),[e.reply])||!eq(n.o,[...before,e.reply].sort((a,b)=>a-b))||n.unknown.length)throw Error("Unchanged exact root");
  const moves=legal(n.x,n.o);if(moves.length!==111||!eq(Object.keys(n.book).map(Number).sort((a,b)=>a-b),moves))throw Error("All children");
  for(const xp of moves){const[q,c]=n.book[xp],xx=[...n.x,xp],hs=holes(xx,n.o);if(!legal(xx,n.o).includes(q)||hs.length>1||(hs.length&&hs[0]!==q)||!Array.isArray(c)||c.length!==2||![0,1,2].includes(c[0])||c[1].length!==5||!c[1].every(h=>Number.isInteger(h)&&h>=0&&h<2**25))throw Error("Actual child");forced+=Number(hs.length>0);signature.push(JSON.stringify([t.index,xp,q,c])+"\n");terminals++;}
 }
 if(terminals!==4995||forced!==0||receipt.actual_terminal_occurrences!==terminals||receipt.forced_child_replies_checked!==forced||receipt.terminal_signature_sha256!==codec.sha256Bytes(codec.utf8Bytes(signature.join(""))))throw Error("Cold terminal binding");
 const z=targets.filter(t=>allZeros.has(t.index)),covered=targets.filter(t=>!allZeros.has(t.index));
 if(z.length!==31||covered.length!==14||!eq(z,intersection.rekeyed_zero_tasks)||!eq(covered,intersection.rekeyed_already_direct_tasks)||intersection.other_four_zeros!==3300)throw Error("Exact zero intersection");
 const expected=Object.fromEntries(Object.entries(dependencies.files).map(([n,p])=>[n,pin(p)]));
 for(const n of ["cold.py","geometry.py","dependencies.json"])expected[prefix+n]=pin(authority.files[prefix+n]);
 expected[output+"source.json"]=pin(bundle.value.files[output+"source.json"]);
 if(Object.keys(expected).length!==21||!eq(receipt.proof_inputs,expected)||receipt.loaded_repository_python.some(n=>!expected[n]))throw Error("Cold input closure");
 const authPin={bytes:13509,sha256:"74d4b999acef1f3325ea905205fd49cb9faa4ca27bb6513d7b386a63b3ea4915"};
 const all=Object.fromEntries(Object.entries(authority.files).map(([n,p])=>[n,pin(p)]));all[prefix+"authority.json"]=authPin;
 if(!eq(projection.inputs,all)||!eq(rebuild.inputs,{...all,[output+"source.json"]:pin(bundle.value.files[output+"source.json"])}))throw Error("Research input closure");
 if(rebuild.originals_consumed!==29709||rebuild.retained_originals!==29539||rebuild.covered!==7062174||rebuild.saved_selector_input!==false||!eq(rebuild.remaining_by_flag,authority.expected_reconstruction.remaining_by_flag)||rebuild.runtime_restored!==true)throw Error("Fresh original-only reconstruction");
 if(receipt.pure_full_board_plays.length!==2||receipt.pure_full_board_plays.some(p=>p.terminal!=="DRAW"||p.calls!==56||p.continued_actual_checks!==55)||receipt.runtime_restored_after_normal_and_nested_exception!==true||receipt.old_source_receipt_assumed!==false||receipt.whole_main60_complete!==false)throw Error("Cold completeness");
 return {roots:45,unchanged_donor_policies:45,cold_terminals:terminals,cold_signature:receipt.terminal_signature_sha256,cold_proof_inputs:21,forced_initial_replies:45,forced_child_replies:0,newly_closed_four_gaps:31,already_direct_roots:14,remaining_four_gaps:3300,fresh_candidate_coverage:7062174,retained_originals:29539,complete_draw_continuations:2,identical_export_envelopes:bundle.identical_envelopes,whole_source_complete:false};
}
