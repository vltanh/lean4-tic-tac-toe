(() => {
 const need=(x,m)=>{if(!x)throw Error(m);};
 const base=new Set([1,33,63,93]),before=new Set([0,3,24,31,62,124]);
 const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],cell=a=>25*a[0]+5*a[1]+a[2];
 const all=new Map();
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
  const p=xyz(a),q=xyz(b),delta=q.map((v,j)=>v-p[j]);
  if(delta.some(v=>v!==0&&Math.abs(v)!==4))continue;
  const line=Array.from({length:5},(_,k)=>cell(p.map((v,j)=>v+k*delta[j]/4))).sort((a,b)=>a-b);
  all.set(line.join(","),line);
 }
 need(all.size===109,"109 independent endpoint lines");
 const lines=[...all.values()],live=lines.filter(l=>!l.some(p=>before.has(p)));
 for(const l of live)need(l.filter(p=>base.has(p)).length<=1,"at most one fixed X per live line");
 for(let i=0;i<lines.length;i++)for(let j=0;j<i;j++)need(lines[i].filter(p=>lines[j].includes(p)).length<=1,"distinct line intersections");
 const variables=Array.from({length:125},(_,i)=>i).filter(p=>!base.has(p)&&!before.has(p)),rank=new Map(variables.map((p,i)=>[p,i]));
 need(variables.length===115,"variables");
 const flags=new Uint8Array(115*114*113/6),roots=[];
 for(const l of live.filter(l=>l.some(p=>base.has(p))))for(const h of l.filter(p=>!base.has(p))){
  const extra=l.filter(p=>p!==h&&!base.has(p)),a=extra.map(p=>rank.get(p)).sort((a,b)=>a-b);
  need(a.length===3&&a.every(p=>Number.isInteger(p)),"three variable X");
  const i=a[0]+a[1]*(a[1]-1)/2+a[2]*(a[2]-1)*(a[2]-2)/6;
  need(flags[i]===0,"distinct four roots");flags[i]=2;
  roots.push({index:i,x7:[...base,...extra].sort((a,b)=>a-b),forced_O7:h});
 }
 need(roots.length===56,"56 roots");roots.sort((a,b)=>a.index-b.index);
 // With at most one fixed X per live line, a five needs four variable
 // marks. Two three-lines whose unoccupied tails meet have disjoint
 // occupied parts, so together they need at least four variable marks.
 // Only three variable marks exist: no X win or such fork is possible.
 return {lines:109,live_lines:live.length,live_lines_with_one_fixed_X:live.filter(l=>l.some(p=>base.has(p))).length,total:flags.length,quiet:flags.length-roots.length,single_four:roots.length,X_win:0,fork:0,roots,flags};
})()
