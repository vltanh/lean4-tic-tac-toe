function checkAdaptiveTenLeanRecovery(t,u,refs,observed){
"use strict";
const M=1024*1024,P="exploration/recovered_second_frontier001/root_shared_early0_001/adaptive_ten_h7_lean001";
const W=".github/workflows/adaptive_ten_h7_lean001.yml",MOD="FiveCube.AdaptiveTenH7";
const G="ordinary-5x5x5/FiveCube/AdaptiveTenH7",AUDIT="ordinary-5x5x5/scripts/AuditAdaptiveTenH7.lean";
const AUX="ordinary-5x5x5/FiveCube/OneEndpointDefense.lean";
const A={"bytes":32597,"sha256":"c812d88e8fbc6429de597407969143ee0bd0da3dd48513c4d98dae2d963b09f3"};
const D={"bytes":80688,"sha256":"48d809d29154342b72ec1b525f1a57a7f67765c45378c2ba7691c05a1f449b06"};
const {ok,same,parse,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m),pin=s=>rawMeta(bytes(s));
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m);
const int=(x,lo,hi,m)=>ok(Number.isSafeInteger(x)&&x>=lo&&x<=hi,m);
const real=(x,lo,hi,m)=>ok(typeof x==="number"&&Number.isFinite(x)&&x>=lo&&x<=hi,m);
const once=(s,part,m)=>ok(s.split(part).length===2,m);
keys(refs,["authority","bindings","source_binding"],"Frozen raw references");
eq(pin(refs.authority),A,"Frozen Lean authority");eq(pin(refs.bindings),D,"Frozen1090 binding values");
const a=parse(refs.authority),data=parse(refs.bindings);
ok(a.format==="ADAPTIVE-TEN-H7-LEAN-AUTHORITY-V1"&&a.prefix===P&&a.module===MOD,"Authority identity");
eq(a.basis,"78e61077415feb6cdcbc80a04d3dcd526d3af6f6","Immutable public basis");
const expectedSources=deriveAdaptiveTenLeanSources(u,refs.bindings);
eq(expectedSources.scope_indices,a.scope_indices,"Exact ten selected indices");
eq(expectedSources.required_theorems,a.required_theorems,"Exact eight required declarations");
eq(expectedSources.metadata,a.expected_generated,"Independent exact expected source pins");
ok(a.concrete_Lean_instance===false&&a.ordinary_opening_complete===false,"Prelaunch scope");
ok(typeof refs.source_binding==="string"&&bytes(refs.source_binding).length<=4096,"External source binding bound");
const bind=parse(refs.source_binding);
keys(bind,["format","source","authority","output","source_outputs_read"],"Source binding fields");
ok(bind.format==="ADAPTIVE-TEN-H7-LEAN-SOURCE-BINDING-V1"&&bind.source_outputs_read===false,"Pre-output binding");
eq(bind.authority,A,"Bound authority");const S=bind.source;
keys(S,["run_id","job_id","run_attempt","head_sha","workflow_path"],"Source fields");
for(const k of ["run_id","job_id","run_attempt"])int(S[k],1,Number.MAX_SAFE_INTEGER,"Numeric source identity");
ok(/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===W,"Original workflow/head");
for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed source "+k);
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(bind.output,OUT,"Bound original output");
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="ADAPTIVE-TEN-LEAN-TRANSPORT-V1"&&t.source_completion_accepted===false,"Unadopted transport");
u.pinShape(t.original_log,16*M);
const baseline={format:"ADAPTIVE-TEN-H7-LEAN-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),
 authority:A,original_log:t.original_log,source_job_success:success,source_bytes_authenticated:t.complete===true,
 Lean_kernel_replayed_in_receiver:false,Python_or_native_executed_in_receiver:false,
 concrete_Lean_instance:false,complete_exact_H7_domain_nonloss:false,ordinary_opening_complete:false};
