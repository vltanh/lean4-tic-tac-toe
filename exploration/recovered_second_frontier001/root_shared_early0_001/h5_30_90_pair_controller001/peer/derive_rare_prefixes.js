function derivePairRarePrefixes(u,g,late,nested,plan){
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=g.sort,add=(a,p)=>sort([...a,p]),free=(x,o)=>g.B.filter(p=>!x.includes(p)&&!o.includes(p)),counts={nodes:0,callbacks:0,pure:0,OWIN:0},nodes=[];
function walk(n){ok(n.unknown.length===0&&!g.won(n.x)&&!g.won(n.o)&&n.x.length===n.o.length,"Finite node ordinary prefix");eq(Object.keys(n.book).map(Number).sort((a,b)=>a-b),free(n.x,n.o),"Full finite callback domain");counts.nodes++;let height=1;for(const p of free(n.x,n.o)){const[q,c]=n.book[p],xx=add(n.x,p),oo=add(n.o,q);ok(!g.won(xx)&&free(xx,n.o).includes(q),"X before finite O");counts.callbacks++;if(c==="OWIN"){ok(g.won(oo),"Actual OWIN");counts.OWIN++;}else if(Array.isArray(c)){ok(!g.won(oo),"Pure ordinary handoff nonterminal");counts.pure++;}else{eq(c.x,xx,"Nested X board");eq(c.o,oo,"Nested O board");height=Math.max(height,1+walk(c));}}nodes.push({x:n.x,o:n.o,height});return height;}
const narrow=late.entries["14"],nh=walk(narrow.node),oh=walk(nested.node);ok(nh===1&&oh===2&&counts.nodes===3&&counts.callbacks===331&&counts.pure===220&&counts.OWIN===110,"Exact finite tree");
const prefixes=[],starts=[];
for(const[h5,a,b,row,rank]of[[30,7,8,narrow,2],[30,8,7,narrow,2],[90,20,100,nested,3],[90,100,20,nested,3]]){
 const x5=sort([0,1,60,120,h5]),O5=h5===30?90:30,o5=sort([4,31,33,62,O5]),x6=add(x5,a),o6=add(o5,91),x7=add(x6,b);
 ok(!g.won(x6)&&!g.won(x7)&&!g.won(o6),"Rare retimed prefix");eq(row.node.x,x7,"Finite root X");eq(row.node.o,add(o6,row.reply),"Finite root O");
 const vb=g.B.filter(p=>![0,1,60,120,4,30,31,33,62,91].includes(p)),vn=g.B.filter(p=>![0,1,30,60,120,4,31,33,62,90,91].includes(p)),nv=g.B.filter(p=>![0,1,60,90,120,4,30,31,33,62,91].includes(p)),comb=(n,k)=>k===1?n:k===2?n*(n-1)/2:n*(n-1)*(n-2)/6,colex=(cells,vs)=>cells.map(p=>vs.indexOf(p)).sort((a,b)=>a-b).reduce((s,r,i)=>s+comb(r,i+1),0);
 const idx=h5===30?colex([a,b],vn):colex([a,b,90],vb),native=h5===30?idx:colex([a,b],nv);ok(idx===(h5===30?14:124823)&&native===(h5===30?14:4022),"Independent rare indices");
 starts.push({H5:h5,X6:a,X7:b,index:idx,native_index:native,outer_ranks:[115,113,111],child_ranks:[rank,rank-1]});
 for(const mode of["lowest","highest",...(h5===90?["OWIN"]:[])]){
  let node=row.node,rem=rank-1;const X=[a,b],O=[91,row.reply],childRanks=[rank,rem],outerRanks=[113,111];let leaf=null,terminal=false;
  while(node){const keys=Object.keys(node.book).map(Number).sort((x,y)=>x-y),finite=keys.filter(p=>typeof node.book[p][1]==="object"&&!Array.isArray(node.book[p][1])),wins=keys.filter(p=>node.book[p][1]==="OWIN");
   const xp=mode==="OWIN"?wins[0]:finite.length?finite[0]:mode==="lowest"?keys[0]:keys.at(-1);ok(Number.isInteger(xp),"Representative branch exists");const[q,c]=node.book[xp],xx=add(node.x,xp),oo=add(node.o,q);X.push(xp);O.push(q);
   if(c==="OWIN"){childRanks.push(0);outerRanks.push(0);terminal=true;node=null;}
   else if(Array.isArray(c)){childRanks.push(0);outerRanks.push(125-xx.length-oo.length);leaf={x:xx,o:oo,certificate:c};node=null;}
   else{rem--;childRanks.push(rem);outerRanks.push(125-xx.length-oo.length);node=c;}
  }
  const scenario="finite_"+mode,p=plan.rows.find(r=>r.H5_move===h5&&r.X6_move===a&&r.scenario===scenario);ok(!!p,"Frozen fixture exists");eq(p.prefix_X_moves,X,"Independent prefix moves");eq(p.expected_prefix_O_replies,O,"Independent O replies");eq(p.expected_child_rank_path,childRanks,"Independent child ranks");ok((p.expected_terminal_on_prefix==="OWIN")===terminal,"Plan terminal timing");prefixes.push({id:p.id,H5:h5,X6:a,X7:b,scenario,X_moves:X,O_replies:O,outer_ranks:outerRanks,child_ranks:childRanks,terminal,leaf});
 }
}
return{format:"H5-30-90-PAIR-RARE-PREFIX-PEER-V1",candidate_only:true,complete_source:false,native_execution:false,finite_tree_counts:counts,unique_finite_nodes:nodes,starts,prefixes};}
