function repairEarlierParentByCellSwap(u,refs,variable,early){
"use strict";const g=eval("("+refs.geometry+")")({}),M=eval("("+refs.matching+")")(g.lines),xy=eval("("+refs.XY+")"),local=eval("("+refs.local+")"),source=u.parse(refs.candidates);
u.ok([24,104].includes(early),"early choice");const B=[0,1,60,120],O5=[4,31,33,62,91],X6=[...B,20,variable].sort((a,b)=>a-b),O6=[...O5,early].sort((a,b)=>a-b),swap=p=>p===100?variable:p===variable?100:p;
u.ok(!X6.includes(early)&&new Set(X6).size===6,"parent");
const cache=new Map(),frames=[];let nodes=0,calls=0,unknown=0;
function check(row){const[o,axis,masks]=row,other=[0,1,2].filter(i=>i!==axis),edges=Array.from({length:5},()=>[]);
 for(const l of g.lines){if(l.some(p=>o.includes(p)))continue;const cs=l.map(p=>[p/25|0,(p/5|0)%5,p%5]);if(cs.some(c=>c[axis]!==cs[0][axis]))continue;let e=0;for(const c of cs)e|=1<<(5*c[other[0]]+c[other[1]]);edges[cs[0][axis]].push(e&masks[cs[0][axis]]);}
 for(const es of edges){const key=es.slice().sort((a,b)=>a-b).join(","),old=cache.get(key);if(old!==undefined){if(old!==true)return old;continue;}if(calls>=3000||nodes>=3000000)return "UNKNOWN";const r=local(es,{nodes:100000,memo:50000,millis:10000});calls++;nodes+=r.nodes;cache.set(key,r.result);if(r.result!==true){if(r.result==="UNKNOWN")unknown++;return r.result;}}
 return true;
}
for(const f of source.frames){
 const name=f.name,endpoint=name==="h7"?null:name==="virtual_x32"?32:34,other=endpoint===32?34:32;
 const X=name==="h7"?X6:[...X6,90,endpoint].sort((a,b)=>a-b),O=name==="h7"?O6:[...O6,30,other].sort((a,b)=>a-b),originals=f.supports.map(r=>early===104?xy(r):r),rows=originals.slice(),origins=originals.map((_,i)=>({kind:"unchanged",source_row:i,XY:early===104})),trials=[];
 for(let i=0;i<originals.length;i++){
 const old=originals[i],[o,axis,masks]=old,otherAxis=[0,1,2].filter(a=>a!==axis),nm=Array(5).fill(0);
 for(let p=0;p<125;p++){const c=[p/25|0,(p/5|0)%5,p%5];if(!(masks[c[axis]]&(1<<(5*c[otherAxis[0]]+c[otherAxis[1]]))))continue;const q=swap(p),d=[q/25|0,(q/5|0)%5,q%5];nm[d[axis]]|=1<<(5*d[otherAxis[0]]+d[otherAxis[1]]);}
 const row=[o.map(swap).sort((a,b)=>a-b),axis,nm];u.ok(O.every(p=>row[0].includes(p)),"exact retargeted O prefix");
 const outcome=check(row);trials.push({source_row:i,result:outcome});
 if(outcome===true&&!rows.some(r=>u.same(r,row))){rows.push(row);origins.push({kind:"swap_100_variable",source_row:i,XY:early===104,variable});}
 }
 const prepared=rows.map(M.prepare),variables=g.B.filter(p=>!X.includes(p)&&!O.includes(p)&&(name!=="h7"||p!==90)),selector=[],missing=[],newHits=[];
 for(const cell of variables){const x=[...X,cell].sort((a,b)=>a-b);let selected=-1;for(let i=0;i<rows.length;i++)if(M.match(prepared[i],x)){selected=i;break;}selector.push([cell,selected]);if(selected<0)missing.push(cell);else if(selected>=originals.length)newHits.push(cell);}
 frames.push({name,base_x:X,before_o:O,required:variables.length,covered:variables.length-missing.length,unknown:missing,new_hits:newHits,original_rows:originals.length,rows,origins,selector,trials});
}
return u.encoded({format:"HARD24-EARLIER-PARENT-CELL-SWAP-PROPOSALS-V1",candidate_only:true,complete_source:false,variable,early_O6:early,H6_X:X6,required:330,covered:frames.reduce((n,f)=>n+f.covered,0),unknown:frames.reduce((n,f)=>n+f.unknown.length,0),new_hits:frames.reduce((n,f)=>n+f.new_hits.length,0),local_games:calls,local_nodes:nodes,local_unknowns:unknown,matching_queries:M.attempts(),frames,limits:{local_calls:3000,local_nodes:3000000,local_nodes_per_game:100000},native_or_public_admission:false,ordinary_controller_validated:false,original_output_accesses:0});
}