if(!t.complete)return{...baseline,status:"NO_COMPLETE_LEAN_EVIDENCE",transport_reason:t.reason};
const h=t.header;
eq(h.authority,A,"Manifest authority");eq(h.source_run,String(S.run_id),"Manifest run");
eq(h.source_attempt,String(S.run_attempt),"Manifest attempt");eq(h.source_head,S.head_sha,"Manifest head");eq(h.output,OUT,"Manifest output");
const get=name=>{const f=t.files[name];ok(f&&typeof f.text==="string","Required original file "+name);eq(pin(f.text),f.pin,"Current original file pin "+name);return f.text;};
const obj=name=>parse(get(name));
const receipt=obj(OUT+"/run_receipt.json");
ok(receipt.format==="ADAPTIVE-TEN-H7-LEAN-RUN-V1"&&receipt.module===MOD,"Run receipt format");
eq(receipt.authority,A,"Run authority");eq(receipt.basis,a.basis,"Run basis");eq(receipt.scope,a.expected,"Exact ten H7 scope");
eq(receipt.required_theorems,a.required_theorems,"Eight concrete required declarations");
eq(receipt.allowed_axioms,["propext","Classical.choice","Quot.sound"],"Standard axiom boundary");
ok(receipt.native_decide_used===false&&receipt.ordinary_opening_complete===false,"Kernel-only local scope");
eq(receipt.proof_inputs,a.files,"Exact36 generator/build premises");
ok(receipt.isolated_public_workspace===true,"Fresh isolated public workspace");
eq(receipt.public_foundations,a.foundation_files,"Exact23 public foundation pins");
eq(receipt.expected_generated,a.expected_generated,"Pinned literal expected sources");
eq(receipt.auxiliary_source,{[AUX]:u.pin(a.files[AUX])},"Bound static generic lemma");
eq(pin(get(AUX)),u.pin(a.files[AUX]),"Exact static generic lemma bytes");
for(const name of Object.keys(t.files)){
 const suffix=name.startsWith(G+"/")?name.slice(G.length+1):"";
 const local=/^Local(0|[1-9][0-9]*)\.lean$/.exec(suffix);
 const leaf=/^Leaves(0|[1-9][0-9]*)\.lean$/.exec(suffix);
 const generated=suffix==="generation.json"||suffix==="Positions.lean"||suffix==="Books.lean"||suffix==="Strategy.lean"||(leaf&&Number(leaf[1])<35)||(local&&Number(local[1])<90);
 ok(name===AUX||name===AUDIT||generated||["toolchain.log","generate.log","build.log","axioms.log","run_receipt.json","failure.txt"].some(x=>name===OUT+"/"+x),"Exact partial output family");
}
ok(receipt.all_managed_children_stopped_before_export===true&&same(receipt.unreaped_children,[]),"All managed children reaped");
ok(receipt.compiled_olean_bytes_are_reproducible_not_exported===true,"Explicit binary reproduction boundary");
eq(receipt.concrete_Lean_instance,h.concrete_Lean_instance,"Receipt/manifest completion");
eq(receipt.complete_exact_H7_domain_nonloss,h.complete_exact_H7_domain_nonloss,"Receipt/manifest theorem");
const phases=["toolchain","generate","build","axioms"];
ok(Array.isArray(receipt.phases)&&receipt.phases.length<=4,"Phase prefix bound");
eq(receipt.phases.map(x=>x.name),phases.slice(0,receipt.phases.length),"Original ordered phases");
real(receipt.seconds,0,5500,"Overall observed seconds");
if(!h.concrete_Lean_instance){
 ok(receipt.failed===true,"Partial receipt cannot advertise success");
 return{...baseline,status:"RECOVERED_LEAN_DIAGNOSTICS_ONLY",original_files:h.raw_file_count,
  total_raw_bytes:h.total_raw_bytes,completed_phase_count:receipt.phases.filter(x=>x.returncode===0&&!x.failed).length,
  run_receipt:pin(get(OUT+"/run_receipt.json")),complete_source_claim_adopted:false};
}
ok(receipt.failed===false&&receipt.phases.length===4,"Four successful proof phases");
const addresses=[8*1024*M,768*M,8*1024*M,8*1024*M],seconds=[120,630,3600,900];
for(let i=0;i<4;i++){
 const p=receipt.phases[i];ok(p.returncode===0&&p.failed!==true&&p.captured_log_complete===true&&!p.log_overflow,"Normal untruncated phase "+p.name);
 eq(p.address_space_limit_bytes,addresses[i],"Enforced address-space cap");eq(p.group_rss_watchdog_bytes,4*1024*M,"Group RSS watchdog");
 eq(p.log_limit_bytes,2*M,"Phase capture budget");real(p.limit_seconds,0.001,seconds[i],"Parent phase deadline");
 real(p.seconds,0,p.limit_seconds+25,"Observed phase duration");int(p.peak_group_rss_bytes,0,4*1024*M,"Observed group RSS");
 eq(p.thread_environment,{LEAN_NUM_THREADS:"1",LEAN_STACK_SIZE_KB:"65536",LEAN_MAIN_USE_THREAD:"1"},"Explicit inherited thread environment");
 int(p.peak_group_virtual_bytes,0,Number.MAX_SAFE_INTEGER,"Observed virtual-size diagnostic");
 ok(p.peak_group_virtual_bytes>=p.peak_group_rss_bytes,"Virtual-size observation covers resident size");
 eq(p.log,pin(get(OUT+"/"+p.name+".log")),"Exact phase log");ok(p.log.bytes<=2*M,"Successful phase log bound");
 if(i===0)eq(p.argv,["lean","-j1","-s65536","--version"],"Actual version command");
 if(i===1)ok(Array.isArray(p.argv)&&p.argv.length===5&&typeof p.argv[0]==="string"&&p.argv[0].startsWith("/")&&p.argv[1]==="-B"&&p.argv[2].endsWith("/adaptive-ten-lean-"+S.run_id+"-"+S.run_attempt+"/"+P+"/generate_certificate.py")&&p.argv[3]==="--authority-sha256"&&p.argv[4]===A.sha256,"Actual generator command");
 if(i===2)eq(p.argv,["lake","build",MOD+".Strategy"],"Actual concrete theorem build");
 if(i===3)eq(p.argv,["lake","env","lean","-j1","-s65536","scripts/AuditAdaptiveTenH7.lean"],"Actual axiom audit command");
}
const version=get(OUT+"/toolchain.log");
ok(/version 4\.36\.0(?:[, )])/.test(version),"Actual Lean4.36 toolchain");eq(receipt.toolchain_version,version.trim(),"Toolchain log binding");
const auditLog=get(OUT+"/axioms.log"),matches=[...auditLog.matchAll(/ADAPTIVE_TEN_AXIOM_AUDIT_OK declarations=(\d+) required=(\d+)/g)];
ok(matches.length===1&&Number(matches[0][2])===8&&Number(matches[0][1])>0,"Actual eight-declaration audit marker");
eq(receipt.audit_checked_declarations,Number(matches[0][1]),"Audit declaration count");eq(receipt.audit_required_theorems,8,"Required theorem count");
const generation=obj(G+"/generation.json");
ok(generation.format==="ADAPTIVE-TEN-H7-LEAN-GENERATION-V1"&&generation.module===MOD,"Generation identity");
eq(receipt.generation,pin(get(G+"/generation.json")),"Exact generation report");
eq(generation.base_X7,[0,1,60,120],"Concrete base X");eq(generation.before_O6,[4,30,31,33,62,91],"Concrete O6");
eq(generation.reply_O7,32,"Concrete O7");eq(generation.forced_X8,34,"Forced X8");
eq(generation.H7_positions,10,"Exact H7 scope");eq(generation.pure_leaf_bindings,1090,"All1090 leaves");
eq(generation.adaptive_move_books,10,"Ten adaptive move books");eq(generation.adaptive_replies_per_book,109,"Every109 adaptive reply");
eq(generation.counter_timing_checks,1110,"All1110 X8 prefixes");ok(generation.frozen_1090_selectors_preserved===true,"Frozen1090 selector identity");
ok(generation.one_endpoint_counter===true,"One endpoint counter");
eq(generation.scope_H7_mask_sha256,a.selected_mask_sha256.H7,"Literal H7 mask");
eq(generation.scope_H8_mask_sha256,a.selected_mask_sha256.H8,"Literal H8 mask");
eq(generation.indices,a.scope_indices,"Exact generated ten-root domain");
eq(generation.candidate_rows,142,"Original142 rows");eq(generation.used_supports,142,"Every used row");
eq(generation.crossing_pairs,23842,"Independent crossing incidence census");eq(generation.component_uses,29292,"Independent component incidence census");
eq(generation.input_authority,A,"Generation input authority");eq(generation.pynauty_version,"2.8.8.1","Canonicalizer version");
ok(generation.proof_checks==="decide +kernel"&&generation.local_proofs_are_explicit_terms===true&&generation.external_defender_truth_is_not_a_Lean_premise===true,"Explicit proof-term bridge");
ok(generation.Lean_build_required===true&&generation.concrete_Lean_instance===false&&generation.empty_board_claimed===false,"Generation alone grants no theorem");
int(generation.local_proofs,1,10000,"Local DAG bound");int(generation.maximum_local_cells,1,16,"Local cell bound");
real(generation.seconds,0,630,"Generator duration");int(generation.peak_rss_kib,0,768*1024,"Generator memory bound");
eq(receipt.local_proofs,generation.local_proofs,"Compiled local proof count");
const localFiles=Math.ceil(generation.local_proofs/112);
const sourcePaths=[...Array.from({length:localFiles},(_,i)=>G+"/Local"+i+".lean"),
 ...Array.from({length:35},(_,i)=>G+"/Leaves"+i+".lean"),G+"/Positions.lean",G+"/Books.lean",G+"/Strategy.lean",AUDIT];
