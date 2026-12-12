(function forkFiveLaterGeometry(tasks) {
const ok=(p,m)=>{if(!p)throw Error(m);},A=Array.from({length:125},(_,i)=>i),ls=new Map();
const key=a=>[...a].sort((a,b)=>a-b).join(",");
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const x=[Math.floor(a/25),Math.floor(a/5)%5,a%5],y=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=x.map((p,i)=>y[i]-p);
 if(d.some(v=>![-4,0,4].includes(v)))continue;
 const l=Array.from({length:5},(_,t)=>25*(x[0]+t*d[0]/4)+5*(x[1]+t*d[1]/4)+x[2]+t*d[2]/4);
 ls.set(key(l),l);
}
const L=[...ls.values()];ok(L.length===109,"lines");
const out=[];
for(const task of tasks){
 const x=new Set(task.x8),o=new Set(task.before_o7),free=A.filter(p=>!x.has(p)&&!o.has(p));ok(x.size===8&&o.size===7&&free.length===110,"frame");let arrivals=0;
 for(const q of free){const oo=new Set([...o,q]);
  for(const xp of free)if(xp!==q){
   const xx=new Set([...x,xp]),tails=[];
   for(const l of L){if(l.some(p=>oo.has(p)))continue;const n=l.filter(p=>xx.has(p)).length;ok(n<4,"four/win");if(n===3)tails.push(l.filter(p=>!xx.has(p)));}
   ok(!tails.some((a,i)=>tails.slice(0,i).some(b=>a.some(p=>b.includes(p)))),"fork");arrivals++;
  }
 }
 ok(arrivals===11990,"all ordered O8/X9");out.push({binding:task.bindings[0],x8:task.x8,before_o7:task.before_o7,legal_O8_replies:110,X9_per_reply:109,ordered_X9:arrivals,all_quiet:true});
}
ok(out.length===5,"tasks");
return {format:"MAIN60-FORK-FIVE-H9-GEOMETRY-V1",geometry_only:true,source_complete:false,lines:109,actual_H8_boards:5,all_legal_O8_X9_bindings:59950,per_board:out,pure_certificate_existence_inferred:false};
})
