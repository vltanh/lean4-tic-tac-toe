function verifyForcedTwentyTwoBooks(candidate,seed,geometryCode,matchingCode,localCode,hash){
"use strict";const g=eval("("+geometryCode+")")(seed.entries),tools=eval("("+matchingCode+")")(g.lines),defend=eval("("+localCode+")"),memo=new Map(),rowMemo=new Map(),limits={nodes:200000,memo:50000,millis:500};
const same=(a,b)=>{if(JSON.stringify(a)!==JSON.stringify(b))throw Error("Board/value mismatch");},sort=a=>a.slice().sort((a,b)=>a-b),census=[],terminalLedger=[],interfaceLedger=[];let localCalls=0,localNodes=0;
function pure(x,o,cert){
 if(!Array.isArray(cert)||cert.length!==2||!Number.isInteger(cert[0])||cert[0]<0||cert[0]>2||!Array.isArray(cert[1])||cert[1].length!==5||cert[1].some(h=>!Number.isInteger(h)||h<0||h>=33554432))throw Error("Flat shape");
 const row=[o,cert[0],cert[1]],key=JSON.stringify(row),a=cert[0],ms=cert[1];
 for(const p of o){const c=[p/25|0,(p/5|0)%5,p%5],ij=c.filter((_,i)=>i!==a);if(ms[c[a]]&(1<<(5*ij[0]+ij[1])))throw Error("H intersects O");}
 if(!tools.match(tools.prepare(row),x))throw Error("Fresh actual crossing");
 if(rowMemo.has(key))return;
 const edges=Array.from({length:5},()=>[]);
 for(const line of g.lines){if(line.some(p=>o.includes(p)))continue;const cs=line.map(p=>[p/25|0,(p/5|0)%5,p%5]);if(!cs.every(c=>c[a]===cs[0][a]))continue;let mask=0;for(const c of cs){const ij=c.filter((_,i)=>i!==a);mask|=1<<(5*ij[0]+ij[1]);}edges[cs[0][a]].push(mask&ms[cs[0][a]]);}
 const checks=[];for(let plane=0;plane<5;plane++){const k=JSON.stringify(sort(edges[plane]));let r=memo.get(k);if(!r){const q=defend(edges[plane],limits),{seconds,...stable}=q;r=stable;memo.set(k,r);localCalls++;localNodes+=r.nodes;}if(r.result!==true)throw Error("Local "+String(r.result));checks.push({plane,...r});}
 rowMemo.set(key,{row,checks});
}
function walk(id,node,x,o,remaining,c){
 same(node.x,x);same(node.o,o);same(node.unknown,[]);if(!remaining||g.status(x,o).max===5||g.status(o,x).max===5)throw Error("Invalid live node");
 const legal=g.B.filter(p=>!x.includes(p)&&!o.includes(p));same(Object.keys(node.book).sort(),legal.map(String).sort());c.nodes++;
 for(const xp of legal){const pair=node.book[xp];if(!Array.isArray(pair)||pair.length!==2)throw Error("Pair");const [q,value]=pair,xx=sort([...x,xp]);if(g.status(xx,o).max===5)throw Error("X wins before reply");
 if(!Number.isInteger(q)||q<0||q>=125||xx.includes(q)||o.includes(q))throw Error("Illegal O reply");
 const oo=sort([...o,q]);c.callbacks++;interfaceLedger.push([id,x,o,xp,q]);
 const won=g.status(oo,xx).max===5;
 if(value==="OWIN"){if(!won)throw Error("False OWIN");c.OWIN++;terminalLedger.push([id,xx,oo,"OWIN"]);continue;}
 if(won)throw Error("Continuation after OWIN");
 if(Array.isArray(value)){pure(xx,oo,value);c.pure++;terminalLedger.push([id,xx,oo,"PURE",value]);}
 else walk(id,value,xx,oo,remaining-1,c);
 }
}
same(candidate.entries.map(e=>e.index),[748,753,1369,1438,1444,38578,42546,103098,104248,106877,108032,123740,140876,171301,181797,197571,198061,203431,203833,246791,246903,246904]);
for(const e of candidate.entries){const original=seed.entries.find(s=>s.H7_index===e.index);if(!original||e.reply!==original.forced_O7)throw Error("Root binding");same(e.node.x,original.frame.base_x);same(e.node.o,original.frame.before_o);
 const before=[4,30,31,33,62,91],holes=g.status(e.node.x,before).holes;same(holes,[e.reply]);if(g.status(e.node.x,before).max===5||g.status(before,e.node.x).max===5)throw Error("Initial terminal");
 const c={H7_index:e.index,nodes:0,callbacks:0,pure:0,OWIN:0};walk(e.index,e.node,e.node.x,e.node.o,2,c);c.terminals=c.pure+c.OWIN;census.push(c);
}
const totals={nodes:0,callbacks:0,pure:0,OWIN:0,terminals:0};for(const c of census)for(const k of Object.keys(totals))totals[k]+=c[k];
same(totals,{nodes:139,callbacks:15195,pure:2442,OWIN:12636,terminals:15078});
return{format:"FORCED-TWENTY-TWO-BOOK-V8-VERIFICATION-V1",candidate_only:true,complete_source:false,all_literal_actual_interfaces_checked:true,all_selected_flat_local_games_replayed:true,all_selected_actual_crossings_replayed:true,census,totals,unique_flat_rows:rowMemo.size,local_calls:localCalls,local_nodes:localNodes,limits,local_checks:Array.from(rowMemo.values()),interface_sha256:hash(JSON.stringify(interfaceLedger)+"\n"),terminal_sha256:hash(JSON.stringify(terminalLedger)+"\n"),public_python_executed:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}