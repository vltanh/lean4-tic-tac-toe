function emitAdaptiveTenFixedLean(seed){
"use strict";const M="FiveCube.AdaptiveTenH7",roots=seed.roots,o6=[4,30,31,33,62,91],hex=xs=>"0x"+xs.reduce((m,p)=>m|(1n<<BigInt(p)),0n).toString(16);
const header=imports=>imports.map(x=>"import "+x).concat(["","namespace "+M,"","open TicTacToe.LocalFamilies","","set_option maxRecDepth 12000","set_option maxHeartbeats 0",""]);
const finish=lines=>[...lines,"","end "+M,""].join("\n");
const positions=header(["FiveCube.OneEndpointDefense"]);
positions.push("def o6 : Nat := "+hex(o6),"def reply7 : Fin 125 := 32","def o7 : Nat := TicTacToe.Bitboard.put o6 reply7","def counter_win : Nat := TicTacToe.Bitboard.put o7 (34 : Fin 125)","",
"theorem counter_wins : HasLine (BitboardDefense.marks counter_win) := by","  apply (CounterDefense.common_iff counter_win).mp","  apply (TicTacToe.Bitboard.hasLine_iff ..).mp","  decide +kernel","");
for(const r of roots)positions.push("def x7_"+r.H7+" : Nat := "+hex(r.X7));
positions.push("","def admitted : List (Nat × Nat) :=","  ["+roots.map(r=>"("+r.H7+", x7_"+r.H7+")").join(", ")+"]","",
"theorem scope_size : admitted.length = 10 := by decide +kernel","theorem scope_unique : (admitted.map Prod.fst).Nodup := by decide +kernel","theorem positions_unique : (admitted.map Prod.snd).Nodup := by decide +kernel");
const books=header([M+".Leaves34"]);let ordinal=0;
for(const r of roots){const i=r.H7,q=r.O8,a="(TicTacToe.Bitboard.put x7_"+i+" (34 : Fin 125))",b="(TicTacToe.Bitboard.put o7 ("+q+" : Fin 125))",moves="["+r.selectors.map(z=>"("+z[0]+", "+z[2]+")").join(", ")+"]",proofs=r.selectors.map(()=>"response"+ordinal++);
 books.push("def moves_"+i+" : List (Fin 125 × Fin 125) :=","  "+moves,"","theorem moves_"+i+"_proofs : MoveProofs BitboardDefense.targets","    "+a+" "+b+" moves_"+i+" :=","  ⟨"+[...proofs,"True.intro"].join(", ")+"⟩","",
 "theorem complete_book_"+i+" : SixCube.LocalBook HasLine","    (BitboardDefense.marks "+a+") (BitboardDefense.marks "+b+") :=","  BitboardDefense.moves_book "+a+" "+b+" moves_"+i,"    (by decide +kernel) moves_"+i+"_proofs","");
}
const strategy=header([M+".Books"]);
for(const r of roots){const i=r.H7,q=r.O8,a="(TicTacToe.Bitboard.put x7_"+i+" (34 : Fin 125))",safe="(TicTacToe.Bitboard.put x7_"+i+" ("+q+" : Fin 125))";
 strategy.push("theorem after_O7_"+i+" (fuel : Nat) :","    ¬XWins fuel true (BitboardDefense.marks x7_"+i+") (BitboardDefense.marks o7) := by",
 "  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf "+q+")",
 "  · exact (CounterDefense.vacant_cell x7_"+i+" o7 (cellOf 34)).mp (by decide +kernel)",
 "  · simpa only [BitboardDefense.marks_put] using","      (CounterDefense.vacant_cell "+a+" o7 (cellOf "+q+")).mp (by decide +kernel)",
 "  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins",
 "  · simpa only [BitboardDefense.marks_put] using","      (CounterDefense.no_line_of_bitboard_check "+safe+" (by decide +kernel))",
 "  · simpa only [BitboardDefense.marks_put] using complete_book_"+i,"",
 "theorem before_O7_"+i+" (fuel : Nat) :","    ¬XWins fuel false (BitboardDefense.marks x7_"+i+") (BitboardDefense.marks o6) := by",
 "  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)","  · exact after_O7_"+i+" 0",
 "  · exact (CounterDefense.vacant_cell x7_"+i+" o6 (cellOf 32)).mp (by decide +kernel)","  · intro n",
 "    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_"+i+" n","");
}
for(const[turn,label,before]of [["false","before","o6"],["true","after","o7"]]){
 strategy.push("theorem family_"+label+"_O7 (fuel : Nat) (entry : Nat × Nat)","    (selected : entry ∈ admitted) :","    ¬XWins fuel "+turn+" (BitboardDefense.marks entry.2) (BitboardDefense.marks "+before+") := by",
 "  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected","  rcases selected with "+roots.map(()=>"rfl").join(" | "));
 for(const r of roots)strategy.push("  · exact "+label+"_O7_"+r.H7+" fuel");strategy.push("");
}
if(ordinal!==1090)throw Error("1090 response addresses");
return{"Positions.lean":finish(positions),"Books.lean":finish(books),"Strategy.lean":finish(strategy)};
}