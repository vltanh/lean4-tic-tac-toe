// Independent V8 geometry/shape audit. No local-game or certificate replay.
(function audit(inv,zeros,oldAuthority,seed21) {
"use strict";
const must=(ok,m)=>{if(!ok)throw Error(m)},sorted=a=>[...a].sort((a,b)=>a-b),eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b),canon=x=>Array.isArray(x)?x.map(canon):x&&typeof x==="object"?Object.fromEntries(Object.keys(x).sort().map(k=>[k,canon(x[k])])):x,same=(a,b)=>eq(canon(a),canon(b));
const BOARD=Array.from({length:125},(_,i)=>i),BASE=[1,91,93],BEFORE=[0,24,31,33,62,124],CARRIER=[90,92,94],vars=BOARD.filter(q=>!BASE.includes(q)&&!BEFORE.includes(q));
const lines=[],seenLines=new Set();
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const delta=[dx,dy,dz];if(delta.find(z=>z)!==1)continue;
 for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
  if([x+4*dx,y+4*dy,z+4*dz].some(q=>q<0||q>4))continue;
  const line=sorted(Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz)),key=line.join();
  must(!seenLines.has(key),"duplicate line");seenLines.add(key);lines.push(line);
 }
}
must(lines.length===109,"line count");
const cells=a=>{must(Array.isArray(a)&&a.every(q=>Number.isSafeInteger(q)&&q>=0&&q<125)&&eq(sorted(new Set(a)),a),"cells");return a;};
const legal=(x,o)=>BOARD.filter(q=>!x.includes(q)&&!o.includes(q));
function choose(n,k){if(n<k)return 0;let v=1;for(let j=1;j<=k;j++)v=v*(n-k+j)/j;return v;}
function index(x){cells(x);must(x.length===7&&BASE.every(q=>x.includes(q))&&!BEFORE.some(q=>x.includes(q)),"H7 frame");return x.filter(q=>!BASE.includes(q)).reduce((v,q,i)=>v+choose(vars.indexOf(q),i+1),0);}
function decode(i){must(Number.isSafeInteger(i)&&i>=0&&i<7160245,"colex");let n=i,m=115,a=[];for(let k=4;k>=1;k--){while(choose(m,k)>n)m--;a.push(vars[m]);n-=choose(m,k);m--;}must(n===0,"colex residual");return sorted(BASE.concat(a));}
function tactics(x,o){const holes=new Set(),tails=[];let win=false;for(const L of lines){if(L.some(q=>o.includes(q)))continue;const t=L.filter(q=>!x.includes(q));if(!t.length)win=true;else if(t.length===1)holes.add(t[0]);else if(t.length===2)tails.push(t);}
 const forks=new Set();for(let i=0;i<tails.length;i++)for(let j=i+1;j<tails.length;j++){const a=tails[i].filter(q=>tails[j].includes(q));if(a.length===1)forks.add(a[0]);}
 return {win,holes:sorted(holes),forks:sorted(forks)};}
