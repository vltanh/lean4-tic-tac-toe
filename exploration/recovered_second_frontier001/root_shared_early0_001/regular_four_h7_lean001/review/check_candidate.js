function reviewRegularFourLeanCandidate(u,git,raws,refs){
"use strict";const ok=u.ok,same=(a,b,m)=>ok(u.same(a,b),m),parse=u.parse,meta=p=>({bytes:p.bytes,sha256:p.sha256,git_blob:p.git_blob});
same(Object.keys(raws).sort(),Object.keys(refs).sort(),"exact replay inputs");
for(const[k,p]of Object.entries(refs)){ok(typeof raws[k]==="string"&&git.gitBlob(raws[k])===p.git_blob,"git "+k);same(u.rawMeta(u.bytes(raws[k])),{bytes:p.bytes,sha256:p.sha256},"raw metadata "+k);}
const core=parse(raws.core_ledger),base=parse(raws.baseline_authority),evidence=parse(raws.dimension_evidence),helper=parse(raws.fixed_helper_port);
function replay(ops,source,target,label){let raw=source,n=0;for(const op of ops){ok(raw.split(op.old).length-1===op.count,"exact replacement "+label+":"+op.label);raw=raw.split(op.old).join(op.replacement);n+=op.count;}ok(raw===target,"exact full port "+label);return n;}
let groups=0,replacements=0;
for(const k of ["generator","runner","audit"]){same(meta(core.baseline[k]),meta(refs["baseline_"+k]),"baseline "+k);same(meta(core.targets[k]),meta(refs["final_"+k]),"target "+k);groups+=core.operations[k].length;replacements+=replay(core.operations[k],raws["baseline_"+k],raws["final_"+k],k);}
ok(groups===44&&replacements===78&&core.groups===44&&core.literal_replacements===78,"exact44/78 direct port from accepted RegularTwo");
ok(core.all_numeric_resource_caps_unchanged===true&&core.max_local_cells_unchanged===17,"no numeric cap or dimension change");
replay(helper.operations.renderer,raws.baseline_template_renderer,raws.template_renderer,"fixed renderer");
replay(helper.operations.dimension_controls,raws.baseline_dimension_controls,raws.dimension_controls_checker,"dimension controls");
function method(raw,name,indent=0){const lines=raw.split("\n"),prefix=" ".repeat(indent)+"def "+name+"(",start=lines.findIndex(x=>x.startsWith(prefix));ok(start>=0,"method "+name);let end=start+1;for(;end<lines.length;end++){const x=lines[end];if(x.trim()&&x.search(/\S/)<=indent)break;}return lines.slice(start,end).join("\n").trimEnd()+"\n";}
const genericMethods=["points","mask","triple","rank3","transform","lines","canonical","normalize","pairing","defend","crossing_pairs"].map(name=>{const before=method(raws.baseline_generator,name),after=method(raws.final_generator,name);ok(before===after,"generic geometry and proof search unchanged "+name);return{name,...u.rawMeta(u.bytes(after))};});
for(const name of ["record","visit"]){const before=method(raws.baseline_generator,name,4),after=method(raws.final_generator,name,4);ok(before===after,"local proof term traversal unchanged "+name);genericMethods.push({name,...u.rawMeta(u.bytes(after))});}
const rename=s=>s.replaceAll("RegularTwoH7","RegularFourH7").replaceAll("REGULAR_TWO","REGULAR_FOUR").replaceAll("REGULAR-TWO-H7-LEAN","REGULAR-FOUR-H7-LEAN");
const lifecycle=["encoded","read","raw_meta","meta","exact","check_inputs","request_stop","stop","managed_process","termination_preflight","protected","group_memory","phase","olean_pins","export","run","main","entrypoint"].map(name=>{const before=method(raws.baseline_runner,name),after=method(raws.final_runner,name);ok(rename(before)===after,"runner lifecycle unchanged except namespace "+name);return{name,byte_identical:before===after,namespace_only:before!==after,...u.rawMeta(u.bytes(after))};});
function constants(s){const start=s.indexOf("LOG_CAP="),end=s.indexOf("\ndef encoded(");ok(start>=0&&end>start,"runner constants");return s.slice(start,end);}
ok(constants(raws.baseline_runner)===constants(raws.final_runner),"resource thread export constants unchanged");
for(const text of ["MAX_NODES=10000","MAX_FILES=129","MAX_BYTES=16<<20","MAX_FILE_BYTES=4<<20","signal.alarm(600)","cap=min([768<<20]"])ok(raws.baseline_generator.includes(text)&&raws.final_generator.includes(text),"generator budget unchanged "+text);
const visit=method(raws.final_generator,"visit",4);ok(visit.split("assert not child or max(child).bit_length()<n").length-1===2,"both recursive child shapes strictly reduce dimension");
ok(raws.final_runner.includes('1<=local_count<=90 and len(report["files"])==local_count+18<=129')&&raws.final_runner.includes("for i in range(14)"),"fourteen leaf modules under unchanged129 cap");
const foundations=Object.entries(refs).filter(([k])=>k.startsWith("foundation:"));ok(foundations.length===23,"exact23 public foundations");
for(const[k,p]of foundations)same(meta(p),base.foundation_files[k.slice(11)],"unchanged public foundation "+k);
ok(raws["foundation:TicTacToe/Common/LocalFamilies.lean"].includes("structure Part (size : Nat) where"),"generic local dimension");
ok(raws["foundation:TicTacToe/Common/LocalMoves.lean"].includes("List (Fin size × Fin size)"),"generic move dimensions");
ok(raws["foundation:ordinary-5x5x5/FiveCube/OneEndpointDefense.lean"].includes("theorem one_endpoint_nonloss_of_book"),"accepted one-endpoint theorem");
same(meta(refs.generic_Lean_renderer),meta(base.renderer),"generic renderer exact");
const publication=parse(raws.public_publication),readbacks=parse(raws.public_readbacks),launch=parse(raws.launch_differences),sourceFreeze=parse(raws.source_freeze),sourceAuthority=parse(raws.source_authority);
ok(publication.head==="e3202c88679b3ebacc2d52d37fa192ae7fa8f71d"&&publication.tree==="131f5509926305b80f0ba2728ec3f7cc722030a5"&&publication.public_positions===177&&publication.all23_foundations_and30_compilation_premises_preserved===true,"accepted exact public177 basis");
ok(readbacks.basis===publication.head&&readbacks.tree===publication.tree&&readbacks.compile_inputs===30&&readbacks.foundation_inputs===23&&readbacks.all30_directly_read_at_exact_immutable_commit===true&&readbacks.all_bytes_sha256_git_blobs_equal_prior_accepted_premises===true,"current exact public source readbacks");
same(readbacks.files,Object.fromEntries(base.existing_files.map(path=>[path,base.files[path]])),"all30 current public inputs unchanged");
ok(launch.public_basis===publication.head&&launch.launch_basis==="775646bdd7e2f4684775b44975f4ea6f7c3f5e50"&&launch.read_at_exact_immutable_launch_commit===true&&launch.compile_from_public_pins_only===true,"separate immutable launch basis");
same(launch.differing,["TicTacToe/Common/Misere.lean","TicTacToe/Common/OrdinarySymmetry.lean","TicTacToe/Common/Pairing.lean"],"research variations excluded");
ok(sourceFreeze.basis==="3781fcdd53eb8654cbde47d6ff0d6b63fa22600d"&&sourceAuthority.basis===sourceFreeze.basis,"accepted native input basis");
const translation=eval("("+raws.translation_deriver+")")(u,git,raws.seed,raws.model,raws.ten_domain);
ok(u.encoded(translation.bindings)===raws.bindings&&u.encoded(translation.domain)===raws.domain&&u.encoded(translation.audit)===raws.translation_audit,"fresh complete literal translation");
const render=eval("("+raws.template_renderer+")"),oldFixed=render(u,raws.baseline_seed,"FiveCube.RegularTwoH7"),newFixed=render(u,raws.seed,"FiveCube.RegularFourH7");
for(const name of ["Positions","Books","Strategy"])ok(oldFixed[name]===raws["baseline_"+name]&&newFixed[name]===raws["expected_"+name],"old accepted and new fixed Lean templates "+name);
const seed=parse(raws.seed),model=parse(raws.model);
const censusRaws=Object.fromEntries(["primary006","primary009010","adaptiveFive","adaptiveTen","regularTwo"].map(k=>[k,raws["public_census_"+k]])),census=eval("("+raws.public_census_checker+")")(u,git,censusRaws);
ok(u.encoded(census)===raws.public_census_result&&census.total===177,"fresh complete public177 literal census");
const boards=new Set(Object.values(census.rows).flat().map(row=>BigInt(row.mask).toString(16))),newBoards=seed.roots.map(root=>({index:root.H7,x:root.X7,mask:"0x"+root.X7.reduce((m,p)=>m|(1n<<BigInt(p)),0n).toString(16)}));
ok(newBoards.length===4&&new Set(newBoards.map(r=>r.mask)).size===4&&newBoards.every(row=>!boards.has(BigInt(row.mask).toString(16))),"four literal boards disjoint all177 accepted");
const plane=[];for(let r=0;r<5;r++){plane.push(Array.from({length:5},(_,c)=>5*r+c).reduce((a,p)=>a|1<<p,0));plane.push(Array.from({length:5},(_,c)=>5*c+r).reduce((a,p)=>a|1<<p,0));}plane.push([0,6,12,18,24].reduce((a,p)=>a|1<<p,0),[4,8,12,16,20].reduce((a,p)=>a|1<<p,0));
const games=new Set();for(const[oo,axis,masks]of seed.support_rows){const blocked=[0,0,0,0,0];for(const p of oo){const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5],axes=[0,1,2].filter(j=>j!==axis).concat([axis]),m=25*xyz[axes[0]]+5*xyz[axes[1]]+xyz[axes[2]];blocked[m%5]|=1<<Math.floor(m/5);}for(let z=0;z<5;z++)games.add(plane.filter(e=>!(e&blocked[z])).map(e=>e&masks[z]).sort((a,b)=>a-b).join(","));}
same([...games].sort(),model.library_local_games.map(x=>x.edges.join(",")).sort(),"all178 support planes reproduce194 model games");
function pc(n){let c=0;for(;n;n&=n-1)c++;return c;}
const sizes=model.library_local_games.map((game,index)=>{const sorted=[...new Set(game.edges)].sort((a,b)=>pc(a)-pc(b)||a-b),small=[];for(const edge of sorted)if(!small.some(t=>(t&edge)===t))small.push(edge);return{index,raw_cells:pc(game.edges.reduce((a,e)=>a|e,0)),normalized_cells:pc(small.reduce((a,e)=>a|e,0)),edges:small};});
same(sizes.map(({index,raw_cells,normalized_cells})=>({index,raw_cells,normalized_cells})),evidence.all_sizes,"complete independent dimension census");same(sizes.filter(x=>x.normalized_cells===17),evidence.normalized17,"all44 actual17-cell games");
ok(sizes.length===194&&Math.max(...sizes.map(x=>x.normalized_cells))===17&&sizes.filter(x=>x.normalized_cells===17).length===44,"exact maximum17");ok(evidence.dimension_bound_changed===false&&evidence.accepted_baseline_cap===17,"accepted dimension bound unchanged");
const controls=eval("("+raws.dimension_controls_checker+")")(u,raws.final_generator,raws.final_runner);
ok(u.encoded(controls)===raws.dimension_controls_result&&controls.cases.length===11&&controls.source_mutations.length===3,"fresh dimension controls11+3");
const budgetKeys=["local_proof_nodes","generated_source_files","generated_source_bytes","generated_file_bytes","generation_address_space_bytes","generation_seconds","compiler_address_space_bytes_per_process","compiler_group_rss_watchdog_bytes","compiler_phase_seconds","axiom_phase_seconds","overall_seconds","outer_timeout_seconds","phase_log_capture_bytes","compiled_olean_total_bytes","toolchain_address_space_bytes_per_process"];
return{format:"REGULAR-FOUR-H7-LEAN-CANDIDATE-REVIEW-V1",status:"PASS_CANDIDATE_ONLY",replay_input_roles:Object.keys(refs).length,core_port:{groups,replacements,baseline:core.baseline,targets:core.targets},
translation:{checker:refs.translation_deriver,result:refs.translation_audit,bindings:refs.bindings,domain:refs.domain,roots:4,leaf_bindings:436,supports:178,counter_X8_timings:444,callbacks:880,component_uses:11772,crossing_pairs:9592,leaf_partitions:14,literal_triples:[[20,24,77],[17,100,104],[20,27,124],[7,100,124]]},
fixed_templates:{accepted_Two_reproduced_byte_exact:true,new_RegularFour_uncompiled:true,Positions:refs.expected_Positions,Books:refs.expected_Books,Strategy:refs.expected_Strategy},
dimension:{initial_games:194,actual_plane_games_reproduced_from_all178_supports:true,normalized17_games:44,max_local_cells:17,accepted_baseline_cap:17,dimension_bound_changed:false,all194_sizes_reproduced:true,descendant_dimension_strictly_decreases:true,controls:refs.dimension_controls_result,source_controls:11,source_mutants:3},
generic_generator_methods_byte_identical:genericMethods,runner_lifecycle_methods:lifecycle,unchanged_budget_values:Object.fromEntries(budgetKeys.map(k=>[k,base.resource_plan[k]])),unchanged_transport_limits:base.limits,unchanged_thread_environment:base.resource_plan.thread_environment,
emitted_file_census:{local_partition_size:112,leaf_partition_size:32,leaf_files:14,exact_formula:"ceil(local_proofs/112)+18",max_under_10000_node_cap:108,hard_generated_file_cap:129,hard_transport_file_cap:160},
foundation_files:23,foundational_dimension_assumption_changed:false,OneEndpointDefense_unchanged:true,standard_axioms:["propext","Classical.choice","Quot.sound"],
public_literal_census:{checker:refs.public_census_checker,result:refs.public_census_result,old_total:177,new_literal_boards:newBoards,actual_board_intersection:[],conditional_total_after_acceptance:181},
public_compile_basis:publication.head,launch_basis:launch.launch_basis,native_source_basis:sourceFreeze.basis,current_public_literal_boards:177,additional_literal_boards_if_accepted:4,
source_acceptance_binding:null,actual_pynauty_proof_count:null,native_source_execution:false,Python_execution:false,Lean_kernel_execution:false,source_admission:false,production_authority_created:false,production_freeze_created:false,branch_mutations:0,original_log_endpoints_read:0,ordinary_opening_complete:false,full_game_complete:false};
}