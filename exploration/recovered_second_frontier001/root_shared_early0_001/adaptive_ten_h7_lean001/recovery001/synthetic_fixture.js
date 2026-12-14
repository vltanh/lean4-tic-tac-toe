function makeAdaptiveTenLeanSyntheticFixture(u,refs,staticSources,options){
"use strict";
const P="exploration/recovered_second_frontier001/root_shared_early0_001/adaptive_ten_h7_lean001";
const G="ordinary-5x5x5/FiveCube/AdaptiveTenH7",MOD="FiveCube.AdaptiveTenH7",AUDIT="ordinary-5x5x5/scripts/AuditAdaptiveTenH7.lean",AUX="ordinary-5x5x5/FiveCube/OneEndpointDefense.lean",M=1024*1024;
const a=u.parse(refs.authority),data=u.parse(refs.bindings),A=u.rawMeta(u.bytes(refs.authority)),bind=u.parse(refs.source_binding),OUT=bind.output;
const enc=o=>JSON.stringify(o)+"\n",pin=s=>u.rawMeta(u.bytes(s)),files={};
const head=imports=>imports.map(x=>"import "+x).join("\n")+"\n\nnamespace "+MOD+"\n\nopen TicTacToe.LocalFamilies\n\nset_option maxRecDepth 12000\nset_option maxHeartbeats 0\n";
const end="\nend "+MOD+"\n";
const N=options?.local_proofs===undefined?113:options.local_proofs,L=Math.ceil(N/112);
for(let i=0;i<L;i++){
 let raw=head([i?MOD+".Local"+(i-1):"FiveCube.BitboardDefense"]);
 for(let j=i*112;j<Math.min(N,(i+1)*112);j++)raw+="\ntheorem defense"+j+" : Defense 2 [3] :=\n  split_pair\n";
 files[G+"/Local"+i+".lean"]=raw+end;
}
for(let i=0;i<35;i++){
 let raw=head([i?MOD+".Leaves"+(i-1):MOD+".Local"+(L-1),MOD+".Positions"]);
 for(let j=i*32;j<Math.min(1090,(i+1)*32);j++){
  const b=data[j],n=j<952?27:26;
  raw+="\ndef parts"+j+" : List (Part 125) :=\n  ["+Array(n).fill("⟨[0, 1], [3]⟩").join(",\n   ")+"]\n\n";
  raw+="theorem response"+j+" : SixCube.LocalBook (@Win 125 BitboardDefense.targets)\n"+
   "    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_"+b.index+" (34 : Fin 125)) ("+b.X9+" : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 ("+b.O8+" : Fin 125)) ("+b.reply+" : Fin 125))) :=\n  by exact synthetic_term\n";
 }
 files[G+"/Leaves"+i+".lean"]=raw+end;
}
function deriveAdaptiveTenLeanSources(u,bindingsText){
"use strict";
const B=u.parse(bindingsText),M="FiveCube.AdaptiveTenH7",prefix="ordinary-5x5x5/FiveCube/AdaptiveTenH7/";
const roots=[121692,121998,122168,122828,122987,123272,124277,124662,124988,138156],q8s=[24,24,24,104,24,104,104,24,24,104],h8s=[113771,114016,114176,114806,114959,115234,116209,116584,116902,129513];
const board=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],o6=[4,30,31,33,62,91],o7=o6.concat([32]).sort((a,b)=>a-b);
const vars=board.filter(p=>!base.includes(p)&&!o6.includes(p)),v8=board.filter(p=>!base.includes(p)&&p!==34&&!o7.includes(p));
const eq=(a,b,m)=>u.ok(u.same(a,b),m),sort=a=>a.slice().sort((a,b)=>a-b),union=(a,b)=>sort([...new Set(a.concat(b))]);
const free=(x,o)=>board.filter(p=>!x.includes(p)&&!o.includes(p));
const triple=(index,v)=>{let c=2;while((c+1)*c*(c-1)/6<=index)c++;let left=index-c*(c-1)*(c-2)/6,b=1;while((b+1)*b/2<=left)b++;const a=left-b*(b-1)/2;u.ok(0<=a&&a<b&&b<c&&c<v.length,"Colex address");return[v[a],v[b],v[c]];};
const rank=(cells,v)=>{const [a,b,c]=cells.map(p=>v.indexOf(p)).sort((a,b)=>a-b);u.ok(a>=0&&a<b&&b<c,"Child colex address");return a+b*(b-1)/2+c*(c-1)*(c-2)/6;};
const lines=[];
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz],first=d.find(x=>x!==0);if(first!==1)continue;
 for(let a=0;a<5;a++)for(let b=0;b<5;b++)for(let c=0;c<5;c++){
  const p=[a,b,c];if(!p.every((n,j)=>n+4*d[j]>=0&&n+4*d[j]<5))continue;
  lines.push(Array.from({length:5},(_,k)=>25*(a+k*dx)+5*(b+k*dy)+c+k*dz));
 }
}
eq(lines.length,109,"Independent full line set");
const win=x=>lines.some(line=>line.every(p=>x.includes(p)));
const mask=a=>{let n=0n;for(const p of a)n|=1n<<BigInt(p);return"0x"+n.toString(16);};
u.ok(Array.isArray(B)&&B.length===1090,"Exactly1090 frozen bindings");
const used=new Set();let counterChecks=0,leafChecks=0;
for(let r=0;r<roots.length;r++){
 const index=roots[r],extra=triple(index,vars),x7=union(base,extra),x8=union(x7,[34]),o8=union(o7,[q8s[r]]);
 eq(rank(extra,v8),h8s[r],"Exact H8 index");eq(x7.length,7,"Seven X marks");eq(x8.length,8,"Eight X marks");eq(o8.length,8,"Eight O marks");
 u.ok(!x7.some(p=>o7.includes(p))&&!x8.some(p=>o8.includes(p)),"Disjoint literal boards");
 u.ok(![x7,o6,o7,x8,o8,union(x7,[q8s[r]])].some(win),"Actual root and exceptional safety");
 const p8=free(x7,o7);eq(p8.length,111,"Complete X8 counter domain");
 for(const p of p8){
  const q=p===34?q8s[r]:34,xx=union(x7,[p]),oo=union(o7,[q]);
  u.ok(free(xx,o7).includes(q)&&!win(xx),"Legal O8 after safe X8");
  eq(win(oo),p!==34,"Exact counter terminal timing");counterChecks++;
 }
 const chunk=B.slice(r*109,(r+1)*109),p9=free(x8,o8);
 eq(chunk.map(b=>b.X9),p9,"All109 adaptive X9 values exactly once");
 for(const b of chunk){
  eq(Object.keys(b).sort(),["H8_index","O8","X9","index","reply","token"].sort(),"Binding fields");
  eq(b.index,index,"Root order");eq(b.H8_index,h8s[r],"H8 binding");eq(b.O8,q8s[r],"O8 binding");
  u.ok(Number.isSafeInteger(b.token)&&b.token>=1&&b.token<=142,"Selected support token");
  u.ok(Number.isSafeInteger(b.reply)&&free(union(x8,[b.X9]),o8).includes(b.reply),"Legal O9 reply");
  u.ok(!win(union(x8,[b.X9]))&&!win(union(o8,[b.reply])),"Live pure leaf timing");
  used.add(b.token);leafChecks++;
 }
}
eq(sort([...used]),Array.from({length:142},(_,i)=>i+1),"Every142 support used");
const header=imports=>imports.map(m=>"import "+m).concat(["","namespace "+M,"","open TicTacToe.LocalFamilies","","set_option maxRecDepth 12000","set_option maxHeartbeats 0",""]);
const finish=t=>t.concat(["","end "+M,""]).join("\n");
let p=header(["FiveCube.OneEndpointDefense"]);
p.push("def o6 : Nat := "+mask(o6),"def reply7 : Fin 125 := 32","def o7 : Nat := TicTacToe.Bitboard.put o6 reply7","def counter_win : Nat := TicTacToe.Bitboard.put o7 (34 : Fin 125)","","theorem counter_wins : HasLine (BitboardDefense.marks counter_win) := by","  apply (CounterDefense.common_iff counter_win).mp","  apply (TicTacToe.Bitboard.hasLine_iff ..).mp","  decide +kernel","");
for(const index of roots)p.push("def x7_"+index+" : Nat := "+mask(base.concat(triple(index,vars))));
p.push("","def admitted : List (Nat × Nat) :=","  ["+roots.map(index=>"("+index+", x7_"+index+")").join(", ")+"]","","theorem scope_size : admitted.length = 10 := by decide +kernel","theorem scope_unique : (admitted.map Prod.fst).Nodup := by decide +kernel","theorem positions_unique : (admitted.map Prod.snd).Nodup := by decide +kernel");
let books=header([M+".Leaves34"]);
for(let r=0;r<roots.length;r++){
 const index=roots[r],q8=q8s[r],chunk=B.slice(r*109,(r+1)*109);
 const a="(TicTacToe.Bitboard.put x7_"+index+" (34 : Fin 125))",b="(TicTacToe.Bitboard.put o7 ("+q8+" : Fin 125))";
 const moves="["+chunk.map(v=>"("+v.X9+", "+v.reply+")").join(", ")+"]";
 const proofs="⟨"+chunk.map((_,i)=>"response"+(r*109+i)).concat(["True.intro"]).join(", ")+"⟩";
 books.push("def moves_"+index+" : List (Fin 125 × Fin 125) :=","  "+moves,"",
  "theorem moves_"+index+"_proofs : MoveProofs BitboardDefense.targets","    "+a+" "+b+" moves_"+index+" :=","  "+proofs,"",
  "theorem complete_book_"+index+" : SixCube.LocalBook HasLine","    (BitboardDefense.marks "+a+") (BitboardDefense.marks "+b+") :=",
  "  BitboardDefense.moves_book "+a+" "+b+" moves_"+index,"    (by decide +kernel) moves_"+index+"_proofs","");
}
let s=header([M+".Books"]);
for(let r=0;r<roots.length;r++){
 const index=roots[r],q=q8s[r],a="(TicTacToe.Bitboard.put x7_"+index+" (34 : Fin 125))",b="(TicTacToe.Bitboard.put o7 ("+q+" : Fin 125))",safe="(TicTacToe.Bitboard.put x7_"+index+" ("+q+" : Fin 125))";
 s.push("theorem after_O7_"+index+" (fuel : Nat) :","    ¬XWins fuel true (BitboardDefense.marks x7_"+index+") (BitboardDefense.marks o7) := by","  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf "+q+")","  · exact (CounterDefense.vacant_cell x7_"+index+" o7 (cellOf 34)).mp (by decide +kernel)","  · simpa only [BitboardDefense.marks_put] using","      (CounterDefense.vacant_cell "+a+" o7 (cellOf "+q+")).mp (by decide +kernel)","  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins","  · simpa only [BitboardDefense.marks_put] using","      (CounterDefense.no_line_of_bitboard_check "+safe+" (by decide +kernel))","  · simpa only [BitboardDefense.marks_put] using complete_book_"+index,"","theorem before_O7_"+index+" (fuel : Nat) :","    ¬XWins fuel false (BitboardDefense.marks x7_"+index+") (BitboardDefense.marks o6) := by","  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)","  · exact after_O7_"+index+" 0","  · exact (CounterDefense.vacant_cell x7_"+index+" o6 (cellOf 32)).mp (by decide +kernel)","  · intro n","    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_"+index+" n","");
}
for(const [turn,label,before]of[["false","before","o6"],["true","after","o7"]]){
 s.push("theorem family_"+label+"_O7 (fuel : Nat) (entry : Nat × Nat)","    (selected : entry ∈ admitted) :","    ¬XWins fuel "+turn+" (BitboardDefense.marks entry.2) (BitboardDefense.marks "+before+") := by","  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected","  rcases selected with "+roots.map(()=>"rfl").join(" | "));
 s.push(...roots.map(index=>"  · exact "+label+"_O7_"+index+" fuel"),"");
}
const files={[prefix+"Positions.lean"]:finish(p),[prefix+"Books.lean"]:finish(books),[prefix+"Strategy.lean"]:finish(s)};
return{format:"ADAPTIVE-TEN-H7-LEAN-EXPECTED-SOURCES-V1",bindings:u.rawMeta(u.bytes(bindingsText)),files,metadata:Object.fromEntries(Object.entries(files).map(([name,raw])=>[name,u.rawMeta(u.bytes(raw))])),scope_indices:roots,required_theorems:["TicTacToe.LocalFamilies.with_moves","FiveCube.BitboardDefense.moves_book","FiveCube.CounterDefense.one_endpoint_nonloss_of_book",M+".scope_size",M+".scope_unique",M+".positions_unique",M+".family_after_O7",M+".family_before_O7"],complete_books:10,adaptive_replies_per_book:109,pure_leaf_bindings:leafChecks,counter_timing_checks:counterChecks,after_theorems:10,before_theorems:10,compiled:false};
}
const derived=deriveAdaptiveTenLeanSources(u,refs.bindings);
Object.assign(files,derived.files);files[AUDIT]=staticSources.audit;
const sourcePins=Object.fromEntries(Object.entries(files).map(([k,v])=>[k,pin(v)])),sourceTotal=Object.values(sourcePins).reduce((n,p)=>n+p.bytes,0);
const generation={format:"ADAPTIVE-TEN-H7-LEAN-GENERATION-V1",module:MOD,base_X7:[0,1,60,120],before_O6:[4,30,31,33,62,91],reply_O7:32,forced_X8:34,
 H7_positions:10,pure_leaf_bindings:1090,one_endpoint_counter:true,adaptive_move_books:10,adaptive_replies_per_book:109,counter_timing_checks:1110,frozen_1090_selectors_preserved:true,scope_H7_mask_sha256:a.selected_mask_sha256.H7,scope_H8_mask_sha256:a.selected_mask_sha256.H8,
 indices:derived.scope_indices,candidate_rows:142,used_supports:142,
 local_proofs:N,maximum_local_cells:2,component_uses:29292,crossing_pairs:23842,files:sourcePins,total_bytes:sourceTotal,input_authority:A,
 pynauty_version:"2.8.8.1",proof_checks:"decide +kernel",local_proofs_are_explicit_terms:true,external_defender_truth_is_not_a_Lean_premise:true,
 Lean_build_required:true,concrete_Lean_instance:false,empty_board_claimed:false,seconds:1,peak_rss_kib:1024};
