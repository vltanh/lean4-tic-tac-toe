function buildExceptional3Fixtures(baseline){
 let out=baseline;const edits=[];
 function one(from,to){const n=out.split(from).length-1;if(n!==1)throw Error("Fixture occurrence "+n+" "+from.slice(0,60));out=out.split(from).join(to);edits.push({file:"fixture",kind:"literal",from,to,count:1});}
 function block(start,end,to){const at=out.indexOf(start),stop=out.indexOf(end,at+start.length);if(at<0||stop<0)throw Error("Fixture block "+start);one(out.slice(at,stop),to);}
 for(const[from,to]of[["Hard24","Exceptional3"],["HARD131268-EARLY24","EXCEPTIONAL-H5-ADAPTIVE3"],["HARD131268_EARLY24","EXCEPTIONAL_H5_ADAPTIVE3"],["hard24/","exceptional3/"]]){const count=out.split(from).length-1;out=out.split(from).join(to);edits.push({file:"fixture",kind:"literal",from,to,count});}
 one("const a=u.parse(refs.authority),e=u.parse(refs.expected_data),binding=","const a=u.parse(refs.authority),e=u.parse(refs.expected_data),candidate=u.parse(refs.candidates),binding=");
 one("rows=e.rows","rows=candidate.frames.flatMap((f,i)=>f.supports.map(row=>[i,row]))");
 block('let policies="",records=[];','const selection=',String.raw`u.ok(options.prepared_files&&typeof options.native_selection==="string","Frozen fixture preparation inputs required");
for(const name of DATA){const raw=options.prepared_files[name];u.checked(u.bytes(raw),e.prepared_files[name],1<<20);files[OUT+"/"+name]=raw;}
u.checked(u.bytes(options.native_selection),e.native_selection,1<<20);const selected=u.parse(options.native_selection);
u.ok(selected.candidate_selection_only===true&&selected.complete_matching_binding_gate===false&&selected.bindings.length===339&&selected.row_witnesses.length===112,"Exact fixture native selection");
const data=Object.fromEntries(DATA.map(n=>[OUT+"/"+n,meta(OUT+"/"+n)])),prepared=merge(initial,data),native=selecting=>({...selected,candidate_selection_only:selecting,complete_matching_binding_gate:!selecting});
`);
 one("raw_candidate_rows:105,locally_checked_rows:105","raw_candidate_rows:112,locally_checked_rows:112");
 one("retained_supports:105,selected_bindings:330","retained_supports:112,selected_bindings:339");
 block("const independent=",'put("native.json"',String.raw`const independent={scope,statistics:stats,forced_bindings:[],all_initial_X7_nonwinning:true,all_selected_leaf_X_nonwinning:true,all_three_H6_prefixes_legal:true};
`);
 one('const CACHE="authenticated_cache_inside_bounded_phases";',String.raw`const CACHE="authenticated_cache_inside_bounded_phases",digest=rows=>u.sha(u.bytes(rows.map(u.encoded).join("")));
const witnessRecords=selected.row_witnesses.map(w=>[w.token,w.frame,w.index,w.cell,rows[w.token-1][1][0].find(p=>!scope.frames[w.frame].before_o.includes(p))]);
const initialRecords=selected.bindings.map(v=>[v.frame,v.cell,v.reply,"single",111,v.token]);`);
 one('scope,...e.public,candidate_validity_inherited:false','scope,...e.public,row_witness_records:witnessRecords,candidate_validity_inherited:false');
 one('const won=x=>lines.some(line=>line.every(p=>x.includes(p))),X=[0,1,20,60,90,100,120],O=[4,24,30,31,33,62,91];','const won=x=>lines.some(line=>line.every(p=>x.includes(p)));');
 one("let seed=0x13126824","let seed=0x300112");
 one('for(const oo of choices){const n=oo.length-7,xx=x.slice();if(n<2||n>55)continue;\nfor(const p of BOARD){if(xx.length===7+n)break;if(!xx.includes(p)&&!oo.includes(p)&&!won([...xx,p]))xx.push(p);}\nif(xx.length===7+n&&!won(xx)&&won(oo))return[sort(xx),oo];}', 'for(const oo of choices){const n=oo.length-6,xx=x.slice();if(n<2||n>56)continue;\nfor(const p of BOARD){if(xx.length===6+n)break;if(!xx.includes(p)&&!oo.includes(p)&&!won([...xx,p]))xx.push(p);}\nif(xx.length===6+n&&!won(xx)&&won(oo))return[sort(xx),oo];}');
 block("const pure=e.runtime.pure_fixture_domains","const receiptInputs=",String.raw`const pure=selected.row_witnesses.map((v,i)=>({...v,virtual_steps:56,virtual_result:"DRAW",ordinary_result:options.allDrawRows||i%2?"DRAW":"OWIN",
ordinary_steps:options.allDrawRows||i%2?56:2,virtual_steps_after_actual_terminal:options.allDrawRows||i%2?0:54}));
if(options.allDrawRows){pure[0].ordinary_result="OWIN";pure[0].ordinary_steps=2;pure[0].virtual_steps_after_actual_terminal=54;}
const ordinary=selected.bindings.map((r,i)=>{
const f=r.frame,X=scope.frames[f].base_x,O=scope.frames[f].before_o,first=r.cell,q=r.reply,isDraw=options.drawFixture===i||(Array.isArray(options.drawFixtures)&&options.drawFixtures.includes(i)),[x,o]=isDraw?draw(sort([...X,first]),sort([...O,q])):win(sort([...X,first]),sort([...O,q]));
return{frame:f,initial_X7:first,ordinary_steps:x.length-6,result:isDraw?"DRAW":"OWIN",final_x:x,final_o:o};});
const kinds=[...new Set([...pure.map(v=>v.ordinary_result),...ordinary.map(v=>v.result)])].sort();
const syntheticDigest=(name,values)=>u.sha(u.bytes("SYNTHETIC METADATA ONLY "+name+"\n"+u.encoded(values)));
const rr={format:"EXCEPTIONAL-H5-ADAPTIVE3-RUNTIME-COMPLETE-V1",scope,statistics:stats,runtime_H6_starts:3,runtime_H7_interfaces:339,
initial_H7_records:initialRecords,initial_H7_sha256:digest(initialRecords),
pure_full_board_fixtures:pure,pure_fixture_steps:6272,pure_fixture_sha256:syntheticDigest("pure fullplays",pure),ordinary_root_fixtures:ordinary,ordinary_fixture_sha256:syntheticDigest("ordinary fullplays",ordinary),ordinary_fixture_steps:ordinary.reduce((n,v)=>n+v.ordinary_steps,0),ordinary_terminal_kinds:kinds,pure_policy_aliases_checked:112,
actual_free_cell_rank_checked:true,max_start_remaining:113,rank_semantics:"actual_free_cells",virtual_O_wins_do_not_stop:true,all_initial_interfaces_replayed:true,all_three_H6_starts_checked:true,opaque_descendant_identity_preserved:true,
runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,loaded_repository_python:Object.keys(prepared).filter(n=>n.endsWith(".py")).sort(),proof_inputs:prepared};
put("runtime.json",rr);
put("guards.json",{format:"EXCEPTIONAL-H5-ADAPTIVE3-GUARDS-COMPLETE-V1",scope,...e.guards,synthetic_transition_guards_are_not_certificate_premises:true,runtime_restored_after_nested_exception:true,issued_state_mutations_rejected:true,opaque_descendant_identity_preserved:true,ordinary_X_before_O_checked:true,ordinary_terminal_stops:true,all_three_H6_starts_checked:true,failed_constructor_probe_disposal_checked:true,proof_inputs:prepared});
`);
 block("const flags=",'files[P+"/complete.json"]',String.raw`const flags=e.complete_flags,transcripts=["initial_H7_sha256","pure_fixture_sha256","ordinary_fixture_sha256"];
put("verified.json",{format:"EXCEPTIONAL-H5-ADAPTIVE3-COMPLETE-V1",complete_source:true,complete_local_H6_controller:true,scope,statistics:stats,runtime_H6_starts:3,runtime_H7_interfaces:339,
pure_bindings:339,selected_supports:112,used_supports:112,planar_local_games:560,rank_semantics:"actual_free_cells",max_start_remaining:113,
pure_full_board_fixtures:pure,ordinary_root_fixtures:ordinary,ordinary_fixture_steps:rr.ordinary_fixture_steps,ordinary_terminal_kinds:kinds,pure_fixture_steps:6272,binding_sha256:e.public.binding_sha256,row_witness_sha256:e.public.row_witness_sha256,
...Object.fromEntries(transcripts.map(k=>[k,rr[k]])),...Object.fromEntries(flags.map(k=>[k,true])),runtime_access_scope:CACHE,strict_rehash_at_every_runtime_callback:false,candidate_validity_inherited:false,saved_candidate_selector_used:false,
whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false,controller_semantics:"three_complete_literal_books_with_pure_children",concrete_Lean_LocalBooks_generated_by_this_gate:false,proof_inputs:receiptInputs});
`);
 one('counter_and_direct_branches_checked:true,proof_inputs:defaults','all_three_H6_starts_checked:true,all_three_pure_branches_checked:true,aggregate_reduction_without_live_family:true,phase_envelopes_released_after_validation:true,failed_constructor_probe_disposal_checked:true,proof_inputs:defaults');
 one('return{files,refs,observed:', 'u.ok(Object.keys(files).length===22,"Exact22 synthetic exports");\nreturn{files,refs,observed:');
 one('function gzip(raw){','function gzip(raw){\n if(options.gzip)return options.gzip(raw);');
 eval(out+"\n({make:makeExceptional3Fixture,pack:packExceptional3Fixture})");
 return{raw:out,edits};
}