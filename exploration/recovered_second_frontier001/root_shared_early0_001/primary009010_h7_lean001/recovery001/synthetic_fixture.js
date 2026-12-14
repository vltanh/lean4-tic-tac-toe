function makePrimary009010LeanSyntheticFixture(u,refs,staticSources){
"use strict";
const P="exploration/recovered_second_frontier001/root_shared_early0_001/primary009010_h7_lean001";
const G="ordinary-5x5x5/FiveCube/Primary009010H7",MOD="FiveCube.Primary009010H7",AUDIT="ordinary-5x5x5/scripts/AuditPrimary009010H7.lean",AUX="ordinary-5x5x5/FiveCube/OneEndpointDefense.lean",M=1024*1024;
const a=u.parse(refs.authority),data=u.parse(refs.bindings),A=u.rawMeta(u.bytes(refs.authority)),bind=u.parse(refs.source_binding),OUT=bind.output;
const enc=o=>JSON.stringify(o)+"\n",pin=s=>u.rawMeta(u.bytes(s)),files={};
const head=imports=>imports.map(x=>"import "+x).join("\n")+"\n\nnamespace "+MOD+"\n\nopen TicTacToe.LocalFamilies\n\nset_option maxRecDepth 12000\nset_option maxHeartbeats 0\n";
const end="\nend "+MOD+"\n";
const N=113,L=Math.ceil(N/112);
for(let i=0;i<L;i++){
 let raw=head([i?MOD+".Local"+(i-1):"FiveCube.BitboardDefense"]);
 for(let j=i*112;j<Math.min(N,(i+1)*112);j++)raw+="\ntheorem defense"+j+" : Defense 2 [3] :=\n  split_pair\n";
 files[G+"/Local"+i+".lean"]=raw+end;
}
for(let i=0;i<1;i++){
 let raw=head([i?MOD+".Leaves"+(i-1):MOD+".Local"+(L-1),MOD+".Positions"]);
 for(let j=i*16;j<Math.min(10,(i+1)*16);j++){
  const b=data[j],n=28;
  raw+="\ndef parts"+j+" : List (Part 125) :=\n  ["+Array(n).fill("⟨[0, 1], [3]⟩").join(",\n   ")+"]\n\n";
  raw+="theorem response"+j+" : SixCube.LocalBook (@Win 125 BitboardDefense.targets)\n"+
   "    (marked (TicTacToe.Bitboard.put x7_"+b.index+" (34 : Fin 125))) (marked (TicTacToe.Bitboard.put o7 ("+b.reply+" : Fin 125))) :=\n  by exact synthetic_term\n";
 }
 files[G+"/Leaves"+i+".lean"]=raw+end;
}
function derivePrimary009010ExpectedSources(u,g,bindingsText){
"use strict";const B=u.parse(bindingsText),M="FiveCube.Primary009010H7",prefix="ordinary-5x5x5/FiveCube/Primary009010H7/";
u.ok(B.length===10,"bindings");const base=[0,1,60,120],o6=[4,30,31,33,62,91],v=g.B.filter(p=>!base.includes(p)&&!o6.includes(p));
function triple(i){let c=2;while((c+1)*c*(c-1)/6<=i)c++;let n=i-c*(c-1)*(c-2)/6,b=1;while((b+1)*b/2<=n)b++;return[v[n-b*(b-1)/2],v[b],v[c]];}
function mask(a){let n=0n;for(const p of a)n|=1n<<BigInt(p);return"0x"+n.toString(16);}
const header=imports=>imports.map(m=>"import "+m).concat(["","namespace "+M,"","open TicTacToe.LocalFamilies","","set_option maxRecDepth 12000","set_option maxHeartbeats 0",""]);
const finish=t=>t.concat(["","end "+M,""]).join("\n");
let p=header(["FiveCube.OneEndpointDefense"]);
p.push("def o6 : Nat := "+mask(o6),"def reply7 : Fin 125 := 32","def o7 : Nat := TicTacToe.Bitboard.put o6 reply7","def counter_win : Nat := TicTacToe.Bitboard.put o7 (34 : Fin 125)","","theorem counter_wins : HasLine (BitboardDefense.marks counter_win) := by","  apply (CounterDefense.common_iff counter_win).mp","  apply (TicTacToe.Bitboard.hasLine_iff ..).mp","  decide +kernel","");
for(const b of B)p.push("def x7_"+b.index+" : Nat := "+mask(base.concat(triple(b.index))));
p.push("","def admitted : List (Nat × Nat) :=","  ["+B.map(b=>"("+b.index+", x7_"+b.index+")").join(", ")+"]","","theorem scope_size : admitted.length = 10 := by decide +kernel","theorem scope_unique : (admitted.map Prod.fst).Nodup := by decide +kernel","theorem positions_unique : (admitted.map Prod.snd).Nodup := by decide +kernel");
let s=header([M+".Leaves0"]);
for(let i=0;i<B.length;i++){
 const {index,q:unused,reply:q}=B[i],a="(TicTacToe.Bitboard.put x7_"+index+" (34 : Fin 125))",b="(TicTacToe.Bitboard.put o7 ("+q+" : Fin 125))",safe="(TicTacToe.Bitboard.put x7_"+index+" ("+q+" : Fin 125))";
 s.push("theorem complete_book_"+index+" : SixCube.LocalBook HasLine","    (BitboardDefense.marks "+a+") (BitboardDefense.marks "+b+") :=","  BitboardDefense.book "+a+" "+b+" response"+i,"","theorem after_O7_"+index+" (fuel : Nat) :","    ¬XWins fuel true (BitboardDefense.marks x7_"+index+") (BitboardDefense.marks o7) := by","  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf "+q+")","  · exact (CounterDefense.vacant_cell x7_"+index+" o7 (cellOf 34)).mp (by decide +kernel)","  · simpa only [BitboardDefense.marks_put] using","      (CounterDefense.vacant_cell "+a+" o7 (cellOf "+q+")).mp (by decide +kernel)","  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins","  · simpa only [BitboardDefense.marks_put] using","      (CounterDefense.no_line_of_bitboard_check "+safe+" (by decide +kernel))","  · simpa only [BitboardDefense.marks_put] using complete_book_"+index,"","theorem before_O7_"+index+" (fuel : Nat) :","    ¬XWins fuel false (BitboardDefense.marks x7_"+index+") (BitboardDefense.marks o6) := by","  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)","  · exact after_O7_"+index+" 0","  · exact (CounterDefense.vacant_cell x7_"+index+" o6 (cellOf 32)).mp (by decide +kernel)","  · intro n","    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_"+index+" n","");
}
for(const [turn,label,before]of[["false","before","o6"],["true","after","o7"]]){
 s.push("theorem family_"+label+"_O7 (fuel : Nat) (entry : Nat × Nat)","    (selected : entry ∈ admitted) :","    ¬XWins fuel "+turn+" (BitboardDefense.marks entry.2) (BitboardDefense.marks "+before+") := by","  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected","  rcases selected with "+B.map(()=>"rfl").join(" | "));
 s.push(...B.map(b=>"  · exact "+label+"_O7_"+b.index+" fuel"),"");
}
const files={[prefix+"Positions.lean"]:finish(p),[prefix+"Strategy.lean"]:finish(s)};
return{format:"PRIMARY009010-H7-LEAN-EXPECTED-SOURCES-V1",bindings:u.rawMeta(u.bytes(bindingsText)),files,metadata:Object.fromEntries(Object.entries(files).map(([name,raw])=>[name,u.rawMeta(u.bytes(raw))])),scope_indices:B.map(b=>b.index),required_theorems:["FiveCube.CounterDefense.one_endpoint_nonloss_of_book",M+".scope_size",M+".scope_unique",M+".positions_unique",M+".family_after_O7",M+".family_before_O7"],complete_books:10,after_theorems:10,before_theorems:10,compiled:false};
}
const derived=derivePrimary009010ExpectedSources(u,{B:Array.from({length:125},(_,i)=>i)},refs.bindings);
Object.assign(files,derived.files);files[AUDIT]=staticSources.audit;
const sourcePins=Object.fromEntries(Object.entries(files).map(([k,v])=>[k,pin(v)])),sourceTotal=Object.values(sourcePins).reduce((n,p)=>n+p.bytes,0);
const generation={format:"PRIMARY009010-H7-LEAN-GENERATION-V1",module:MOD,base_X7:[0,1,60,120],before_O6:[4,30,31,33,62,91],reply_O7:32,forced_X8:34,
 H7_positions:10,pure_leaf_bindings:10,one_endpoint_counter:true,scope_H7_mask_sha256:a.selected_mask_sha256.H7,scope_H8_mask_sha256:a.selected_mask_sha256.H8,
 indices:data.map(b=>b.index),candidate_rows:4,used_supports:4,
 local_proofs:N,maximum_local_cells:2,component_uses:280,crossing_pairs:230,files:sourcePins,total_bytes:sourceTotal,input_authority:A,
 pynauty_version:"2.8.8.1",proof_checks:"decide +kernel",local_proofs_are_explicit_terms:true,external_defender_truth_is_not_a_Lean_premise:true,
 Lean_build_required:true,concrete_Lean_instance:false,empty_board_claimed:false,seconds:1,peak_rss_kib:1024};
files[G+"/generation.json"]=enc(generation);files[AUX]=staticSources.lemma;
files[OUT+"/toolchain.log"]="Lean (version 4.36.0, x86_64-unknown-linux-gnu, synthetic)\n";
files[OUT+"/generate.log"]="Synthetic generation fixture; no Python or Lean execution.\n";
files[OUT+"/build.log"]="Synthetic build fixture; proof text is intentionally not compiled.\n";
files[OUT+"/axioms.log"]="PRIMARY009010_AXIOM_AUDIT_OK declarations=777 required=6\n";
const names=["toolchain","generate","build","axioms"],caps=[120,630,3600,900],as=[8*1024*M,768*M,8*1024*M,8*1024*M];
const argv=[["lean","-j1","-s65536","--version"],["/synthetic/python","-B","/synthetic/primary009010-lean-"+bind.source.run_id+"-"+bind.source.run_attempt+"/"+P+"/generate_certificate.py","--authority-sha256",A.sha256],["lake","build",MOD+".Strategy"],["lake","env","lean","-j1","-s65536","scripts/AuditPrimary009010H7.lean"]];
const phases=names.map((name,i)=>({name,argv:argv[i],limit_seconds:caps[i],address_space_limit_bytes:as[i],group_rss_watchdog_bytes:4*1024*M,
 log_limit_bytes:2*M,captured_log_complete:true,returncode:0,seconds:1,peak_group_rss_bytes:1024*M,peak_group_virtual_bytes:2*1024*M,thread_environment:{LEAN_NUM_THREADS:"1",LEAN_STACK_SIZE_KB:"65536",LEAN_MAIN_USE_THREAD:"1"},log:pin(files[OUT+"/"+name+".log"])}));
const oleans={};for(const name of [...Object.keys(sourcePins),AUX])if(name!==AUDIT)
 oleans["ordinary-5x5x5/.lake/build/lib/lean/"+name.slice("ordinary-5x5x5/".length).replace(/\.lean$/,".olean")]=pin("synthetic-olean");
const receipt={format:"PRIMARY009010-H7-LEAN-RUN-V1",scope:a.expected,authority:A,basis:a.basis,module:MOD,concrete_Lean_instance:true,
 complete_exact_H7_domain_nonloss:true,ordinary_opening_complete:false,phases,failed:false,required_theorems:a.required_theorems,
 allowed_axioms:["propext","Classical.choice","Quot.sound"],native_decide_used:false,proof_inputs:a.files,compiled_olean_bytes_are_reproducible_not_exported:true,
 isolated_public_workspace:true,public_foundations:a.foundation_files,auxiliary_source:{[AUX]:pin(staticSources.lemma)},expected_generated:a.expected_generated,
 toolchain_version:files[OUT+"/toolchain.log"].trim(),compiled_oleans:oleans,generation:pin(files[G+"/generation.json"]),generated_file_count:Object.keys(sourcePins).length,
 generated_source_bytes:sourceTotal,local_proofs:N,audit_checked_declarations:777,audit_required_theorems:6,seconds:4,
 all_managed_children_stopped_before_export:true,unreaped_children:[]};
files[OUT+"/run_receipt.json"]=enc(receipt);
return{format:"PRIMARY009010-LEAN-SYNTHETIC-FIXTURE-V1",synthetic_only:true,Lean_executed:false,files,
 observed:{...bind.source,job_status:"completed",job_conclusion:"success"},source_count:Object.keys(sourcePins).length};
}