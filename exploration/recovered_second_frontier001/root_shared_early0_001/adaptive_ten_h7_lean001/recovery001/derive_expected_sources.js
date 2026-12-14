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