files[G+"/generation.json"]=enc(generation);files[AUX]=staticSources.lemma;
files[OUT+"/toolchain.log"]="Lean (version 4.36.0, x86_64-unknown-linux-gnu, synthetic)\n";
files[OUT+"/generate.log"]="Synthetic generation fixture; no Python or Lean execution.\n";
files[OUT+"/build.log"]="Synthetic build fixture; proof text is intentionally not compiled.\n";
files[OUT+"/axioms.log"]="ADAPTIVE_TEN_AXIOM_AUDIT_OK declarations=777 required=8\n";
const names=["toolchain","generate","build","axioms"],caps=[120,630,3600,900],as=[8*1024*M,768*M,8*1024*M,8*1024*M];
const argv=[["lean","-j1","-s65536","--version"],["/synthetic/python","-B","/synthetic/adaptive-ten-lean-"+bind.source.run_id+"-"+bind.source.run_attempt+"/"+P+"/generate_certificate.py","--authority-sha256",A.sha256],["lake","build",MOD+".Strategy"],["lake","env","lean","-j1","-s65536","scripts/AuditAdaptiveTenH7.lean"]];
const phases=names.map((name,i)=>({name,argv:argv[i],limit_seconds:caps[i],address_space_limit_bytes:as[i],group_rss_watchdog_bytes:4*1024*M,
 log_limit_bytes:2*M,captured_log_complete:true,returncode:0,seconds:1,peak_group_rss_bytes:1024*M,peak_group_virtual_bytes:2*1024*M,thread_environment:{LEAN_NUM_THREADS:"1",LEAN_STACK_SIZE_KB:"65536",LEAN_MAIN_USE_THREAD:"1"},log:pin(files[OUT+"/"+name+".log"])}));