int(localFiles,1,90,"Bounded local file count");eq(sourcePaths.length,localFiles+39,"Dynamic complete source count");
eq(Object.keys(generation.files).sort(),sourcePaths.slice().sort(),"Complete contiguous Lean source graph");
int(generation.total_bytes,1,16*M,"Generated-source byte budget");eq(receipt.generated_source_bytes,generation.total_bytes,"Compiled source bytes");
eq(receipt.generated_file_count,sourcePaths.length,"Compiled source file count");
let sourceTotal=0;
for(const name of sourcePaths){
 const raw=get(name);eq(generation.files[name],pin(raw),"Original generated source pin");sourceTotal+=bytes(raw).length;
 ok(!raw.includes("sorry")&&!raw.includes("native_decide"),"No placeholder/native proof source");
 if(name!==AUDIT){
  ok(!raw.includes("--")&&!raw.includes("/-")&&!raw.includes("-/"),"Generated proof comments cannot hide declarations");
  ok(!/\baxiom\b|\bunsafe\b/.test(raw),"No generated axiom/unsafe declaration");
  once(raw,"namespace "+MOD+"\n","Single concrete namespace");
  ok(raw.endsWith("\nend "+MOD+"\n"),"Exact namespace end");
 }
}
eq(sourceTotal,generation.total_bytes,"Actual source bytes");
eq(pin(get(AUDIT)),u.pin(a.code[P+"/AuditAdaptiveTenH7.lean"]),"Exact pinned axiom auditor");
const expectedPaths=[...sourcePaths,AUX,G+"/generation.json",...phases.map(n=>OUT+"/"+n+".log"),OUT+"/run_receipt.json"];
eq(Object.keys(t.files).sort(),expectedPaths.sort(),"No missing or unreferenced complete output");
ok(!t.files[OUT+"/failure.txt"],"No failure file in complete evidence");
let maxCells=0;
for(let i=0;i<localFiles;i++){
 const raw=get(G+"/Local"+i+".lean"),found=[...raw.matchAll(/^theorem defense(\d+) : Defense (\d+) /gm)];
 const begin=i*112,end=Math.min(begin+112,generation.local_proofs);
 eq(found.map(x=>Number(x[1])),Array.from({length:end-begin},(_,j)=>begin+j),"Every local proof definition");
 for(const m of found){int(Number(m[2]),0,16,"Local declaration arity");maxCells=Math.max(maxCells,Number(m[2]));}
 const prior=i?MOD+".Local"+(i-1):"FiveCube.BitboardDefense";
 eq(raw.match(/^import .*$/gm),["import "+prior],"Exact local dependency chain");
}
eq(maxCells,generation.maximum_local_cells,"Actual maximal local arity");
let parts=0;
for(let i=0;i<35;i++){
 const raw=get(G+"/Leaves"+i+".lean"),begin=i*32,end=Math.min(begin+32,1090);
 const ids=[...raw.matchAll(/^theorem response(\d+) : SixCube\.LocalBook/gm)].map(x=>Number(x[1]));
 eq(ids,Array.from({length:end-begin},(_,j)=>begin+j),"All1090 actual leaf declarations");
 const prior=i?MOD+".Leaves"+(i-1):MOD+".Local"+(localFiles-1);
 eq(raw.match(/^import .*$/gm),["import "+prior,"import "+MOD+".Positions"],"Exact leaf dependency chain");
 parts+=(raw.match(/⟨\[/g)||[]).length;
 for(let j=begin;j<end;j++){
  const b=data[j];
  const signature="theorem response"+j+" : SixCube.LocalBook (@Win 125 BitboardDefense.targets)\n"+
   "    (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put x7_"+b.index+" (34 : Fin 125)) ("+b.X9+" : Fin 125))) (marked (TicTacToe.Bitboard.put (TicTacToe.Bitboard.put o7 ("+b.O8+" : Fin 125)) ("+b.reply+" : Fin 125))) :=";
  once(raw,signature,"Exact leaf board/reply signature");
 }
}
eq(parts,29292,"Every emitted component retained");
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

for(const[name,raw]of Object.entries(expectedSources.files))eq(get(name),raw,"Independent literal Positions/Books/Strategy bytes");
const expectedOle={};
for(const name of [...sourcePaths,AUX])if(name!==AUDIT)expectedOle["ordinary-5x5x5/.lake/build/lib/lean/"+name.slice("ordinary-5x5x5/".length).replace(/\.lean$/,".olean")]=true;
eq(Object.keys(receipt.compiled_oleans).sort(),Object.keys(expectedOle).sort(),"Every generated module and static lemma compiled");
let oleanBytes=0;for(const pin of Object.values(receipt.compiled_oleans)){u.pinShape(pin,128*M);ok(pin.bytes>0,"Nonempty compiled module");oleanBytes+=pin.bytes;}
ok(oleanBytes<=512*M,"Compiled object aggregate bound");
return{...baseline,status:success?"ACCEPT_COMPILED_ADAPTIVE_TEN_LEAN_FAMILY":"RECOVERED_LEAN_DIAGNOSTICS_ONLY",
 concrete_Lean_instance:success,complete_exact_H7_domain_nonloss:success,
 required_theorem:a.formal_entry_theorem,scope:a.expected,local_proofs:generation.local_proofs,
 generated_source_files:sourcePaths.length,generated_source_bytes:sourceTotal,
 original_files:h.raw_file_count,total_raw_bytes:h.total_raw_bytes,compressed_bytes:h.gzip.bytes,
 all_four_producer_phases_normal:true,all_eight_required_declarations_audited:true,
 Lean_process_address_space_budget_bytes:8*1024*M,resident_group_watchdog_bytes:4*1024*M,
 thread_environment_explicitly_bound:true,peak_virtual_size_is_observation_not_a_group_limit:true,
 observed_audit_declarations:receipt.audit_checked_declarations,all1090_leaf_types_and_selected_positions_bound:true,
 exact_positions_and_before_after_theorems_reproduced:true,all_generated_sources_and_static_lemma_preserved:true,
 isolated_public_workspace_bound:true,unconditional_virtual_safety_lemma_pinned:true,
 compiled_olean_files:Object.keys(expectedOle).length,compiled_olean_bytes:oleanBytes,
 source_archive:h.envelope,compressed_archive:h.gzip,manifest:pin(t.manifest_raw),
 run_receipt:pin(get(OUT+"/run_receipt.json")),generation:pin(get(G+"/generation.json"))};
}
