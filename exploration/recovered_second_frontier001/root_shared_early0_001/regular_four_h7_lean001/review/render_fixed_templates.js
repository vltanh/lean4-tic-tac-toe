function renderAdaptiveH7FixedTemplates(u,seedRaw,module){
"use strict";const ok=u.ok,seed=u.parse(seedRaw),roots=seed.roots,n=roots.length;
ok(n===2||n===4||n===10,"explicit reviewed root dimensions");ok(module==="FiveCube.RegularTwoH7"||module==="FiveCube.RegularFourH7"||module==="FiveCube.AdaptiveTenH7","reviewed template modules");
const mask=a=>a.reduce((m,p)=>m|(1n<<BigInt(p)),0n),hex=n=>"0x"+n.toString(16),proof=names=>names.length?"⟨"+names.concat(["True.intro"]).join(", ")+"⟩":"True.intro";
const header=imports=>imports.map(m=>"import "+m).concat(["","namespace "+module,"","open TicTacToe.LocalFamilies","","set_option maxRecDepth 12000","set_option maxHeartbeats 0",""]);
const finish=lines=>lines.concat(["","end "+module,""]).join("\n"),result={},leaves=[];
for(const root of roots){ok(root.selectors.length===109,"all109 selectors");for(const[p,token,q]of root.selectors)leaves.push([root.H7,p,root.O8,q]);}
let positions=header(["FiveCube.OneEndpointDefense"]);
positions.push("def o6 : Nat := "+hex(mask([4,30,31,33,62,91])),"def reply7 : Fin 125 := 32","def o7 : Nat := TicTacToe.Bitboard.put o6 reply7","def counter_win : Nat := TicTacToe.Bitboard.put o7 (34 : Fin 125)","","theorem counter_wins : HasLine (BitboardDefense.marks counter_win) := by","  apply (CounterDefense.common_iff counter_win).mp","  apply (TicTacToe.Bitboard.hasLine_iff ..).mp","  decide +kernel","");
for(const root of roots)positions.push("def x7_"+root.H7+" : Nat := "+hex(mask(root.X7)));
positions.push("","def admitted : List (Nat × Nat) :=","  ["+roots.map(root=>"("+root.H7+", x7_"+root.H7+")").join(", ")+"]","","theorem scope_size : admitted.length = "+n+" := by decide +kernel","theorem scope_unique : (admitted.map Prod.fst).Nodup := by decide +kernel","theorem positions_unique : (admitted.map Prod.snd).Nodup := by decide +kernel");
result.Positions=finish(positions);
let books=header([module+".Leaves"+(Math.ceil(leaves.length/32)-1)]);
for(const root of roots){const index=root.H7,q8=root.O8,selected=leaves.map((row,i)=>[i,row]).filter(([i,row])=>row[0]===index);ok(selected.length===109,"complete root move book");const moves="["+selected.map(([i,row])=>"("+row[1]+", "+row[3]+")").join(", ")+"]",a="(TicTacToe.Bitboard.put x7_"+index+" (34 : Fin 125))",b="(TicTacToe.Bitboard.put o7 ("+q8+" : Fin 125))";
 books.push("def moves_"+index+" : List (Fin 125 × Fin 125) :=","  "+moves,"","theorem moves_"+index+"_proofs : MoveProofs BitboardDefense.targets","    "+a+" "+b+" moves_"+index+" :=","  "+proof(selected.map(([i])=>"response"+i)),"","theorem complete_book_"+index+" : SixCube.LocalBook HasLine","    (BitboardDefense.marks "+a+") (BitboardDefense.marks "+b+") :=","  BitboardDefense.moves_book "+a+" "+b+" moves_"+index,"    (by decide +kernel) moves_"+index+"_proofs","");
}
result.Books=finish(books);
let text=header([module+".Books"]);
for(const root of roots){const index=root.H7,q=root.O8,a="(TicTacToe.Bitboard.put x7_"+index+" (34 : Fin 125))",b="(TicTacToe.Bitboard.put o7 ("+q+" : Fin 125))",safe="(TicTacToe.Bitboard.put x7_"+index+" ("+q+" : Fin 125))";
 text.push("theorem after_O7_"+index+" (fuel : Nat) :","    ¬XWins fuel true (BitboardDefense.marks x7_"+index+") (BitboardDefense.marks o7) := by","  apply CounterDefense.one_endpoint_nonloss_of_book fuel _ _ (cellOf 34) (cellOf "+q+")","  · exact (CounterDefense.vacant_cell x7_"+index+" o7 (cellOf 34)).mp (by decide +kernel)","  · simpa only [BitboardDefense.marks_put] using","      (CounterDefense.vacant_cell "+a+" o7 (cellOf "+q+")).mp (by decide +kernel)","  · simpa only [counter_win, BitboardDefense.marks_put] using counter_wins","  · simpa only [BitboardDefense.marks_put] using","      (CounterDefense.no_line_of_bitboard_check "+safe+" (by decide +kernel))","  · simpa only [BitboardDefense.marks_put] using complete_book_"+index,"","theorem before_O7_"+index+" (fuel : Nat) :","    ¬XWins fuel false (BitboardDefense.marks x7_"+index+") (BitboardDefense.marks o6) := by","  apply CounterDefense.reply_nonloss fuel _ _ (cellOf 32)","  · exact after_O7_"+index+" 0","  · exact (CounterDefense.vacant_cell x7_"+index+" o6 (cellOf 32)).mp (by decide +kernel)","  · intro n","    simpa only [o7, reply7, BitboardDefense.marks_put] using after_O7_"+index+" n","");
}
for(const[turn,label,before]of[["false","before","o6"],["true","after","o7"]]){
 text.push("theorem family_"+label+"_O7 (fuel : Nat) (entry : Nat × Nat)","    (selected : entry ∈ admitted) :","    ¬XWins fuel "+turn+" (BitboardDefense.marks entry.2) (BitboardDefense.marks "+before+") := by","  simp only [admitted, List.mem_cons, List.not_mem_nil, or_false] at selected","  rcases selected with "+roots.map(()=>"rfl").join(" | "));
 for(const root of roots)text.push("  · exact "+label+"_O7_"+root.H7+" fuel");text.push("");
}
result.Strategy=finish(text);return result;
}