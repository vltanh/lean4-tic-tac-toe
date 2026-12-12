function densityCases() {
 const lines=[];
 for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){
  const d=[a,b,c];if(d.find(v=>v!==0)!==1)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
   if([x,y,z].some((v,i)=>v+4*d[i]<0||v+4*d[i]>=5))continue;
   lines.push(Array.from({length:5},(_,k)=>25*(x+k*a)+5*(y+k*b)+z+k*c));
  }
 }
 const live=lines.filter(l=>!l.includes(0)),degree=new Map();
 for(let p=0;p<125;p++)if(p!==0&&p!==62)degree.set(p,live.filter(l=>l.includes(p)).length);
 const high=[...degree].filter(([,n])=>n===7).map(([p])=>p),six=[...degree].filter(([,n])=>n===6).map(([p])=>p);
 function choose(a,n){
  const out=[];function visit(i,t){if(t.length===n){out.push(t);return;}for(let j=i;j<=a.length-(n-t.length);j++)visit(j+1,t.concat(a[j]));}
  visit(0,[]);return out;
 }
 const cases=[];
 for(const count of [1,2])for(const a of choose(high,count))for(const b of choose(six,8-count)){
  const added=a.concat(b).sort((x,y)=>x-y);
  cases.push({degree7_selected:count,added_O:added,newly_blocked_lines:live.filter(l=>l.some(p=>added.includes(p))).length});
 }
 if(cases.length!==1476)throw Error("case count");
 const maxima=[1,2].map(n=>({degree7_selected:n,cases:cases.filter(c=>c.degree7_selected===n).length,maximum:Math.max(...cases.filter(c=>c.degree7_selected===n).map(c=>c.newly_blocked_lines))}));
 if(maxima[0].maximum!==37||maxima[1].maximum!==39)throw Error("case maximum");
 return {format:"CENTER-O0-EXACT-1476-DENSITY-CASES-V1",scope:"Optimistic O-cell coverage only; future X occupancy ignored; no game-value claim.",needed_newly_blocked_lines_at_O9:49,degree7_cells:high,degree6_cells:six,maxima,cases};
}