function safe(x,o,q){must(Number.isSafeInteger(q)&&legal(x,o).includes(q),"reply");const t=tactics(x,o);must(!t.win&&t.holes.length<=1&&(!t.holes.length||t.holes[0]===q),"tactical reply");for(const f of t.forks){const xx=sorted(x.concat(f)),tt=tactics(xx,o.concat(q));must(tt.holes.length<=1,"unblocked future fork");}}
const domain=new Map();
for(const L of lines){if(L.some(q=>BEFORE.includes(q))||eq(L,[90,91,92,93,94]))continue;for(const hole of L){if(BASE.includes(hole))continue;
 const minimal=sorted(new Set(BASE.concat(L.filter(q=>q!==hole))));const need=7-minimal.length;must(need===0||need===1,"outside-four extension degree");
 const extras=need?legal(minimal,BEFORE).filter(q=>q!==hole):[null];
 for(const extra of extras){const x=extra===null?minimal:sorted(minimal.concat(extra)),t=tactics(x,BEFORE);if(t.win||t.holes.length!==1||t.holes[0]!==hole)continue;if(x.filter(q=>CARRIER.includes(q)).length===2)continue;const i=index(x);domain.set(i,{index:i,x7:x,before_o6:BEFORE,reply:hole});}
}}
must(domain.size===4770,"outside-four domain "+domain.size);
must(zeros.targets.length===2867,"zero size");const zi=zeros.targets.map(t=>t.index);must(eq(zi,sorted(new Set(zi))),"zero order");for(const t of zeros.targets)must(same(domain.get(t.index),t),"zero exact task");
const old64=oldAuthority.completed64_indices;must(old64.length===64&&eq(old64,sorted(new Set(old64))),"old64");
must(zi.filter(i=>old64.includes(i)).length===64,"old64 zero intersection");
const eligible=zeros.targets.filter(t=>!old64.includes(t.index));must(eligible.length===2803,"eligible");
const batches=Array.from({length:23},(_,i)=>i).filter(i=>i!==19);
must(eq(Object.keys(inv.batches).map(Number),batches),"exact batches");
const globalKeys=new Map(),allBindings=new Set(),allParents=new Set();let finiteComplete=0,finitePartial=0;
const totals={parents:0,complete_parents:0,known_bindings:0,finite_H8_children:0,unknown_bindings:0,unknown_boards:0,quiet_unknown:0,forced_unknown:0,known_terminal_occurrences:0,known_finite_callbacks:0};
for(const b of batches){
 const item=inv.batches[b],e=item.expected,chosen=eligible.filter((_,j)=>j%23===b),ids=chosen.map(t=>t.index);
 must(chosen.length===e.parents&&eq(Object.keys(item.known_remaining_by_root).map(Number),ids),"chosen parents");
 must(eq(sorted(item.complete.concat(item.partial)),ids)&&new Set(item.complete.concat(item.partial)).size===ids.length,"parent partition");
 must(item.complete.length===e.complete_parents,"complete count");
 for(const i of ids){must(!allParents.has(i),"overlapping parent jobs");allParents.add(i);must(index(decode(i))===i&&[1,2].includes(item.known_remaining_by_root[i]),"root key/depth");}
 let bindings=0,quiet=0,forced=0;const localKeys=new Set(),rootUnknown=new Map();
 for(const group of item.targets){const x=cells(group.x8),o=cells(group.before_o7),key=x.join(",")+"|"+o.join(",");must(x.length===8&&o.length===7&&!x.some(q=>o.includes(q))&&key===group.key&&!localKeys.has(key),"actual key");localKeys.add(key);
  const t=tactics(x,o);must(!t.win&&t.holes.length<=1&&!t.forks.length,"unknown tactics");
  must(same(group.tactics,{xwin:false,forced_replies:t.holes,quiet_fork_moves:[]}),"reported tactics");
  if(t.holes.length)forced++;else quiet++;
  must(group.bindings.length>0&&same(group.bindings,[...group.bindings].sort((a,b)=>a[0]-b[0]||a[1]-b[1])),"binding order");
  for(const [i,xp] of group.bindings){const task=domain.get(i);must(ids.includes(i)&&Number.isSafeInteger(xp)&&legal(task.x7,sorted(BEFORE.concat(task.reply))).includes(xp),"binding parent");must(eq(x,sorted(task.x7.concat(xp)))&&eq(o,sorted(BEFORE.concat(task.reply))),"equal actual board");const bk=i+":"+xp;must(!allBindings.has(bk),"duplicate binding");allBindings.add(bk);bindings++;rootUnknown.set(i,(rootUnknown.get(i)||0)+1);}
  if(globalKeys.has(key))must(same(globalKeys.get(key),{x8:x,before_o7:o,tactics:group.tactics}),"cross-job equality");else globalKeys.set(key,{x8:x,before_o7:o,tactics:group.tactics});
 }
 must(eq(sorted(rootUnknown.keys()),item.partial),"partial exact roots");
 must(bindings===e.unknown_bindings&&localKeys.size===e.unknown_boards&&quiet===e.quiet_unknown&&forced===e.forced_unknown,"group totals");
 must(e.known_bindings+e.unknown_bindings===111*e.parents,"H8 partition");
 must(e.known_terminal_occurrences===e.known_bindings+108*e.finite_H8_children&&e.known_finite_callbacks===109*e.finite_H8_children,"known H9 shape totals");
 must(e.max_known_child_remaining===(e.finite_H8_children?1:0),"known depth");
 const fc=(item.old_cold.terminals-111*e.complete_parents)/108;
 must(Number.isSafeInteger(fc)&&fc>=0&&fc<=e.finite_H8_children,"complete finite count");
 must(item.old_cold.callbacks===111*e.complete_parents+109*fc&&item.old_cold.max_remaining===(fc?2:1),"complete finite statistics");
 finiteComplete+=fc;finitePartial+=e.finite_H8_children-fc;
 for(const k of Object.keys(totals))totals[k]+=e[k];
}
must(same(totals,inv.aggregate),"aggregate");
function flat(c){return Array.isArray(c)&&c.length===2&&Number.isSafeInteger(c[0])&&c[0]>=0&&c[0]<3&&Array.isArray(c[1])&&c[1].length===5&&c[1].every(v=>Number.isSafeInteger(v)&&v>=0&&v<2**25);}
function shape(node,x,o){cells(x);cells(o);must(x.length===o.length&&!x.some(q=>o.includes(q))&&!tactics(x,o).win,"leaf board");if(flat(node))return{terminals:1,callbacks:0,depth:0};
 must(node&&eq(Object.keys(node).sort(),["book","o","unknown","x"])&&eq(node.x,x)&&eq(node.o,o)&&eq(node.unknown,[]),"finite node");
 const moves=legal(x,o);must(eq(Object.keys(node.book).sort(),moves.map(String).sort()),"finite children");let terminals=0,callbacks=0,depth=1;
 for(const xp of moves){const pair=node.book[xp];must(Array.isArray(pair)&&pair.length===2,"finite pair");const[q,c]=pair,xx=sorted(x.concat(xp));safe(xx,o,q);const z=shape(c,xx,sorted(o.concat(q)));terminals+=z.terminals;callbacks+=1+z.callbacks;depth=Math.max(depth,1+z.depth);}
 must(depth<=Math.floor(moves.length/2),"finite depth bound");return{terminals,callbacks,depth};}
