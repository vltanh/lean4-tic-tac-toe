function makeHard24LeanSyntheticFixture(u,refs,auditRaw){
"use strict";
const P="exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean004";
const G="ordinary-5x5x5/FiveCube/Hard131268Early24",MOD="FiveCube.Hard131268Early24",AUDIT="ordinary-5x5x5/scripts/AuditHard131268Early24.lean",M=1024*1024;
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
for(let i=0;i<21;i++){
 let raw=head([i?MOD+".Leaves"+(i-1):MOD+".Local"+(L-1),MOD+".Positions"]);
 for(let j=i*16;j<Math.min(330,(i+1)*16);j++){
  const b=data.bindings[j],n=27+(j<19?1:0);
  raw+="\ndef parts"+j+" : List (Part 125) :=\n  ["+Array(n).fill("⟨[0, 1], [3]⟩").join(",\n   ")+"]\n\n";
  raw+="theorem response"+j+" : SixCube.LocalBook (@Win 125 BitboardDefense.targets)\n"+
   "    (marked (TicTacToe.Bitboard.put base_x"+b.frame+" ("+b.cell+" : Fin 125))) (marked (TicTacToe.Bitboard.put base_o"+b.frame+" ("+b.reply+" : Fin 125))) :=\n  by exact synthetic_term\n";
 }
 files[G+"/Leaves"+i+".lean"]=raw+end;
}
function positions(){
 const header=["import FiveCube.CounterDefenseGeneral","","namespace "+MOD,"","open TicTacToe.LocalFamilies","","set_option maxRecDepth 12000","set_option maxHeartbeats 0",""];
 const mask=a=>"0x"+a.reduce((n,p)=>n+(1n<<BigInt(p)),0n).toString(16);
 const s=[...header,"def x6 : Nat := "+mask([0,1,20,60,100,120]),"def o5 : Nat := "+mask([4,31,33,62,91]),
  "def reply6 : Fin 125 := 24","def o6 : Nat := TicTacToe.Bitboard.put o5 reply6",
  "def counter_x : Nat := TicTacToe.Bitboard.put x6 (90 : Fin 125)","def counter_o : Nat := TicTacToe.Bitboard.put o6 (30 : Fin 125)",
  "def counter_win : Nat := TicTacToe.Bitboard.put (TicTacToe.Bitboard.put counter_o (32 : Fin 125)) (34 : Fin 125)","",
  "def base_x0 : Nat := x6","def base_o0 : Nat := o6",
  "def base_x1 : Nat := TicTacToe.Bitboard.put counter_x (32 : Fin 125)","def base_o1 : Nat := TicTacToe.Bitboard.put counter_o (34 : Fin 125)",
  "def base_x2 : Nat := TicTacToe.Bitboard.put counter_x (34 : Fin 125)","def base_o2 : Nat := TicTacToe.Bitboard.put counter_o (32 : Fin 125)","",
  "theorem counter_wins : HasLine (BitboardDefense.marks counter_win) := by","  apply (CounterDefense.common_iff counter_win).mp",
  "  apply (TicTacToe.Bitboard.hasLine_iff ..).mp","  decide +kernel",""];
 for(const f of [1,2]){
  const moves="["+data.bindings.filter(b=>b.frame===f).map(b=>"("+b.cell+", "+b.reply+")").join(", ")+"]";
  s.push("def moves"+f+" : List (Fin 125 × Fin 125) :=","  "+moves,"",
   "theorem moves_checked"+f+" : checksMoves BitboardDefense.targets base_x"+f+" base_o"+f+" moves"+f+" = true := by","  decide +kernel","");
 }
 const used=new Set([0,1,20,60,100,120,4,24,31,33,62,91]),variables=Array.from({length:125},(_,i)=>i).filter(p=>!used.has(p));
 s.push("set_option synthInstance.maxSize 2048 in","theorem initial_free_cases : ∀ p : Fin 125,","    TicTacToe.Bitboard.vacant x6 o6 p = true →",
  "    "+variables.map(p=>"p = "+p).join(" ∨ ")+" := by","  decide +kernel","","end "+MOD,"");
 return s.join("\n");
}
files[G+"/Positions.lean"]=positions();
let strategy=head([MOD+".Leaves20"]);
for(const f of[1,2])strategy+="\ntheorem complete_book"+f+" : SixCube.LocalBook HasLine\n    (BitboardDefense.marks base_x"+f+") (BitboardDefense.marks base_o"+f+") :=\n  by exact synthetic_term\n";
for(const[name,turn,x,o]of[["counter_nonloss","true","counter_x","counter_o"],["nonloss_after_O6","true","x6","o6"],["nonloss_before_O6","false","x6","o5"]])
 strategy+="\ntheorem "+name+" (fuel : Nat) :\n    ¬XWins fuel "+turn+" (BitboardDefense.marks "+x+") (BitboardDefense.marks "+o+") := by\n  exact synthetic_term\n";
strategy+="\ntheorem initial_safe : ¬HasLine (BitboardDefense.marks x6) := by\n  intro win\n  have later : HasLine (put (BitboardDefense.marks x6) (cellOf 2)) :=\n    CounterDefense.line_mono (fun _ marked => Or.inr marked) win\n  exact direct_reply_2 0 (by simpa only [XWins, BitboardDefense.marks_put] using later)\n";
files[G+"/Strategy.lean"]=strategy+end;files[AUDIT]=auditRaw;
const sourcePins=Object.fromEntries(Object.entries(files).map(([k,v])=>[k,pin(v)])),sourceTotal=Object.values(sourcePins).reduce((n,p)=>n+p.bytes,0);
const generation={format:"HARD131268-EARLY24-LEAN-GENERATION-V1",module:MOD,initial_X6:[0,1,20,60,100,120],before_O5:[4,31,33,62,91],reply_O6:24,
 pure_leaf_bindings:330,direct_H7_bindings:112,virtual_books:2,virtual_book_children:[109,109],candidate_rows:105,used_supports:96,
 local_proofs:N,maximum_local_cells:2,component_uses:8929,crossing_pairs:7279,files:sourcePins,total_bytes:sourceTotal,input_authority:A,
 pynauty_version:"2.8.8.1",proof_checks:"decide +kernel",local_proofs_are_explicit_terms:true,external_defender_truth_is_not_a_Lean_premise:true,
 Lean_build_required:true,concrete_Lean_instance:false,empty_board_claimed:false,seconds:1,peak_rss_kib:1024};
files[G+"/generation.json"]=enc(generation);
files[OUT+"/toolchain.log"]="Lean (version 4.36.0, x86_64-unknown-linux-gnu, synthetic)\n";
files[OUT+"/generate.log"]="Synthetic generation fixture; no Python or Lean execution.\n";
files[OUT+"/build.log"]="Synthetic build fixture; proof text is intentionally not compiled.\n";
files[OUT+"/axioms.log"]="HARD24_AXIOM_AUDIT_OK declarations=777 required=5\n";
const names=["toolchain","generate","build","axioms"],caps=[120,630,3600,900],as=[8*1024*M,768*M,8*1024*M,8*1024*M];
const argv=[["lean","-j1","-s65536","--version"],["/synthetic/python","-B","/synthetic/"+P+"/generate.py","--authority-sha256",A.sha256],["lake","build",MOD+".Strategy"],["lake","env","lean","-j1","-s65536","scripts/AuditHard131268Early24.lean"]];
const phases=names.map((name,i)=>({name,argv:argv[i],limit_seconds:caps[i],address_space_limit_bytes:as[i],group_rss_watchdog_bytes:4*1024*M,
 log_limit_bytes:2*M,captured_log_complete:true,returncode:0,seconds:1,peak_group_rss_bytes:1024*M,peak_group_virtual_bytes:2*1024*M,thread_environment:{LEAN_NUM_THREADS:"1",LEAN_STACK_SIZE_KB:"65536",LEAN_MAIN_USE_THREAD:"1"},log:pin(files[OUT+"/"+name+".log"])}));
const oleans={};for(const name of Object.keys(sourcePins))if(name!==AUDIT)
 oleans["ordinary-5x5x5/.lake/build/lib/lean/"+name.slice("ordinary-5x5x5/".length).replace(/\.lean$/,".olean")]=pin("synthetic-olean");
const receipt={format:"HARD131268-EARLY24-LEAN-RUN-V1",scope:a.expected,authority:A,basis:a.basis,module:MOD,concrete_Lean_instance:true,
 complete_singleton_H6_nonloss:true,ordinary_opening_complete:false,phases,failed:false,required_theorems:a.required_theorems,
 allowed_axioms:["propext","Classical.choice","Quot.sound"],native_decide_used:false,proof_inputs:a.files,compiled_olean_bytes_are_reproducible_not_exported:true,
 toolchain_version:files[OUT+"/toolchain.log"].trim(),compiled_oleans:oleans,generation:pin(files[G+"/generation.json"]),generated_file_count:Object.keys(sourcePins).length,
 generated_source_bytes:sourceTotal,local_proofs:N,audit_checked_declarations:777,audit_required_theorems:5,seconds:4,
 all_managed_children_stopped_before_export:true,unreaped_children:[]};
files[OUT+"/run_receipt.json"]=enc(receipt);
return{format:"HARD24-LEAN-SYNTHETIC-FIXTURE-V1",synthetic_only:true,Lean_executed:false,files,
 observed:{...bind.source,job_status:"completed",job_conclusion:"success"},source_count:Object.keys(sourcePins).length};
}