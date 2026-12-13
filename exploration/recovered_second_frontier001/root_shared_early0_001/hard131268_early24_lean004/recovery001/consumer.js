function checkHard24LeanRecovery(t,u,refs,observed){
"use strict";
const M=1024*1024,P="exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_lean004";
const W=".github/workflows/hard131268_early24_lean004.yml",MOD="FiveCube.Hard131268Early24";
const G="ordinary-5x5x5/FiveCube/Hard131268Early24",AUDIT="ordinary-5x5x5/scripts/AuditHard131268Early24.lean";
const A={bytes:16865,sha256:"b7dd13dd1f8e25a8e5c34e09b2293688f59a21778b4d691489397b8c963df29f"};
const D={bytes:47395,sha256:"a4c773d2157cc637c987942e05eb7087f39be2ff7f5ff284ac316453e30e893d"};
const {ok,same,parse,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m),pin=s=>rawMeta(bytes(s));
const keys=(o,ks,m)=>ok(u.object(o)&&same(Object.keys(o).sort(),ks.slice().sort()),m);
const int=(x,lo,hi,m)=>ok(Number.isSafeInteger(x)&&x>=lo&&x<=hi,m);
const real=(x,lo,hi,m)=>ok(typeof x==="number"&&Number.isFinite(x)&&x>=lo&&x<=hi,m);
const once=(s,part,m)=>ok(s.split(part).length===2,m);
keys(refs,["authority","bindings","source_binding"],"Frozen raw references");
eq(pin(refs.authority),A,"Frozen Lean authority");eq(pin(refs.bindings),D,"Frozen330 binding values");
const a=parse(refs.authority),data=parse(refs.bindings);
ok(a.format==="HARD131268-EARLY24-LEAN-AUTHORITY-V1"&&a.prefix===P&&a.module===MOD,"Authority identity");
eq(a.basis,"c85d37e5e94a6b6005823b0c288bbe35dc129c26","Immutable163 basis");
ok(a.concrete_Lean_instance===false&&a.ordinary_opening_complete===false,"Prelaunch scope");
ok(typeof refs.source_binding==="string"&&bytes(refs.source_binding).length<=4096,"External source binding bound");
const bind=parse(refs.source_binding);
keys(bind,["format","source","authority","output","source_outputs_read"],"Source binding fields");
ok(bind.format==="HARD131268-EARLY24-LEAN-SOURCE-BINDING-V1"&&bind.source_outputs_read===false,"Pre-output binding");
eq(bind.authority,A,"Bound authority");const S=bind.source;
keys(S,["run_id","job_id","run_attempt","head_sha","workflow_path"],"Source fields");
for(const k of ["run_id","job_id","run_attempt"])int(S[k],1,Number.MAX_SAFE_INTEGER,"Numeric source identity");
ok(/^[0-9a-f]{40}$/.test(S.head_sha)&&S.workflow_path===W,"Original workflow/head");
for(const[k,v]of Object.entries(S))eq(observed[k],v,"Observed source "+k);
const OUT=P+"/runs/actions-"+S.run_id+"-"+S.run_attempt;eq(bind.output,OUT,"Bound original output");
const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
ok(t.format==="HARD24-LEAN-TRANSPORT-V1"&&t.source_completion_accepted===false,"Unadopted transport");
u.pinShape(t.original_log,16*M);
const baseline={format:"HARD131268-EARLY24-LEAN-INDEPENDENT-RECOVERY-V1",source:S,source_binding:pin(refs.source_binding),
 authority:A,original_log:t.original_log,source_job_success:success,source_bytes_authenticated:t.complete===true,
 Lean_kernel_replayed_in_receiver:false,Python_or_native_executed_in_receiver:false,
 concrete_Lean_instance:false,complete_singleton_H6_nonloss:false,ordinary_opening_complete:false};
if(!t.complete)return{...baseline,status:"NO_COMPLETE_LEAN_EVIDENCE",transport_reason:t.reason};
const h=t.header;
eq(h.authority,A,"Manifest authority");eq(h.source_run,String(S.run_id),"Manifest run");
eq(h.source_attempt,String(S.run_attempt),"Manifest attempt");eq(h.source_head,S.head_sha,"Manifest head");eq(h.output,OUT,"Manifest output");
const get=name=>{const f=t.files[name];ok(f&&typeof f.text==="string","Required original file "+name);eq(pin(f.text),f.pin,"Current original file pin "+name);return f.text;};
const obj=name=>parse(get(name));
const receipt=obj(OUT+"/run_receipt.json");
ok(receipt.format==="HARD131268-EARLY24-LEAN-RUN-V1"&&receipt.module===MOD,"Run receipt format");
eq(receipt.authority,A,"Run authority");eq(receipt.basis,a.basis,"Run basis");eq(receipt.scope,a.expected,"Exact singleton H6 scope");
eq(receipt.required_theorems,a.required_theorems,"Five concrete required declarations");
eq(receipt.allowed_axioms,["propext","Classical.choice","Quot.sound"],"Standard axiom boundary");
ok(receipt.native_decide_used===false&&receipt.ordinary_opening_complete===false,"Kernel-only local scope");
eq(receipt.proof_inputs,a.files,"Exact34 generator/build premises");
ok(receipt.all_managed_children_stopped_before_export===true&&same(receipt.unreaped_children,[]),"All managed children reaped");
ok(receipt.compiled_olean_bytes_are_reproducible_not_exported===true,"Explicit binary reproduction boundary");
eq(receipt.concrete_Lean_instance,h.concrete_Lean_instance,"Receipt/manifest completion");
eq(receipt.complete_singleton_H6_nonloss,h.complete_singleton_H6_nonloss,"Receipt/manifest theorem");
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
 if(i===1)ok(Array.isArray(p.argv)&&p.argv.length===5&&typeof p.argv[0]==="string"&&p.argv[0].startsWith("/")&&p.argv[1]==="-B"&&p.argv[2].endsWith("/"+P+"/generate.py")&&p.argv[3]==="--authority-sha256"&&p.argv[4]===A.sha256,"Actual generator command");
 if(i===2)eq(p.argv,["lake","build",MOD+".Strategy"],"Actual concrete theorem build");
 if(i===3)eq(p.argv,["lake","env","lean","-j1","-s65536","scripts/AuditHard131268Early24.lean"],"Actual axiom audit command");
}
const version=get(OUT+"/toolchain.log");
ok(/version 4\.36\.0(?:[, )])/.test(version),"Actual Lean4.36 toolchain");eq(receipt.toolchain_version,version.trim(),"Toolchain log binding");
const auditLog=get(OUT+"/axioms.log"),matches=[...auditLog.matchAll(/HARD24_AXIOM_AUDIT_OK declarations=(\d+) required=(\d+)/g)];
ok(matches.length===1&&Number(matches[0][2])===5&&Number(matches[0][1])>0,"Actual five-declaration audit marker");
eq(receipt.audit_checked_declarations,Number(matches[0][1]),"Audit declaration count");eq(receipt.audit_required_theorems,5,"Required theorem count");
const generation=obj(G+"/generation.json");
ok(generation.format==="HARD131268-EARLY24-LEAN-GENERATION-V1"&&generation.module===MOD,"Generation identity");
eq(receipt.generation,pin(get(G+"/generation.json")),"Exact generation report");
eq(generation.initial_X6,[0,1,20,60,100,120],"Concrete X6");eq(generation.before_O5,[4,31,33,62,91],"Concrete O5");
eq(generation.reply_O6,24,"Concrete reply");eq(generation.pure_leaf_bindings,330,"All330 leaves");
eq(generation.direct_H7_bindings,112,"Direct112");eq(generation.virtual_books,2,"Two pure books");eq(generation.virtual_book_children,[109,109],"All endpoint children");
eq(generation.candidate_rows,105,"Original105 rows");eq(generation.used_supports,96,"Exact used rows");
eq(generation.crossing_pairs,7279,"Independent crossing incidence census");eq(generation.component_uses,8929,"Independent component incidence census");
eq(generation.input_authority,A,"Generation input authority");eq(generation.pynauty_version,"2.8.8.1","Canonicalizer version");
ok(generation.proof_checks==="decide +kernel"&&generation.local_proofs_are_explicit_terms===true&&generation.external_defender_truth_is_not_a_Lean_premise===true,"Explicit proof-term bridge");
ok(generation.Lean_build_required===true&&generation.concrete_Lean_instance===false&&generation.empty_board_claimed===false,"Generation alone grants no theorem");
int(generation.local_proofs,1,10000,"Local DAG bound");int(generation.maximum_local_cells,1,25,"Local cell bound");
real(generation.seconds,0,630,"Generator duration");int(generation.peak_rss_kib,0,768*1024,"Generator memory bound");
eq(receipt.local_proofs,generation.local_proofs,"Compiled local proof count");
const localFiles=Math.ceil(generation.local_proofs/112);
const sourcePaths=[...Array.from({length:localFiles},(_,i)=>G+"/Local"+i+".lean"),
 ...Array.from({length:21},(_,i)=>G+"/Leaves"+i+".lean"),G+"/Positions.lean",G+"/Strategy.lean",AUDIT];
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
eq(pin(get(AUDIT)),u.pin(a.code[P+"/AuditHard131268Early24.lean"]),"Exact pinned axiom auditor");
const expectedPaths=[...sourcePaths,G+"/generation.json",...phases.map(n=>OUT+"/"+n+".log"),OUT+"/run_receipt.json"];
eq(Object.keys(t.files).sort(),expectedPaths.sort(),"No missing or unreferenced complete output");
ok(!t.files[OUT+"/failure.txt"],"No failure file in complete evidence");
let maxCells=0;
for(let i=0;i<localFiles;i++){
 const raw=get(G+"/Local"+i+".lean"),found=[...raw.matchAll(/^theorem defense(\d+) : Defense (\d+) /gm)];
 const begin=i*112,end=Math.min(begin+112,generation.local_proofs);
 eq(found.map(x=>Number(x[1])),Array.from({length:end-begin},(_,j)=>begin+j),"Every local proof definition");
 for(const m of found){int(Number(m[2]),0,25,"Local declaration arity");maxCells=Math.max(maxCells,Number(m[2]));}
 const prior=i?MOD+".Local"+(i-1):"FiveCube.BitboardDefense";
 ok(raw.startsWith("import "+prior+"\n"),"Local dependency chain");
}
eq(maxCells,generation.maximum_local_cells,"Actual maximal local arity");
let parts=0;
for(let i=0;i<21;i++){
 const raw=get(G+"/Leaves"+i+".lean"),begin=i*16,end=Math.min(begin+16,330);
 const ids=[...raw.matchAll(/^theorem response(\d+) : SixCube\.LocalBook/gm)].map(x=>Number(x[1]));
 eq(ids,Array.from({length:end-begin},(_,j)=>begin+j),"All330 actual leaf declarations");
 const prior=i?MOD+".Leaves"+(i-1):MOD+".Local"+(localFiles-1);
 ok(raw.startsWith("import "+prior+"\nimport "+MOD+".Positions\n"),"Leaf dependency chain");
 parts+=(raw.match(/⟨\[/g)||[]).length;
 for(let j=begin;j<end;j++){
  const b=data.bindings[j];
  const signature="theorem response"+j+" : SixCube.LocalBook (@Win 125 BitboardDefense.targets)\n"+
   "    (marked (TicTacToe.Bitboard.put base_x"+b.frame+" ("+b.cell+" : Fin 125))) (marked (TicTacToe.Bitboard.put base_o"+b.frame+" ("+b.reply+" : Fin 125))) :=";
  once(raw,signature,"Exact leaf board/reply signature");
 }
}
eq(parts,8929,"Every emitted component retained");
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
eq(get(G+"/Positions.lean"),positions(),"Independent exact concrete positions/move tables");
const strategy=get(G+"/Strategy.lean");
once(strategy,"\ntheorem initial_safe : ¬HasLine (BitboardDefense.marks x6) := by\n  intro win\n  have later : HasLine (put (BitboardDefense.marks x6) (cellOf 2)) :=\n    CounterDefense.line_mono (fun _ marked => Or.inr marked) win\n  exact direct_reply_2 0 (by simpa only [XWins, BitboardDefense.marks_put] using later)\n","Exact zero-fuel XWins proof wrapper");
ok(strategy.startsWith("import "+MOD+".Leaves20\n"),"Final dependency on every leaf");
for(const f of [1,2])once(strategy,"theorem complete_book"+f+" : SixCube.LocalBook HasLine\n    (BitboardDefense.marks base_x"+f+") (BitboardDefense.marks base_o"+f+") :=","Concrete completed endpoint book type");
once(strategy,"theorem counter_nonloss (fuel : Nat) :\n    ¬XWins fuel true (BitboardDefense.marks counter_x) (BitboardDefense.marks counter_o) := by","Concrete general-counter theorem type");
once(strategy,"theorem nonloss_after_O6 (fuel : Nat) :\n    ¬XWins fuel true (BitboardDefense.marks x6) (BitboardDefense.marks o6) := by","Concrete after-O6 theorem type");
once(strategy,"theorem nonloss_before_O6 (fuel : Nat) :\n    ¬XWins fuel false (BitboardDefense.marks x6) (BitboardDefense.marks o5) := by","Concrete113-response H6 theorem type");
const expectedOle={};
for(const name of sourcePaths)if(name!==AUDIT)expectedOle["ordinary-5x5x5/.lake/build/lib/lean/"+name.slice("ordinary-5x5x5/".length).replace(/\.lean$/,".olean")]=true;
eq(Object.keys(receipt.compiled_oleans).sort(),Object.keys(expectedOle).sort(),"Every generated module compiled");
let oleanBytes=0;for(const pin of Object.values(receipt.compiled_oleans)){u.pinShape(pin,128*M);ok(pin.bytes>0,"Nonempty compiled module");oleanBytes+=pin.bytes;}
ok(oleanBytes<=512*M,"Compiled object aggregate bound");
return{...baseline,status:success?"ACCEPT_COMPILED_HARD24_LEAN_INSTANCE":"RECOVERED_LEAN_DIAGNOSTICS_ONLY",
 concrete_Lean_instance:success,complete_singleton_H6_nonloss:success,
 required_theorem:a.formal_entry_theorem,scope:a.expected,local_proofs:generation.local_proofs,
 generated_source_files:sourcePaths.length,generated_source_bytes:sourceTotal,
 original_files:h.raw_file_count,total_raw_bytes:h.total_raw_bytes,compressed_bytes:h.gzip.bytes,
 all_four_producer_phases_normal:true,all_five_required_declarations_audited:true,
 Lean_process_address_space_budget_bytes:8*1024*M,resident_group_watchdog_bytes:4*1024*M,
 thread_environment_explicitly_bound:true,peak_virtual_size_is_observation_not_a_group_limit:true,
 observed_audit_declarations:receipt.audit_checked_declarations,all330_leaf_types_and113_initial_cases_bound:true,
 exact_positions_and_endpoint_move_tables_reproduced:true,all_generated_sources_preserved:true,
 compiled_olean_files:Object.keys(expectedOle).length,compiled_olean_bytes:oleanBytes,
 source_archive:h.envelope,compressed_archive:h.gzip,manifest:pin(t.manifest_raw),
 run_receipt:pin(get(OUT+"/run_receipt.json")),generation:pin(get(G+"/generation.json"))};
}