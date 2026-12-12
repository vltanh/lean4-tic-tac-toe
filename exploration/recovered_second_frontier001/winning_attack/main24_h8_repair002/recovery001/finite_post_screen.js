function screenFinitePostBoards(nodes,targets){
 const sort=a=>a.slice().sort((a,b)=>a-b),key=a=>sort(a).join(","),xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],cell=a=>25*a[0]+5*a[1]+a[2];
 const dirs=[];for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){const d=[a,b,c];if(d.find(v=>v!==0)===1)dirs.push(d);}
 const lines=[];for(const d of dirs)for(let p=0;p<125;p++){const v=xyz(p),l=Array.from({length:5},(_,k)=>v.map((x,j)=>x+k*d[j]));if(l.every(v=>v.every(x=>x>=0&&x<5)))lines.push(key(l.map(cell)));}
 const lineSet=new Set(lines);if(lineSet.size!==109||lines.length!==109)throw Error("Line census");
 const perms=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]],ranks=[];
 for(const a of[0,1,3,4])for(const b of[0,1,3,4])if(b!==a&&b!==4-a)ranks.push([a,b,2,4-b,4-a]);
 const motions=new Map();
 for(const perm of perms)for(let flip=0;flip<8;flip++)for(const rank of ranks){
  const map=Array.from({length:125},(_,p)=>cell(perm.map((j,k)=>{const v=rank[xyz(p)[j]];return flip&(1<<k)?4-v:v;})));
  const code=map.join(",");if(!motions.has(code))motions.set(code,{axis_order:perm,flip,rank,map});
 }
 if(motions.size!==192)throw Error("Motion census");
 for(const m of motions.values())for(const l of lines)if(!lineSet.has(key(l.split(",").map(Number).map(p=>m.map[p]))))throw Error("Not a line automorphism");
 const result=targets.map(t=>({target:t,matches:[]}));
 for(const [ti,t]of targets.entries())for(const n of nodes)for(const m of motions.values()){
  if(key(n.o.map(p=>m.map[p]))!==key(t.o)||key(n.x.map(p=>m.map[p]))!==key(t.x))continue;
  result[ti].matches.push({batch:n.batch,parent:n.parent,xp:n.xp,reply:n.reply,candidate:n.candidate,motion:{axis_order:m.axis_order,flip:m.flip,rank:m.rank}});
 }
 return{format:"FINITE-POST-O8-REUSE-GEOMETRY-SCREEN-V1",lines:lineSet.size,motions:motions.size,policy_occurrences:nodes.length,distinct_source_boards:new Set(nodes.map(n=>key(n.x)+"|"+key(n.o))).size,targets:result,only_colored_board_geometry:true,new_local_game_replay:false,reuse_requires_fresh_transport_and_full_finite_gate:true};
}