const seed=seed21,info=inv.batches["21"],st={known_bindings:0,finite_H8_children:0,known_terminal_occurrences:0,known_finite_callbacks:0,finite_in_partial:0},depths={},missing=new Map(),complete=[],partial=[];
must(eq(seed.base_x,BASE)&&eq(seed.before_o6,BEFORE)&&seed.candidate_only===true&&seed.complete_source===false,"representative seed frame");
must(eq(seed.target_indices,Object.keys(info.known_remaining_by_root).map(Number))&&eq(Object.keys(seed.entries).map(Number),seed.target_indices),"representative seed indices");
for(const i of seed.target_indices){const entry=seed.entries[i],n=entry.node,task=domain.get(i),x=task.x7,o=sorted(BEFORE.concat(task.reply));must(entry.reply===task.reply&&eq(n.x,x)&&eq(n.o,o),"representative root");const moves=legal(x,o);must(eq(Object.keys(n.book).concat(n.unknown.map(String)).sort(),moves.map(String).sort())&&eq(n.unknown,sorted(new Set(n.unknown))),"representative partition");
 const isPartial=!!n.unknown.length;(isPartial?partial:complete).push(i);let dep=1;
 for(const [xp,pair] of Object.entries(n.book)){must(Array.isArray(pair)&&pair.length===2,"H8 pair");const[q,c]=pair,xx=sorted(x.concat(Number(xp)));safe(xx,o,q);const z=shape(c,xx,sorted(o.concat(q)));st.known_bindings++;st.finite_H8_children+=!flat(c);st.known_terminal_occurrences+=z.terminals;st.known_finite_callbacks+=z.callbacks;if(!flat(c)&&isPartial)st.finite_in_partial++;dep=Math.max(dep,1+z.depth);}
 depths[i]=dep;
 for(const xp of n.unknown){const xx=sorted(x.concat(xp)),key=xx.join(",")+"|"+o.join(",");if(!missing.has(key))missing.set(key,[]);missing.get(key).push([i,xp]);}
}
must(same(depths,info.known_remaining_by_root)&&eq(complete,info.complete)&&eq(partial,info.partial),"representative depths");
for(const k of ["known_bindings","finite_H8_children","known_terminal_occurrences","known_finite_callbacks"])must(st[k]===info.expected[k],"representative count "+k);
must(missing.size===info.targets.length,"representative missing groups");
for(const group of info.targets)must(same(missing.get(group.key),group.bindings),"representative actual missing");
return{independent_lines:109,outside_four_domain:domain.size,pinned_zero_parents:2867,old64_intersection:64,eligible_parents:2803,excluded_completed_pilot_parents:eligible.filter((_,j)=>j%23===19).length,fanout_parents:allParents.size,batch_local_missing_groups:totals.unknown_boards,globally_distinct_missing_boards:globalKeys.size,missing_bindings:allBindings.size,global_forced_boards:[...globalKeys.values()].filter(v=>v.tactics.forced_replies.length).length,global_quiet_boards:[...globalKeys.values()].filter(v=>!v.tactics.forced_replies.length).length,required_parent_carrier_holes:[...allParents].filter(i=>CARRIER.includes(domain.get(i).reply)).sort((a,b)=>a-b).map(i=>({index:i,x7:domain.get(i).x7,reply:domain.get(i).reply})),retained_finite_children:totals.finite_H8_children,finite_in_complete_parents:finiteComplete,finite_in_partial_parents:finitePartial,all_unknown_actual_tactics_and_bindings_checked:true,batch21_representative_shape:st,all22_seed_payloads_replayed:false,certificate_replay:false};
})