const oleans={};for(const name of [...Object.keys(sourcePins),AUX])if(name!==AUDIT)
 oleans["ordinary-5x5x5/.lake/build/lib/lean/"+name.slice("ordinary-5x5x5/".length).replace(/\.lean$/,".olean")]=pin("synthetic-olean");
const receipt={format:"ADAPTIVE-TEN-H7-LEAN-RUN-V1",scope:a.expected,authority:A,basis:a.basis,module:MOD,concrete_Lean_instance:true,
 complete_exact_H7_domain_nonloss:true,ordinary_opening_complete:false,phases,failed:false,required_theorems:a.required_theorems,
 allowed_axioms:["propext","Classical.choice","Quot.sound"],native_decide_used:false,proof_inputs:a.files,compiled_olean_bytes_are_reproducible_not_exported:true,
 isolated_public_workspace:true,public_foundations:a.foundation_files,auxiliary_source:{[AUX]:pin(staticSources.lemma)},expected_generated:a.expected_generated,
 toolchain_version:files[OUT+"/toolchain.log"].trim(),compiled_oleans:oleans,generation:pin(files[G+"/generation.json"]),generated_file_count:Object.keys(sourcePins).length,
 generated_source_bytes:sourceTotal,local_proofs:N,audit_checked_declarations:777,audit_required_theorems:8,seconds:4,
 all_managed_children_stopped_before_export:true,unreaped_children:[]};
files[OUT+"/run_receipt.json"]=enc(receipt);
return{format:"ADAPTIVE-TEN-LEAN-SYNTHETIC-FIXTURE-V1",synthetic_only:true,Lean_executed:false,files,
 observed:{...bind.source,job_status:"completed",job_conclusion:"success"},source_count:Object.keys(sourcePins).length};
}