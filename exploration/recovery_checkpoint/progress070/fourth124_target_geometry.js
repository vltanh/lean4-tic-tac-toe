/* Independent exact census of the proposed last fourth's 6,441-source boundary. */
(()=>{
 const board=Array.from({length:125},(_,i)=>i),base=[1,33,63,120,124],before=[0,4,20,31,62,93];
 const lines=new Map();
 for(const dx of [-1,0,1])for(const dy of [-1,0,1])for(const dz of [-1,0,1]){
  const dir=[dx,dy,dz];if(dir.find(x=>x)!==1)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
   if([x+4*dx,y+4*dy,z+4*dz].some(a=>a<0||a>4))continue;
   const line=Array.from({length:5},(_,t)=>25*(x+t*dx)+5*(y+t*dy)+z+t*dz).sort((a,b)=>a-b);
   lines.set(line.join(","),line);
  }
 }
 if(lines.size!==109)throw Error("Lines");
 const L=[...lines.values()],rank=board.filter(x=>!base.includes(x)&&!before.includes(x));
 if(rank.length!==114)throw Error("Variables");
 function status(x,o){
  const xx=new Set(x),oo=new Set(o),live=L.filter(l=>l.every(p=>!oo.has(p)));
  const holes=new Set(),tails=[];
  let won=false;
  for(const l of live){const e=l.filter(p=>!xx.has(p));if(e.length===0)won=true;if(e.length===1)holes.add(e[0]);if(e.length===2)tails.push(e);}
  const fork=tails.some((a,i)=>tails.slice(i+1).some(b=>a.some(v=>b.includes(v))));
  return{won,holes:[...holes].sort((a,b)=>a-b),fork};
 }
 const counts={quiet:0,single_four:0,double_four:0,quiet_fork:0,X_win:0},forced=[];
 for(let j=1;j<rank.length;j++)for(let i=0;i<j;i++){
  const x=[...base,rank[i],rank[j]].sort((a,b)=>a-b),s=status(x,before);
  const kind=s.won?"X_win":s.holes.length>1?"double_four":s.holes.length?"single_four":s.fork?"quiet_fork":"quiet";
  counts[kind]++;
  if(s.holes.length)forced.push({index:j*(j-1)/2+i,x7:x,holes:s.holes});
 }
 if(counts.quiet!==6438||counts.single_four!==3||Object.values(counts).reduce((a,b)=>a+b,0)!==6441)throw Error("Census");
 const child={bindings:0,quiet:0,single_four:0,double_four:0,quiet_fork:0,X_win:0};
 for(const f of forced){if(f.holes.length!==1)throw Error("Forced");const o=[...before,f.holes[0]];
  for(const p of board.filter(p=>!f.x7.includes(p)&&!o.includes(p))){const s=status([...f.x7,p],o);child.bindings++;
   const kind=s.won?"X_win":s.holes.length>1?"double_four":s.holes.length?"single_four":s.fork?"quiet_fork":"quiet";child[kind]++;
  }
 }
 return{format:"FOURTH124-ROOT-INDEPENDENT-TARGET-CENSUS-V1",base_x:base,before_o6:before,degree:2,variables:114,positions:6441,lines:109,counts,forced,after_forced_O7:child,geometry_only:true,complete_source:false,complete_ordinary_fourth:false};
})()
