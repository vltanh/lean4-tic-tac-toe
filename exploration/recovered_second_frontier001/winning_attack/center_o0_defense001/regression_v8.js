function regression(checkerText,proof) {
 const checker=eval(checkerText),copy=()=>JSON.parse(JSON.stringify(proof));
 const result=checker.verify(checker.parse(JSON.stringify(proof))),rejected=[];
 function fail(name,mutate){
  const p=copy();mutate(p);
  let bad=false;try{checker.verify(checker.parse(JSON.stringify(p)));}catch(_){bad=true;}
  if(!bad)throw Error("Mutation accepted: "+name);rejected.push(name);
 }
 const bykind=(p,k)=>Object.keys(p.nodes).find(id=>p.nodes[id].kind===k);
 fail("missing_legal_X_child",p=>{const n=p.nodes[bykind(p,"all_x")];delete n.children[Object.keys(n.children)[0]];});
 fail("extra_occupied_X_child",p=>{const n=p.nodes[bykind(p,"all_x")];n.children[n.o[0]]=Object.values(n.children)[0];});
 fail("O_reply_occupies_X",p=>{const n=p.nodes[bykind(p,"choose_o")];n.reply=n.x[0];});
 fail("wrong_actual_child_board",p=>{const n=p.nodes[bykind(p,"pairing")];n.x[0]=0;n.x.sort((a,b)=>a-b);});
 fail("pairing_line_omission",p=>{p.nodes[bykind(p,"pairing")].pairs.pop();});
 fail("pairing_repeated_cell",p=>{const n=p.nodes[bykind(p,"pairing")];n.pairs[1][1]=n.pairs[0][1];});
 fail("pairing_occupied_cell",p=>{const n=p.nodes[bykind(p,"pairing")];n.pairs[0][1]=n.x[0];});
 fail("unsupported_terminal_claim",p=>{const n=p.nodes[bykind(p,"pairing")];delete n.pairs;n.kind="o_win";});
 fail("X_win_precedes_O_win",p=>{const n=p.nodes[bykind(p,"o_win")];n.x=[25,26,27,28,29];n.o=[0,1,2,3,4];});
 fail("incomplete_board_draw",p=>{const n=p.nodes[bykind(p,"draw")];n.x.pop();});
 fail("invalid_turn_cardinality",p=>{p.nodes[bykind(p,"choose_o")].turn="X";});
 fail("nonpermutation_motion",p=>{p.motions["2"][0]=p.motions["2"][1];});
 fail("bijective_nonautomorphism",p=>{const m=p.motions["2"];[m[0],m[1]]=[m[1],m[0]];});
 fail("wrong_transport_board",p=>{const n=p.nodes[bykind(p,"transport")];n.motion=0;});
 fail("missing_X2_orbit_witness",p=>{p.root_tasks[0].witnesses.pop();});
 fail("wrong_X2_motion_witness",p=>{p.root_tasks[0].witnesses[1].motion=0;});
 fail("false_opening_task_claim",p=>{const t=p.root_tasks[0];t.status="CERTIFIED_O_NONLOSS";t.node=bykind(p,"choose_o");});
 fail("cyclic_transport",p=>{const n=p.nodes[bykind(p,"pairing")];p.nodes.cycle={kind:"transport",x:n.x,o:n.o,turn:"X",motion:0,child:"cycle"};p.claims.push({name:"cycle",node:"cycle"});});
 fail("unreferenced_nodes",p=>{p.nodes.unused=JSON.parse(JSON.stringify(p.nodes[bykind(p,"pairing")]));});
 for(const [name,text]of [["duplicate_JSON_key",'{"a":0,"a":1}'],["torn_JSON",JSON.stringify(proof).slice(0,-1)]]){
  let bad=false;try{checker.parse(text);}catch(_){bad=true;}if(!bad)throw Error("Parser mutation accepted: "+name);rejected.push(name);
 }
 return {format:"CENTER-O0-DEFENSE-CHECKER-REGRESSION-V1",positive_report:result,negative_mutations:rejected.length,rejected,ordinary_X_win_precedence_checked:true,exact_all_X_exhaustion_checked:true,nonpermutation_and_nonautomorphism_rejected:true,duplicate_JSON_and_torn_input_rejected:true,native_or_python_executed:false,opening_result:false};
}