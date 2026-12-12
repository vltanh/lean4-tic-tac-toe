function runReverseClosure(checkerText,oracleText,assessment) {
 const checker=eval(checkerText),oracle=eval(oracleText);
 const cells=Array.from({length:125},(_,p)=>p),lines=checker.lines;
 const need=(p,m)=>{if(!p)throw Error(m);},won=a=>lines.some(l=>l.every(p=>a.includes(p)));
 need(JSON.stringify(oracle.lines)===JSON.stringify(lines),"independent oracle/checker geometry");
 const source={id:"pinned_pairing_selftest_fixture_center_o0_12",
   x:[62,4,12,17,19,21,44,49,66,69,73,79].sort((a,b)=>a-b),
   o:[0,16,24,33,37,46,54,61,67,83,94,100].sort((a,b)=>a-b)};
 const found=oracle.find(source.x,source.o);need(found.status==="CERTIFIED_O_NONLOSS","source pairing");
 source.pairs=found.pairs.map(r=>[r.line,...r.pair]);
 checker.checkPairing({x:source.x,o:source.o,turn:"X",pairs:source.pairs});
 const roots=[],screen={total:0,direct_pairing:0,unpaired:0,already_terminal:0,x_immediate:0};
 for(const dropx of source.x.filter(p=>p!==62))for(const dropo of source.o.filter(p=>p!==0)){
  const x=source.x.filter(p=>p!==dropx),o=source.o.filter(p=>p!==dropo);screen.total++;
  if(won(x)||won(o)){screen.already_terminal++;continue;}
  const live=lines.filter(l=>!l.some(p=>o.includes(p)));
  if(live.some(l=>l.filter(p=>!x.includes(p)).length===1)){screen.x_immediate++;continue;}
  const p=oracle.find(x,o);
  if(p.status==="CERTIFIED_O_NONLOSS")screen.direct_pairing++;
  else{screen.unpaired++;roots.push({x,o,dropx,dropo,source:source.id,initial_failure:p.reason,density_excess:2*p.live_lines-p.free_cells,live_lines:p.live_lines,free_cells:p.free_cells});}
 }
 roots.sort((a,b)=>a.density_excess-b.density_excess||a.dropo-b.dropo||a.dropx-b.dropx);
 const selected=[];
 for(const r of roots)if(!selected.some(a=>a.dropo===r.dropo)){selected.push(r);if(selected.length===3)break;}
 need(selected.length===3,"three bounded parents");
 const proof={format:"CENTER-O0-POSITIVE-DEFENSE-DAG-V1",motions:assessment.used_motions,
  root_tasks:assessment.root_tasks,nodes:{},claims:[]};
 let seq=0;const add=n=>{const id="n"+seq++;proof.nodes[id]=n;return id;};
 const reports=[],parentIds=[];
 for(let j=0;j<selected.length;j++){
  const parent=selected[j],start=Date.now(),budget={max_queries:4000,max_ms:10000};
  const legal=cells.filter(p=>!parent.x.includes(p)&&!parent.o.includes(p)),book={},unknown=[];
  const stats={matching_queries:0,matching_edges:0,pairing_leaves:0,o_win_leaves:0,visited_x_children:0,legal_x_children:legal.length};
  for(const xp of legal){
   if(stats.matching_queries>=budget.max_queries||Date.now()-start>=budget.max_ms){unknown.push(xp);continue;}
   stats.visited_x_children++;
   const x=parent.x.concat(xp).sort((a,b)=>a-b);
   if(won(x)){unknown.push(xp);continue;}
   const free=cells.filter(p=>!x.includes(p)&&!parent.o.includes(p));
   const live=lines.filter(l=>!l.some(p=>parent.o.includes(p)));
   const replies=free.slice().sort((a,b)=>Number(b===parent.dropo)-Number(a===parent.dropo)||
     live.filter(l=>l.includes(b)).length-live.filter(l=>l.includes(a)).length||a-b);
   let success=false;
   for(const q of replies){
    if(stats.matching_queries>=budget.max_queries||Date.now()-start>=budget.max_ms)break;
    const o=parent.o.concat(q).sort((a,b)=>a-b);
    if(won(o)){book[xp]={q,x,o,kind:"o_win"};stats.o_win_leaves++;success=true;break;}
    stats.matching_queries++;
    const p=oracle.find(x,o);stats.matching_edges+=p.edge_visits;
    if(p.status==="CERTIFIED_O_NONLOSS"){
     const pairs=p.pairs.map(r=>[r.line,...r.pair]);
     checker.checkPairing({x,o,turn:"X",pairs});
     book[xp]={q,x,o,kind:"pairing",pairs};stats.pairing_leaves++;success=true;break;
    }
   }
   if(!success)unknown.push(xp);
  }
  let node=null;
  if(!unknown.length){
   const children={};
   for(const [xp,value]of Object.entries(book)){
    const leaf=add({kind:value.kind,x:value.x,o:value.o,turn:"X",
                   ...(value.kind==="pairing"?{pairs:value.pairs}:{})});
    children[xp]=add({kind:"choose_o",x:value.x,o:parent.o,turn:"O",reply:value.q,child:leaf});
   }
   node=add({kind:"all_x",x:parent.x,o:parent.o,turn:"X",children});
   proof.claims.push({name:"reverse_parent_"+j,node});
   checker.verify(checker.parse(JSON.stringify(proof)));
   parentIds.push(node);
  }
  reports.push({parent,budget,status:node?"CERTIFIED_O_NONLOSS":"UNKNOWN",node,unknown,stats,
                elapsed_ms:Date.now()-start});
 }
 // These are bounded checker fixtures, not opening-search successors.
 const addc=(a,p)=>a.concat(p).sort((a,b)=>a-b);
 if(parentIds.length){
  const base=proof.nodes[parentIds[0]],m=proof.motions["2"];
  proof.claims.push({name:"exact_symmetry_fixture",node:add({kind:"transport",turn:base.turn,
   x:base.x.map(p=>m[p]).sort((a,b)=>a-b),o:base.o.map(p=>m[p]).sort((a,b)=>a-b),motion:2,child:parentIds[0]})});
 }
 const A=[25,50,75,5,10,15,26,27].sort((a,b)=>a-b);
 const B=[39,44,54,64,74,89,94,99,124].sort((a,b)=>a-b);
 const X10=addc(B,29),O10=addc(addc(A,28),0),forkChildren={};
 for(const xp of cells.filter(p=>!X10.includes(p)&&!O10.includes(p))){
  const x=addc(X10,xp),q=xp===20?100:20,o=addc(O10,q);
  need(!won(x)&&won(o),"fork fixture actual terminals");
  const leaf=add({kind:"o_win",x,o,turn:"X"});
  forkChildren[xp]=add({kind:"choose_o",x,o:O10,turn:"O",reply:q,child:leaf});
 }
 const fork=add({kind:"all_x",x:X10,o:O10,turn:"X",children:forkChildren});
 const q0=add({kind:"choose_o",x:X10,o:addc(A,28),turn:"O",reply:0,child:fork});
 const forceChildren={};
 for(const xp of cells.filter(p=>!B.includes(p)&&!addc(A,28).includes(p))){
  const x=addc(B,xp);if(xp===29){forceChildren[xp]=q0;continue;}
  const o=addc(addc(A,28),29);need(!won(x)&&won(o),"single threat fixture actual terminals");
  const leaf=add({kind:"o_win",x,o,turn:"X"});
  forceChildren[xp]=add({kind:"choose_o",x,o:addc(A,28),turn:"O",reply:29,child:leaf});
 }
 const force=add({kind:"all_x",x:B,o:addc(A,28),turn:"X",children:forceChildren});
 proof.claims.push({name:"ordinary_threats_with_every_X_explicit",node:add({kind:"choose_o",x:B,o:A,turn:"O",reply:28,child:force})});
 const wx=[25,26,28,51,62],wo=[0,1,2,3],win=add({kind:"o_win",x:wx,o:[0,1,2,3,4],turn:"X"});
 proof.claims.push({name:"actual_O_win_fixture",node:add({kind:"choose_o",x:wx,o:wo,turn:"O",reply:4,child:win})});
 let seed=12417,draw=null,tries=0;
 const rand=()=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed;};
 for(;tries<20000&&!draw;tries++){
  const a=cells.filter(p=>p!==0&&p!==62);
  for(let j=a.length-1;j>0;j--){const k=rand()%(j+1);[a[j],a[k]]=[a[k],a[j]];}
  const x=[62,...a.slice(0,62)].sort((a,b)=>a-b),o=[0,...a.slice(62)].sort((a,b)=>a-b);
  if(!won(x)&&!won(o))draw={x,o};
 }
 need(draw,"bounded draw coloring fixture");
 const last=draw.x.find(p=>p!==62),leaf=add({kind:"draw",x:draw.x,o:draw.o,turn:"O"});
 proof.claims.push({name:"full_board_draw_fixture",node:add({kind:"all_x",x:draw.x.filter(p=>p!==last),o:draw.o,turn:"X",children:{[last]:leaf}})});
 const checked=checker.verify(checker.parse(JSON.stringify(proof)));
 return {proof,report:{format:"CENTER-O0-REVERSE-CLOSURE-FEASIBILITY-V1",
  source_fixture:{...source,provenance:{git_blob:"489a2934738a61bd4253f787b7d7695f1cdfd1f9",
   sha256:"a682e52b65da183eded41bf48ad10dbcc9f75fdf53e922719a056e67193b0f44",location:"pairing.py selftest fixture index1; no old validity assumed"}},
  erase_one_X_and_O_screen:screen,selected_parents:reports,
  complete_late_parents:reports.filter(r=>r.status==="CERTIFIED_O_NONLOSS").length,
  checker_report:checked,draw_coloring_trials:tries,
  native_or_python_executed:false,opening_search_performed:false,opening_tasks_closed:0,
  scope:"Three selected late-board predecessors only; no opening search or game-value conclusion. Failed/budget-limited parents would remain UNKNOWN."}};
}