function frameMotions(){
 const perm=a=>a.length?a.flatMap((x,i)=>perm(a.filter((_,j)=>j!==i)).map(b=>[x,...b])):[[]];
 const coords=q=>[Math.floor(q/25),Math.floor(q/5)%5,q%5],enc=a=>25*a[0]+5*a[1]+a[2];
 const ps=perm([0,1,2,3,4]).filter(p=>p.every((x,i)=>p[4-i]===4-x)),axis=perm([0,1,2]);
 const lines=new Set();
 for(let q=0;q<125;q++)for(const dx of [-1,0,1])for(const dy of [-1,0,1])for(const dz of [-1,0,1]){const d=[dx,dy,dz],a=coords(q);if(!d.some(Boolean)||!a.every((x,i)=>x+4*d[i]>=0&&x+4*d[i]<5))continue;lines.add(Array.from({length:5},(_,t)=>enc(a.map((x,i)=>x+t*d[i]))).sort((a,b)=>a-b).join(","));}
 const unique=new Map();for(const p of ps)for(const a of axis)for(let s=0;s<8;s++){const m=Array.from({length:125},(_,q)=>enc(a.map((k,j)=>(s>>j)&1?4-p[coords(q)[k]]:p[coords(q)[k]])));const k=m.join(",");if(!unique.has(k))unique.set(k,{permutation:p,axes:a,flips:s,map:m});}
 if(unique.size!==192||lines.size!==109)throw Error("geometry");
 for(const {map:m}of unique.values())for(const l of lines)if(!lines.has(l.split(",").map(Number).map(q=>m[q]).sort((a,b)=>a-b).join(",")))throw Error("line motion");
 const frames={main60:{x:[0,1,120],o:[4,31,33,60,62,91]},main24:{x:[1,91,93],o:[0,24,31,33,62,124]},main33:{x:[1,33,93],o:[0,4,31,62,63,124]}};
 const key=a=>[...a].sort((x,y)=>x-y).join(",");
 const transitions={};for(const[an,a]of Object.entries(frames))for(const[bn,b]of Object.entries(frames)){const matches=[...unique.values()].filter(v=>key(a.x.map(q=>v.map[q]))===key(b.x)&&key(a.o.map(q=>v.map[q]))===key(b.o)).map(({map,...w})=>({...w,pointwise_x:a.x.every(q=>map[q]===q),pointwise_o:a.o.every(q=>map[q]===q)}));transitions[an+"->"+bn]=matches;}
 return {format:"THREE-SHARED-SOURCE-FRAME-MOTIONS-V1",line_count:109,motions:192,frames,transitions,scope:"Exact colored frame equivalence only; no certificate or source completeness claim."};
}
