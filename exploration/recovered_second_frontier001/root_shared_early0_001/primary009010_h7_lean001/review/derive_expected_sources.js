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
