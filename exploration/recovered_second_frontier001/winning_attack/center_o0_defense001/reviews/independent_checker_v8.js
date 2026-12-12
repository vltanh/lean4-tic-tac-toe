function(proof){
 const need=(x,m)=>{if(!x)throw Error(m);};
 const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],cell=a=>25*a[0]+5*a[1]+a[2];
 const lineSet=new Map();
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
  const p=xyz(a),q=xyz(b),v=q.map((x,i)=>x-p[i]);
  if(v.some(x=>x!==0&&Math.abs(x)!==4))continue;
  const l=Array.from({length:5},(_,j)=>cell(p.map((x,i)=>x+j*v[i]/4))).sort((a,b)=>a-b);
  lineSet.set(l.join(","),l);
 }
 need(lineSet.size===109,"independent endpoints geometry");
 const lines=[...lineSet.values()].sort((a,b)=>{for(let j=0;j<5;j++)if(a[j]!==b[j])return a[j]-b[j];return 0;});
 const lineKeys=new Set(lines.map(x=>x.join(","))),board=Array.from({length:125},(_,i)=>i),win=s=>lines.some(l=>l.every(p=>s.has(p)));
 const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b),add=(a,p)=>a.concat(p).sort((a,b)=>a-b);
 function positions(n){
  for(const a of [n.x,n.o])need(Array.isArray(a)&&a.every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(!i||a[i-1]<p)),"cells");
  const x=new Set(n.x),o=new Set(n.o);need(n.x.every(p=>!o.has(p)),"disjoint");
  need(n.turn==="X"?x.size===o.size:n.turn==="O"&&x.size===o.size+1,"turn count");
  need(!win(x),"X-winning board forbidden");
  return {x,o,free:board.filter(p=>!x.has(p)&&!o.has(p)),owin:win(o)};
 }
 for(const m of Object.values(proof.motions)){
  need(m.length===125&&new Set(m).size===125&&m.every(x=>Number.isInteger(x)&&x>=0&&x<125),"permutation");
  for(const l of lines)need(lineKeys.has(l.map(p=>m[p]).sort((a,b)=>a-b).join(",")),"automorphism");
 }
 const colors={},heights={},seen=new Set(),kinds={};let edges=0,pairCount=0;
 const exact=(id,x,o,t)=>{const n=proof.nodes[id];need(n&&n.turn===t&&eq(n.x,x)&&eq(n.o,o),"exact child");};
 function visit(id){
  need(colors[id]!==1,"acyclic");if(colors[id]===2)return heights[id];
  const n=proof.nodes[id];need(n,"known node");colors[id]=1;seen.add(id);
  const s=positions(n);let hs=[];
  if(n.kind==="o_win")need(n.turn==="X"&&s.owin,"actual O terminal");
  else if(n.kind==="draw")need(n.turn==="O"&&!s.owin&&s.free.length===0&&n.x.length===63&&n.o.length===62,"full DRAW");
  else {
   need(!s.owin&&s.free.length>0,"nonterminal");
   if(n.kind==="pairing"){
    need(n.turn==="X","pairing X turn");
    const live=lines.map((l,i)=>({l,i})).filter(({l})=>!l.some(p=>s.o.has(p)));
    need(n.pairs.length===live.length,"all live lines");
    const used=new Set();
    live.forEach(({l,i},j)=>{
     const [which,a,b]=n.pairs[j];need(which===i&&a<b,"pair line/order");
     for(const p of[a,b]){need(l.includes(p)&&s.free.includes(p)&&!used.has(p),"pair reserve");used.add(p);}
    });pairCount+=live.length;
   }else if(n.kind==="choose_o"){
    need(n.turn==="O"&&s.free.includes(n.reply),"O legal");
    exact(n.child,n.x,add(n.o,n.reply),"X");edges++;hs.push(visit(n.child));
   }else if(n.kind==="all_x"){
    need(n.turn==="X"&&eq(Object.keys(n.children).map(Number).sort((a,b)=>a-b),s.free),"all X legal");
    for(const xp of s.free){exact(n.children[xp],add(n.x,xp),n.o,"O");edges++;hs.push(visit(n.children[xp]));}
   }else if(n.kind==="transport"){
    const m=proof.motions[n.motion],c=proof.nodes[n.child];need(m&&c&&c.turn===n.turn,"transport");
    need(eq(c.x.map(p=>m[p]).sort((a,b)=>a-b),n.x)&&eq(c.o.map(p=>m[p]).sort((a,b)=>a-b),n.o),"transport actual");
    edges++;hs.push(visit(n.child));
   }else throw Error("rule");
  }
  colors[id]=2;kinds[n.kind]=(kinds[n.kind]||0)+1;return heights[id]=hs.length?Math.max(...hs)+1:0;
 }
 let height=0;for(const c of proof.claims)height=Math.max(height,visit(c.node));
 let opening=0,unknown=0,witnesses=0;const cover=new Set();
 for(const t of proof.root_tasks){
  need(eq(t.x,[62,t.x2].sort((a,b)=>a-b))&&eq(t.o,[0])&&t.turn==="O","opening state");
  need(t.orbit.length===t.witnesses.length,"orbit");
  const group=[];
  for(const w of t.witnesses){const m=proof.motions[w.motion];need(m&&m[62]===62&&m[0]===0&&m[t.x2]===w.cell&&!cover.has(w.cell),"opening transport");cover.add(w.cell);group.push(w.cell);witnesses++;}
  need(eq(group.sort((a,b)=>a-b),t.orbit),"orbit full");
  if(t.status==="CERTIFIED_O_NONLOSS"){exact(t.node,t.x,t.o,"O");height=Math.max(height,visit(t.node));opening++;}else{need(t.status==="UNKNOWN","opening label");unknown++;}
 }
 need(cover.size===123&&board.filter(p=>p!==0&&p!==62).every(p=>cover.has(p)),"opening coverage");
 need(seen.size===Object.keys(proof.nodes).length,"all nodes used");
 return {lines:109,nodes:seen.size,kinds,edges,pair_occurrences:pairCount,maximum_exact_DAG_height:height,claims:proof.claims.length,opening_tasks:proof.root_tasks.length,opening_witnesses:witnesses,certified_opening_tasks:opening,unknown_opening_tasks:unknown};
}
