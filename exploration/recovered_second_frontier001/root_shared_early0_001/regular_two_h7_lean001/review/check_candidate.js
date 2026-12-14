function reviewRegularTwoLeanCandidate(u,git,raws,refs){
"use strict";const ok=u.ok,same=(a,b,m)=>ok(u.same(a,b),m),parse=u.parse;
same(Object.keys(raws).sort(),Object.keys(refs).sort(),"exact replay inputs");
for(const[k,p]of Object.entries(refs)){const raw=raws[k];ok(typeof raw==="string"&&git.gitBlob(raw)===p.git_blob,"git "+k);same(u.rawMeta(u.bytes(raw)),{bytes:p.bytes,sha256:p.sha256},"raw meta "+k);}
const core=parse(raws.core_ledger),dim=parse(raws.dimension_ledger),evidence=parse(raws.dimension_evidence);
function replay(ledger,k,source,target){
 let text=source,count=0;
 for(const op of ledger.operations[k]){const n=text.split(op.old).length-1;ok(n===op.count,"exact patch count "+k+":"+op.label);text=text.split(op.old).join(op.replacement);count+=n;}
 ok(text===target,"exact full source replay "+k);return count;
}
let groups=0,replacements=0;
for(const k of ["generator","runner","audit"]){
 ok(core.baseline[k].git_blob===refs["baseline_"+k].git_blob&&core.targets[k].git_blob===refs["initial_"+k].git_blob,"core pin "+k);
 groups+=core.operations[k].length;replacements+=replay(core,k,raws["baseline_"+k],raws["initial_"+k]);
}
ok(groups===45&&replacements===79&&core.groups===45&&core.literal_replacements===79,"original45/79 ledger");
let dimensionGroups=0,dimensionReplacements=0;
for(const k of ["generator","runner"]){
 ok(dim.baseline[k].git_blob===refs["initial_"+k].git_blob&&dim.targets[k].git_blob===refs["final_"+k].git_blob,"dimension pin "+k);
 dimensionGroups+=dim.operations[k].length;dimensionReplacements+=replay(dim,k,raws["initial_"+k],raws["final_"+k]);
}
ok(dimensionGroups===4&&dimensionReplacements===4&&dim.groups===4&&dim.literal_replacements===4,"separate4/4 dimension ledger");
ok(raws.final_audit===raws.initial_audit,"audit unchanged by dimension change");
ok(dim.previous_family_census_bound===16&&dim.regular_actual_maximum_local_cells===17&&dim.authority_expected_field.max_local_cells===17,"changed census explicitly pinned");
function method(raw,name,indent=0){
 const lines=raw.split("\n"),prefix=" ".repeat(indent)+"def "+name+"(",start=lines.findIndex(x=>x.startsWith(prefix));
 ok(start>=0,"method "+name);let end=start+1;
 for(;end<lines.length;end++){const x=lines[end];if(x.trim()&&x.search(/\S/)<=indent)break;}
 return lines.slice(start,end).join("\n").trimEnd()+"\n";
}
const genericMethods=["points","mask","triple","rank3","transform","lines","canonical","normalize","pairing","defend","crossing_pairs"].map(name=>{
 const a=method(raws.baseline_generator,name),b=method(raws.final_generator,name);ok(a===b,"unchanged generic method "+name);return{name,...u.rawMeta(u.bytes(b))};
});
for(const name of ["record","visit"]){const a=method(raws.baseline_generator,name,4),b=method(raws.final_generator,name,4);ok(a===b,"unchanged local proof term traversal "+name);genericMethods.push({name,...u.rawMeta(u.bytes(b))});}
function rename(s){return s.replaceAll("AdaptiveTenH7","RegularTwoH7").replaceAll("ADAPTIVE_TEN","REGULAR_TWO").replaceAll("ADAPTIVE-TEN-H7-LEAN","REGULAR-TWO-H7-LEAN");}
const lifecycleNames=["encoded","read","raw_meta","meta","exact","check_inputs","request_stop","stop","managed_process","termination_preflight","protected","group_memory","phase","olean_pins","export","run","main","entrypoint"];
const lifecycle=lifecycleNames.map(name=>{const a=method(raws.baseline_runner,name),b=method(raws.final_runner,name);ok(rename(a)===b,"runner lifecycle stable "+name);return{name,byte_identical:a===b,namespace_only:a!==b,...u.rawMeta(u.bytes(b))};});
function constants(s){const start=s.indexOf("LOG_CAP="),end=s.indexOf("\ndef encoded(");ok(start>=0&&end>start,"runner constant block");return s.slice(start,end);}
ok(constants(raws.baseline_runner)===constants(raws.final_runner),"exact resource/thread/export constants");
for(const text of ["MAX_NODES=10000","MAX_FILES=129","MAX_BYTES=16<<20","MAX_FILE_BYTES=4<<20","signal.alarm(600)","cap=min([768<<20]"]){
 ok(raws.baseline_generator.includes(text)&&raws.final_generator.includes(text),"unchanged generator budget "+text);
}
const visit=method(raws.final_generator,"visit",4);ok(visit.split("assert not child or max(child).bit_length()<n").length-1===2,"both recursive child shapes strictly reduce local dimension");
const g16=raws.final_generator.split("\n").filter(x=>/\b16\b/.test(x));
const r16=raws.final_runner.split("\n").filter(x=>/\b16\b/.test(x));
same(g16,["MAX_BYTES=16<<20"],"generator16 is memory unit only");
same(r16,['    assert report["total_bytes"]<=16<<20 and set(report["files"])==expected'],"runner16 is emitted byte budget only");
ok(raws.final_runner.includes('1<=local_count<=90 and len(report["files"])==local_count+11<=129'),"unchanged hard file cap and exact family census");
const foundationEntries=Object.entries(refs).filter(([k])=>k.startsWith("foundation:"));
ok(foundationEntries.length===23,"23 immutable public foundations");
const tenAuthority=parse(raws.ten_authority);
for(const[k,p]of foundationEntries){const path=k.slice("foundation:".length);same({bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob},tenAuthority.foundation_files[path],"baseline foundation pin "+path);}
const dimensionFoundations=["TicTacToe/Common/LocalFamilies.lean","TicTacToe/Common/LocalMoves.lean","ordinary-5x5x5/FiveCube/BitboardDefense.lean","ordinary-5x5x5/FiveCube/CounterDefense.lean","ordinary-5x5x5/FiveCube/OneEndpointDefense.lean"];
for(const path of dimensionFoundations)ok(!/\b16\b/.test(raws["foundation:"+path]),"no16 dimension assumption "+path);
ok(raws["foundation:TicTacToe/Common/LocalFamilies.lean"].includes("structure Part (size : Nat) where"),"generic local dimension");
ok(raws["foundation:TicTacToe/Common/LocalMoves.lean"].includes("List (Fin size × Fin size)"),"generic move dimensions");
ok(raws["foundation:ordinary-5x5x5/FiveCube/OneEndpointDefense.lean"].includes("theorem one_endpoint_nonloss_of_book"),"existing one endpoint theorem");
const sourceFreeze=parse(raws.source_freeze),sourceAuthority=parse(raws.source_authority),publication=parse(raws.public_publication);
ok(sourceFreeze.basis==="f604a26a87c16a152aad9d24de93f8b14440c13a"&&sourceAuthority.basis===sourceFreeze.basis,"frozen native basis unchanged");
ok(publication.head==="c25e1dc94b30fa4d6bcf3ee89fa85c52475c43e2"&&publication.tree==="703401ea6b72d199ce63e1ff0b576652b3147cb9"&&publication.current_Lean_positions===175&&publication.all23_foundations_unchanged,"new public compile basis");
const derive=eval("("+raws.translation_deriver+")"),translation=derive(u,git,raws.seed,raws.model,raws.ten_domain);
ok(u.encoded(translation.bindings)===raws.bindings&&u.encoded(translation.domain)===raws.domain&&u.encoded(translation.audit)===raws.translation_audit,"fresh complete translation replay");
const render=eval("("+raws.template_renderer+")"),oldFixed=render(u,raws.ten_seed,"FiveCube.AdaptiveTenH7"),newFixed=render(u,raws.seed,"FiveCube.RegularTwoH7");
for(const name of ["Positions","Books","Strategy"])ok(oldFixed[name]===raws["ten_"+name]&&newFixed[name]===raws["expected_"+name],"accepted baseline and new fixed Lean template "+name);
const seed=parse(raws.seed),model=parse(raws.model),plane=[];
same({bytes:refs.generic_Lean_renderer.bytes,sha256:refs.generic_Lean_renderer.sha256,git_blob:refs.generic_Lean_renderer.git_blob},{bytes:tenAuthority.renderer.bytes,sha256:tenAuthority.renderer.sha256,git_blob:tenAuthority.renderer.git_blob},"unchanged generic Lean term renderer");
const censusRaws=Object.fromEntries(["primary006","primary009010","adaptiveFive","adaptiveTen"].map(k=>[k,raws["public_census_"+k]]));
const census=eval("("+raws.public_census_checker+")")(u,git,censusRaws);
ok(u.encoded(census)===raws.public_census_result,"fresh accepted public175 literal census");
const existingBoards=new Set(Object.values(census.rows).flat().map(row=>BigInt(row.mask).toString(16)));
const candidateBoards=seed.roots.map(root=>({index:root.H7,x:root.X7,mask:"0x"+root.X7.reduce((m,p)=>m|(1n<<BigInt(p)),0n).toString(16)}));
ok(candidateBoards.length===2&&new Set(candidateBoards.map(r=>r.mask)).size===2&&candidateBoards.every(row=>!existingBoards.has(BigInt(row.mask).toString(16))),"two new actual boards disjoint from all175 public boards");
for(let r=0;r<5;r++){plane.push(Array.from({length:5},(_,c)=>5*r+c).reduce((a,p)=>a|1<<p,0));plane.push(Array.from({length:5},(_,c)=>5*c+r).reduce((a,p)=>a|1<<p,0));}
plane.push([0,6,12,18,24].reduce((a,p)=>a|1<<p,0),[4,8,12,16,20].reduce((a,p)=>a|1<<p,0));
const actualGames=new Set();
for(const[oo,axis,masks]of seed.support_rows){
 const blocked=[0,0,0,0,0];
 for(const p of oo){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],axes=[0,1,2].filter(j=>j!==axis).concat([axis]),m=25*xyz[axes[0]]+5*xyz[axes[1]]+xyz[axes[2]];blocked[m%5]|=1<<Math.floor(m/5);}
 for(let z=0;z<5;z++)actualGames.add(plane.filter(e=>!(e&blocked[z])).map(e=>e&masks[z]).sort((a,b)=>a-b).join(","));
}
same([...actualGames].sort(),model.library_local_games.map(x=>x.edges.join(",")).sort(),"actual82 support planes reproduce all99 model local games");
function pc(n){let c=0;for(;n;n&=n-1)c++;return c;}
const sizes=model.library_local_games.map((game,index)=>{
 const sorted=[...new Set(game.edges)].sort((a,b)=>pc(a)-pc(b)||a-b),small=[];
 for(const edge of sorted)if(!small.some(t=>(t&edge)===t))small.push(edge);
 return{index,raw_cells:pc(game.edges.reduce((a,e)=>a|e,0)),normalized_cells:pc(small.reduce((a,e)=>a|e,0)),edges:small};
});
same(sizes.map(({index,raw_cells,normalized_cells})=>({index,raw_cells,normalized_cells})),evidence.all_sizes,"independent complete dimension census");
same(sizes.filter(x=>x.normalized_cells===17),evidence.normalized17,"all22 actual17 cell games");
ok(sizes.length===99&&Math.max(...sizes.map(x=>x.normalized_cells))===17&&sizes.filter(x=>x.normalized_cells===17).length===22,"exact actual maximum17");
for(const key of ["forced_pair_probes","arbitrary_pair_probes","single_vertex_trimming_probes"])for(const[i,p]of evidence[key].entries())ok(p.git_blob===refs[key+":"+i].git_blob,"retained probe pin "+key+i);
const controls=eval("("+raws.dimension_controls_checker+")")(u,raws.final_generator,raws.final_runner);
ok(u.encoded(controls)===raws.dimension_controls_result,"fresh exact dimension controls");
ok(controls.cases.length===11&&controls.source_mutations.length===3,"targeted controls coverage");
const budgetKeys=["local_proof_nodes","generated_source_files","generated_source_bytes","generated_file_bytes","generation_address_space_bytes","generation_seconds","compiler_address_space_bytes_per_process","compiler_group_rss_watchdog_bytes","compiler_phase_seconds","axiom_phase_seconds","overall_seconds","outer_timeout_seconds","phase_log_capture_bytes","compiled_olean_total_bytes","toolchain_address_space_bytes_per_process"];
const budgets=Object.fromEntries(budgetKeys.map(k=>[k,tenAuthority.resource_plan[k]]));
return{format:"REGULAR-TWO-H7-LEAN-CANDIDATE-REVIEW-V1",status:"PASS_CANDIDATE_ONLY",replay_input_roles:Object.keys(refs).length,
 core_port:{groups,replacements,baseline:core.baseline,initial:core.targets},dimension_port:{groups:dimensionGroups,replacements:dimensionReplacements,ledger:refs.dimension_ledger,final:{generator:refs.final_generator,runner:refs.final_runner,audit:refs.final_audit},prior_family_upper_bound:16,max_local_cells:17,census_change_explicit:true},
 translation:{checker:refs.translation_deriver,result:refs.translation_audit,bindings:refs.bindings,domain:refs.domain,roots:2,leaf_bindings:218,supports:82,counter_X8_timings:222,callbacks:440,component_uses:5886,crossing_pairs:4796,leaf_partitions:7,literal_triples:[[20,24,27],[7,100,104]]},
 fixed_templates:{accepted_Ten_reproduced_byte_exact:true,new_RegularTwo_uncompiled:true,Positions:refs.expected_Positions,Books:refs.expected_Books,Strategy:refs.expected_Strategy},
 dimension:{initial_games:99,actual_plane_games_reproduced_from_all82_supports:true,normalized17_games:22,max_local_cells:17,all99_sizes_reproduced:true,descendant_dimension_strictly_decreases:true,controls:refs.dimension_controls_result,source_controls:11,source_mutants:3,retained_probe_records:8},
 generic_generator_methods_byte_identical:genericMethods,runner_lifecycle_methods:lifecycle,unchanged_budget_values:budgets,unchanged_transport_limits:tenAuthority.limits,unchanged_thread_environment:tenAuthority.resource_plan.thread_environment,
 emitted_file_census:{local_partition_size:112,leaf_partition_size:32,leaf_files:7,exact_formula:"ceil(local_proofs/112)+11",max_under_10000_node_cap:101,hard_generated_file_cap:129,hard_transport_file_cap:160},
 foundation_files:23,foundational_dimension_assumption_changed:false,OneEndpointDefense_unchanged:true,standard_axioms:["propext","Classical.choice","Quot.sound"],
 public_literal_census:{checker:refs.public_census_checker,result:refs.public_census_result,old_total:175,new_literal_boards:candidateBoards,actual_board_intersection:[],conditional_total_after_acceptance:177},
 public_compile_basis:publication.head,native_source_basis:sourceFreeze.basis,current_public_literal_boards:175,additional_literal_boards_if_accepted:2,
 source_acceptance_binding:null,actual_pynauty_proof_count:null,native_source_execution:false,Python_execution:false,Lean_kernel_execution:false,source_admission:false,production_authority_created:false,production_freeze_created:false,branch_mutations:0,original_log_endpoints_read:0,ordinary_opening_complete:false,full_game_complete:false};
}