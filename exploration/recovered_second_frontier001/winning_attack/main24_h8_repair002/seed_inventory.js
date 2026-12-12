function seedFacts(seed,codec){
 const ok=(v,m)=>{if(!v)throw Error(m)},sort=a=>[...a].sort((a,b)=>a-b),eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
 const lines=[];for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){if([a,b,c].find(v=>v)!==1)continue;for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)if([x+4*a,y+4*b,z+4*c].every(v=>v>=0&&v<5))lines.push(Array.from({length:5},(_,k)=>25*(x+k*a)+5*(y+k*b)+z+k*c));}ok(lines.length===109,"lines");
 const board=Array.from({length:125},(_,i)=>i),base=[1,91,93],before=[0,24,31,33,62,124];
 const legal=(x,o)=>board.filter(p=>!x.includes(p)&&!o.includes(p)),holes=(x,o)=>{const h=new Set();for(const l of lines)if(!l.some(p=>o.includes(p))){const tail=l.filter(p=>!x.includes(p));ok(tail.length,"Xwin");if(tail.length===1)h.add(tail[0]);}return sort(h);};
 const flat=v=>Array.isArray(v)&&v.length===2&&[0,1,2].includes(v[0])&&Array.isArray(v[1])&&v[1].length===5&&v[1].every(p=>Number.isInteger(p)&&p>=0&&p<2**25);
 const stats={parents:seed.target_indices.length,complete_parents:0,known_bindings:0,finite_H8_children:0,unknown_bindings:0,unknown_boards:0,quiet_unknown:0,forced_unknown:0,known_terminal_occurrences:0,known_finite_callbacks:0,max_known_child_remaining:0};
 const depths={},complete=[],partial=[],groups=new Map();let coldTerm=0,coldCall=0,coldDepth=0;
 const validate=(node,x,o)=>{ok(x.length===o.length&&!x.some(p=>o.includes(p)),"sets");holes(x,o);if(flat(node))return{remaining:0,terminals:1,callbacks:0};
 ok(node&&typeof node==="object"&&eq(node.x,x)&&eq(node.o,o)&&eq(node.unknown,[]),"finite sets");
 const moves=legal(x,o);ok(eq(sort(Object.keys(node.book).map(Number)),moves),"finite children");let remaining=1,terminals=0,callbacks=0;
 for(const xp of moves){const [q,next]=node.book[xp],xx=sort([...x,xp]),hs=holes(xx,o);ok(legal(xx,o).includes(q)&&hs.length<=1&&(!hs.length||hs[0]===q),"forced reply");const z=validate(next,xx,sort([...o,q]));remaining=Math.max(remaining,1+z.remaining);terminals+=z.terminals;callbacks+=1+z.callbacks;}
 return{remaining,terminals,callbacks};};
 ok(eq(seed.base_x,base)&&eq(seed.before_o6,before),"frame");
 for(const i of seed.target_indices){const e=seed.entries[i],n=e.node,x=n.x,o=n.o;ok(x.length===7&&o.length===7&&eq(holes(x,before),[e.reply])&&eq(o,sort([...before,e.reply])),"parent");
 const moves=legal(x,o);ok(moves.length===111&&eq(sort([...Object.keys(n.book).map(Number),...n.unknown]),moves),"partition");
 const done=n.unknown.length===0;(done?complete:partial).push(i);let max=0,terms=0,calls=0;
 for(const [xp,value]of Object.entries(n.book)){const [q,child]=value,xx=sort([...x,Number(xp)]),hs=holes(xx,o);ok(legal(xx,o).includes(q)&&hs.length<=1&&(!hs.length||hs[0]===q),"H8 reply");const z=validate(child,xx,sort([...o,q]));stats.known_bindings++;stats.finite_H8_children+=!flat(child);stats.known_terminal_occurrences+=z.terminals;stats.known_finite_callbacks+=z.callbacks;max=Math.max(max,z.remaining);terms+=z.terminals;calls+=1+z.callbacks;}
 depths[i]=1+max;stats.max_known_child_remaining=Math.max(stats.max_known_child_remaining,max);if(done){coldTerm+=terms;coldCall+=calls;coldDepth=Math.max(coldDepth,1+max);}
 for(const xp of n.unknown){const xx=sort([...x,xp]),key=xx.join(",")+"|"+o.join(","),h=holes(xx,o);ok(h.length<=1,"double");stats.unknown_bindings++;if(!groups.has(key))groups.set(key,{key,x8:xx,before_o7:o,bindings:[],forced_replies:h});groups.get(key).bindings.push([i,xp]);}
 }
 stats.complete_parents=complete.length;stats.unknown_boards=groups.size;
 for(const t of groups.values()){
  const tails=lines.filter(l=>!l.some(p=>t.before_o7.includes(p))).map(l=>l.filter(p=>!t.x8.includes(p))).filter(x=>x.length===2),fork=new Set();
  for(let i=0;i<tails.length;i++)for(let j=i+1;j<tails.length;j++)for(const p of tails[i])if(tails[j].includes(p))fork.add(p);
  ok(fork.size===0,"unknown quiet fork");
  stats[t.forced_replies.length?"forced_unknown":"quiet_unknown"]++;
  t.tactics={xwin:false,forced_replies:t.forced_replies,quiet_fork_moves:[]};delete t.forced_replies;
 }
 ok(stats.known_bindings+stats.unknown_bindings===111*stats.parents,"sum");
 return{expected:stats,known_remaining_by_root:depths,complete,partial,targets:[...groups.values()].sort((a,b)=>a.bindings[0][0]-b.bindings[0][0]||a.bindings[0][1]-b.bindings[0][1]),old_cold:{callbacks:coldCall,terminals:coldTerm,max_remaining:coldDepth},target_sha256:codec.sha256Bytes(codec.utf8Bytes(JSON.stringify([...groups.values()].sort((a,b)=>a.bindings[0][0]-b.bindings[0][0]||a.bindings[0][1]-b.bindings[0][1]))+"\n"))};
}