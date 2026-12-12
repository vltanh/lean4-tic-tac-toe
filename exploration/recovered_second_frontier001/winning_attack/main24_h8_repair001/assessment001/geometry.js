function assessBatch19(candidate){
 function assert(v,m){if(!v)throw Error(m);}
 const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b),BASE=[1,91,93],BEFORE=[0,24,31,33,62,124];
 assert(eq(candidate.base_x,BASE)&&eq(candidate.before_o6,BEFORE),"Exact main24 frame");
 const lines=[];
 for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){
  if([a,b,c].find(x=>x!==0)!==1)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)if([x+4*a,y+4*b,z+4*c].every(x=>x>=0&&x<5))
   lines.push(Array.from({length:5},(_,t)=>25*(x+t*a)+5*(y+t*b)+z+t*c));
 }
 assert(lines.length===109,"109 lines");
 const legal=(x,o)=>{const used=new Set([...x,...o]);return Array.from({length:125},(_,i)=>i).filter(i=>!used.has(i));};
 const choose=(n,k)=>{if(n<k)return 0;let v=1;for(let i=1;i<=k;i++)v=v*(n-i+1)/i;return v;};
 function tactics(x,o){
  const xx=new Set(x),oo=new Set(o),holes=new Set(),threes=[];
  let win=false;
  for(const l of lines){if(l.some(v=>oo.has(v)))continue;const free=l.filter(v=>!xx.has(v));if(!free.length)win=true;if(free.length===1)holes.add(free[0]);if(free.length===2)threes.push(free);}
  const incidence=new Map();for(const f of threes)for(const v of f)incidence.set(v,(incidence.get(v)||0)+1);
  return {xwin:win,forced_replies:[...holes].sort((a,b)=>a-b),quiet_fork_moves:holes.size?[]:[...incidence].filter(([v,n])=>n>1).map(([v])=>v).sort((a,b)=>a-b)};
 }
 const variables=legal(BASE,BEFORE),missing=new Map(),knownKeys=new Set(),complete=[],partial=[];
 let existingBindings=0,unknownBindings=0,nestedExistingChildren=0;
 for(const[indexText,e]of Object.entries(candidate.entries)){
  const index=Number(indexText),node=e.node,extra=node.x.filter(x=>!BASE.includes(x)).map(x=>variables.indexOf(x));
  assert(extra.length===4&&extra.every(x=>x>=0)&&extra.reduce((s,v,i)=>s+choose(v,i+1),0)===index,"Exact colex parent");
  assert(eq(node.o,[...BEFORE,e.reply].sort((a,b)=>a-b))&&eq(tactics(node.x,BEFORE).forced_replies,[e.reply]),"Forced O7");
  const moves=legal(node.x,node.o),present=Object.keys(node.book).map(Number),unknown=node.unknown;
  assert(moves.length===111&&eq([...present,...unknown].sort((a,b)=>a-b),moves),"111-child partition");
  (unknown.length?partial:complete).push(index);
  for(const xp of present){const x8=[...node.x,xp].sort((a,b)=>a-b),key=x8.join(",")+"|"+node.o.join(",");knownKeys.add(key);existingBindings++;if(!Array.isArray(node.book[xp][1]))nestedExistingChildren++;}
  for(const xp of unknown){const x8=[...node.x,xp].sort((a,b)=>a-b),key=x8.join(",")+"|"+node.o.join(",");let item=missing.get(key);if(!item){item={key,x8,before_o7:node.o,bindings:[],tactics:tactics(x8,node.o)};missing.set(key,item);}item.bindings.push([index,xp]);unknownBindings++;}
 }
 assert(Object.keys(candidate.entries).length===122&&complete.length===78&&partial.length===44&&existingBindings===13449&&unknownBindings===93&&missing.size===93,"Exact frozen batch19 scope");
 assert([...missing.keys()].every(k=>!knownKeys.has(k)),"Uninstalled same-board seed witness");
 const targets=[...missing.values()].sort((a,b)=>a.bindings[0][0]-b.bindings[0][0]||a.bindings[0][1]-b.bindings[0][1]);
 const counts={quiet:0,single_four:0,double_four:0,xwin:0,quiet_fork:0};
 const forcedContinuation={boards:0,H9_bindings:0,quiet:0,single_four:0,double_four:0,xwin:0,quiet_fork:0};
 for(const t of targets){
  const a=t.tactics;
  if(a.xwin)counts.xwin++;else if(a.forced_replies.length>1)counts.double_four++;else if(a.forced_replies.length)counts.single_four++;else{counts.quiet++;if(a.quiet_fork_moves.length)counts.quiet_fork++;}
  if(a.forced_replies.length===1){forcedContinuation.boards++;const o8=[...t.before_o7,a.forced_replies[0]].sort((a,b)=>a-b);
   for(const xp of legal(t.x8,o8)){const v=tactics([...t.x8,xp].sort((a,b)=>a-b),o8);forcedContinuation.H9_bindings++;if(v.xwin)forcedContinuation.xwin++;else if(v.forced_replies.length>1)forcedContinuation.double_four++;else if(v.forced_replies.length)forcedContinuation.single_four++;else{forcedContinuation.quiet++;if(v.quiet_fork_moves.length)forcedContinuation.quiet_fork++;}}
  }
 }
 return {format:"MAIN24-BATCH19-H8-REPAIR-GEOMETRY-V1",base_x:BASE,before_o6:BEFORE,parents:122,complete_seed_parents:complete.sort((a,b)=>a-b),partial_seed_parents:partial.sort((a,b)=>a-b),existing_H8_bindings:existingBindings,existing_nested_child_occurrences:nestedExistingChildren,unknown_H8_bindings:unknownBindings,distinct_unknown_boards:missing.size,unknown_counts:counts,forced_H8_after_mandatory_O8_geometry:forcedContinuation,targets,source_or_certificate_validity_claimed:false,pure_feasibility_claimed:false};
}
