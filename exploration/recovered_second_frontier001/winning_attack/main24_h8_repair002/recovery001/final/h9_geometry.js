function analyzeForcedPoststates(index,old64){
 const must=(x,m)=>{if(!x)throw Error(m)},board=Array.from({length:125},(_,i)=>i),lines=[];
 for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const v=[Math.floor(a/25),Math.floor(a/5)%5,a%5],w=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=w.map((x,j)=>x-v[j]);if(d.some(x=>x%4||Math.abs(x)>4))continue;lines.push(Array.from({length:5},(_,k)=>25*(v[0]+k*d[0]/4)+5*(v[1]+k*d[1]/4)+v[2]+k*d[2]/4));}
 must(lines.length===109,"endpoint lines");const won=x=>lines.some(l=>l.every(p=>x.has(p)));
 function facts(x,o){const live=lines.filter(l=>!l.some(p=>o.has(p))),hs=[...new Set(live.filter(l=>l.filter(p=>x.has(p)).length===4).map(l=>l.find(p=>!x.has(p))))],tails=live.filter(l=>l.filter(p=>x.has(p)).length===3).map(l=>l.filter(p=>!x.has(p))),forks=[];for(let i=0;i<tails.length;i++)for(let j=i+1;j<tails.length;j++)if(tails[i].some(p=>tails[j].includes(p)))forks.push([...new Set([...tails[i],...tails[j]])].sort((a,b)=>a-b));return{xwin:won(x),owin:won(o),holes:hs.sort((a,b)=>a-b),fork_constraints:forks};}
 const B=new Set([1,91,93]),O=new Set([0,24,31,33,62,124]),vars=board.filter(p=>!B.has(p)&&!O.has(p));
 const C=(n,k)=>{let z=1;if(n<k)return 0;for(let i=1;i<=k;i++)z=z*(n-i+1)/i;return z;};
 function unrank(i){const x=[...B];let m=115;for(let k=4;k;k--){while(C(m,k)>i)m--;x.push(vars[m]);i-=C(m,k);m--;}must(i===0,"colex");return x.sort((a,b)=>a-b);}
 const old=old64.map(i=>({index:i,x:unrank(i)})),out=[];
 for(const row of index.post_O8_groups){const x=new Set(row.x),o=new Set(row.o);must(x.size===8&&o.size===8&&row.x.every(p=>!o.has(p)),"balanced post");const initial=facts(x,o);must(!initial.xwin,"post Xwin");let quiet=0,forced=0,forks=0,wins=0;const children=[];
 for(const xp of board.filter(p=>!x.has(p)&&!o.has(p))){const xx=new Set([...x,xp]),f=facts(xx,o);if(f.xwin)wins++;else if(f.holes.length)forced++;else if(f.fork_constraints.length)forks++;else quiet++;children.push({arrival:xp,x9:[...xx].sort((a,b)=>a-b),before_o8:row.o,tactics:f});}
 must(children.length===109,"all X9");out.push({key:row.key,x:row.x,o:row.o,arrivals:row.arrivals,post_O8_tactics:initial,X9_counts:{quiet,forced,forks,wins},children,exact_flat_donor:row.donors.some(d=>!d.finite),old64_X7_subsets:old.filter(t=>t.x.every(p=>x.has(p))).map(t=>t.index)});
 }
 return{format:"MAIN24-RESIDUAL-FORCED-H9-GEOMETRY-V1",source_run:index.source_run,source_head:index.source_head,recovered_batches:index.batches,lines:109,poststates:out.length,X9_bindings:109*out.length,all_X9_quiet:out.every(r=>r.X9_counts.quiet===109),actual_O8_wins:out.filter(r=>r.post_O8_tactics.owin).map(r=>r.key),states:out,geometry_only:true,certificate_or_source_claim:false};
}
