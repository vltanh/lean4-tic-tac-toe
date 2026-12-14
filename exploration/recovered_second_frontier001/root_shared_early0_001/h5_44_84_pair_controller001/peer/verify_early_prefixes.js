function verifyH54484EarlyPrefixes(u,g,local,inputs,plan){
 const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),B=g.B,sort=g.sort,base=[0,1,60,120],o5=[4,31,33,62,91],o6=[...o5,104],o7=sort([...o6,30]),families=new Map(),games=new Map(),matching=[];
 let pendingChecks=0;
 for(const item of inputs){
  const value=item.value,root=sort([0,1,20,60,120,value]),cx=sort([...root,90]),allRows=[];
  for(let f=0;f<3;f++)for(const row of item.candidates.frames[f].supports)allRows.push({frame:f,row});
  const maps=[new Map(),new Map(),new Map()],bindings=item.expected.native_select.bindings.filter(b=>b.cells.includes(value));
  eq(bindings.length,330,"Exact selected family domain");
  for(const b of bindings){
   const rr=allRows[b.token-1];ok(rr.frame===b.frame,"Exact global row token");
   const f=item.expected.scope.frames[b.frame],variable=b.cells.find(p=>p!==value),x=sort([...f.base_x,...b.cells]);
   ok(g.match(g.prepare(rr.row,f.base_x,f.before_o),x),"Fresh accepted selected-row matching");
   eq(rr.row[0].filter(p=>!f.before_o.includes(p)),[b.reply],"Exact selected reply");
   maps[b.frame].set(variable,b);matching.push([item.role,value,b.frame,b.index,b.token,b.reply]);
   const[o,a,m]=rr.row;for(let h=0;h<5;h++){
    const edges=[...new Set(g.L.filter(l=>!l.some(p=>o.includes(p))&&l.every(p=>g.C[p][a]===h)).map(l=>l.reduce((edge,p)=>{const c=g.C[p].filter((_,k)=>k!==a);return edge|(1<<(5*c[0]+c[1]));},0)&m[h]))].sort((a,b)=>a-b),key=edges.join(",");
    if(!games.has(key))games.set(key,{edges,uses:0});games.get(key).uses++;
   }
  }
  eq(maps.map(m=>m.size),[112,109,109],"Exact direct and virtual domains");
  ok(!g.won(root)&&!g.won(o6)&&!g.won(cx)&&!g.won(o7),"Live canonical roots");
  eq(g.status(cx,o6).holes,[30],"Special X7 forces O7=30");
  const counter=[],legal=B.filter(p=>!cx.includes(p)&&!o7.includes(p));eq(legal.length,111,"Every initial X8");
  for(const p of legal){
   const xx=sort([...cx,p]);ok(!g.won(xx),"X8 before O8");
   if(p===32||p===34){const q=p===32?34:32;ok(!g.won([...o7,q]),"Live endpoint adoption");counter.push({X8:p,kind:"single",reply:q,remaining:109});continue;}
   const l=maps[1].get(p),r=maps[2].get(p);ok(l&&r,"Both virtual callbacks exist");let kind,reply;
   if(l.reply===r.reply){kind="counter";reply=l.reply;ok(!g.won([...o7,reply]),"Actual equal-reply continuation");}
   else{
    kind="pending";reply=34;eq(g.status(xx,o7).holes,[],"Independent safeNext geometry");
    const oo=sort([...o7,34]),rest=B.filter(z=>!xx.includes(z)&&!oo.includes(z));eq(rest.length,109,"Pending rank109");
    for(const z of rest){const xxx=sort([...xx,z]);pendingChecks++;ok(!g.won(xxx),"Every pending X9 precedes O9");const q=z===32?l.reply:32;ok(!xxx.includes(q)&&!oo.includes(q),"Legal pending actual O9");const win=g.won([...oo,q]);eq(win,z!==32,"Pending forced live versus deviation OWIN");}
   }
   counter.push({X8:p,kind,reply,remaining:109,left_reply:l.reply,right_reply:r.reply,left_token:l.token,right_token:r.token});
  }
  families.set(item.role+"/"+value,{root,maps,counter});
 }
 let states=0;for(const v of games.values()){const r=local(v.edges,{nodes:25000000,memo:250000,millis:40000});ok(r.result===true,"Fresh exact local game");states+=r.nodes;v.nodes=r.nodes;}
 const fixtures=[];
 for(const p of plan.rows.filter(p=>p.early_prefix_contract)){
  const ct=p.early_prefix_contract,f=families.get(p.role+"/"+ct.family_value),t=ct.projection==="xy"?g.xy:q=>q;
  let x=sort([...base,p.H5_move]),o=o5.slice(),kind="wait",pending=null;const replies=[],kinds=[],ranks=[115],steps=[];
  ok(!g.won(x)&&!g.won(o),"Live H5");
  for(let n=0;n<p.prefix_X_moves.length;n++){
   const xp=p.prefix_X_moves[n];ok(!x.includes(xp)&&!o.includes(xp),"Legal actual X");x=sort([...x,xp]);ok(!g.won(x),"Actual X-before-O");let q;
   if(n===0){eq(x,sort(f.root.map(t)),"Exact reached H6");q=t(104);kind="start";}
   else if(kind==="start"){if(xp===90){q=30;kind="counter";}else{const b=f.maps[0].get(t(xp));ok(b,"Exact direct callback");q=t(b.reply);kind="single";}}
   else if(kind==="counter"){const v=f.counter.find(v=>v.X8===t(xp));ok(v,"Exact counter callback");q=t(v.reply);kind=v.kind;if(kind==="pending")pending=t(v.left_reply);}
   else if(kind==="pending"){q=xp===32?pending:32;kind=xp===32?"single":"OWIN";}
   else throw Error("Fixture prefix extends past independently derived handoff");
   ok(!x.includes(q)&&!o.includes(q),"Legal actual O");o=sort([...o,q]);eq(g.won(o),kind==="OWIN","Exact actual terminal timing");const rank=kind==="OWIN"?0:125-x.length-o.length;
   ok(rank<ranks.at(-1)&&(kind==="OWIN"||rank===ranks.at(-1)-2),"Actual free-cell strict rank");
   replies.push(q);kinds.push(kind);ranks.push(rank);steps.push({X:xp,O:q,kind,remaining:rank});
  }
  eq(replies,ct.actual_O_replies,"Planned exact replies");eq(kinds,ct.canonical_kinds,"Planned canonical kinds");eq(kind==="OWIN"?"OWIN":null,p.expected_terminal_on_prefix,"Exact planned terminal");
  fixtures.push({id:p.id,role:p.role,H5:p.H5_move,family:ct.family_value,projection:ct.projection,scenario:p.scenario,rank_path:ranks,steps,final_x:x,final_o:o});
 }
 eq(fixtures.length,24,"All four orientations and six scenarios");
 return{format:"H5-44-84-PAIR-INDEPENDENT-EARLY-PREFIX-AUDIT-V1",status:"PASS",matching_checks:matching.length,local_slices:[...games.values()].reduce((n,g)=>n+g.uses,0),distinct_local_games:games.size,local_states:states,pending_X9_checks:pendingChecks,families:[...families].map(([key,f])=>({key,initial_X8:111,endpoint:2,equal:f.counter.filter(v=>v.kind==="counter").length,unequal:f.counter.filter(v=>v.kind==="pending").length,first_pending:f.counter.find(v=>v.kind==="pending").X8,counter:f.counter})),fixtures,actual_X_before_O_checked:true,actual_terminal_timing_checked:true,outer_and_early_child_free_cell_rank_checked:true,fullplays_executed:false,source_admission:false,original_endpoints_read:false,refs_mutated:false};
}