function assembleRemainingFourComplete(u,g,makeLocal,refs){
"use strict";const{ok,same,parse,bytes,rawMeta}=u,eq=(a,b,m)=>ok(same(a,b),m);
function py(v){if(Array.isArray(v))return"["+v.map(py).join(",")+"]";if(v&&typeof v==="object")return"{"+Object.keys(v).sort().map(k=>JSON.stringify(k)+":"+py(v[k])).join(",")+"}";ok(v===null||typeof v==="string"||typeof v==="boolean"||Number.isSafeInteger(v),"Canonical value");return JSON.stringify(v);}
const enc=v=>py(v)+"\n",pins={four:[21200,"91c49751246b4b89eaebc5afed6ced4c7688dcdac1beed1de04496ce0090532c"],positive24:[20788,"cbb0b18b4703e18b0bc8f1d4e624a2312e8429cf44ebe3bc0d76aa7508e1fb78"],pool012:[301923,"5970afbaba218a598b0dfd7e4e560b8390b8d9137b1c2b24cf5303338cf8ddb8"],pool016:[445267,"58b5d3f90e184cfd3d5f21a0af74046d398788c29662df3b72a18fac0508e61b"],
repair0:[1721,"fea4ab5fb7f48d86c36713f272d06797375e52c5b2f402dc9f2c2a7785cfbdd8"],repair1:[1964,"c17a5a4922297dad582231b3eca629302c9bbd60b83ee4f09629713a64947431"],repair2:[1723,"c67ff980487c8ca4a4411ac4da64f38e2f59caca55bc1c75dc07a55e633d00eb"],repair3:[1714,"cb9a008182cb6ad0963ab4a743daac842e97f5e97ecfb2a7c1bb70fbb8fe8a79"],
original39460:[3402,"40bf58d0c2f69c8cece8a6a245faf9c7858ea5fff61d2555d1701a52adb2d6ef"],original122063:[3664,"c659896fe28d476ca3376683d54142285318be5b92826ba11f376815be3b5586"],original124058:[3584,"37528ec44b31a4669b52308f5de396bd1d0829ba3612740365de08d6ae1a7910"],original169583:[3238,"1a38c32461bc380d1f1637b615c1b9f77356afaeb3a3225dc3931ef40518f3e7"]};
for(const[k,[n,h]]of Object.entries(pins))eq(rawMeta(bytes(refs[k])),{bytes:n,sha256:h},"Frozen "+k);
const four=parse(refs.four),old=parse(refs.positive24),pool012=parse(refs.pool012),pool016=parse(refs.pool016),repairs=[0,1,2,3].map(i=>parse(refs["repair"+i]));
eq(four.entries.map(e=>e.H7_index),[39460,122063,124058,169583],"Exact four roots");
const original=Object.fromEntries(four.entries.map(e=>[e.H7_index,parse(refs["original"+e.H7_index])]));
for(const f of four.entries){ok(f.supports.length===f.origins.length,"Retained H8 origins");for(let i=0;i<f.supports.length;i++){const o=f.origins[i];ok(o.kind==="current011"&&["identity","XY"].includes(o.motion),"Original H8 kind");const row=original[o.H7_index].supports[o.row_index];ok(row,"Original H8 row");eq(o.motion==="identity"?row:g.transform(row),f.supports[i],"Exact original011 or XY H8 row");}}
const all=[...old.entries,...repairs.flatMap(r=>{ok(r.positive&&r.XY_image&&r.local_unknown===0,"Complete repaired pair");return[r.positive,r.XY_image];})],byKey=new Map();
for(const e of all){const key=e.H7_index+":"+e.historical_X8;ok(!byKey.has(key),"Unique H9 target");byKey.set(key,e);}ok(byKey.size===32,"All32 H9 continuations");
function normalized(e,depth=0){ok(depth<=2,"Origin depth");let o=e.origin,base=null;
if(o.source_file){const z=o.original;if(o.source_file==="old_positive")return{source:"pool012",source_row:z.source_row,motion:z.motion,added_support_cells:[]};
if(z.source==="XY_of_current_positive"){base=old.entries.find(v=>v.H7_index===z.parent&&v.historical_X8===z.historical_X8);ok(base,"Prior XY origin");const n=normalized(base,depth+1);return{...n,motion:n.motion==="XY"?"identity":"XY",added_support_cells:n.added_support_cells.map(g.xy)};}
o=z;}
if(o.source==="XY_of_repaired_positive"){base=repairs.map(r=>r.positive).find(v=>v.H7_index===o.parent&&v.historical_X8===o.historical_X8);ok(base,"Repaired XY origin");const n=normalized(base,depth+1);return{...n,motion:n.motion==="XY"?"identity":"XY",added_support_cells:n.added_support_cells.map(g.xy)};}
ok(o.source==="compact016"||o.source==="own_H8","Selected origin kind");
return{source:o.source==="compact016"?"pool016":"retained_H8",source_row:o.source_row,...(o.source==="own_H8"?{source_parent:e.H7_index}:{}),motion:"identity",added_support_cells:e.added_support_cells??[]};
}
const h9Origins=[],entries=[];for(const f of four.entries){const book={},x7=f.frame.base_x,o7=f.frame.before_o;ok(f.frame.variables.length===111&&f.proposal_selector.length===111,"H8 selection size");
for(let j=0;j<111;j++){const xp=f.frame.variables[j],token=f.proposal_selector[j],x8=g.sort([...x7,xp]);
if(token){ok(Number.isInteger(token)&&token>0&&token<=f.supports.length,"H8 token");const row=f.supports[token-1],q=row[0].find(p=>!o7.includes(p));eq(row[0],g.sort([...o7,q]),"Exact O8");book[String(xp)]=[q,[row[1],row[2].slice()]];continue;}
const e=byKey.get(f.H7_index+":"+xp);ok(e,"H9 target fully supplied");const endpoint=e.O8,forced=e.forced_X9;ok([32,34].includes(endpoint)&&endpoint+forced===66,"Counter orientation");
const before=g.sort([...o7,endpoint]),x9=g.sort([...x8,forced]);eq(e.x9,x9,"Actual X9");eq(e.before_o8??e.frame.before_o,before,"Actual O8");
const origin=normalized(e),source=origin.source==="retained_H8"?four.entries.find(v=>v.H7_index===origin.source_parent).supports[origin.source_row]:(origin.source==="pool012"?pool012:pool016).supports[origin.source_row];
ok(source,"Literal donor row");const mapped=origin.motion==="XY"?g.transform(source):source,oo=g.sort([...new Set([...mapped[0],...before])]);ok(oo.length===9,"Added actual O marks");
const masks=mapped[2].slice(),axis=mapped[1];for(const p of [...x9,...oo]){const ij=g.C[p].filter((_,k)=>k!==axis);masks[g.C[p][axis]]&=~(1<<(5*ij[0]+ij[1]));}
for(const p of origin.added_support_cells){ok(!x9.includes(p)&&!oo.includes(p),"Repair adds only an actual free cell");const ij=g.C[p].filter((_,k)=>k!==axis);masks[g.C[p][axis]]|=1<<(5*ij[0]+ij[1]);}
eq([oo,axis,masks],e.row,"Exact donor crop and bounded mask repair");
const q=e.row[0].find(p=>!before.includes(p)),nested={x:x8,o:before,book:{},unknown:[]};
for(const next of g.B.filter(p=>!x8.includes(p)&&!before.includes(p)))nested.book[String(next)]=next===forced?[q,[axis,masks.slice()]]:[forced,"OWIN"];
book[String(xp)]=[endpoint,nested];h9Origins.push({H7_index:f.H7_index,historical_X8:xp,O8:endpoint,forced_X9:forced,x9,before_o8:before,row:e.row,origin});
}
entries.push({index:f.H7_index,reply:f.forced_O7,node:{x:x7,o:o7,book,unknown:[]}});
}
const before6=[4,30,31,33,62,91],base=[0,1,60,120],vars=g.B.filter(p=>!before6.includes(p)&&!base.includes(p));
const choose=(n,k)=>{if(n<k)return 0;let v=1;for(let j=1;j<=k;j++)v=v*(n-j+1)/j;return v;};
const local=makeLocal(g,{maxStates:1500000,maxMillis:20000}),rowCache=new Set(),callbacks=[],perRoot=[];let matches=0;
function walk(index,node,x,o,path,stats){eq(node.x,x,"Exact finite X");eq(node.o,o,"Exact finite O");eq(node.unknown,[],"No unresolved finite edges");
ok(!g.won(x)&&!g.won(o)&&x.length===o.length&&!x.some(p=>o.includes(p)),"Nonterminal actual finite node");
const moves=g.B.filter(p=>!x.includes(p)&&!o.includes(p));eq(Object.keys(node.book).map(Number).sort((a,b)=>a-b),moves,"Every actual legal X move");stats.nodes++;stats.max_remaining=Math.max(stats.max_remaining,path.length+1);
for(const xp of moves){const pair=node.book[String(xp)];ok(Array.isArray(pair)&&pair.length===2,"Exact reply pair");const[q,child]=pair,xx=g.sort([...x,xp]);ok(!g.won(xx),"X win checked before O reply");ok(Number.isInteger(q)&&!xx.includes(q)&&!o.includes(q),"Legal actual reply");const oo=g.sort([...o,q]),next=[...path,xp];stats.callbacks++;
if(child==="OWIN"){ok(g.won(oo),"Actual O win leaf");stats.OWIN++;stats.terminals++;callbacks.push([index,next,q,"OWIN"]);continue;}
if(Array.isArray(child)){ok(child.length===2&&[0,1,2].includes(child[0])&&Array.isArray(child[1])&&child[1].length===5&&child[1].every(m=>Number.isInteger(m)&&m>=0&&m<(1<<25)),"Flat certificate shape");
const row=[oo,child[0],child[1]];ok(g.match(g.prepare(row,xx,o),xx),"Fresh actual pure crossing");matches++;const key=enc(row);if(!rowCache.has(key)){ok(local.check(row).result==="TRUE","Fresh selected local game");rowCache.add(key);}
stats.pure++;stats.terminals++;callbacks.push([index,next,q,"pure"]);continue;}
ok(child&&typeof child==="object"&&!g.won(oo)&&path.length===0,"Depth-two nonterminal only");callbacks.push([index,next,q,"finite"]);walk(index,child,xx,oo,next,stats);
}}
for(const e of entries){const x=e.node.x,marks=x.filter(p=>!base.includes(p));ok(marks.length===3&&base.every(p=>x.includes(p))&&!x.some(p=>before6.includes(p)),"Broad H7 frame");const index=marks.reduce((s,p,j)=>s+choose(vars.indexOf(p),j+1),0);ok(index===e.index,"Independent broad colex");
eq(g.status(x,before6).holes,[e.reply],"Necessary forced O7");eq(e.node.o,g.sort([...before6,e.reply]),"Actual root O7");const stats={roots:1,nodes:0,callbacks:0,terminals:0,pure:0,OWIN:0,max_remaining:0};walk(e.index,e.node,x,e.node.o,[],stats);perRoot.push({index:e.index,statistics:stats});}
const sums={roots:4,nodes:0,callbacks:0,terminals:0,pure:0,OWIN:0,max_remaining:2};for(const e of perRoot)for(const k of ["nodes","callbacks","terminals","pure","OWIN"])sums[k]+=e.statistics[k];
eq(sums,{roots:4,nodes:36,callbacks:3932,terminals:3900,pure:444,OWIN:3456,max_remaining:2},"Exact full four-book census");ok(matches===444,"Every pure binding matched");
const candidates={format:"FORCED-H7-FOUR-FINITE-CANDIDATES-V1",candidate_only:true,complete_source:false,base_x:base,before_o6:before6,literal_indices:entries.map(e=>e.index),entries,unknown_indices:[],source_validity_inherited:false};
const origins={format:"FORCED-H7-FOUR-CANDIDATE-ORIGINS-V1",candidate_only:true,complete_source:false,H8_retained_origins:four.entries.map(f=>({H7_index:f.H7_index,origins:f.origins})),H9_continuations:h9Origins,all_H8_rows_original011_or_XY:true,all_H9_rows_exact_donor_crops_and_repairs:true};
const statistics=local.stats();delete statistics.elapsed_ms;
const report={format:"FORCED-H7-FOUR-CANDIDATE-AUDIT-V1",candidate_only:true,complete_source:false,statistics:sums,per_root:perRoot,distinct_flat_rows:rowCache.size,fresh_actual_pure_matchings:matches,all_legal_callbacks_replayed:true,all_earlier_X_wins_checked:true,all_OWIN_leaves_actual:true,
callbacks_pin:rawMeta(bytes(enc(callbacks))),candidate_pin:rawMeta(bytes(enc(candidates))),origins_pin:rawMeta(bytes(enc(origins))),local_statistics:statistics,unknown_indices:[],native_or_public_python_execution:false,source_validity_inherited:false,complete_broad_H7_source:false,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
return{candidates,origins,report,candidate_utf8:enc(candidates),origins_utf8:enc(origins),report_utf8:enc(report)};
}
