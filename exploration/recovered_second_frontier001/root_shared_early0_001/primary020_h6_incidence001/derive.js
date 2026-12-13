function derivePrimary020H6Incidence(u,refs){
"use strict";
const PIN={"before019":{"bytes":335382,"sha256":"203110cccc164f27cfe8f78191b0b549e2d4814b5329f03a211fc485ab507fad"},"mapping":{"bytes":484327,"sha256":"841947e0f1559821f151d4bb6c6e4705a863d45c9e11339980d3d6e0b7b52481"},"prior_union":{"bytes":262108,"sha256":"c856d301531deef1cb6fe94a20938942bab7855300d825b21c3faa4181a8db40"},"repair004":{"bytes":42309,"sha256":"3ba64e059c4abd06ae7bdd38bc22206f8e9360ed1b6424a51322e5bded5c8571"},"target":{"bytes":81393,"sha256":"d4a9a83e53ca81d75deeb2288d0e398bc355ec216af1f2d3e507009906cb45e6"},"union":{"bytes":469377,"sha256":"d6746caeb24d7a648d4c2f7a3ec53df9c40c9cb1a2c59d901db96cbdb0b560c9"},"before020":{"bytes":417936,"sha256":"1c61659530d79832795c363eb8684366f02ff0a715d1564d27e13fe4aa3696a3"}};
u.ok(u.same(Object.keys(refs).sort(),Object.keys(PIN).sort()),"exact reference keys");
const a={};for(const k of Object.keys(PIN)){u.checked(u.bytes(refs[k]),PIN[k]);a[k]=u.parse(refs[k]);}
const C=(n,k)=>k===1?n:k===2?n*(n-1)/2:k===3?n*(n-1)*(n-2)/6:1;
const sort=xs=>[...xs].sort((x,y)=>x-y),same=(x,y,m)=>u.ok(u.same(x,y),m);
const cells=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],o5=[4,31,33,62,91],o6=[4,30,31,33,62,91],o7=[4,30,31,32,33,62,91];
const free=(x,o)=>cells.filter(p=>!x.includes(p)&&!o.includes(p));
const v6=free([0,1,120],o5),v7=free(base,o6),v8=free([...base,34],o7);
const rank=(xs,vs)=>sort(xs.map(p=>{const k=vs.indexOf(p);u.ok(k>=0,"rank domain");return k;})).reduce((z,k,i)=>z+C(k,i+1),0);
const f6={base_x:[0,1,120],before_o5:o5,degree:3,raw:C(v6.length,3),variables:v6};
const f7={base_x:base,before_o:o6,degree:3,raw:C(v7.length,3),variables:v7};
const f8={base_x:[0,1,34,60,120],before_o:o7,degree:3,name:"alternate30_counter32_h8",raw:C(v8.length,3),variables:v8};
same(a.mapping.H6_frame,f6,"H6 frame");same(a.mapping.H7_frame,f7,"H7 frame");same(a.mapping.H8_frame,f8,"H8 frame");
for(const k of ["prior_union","repair004","before019","before020","union","target"]){same(a[k].frame,f8,k+" frame");u.ok(a[k].candidate_only===true&&a[k].complete_source===false,k+" proposal boundary");}
const readMask=(q,count,label)=>{u.ok(q.encoding==="LSB0-COLEX-BITSET-V1"&&q.universe===234136&&q.bytes===29267&&(label==="target60395"?!Object.prototype.hasOwnProperty.call(q,"set_bits"):q.set_bits===count),label+" shape");const b=u.b64decode(q.base64);u.checked(b,q,29267);let n=0;for(const z of b)for(let j=0;j<8;j++)n+=z>>j&1;u.ok(n===count,label+" popcount");return b;};
const prior=readMask(a.prior_union.unknown_bitset,3363,"prior3363"),old=readMask(a.repair004.unknown_bitset,3337,"prior3337"),before019=readMask(a.before019.unknown_bitset,1670,"before019"),before020=readMask(a.before020.unknown_bitset,945,"before020"),now=readMask(a.union.unknown_bitset,476,"current476"),target=readMask(a.target.target_mask,60395,"target60395");
u.ok(a.union.target_count===7133&&a.union.candidate_covered_targets===6657&&a.union.unknown_targets===476&&a.union.full60395_candidate_covered===59919,"union scalars");
const has=(m,i)=>m[i>>3]>>(i&7)&1;
for(let i=0;i<234136;i++){u.ok(!has(now,i)||has(before020,i),"new residual subset before020");u.ok(!has(before020,i)||has(before019,i),"before020 subset before019");u.ok(!has(before019,i)||has(old,i),"before019 subset prior3337");u.ok(!has(old,i)||has(prior,i),"prior3337 subset3363");u.ok(!has(prior,i)||has(target,i),"prior residual subset target");}
const lines=[],dirs=[];
for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz],first=d.find(x=>x!==0);if(first!==1)continue;dirs.push(d);
 for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
  const pts=Array.from({length:5},(_,k)=>[x+k*dx,y+k*dy,z+k*dz]);
  if(pts.every(p=>p.every(v=>v>=0&&v<5)))lines.push(pts.map(p=>25*p[0]+5*p[1]+p[2]));
 }
}
u.ok(dirs.length===13&&lines.length===109&&new Set(lines.map(x=>JSON.stringify(x))).size===109,"independent ordinary lines");
const won=x=>lines.some(l=>l.every(p=>x.includes(p))),liveMax=(x,o)=>Math.max(0,...lines.filter(l=>!l.some(p=>o.includes(p))).map(l=>l.filter(p=>x.includes(p)).length));
u.ok(liveMax(base,o6)===1,"base O30-live max one");
const h6=new Map,byPair=[];let pairIndex=0;
for(let j=1;j<v7.length;j++)for(let i=0;i<j;i++,pairIndex++){
 const pair=[v7[i],v7[j]],x=sort([...base,...pair]),id=rank([60,...pair],v6);
 u.ok(!won(x)&&!x.includes(30)&&x.length===6,"actual H6 legality");
 const row={id,pairIndex,pair,x,baseline:0,after50:0,prior:0,old:0,before019:0,before020:0,current:0,targets:[]};
 u.ok(!h6.has(id),"unique H6 root");h6.set(id,row);byPair.push(row);
}
u.ok(pairIndex===6555&&h6.size===6555,"full broad H6 domain");
const historical=new Map;for(const r of a.mapping.residual_rows){u.ok(Array.isArray(r)&&r.length===9&&!historical.has(r[0]),"historical residual shape");historical.set(r[0],r);}
u.ok(historical.size===7133,"historical residual size");
const currentRows=[],removed=[],hard=[],histH7={},histH8={};let index=0,seenHistorical=0;
for(let k=2;k<v8.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++,index++){
 const triple=[v8[i],v8[j],v8[k]],p7=rank(triple,v7);
 const predecessors=triple.map((_,q)=>rank([60,...triple.filter((_,r)=>r!==q)],v6));
 const historicalRow=historical.get(index);
 if(historicalRow){same(historicalRow.slice(0,8),[index,p7,...triple,...predecessors],"historical actual-board/colex mapping");u.ok(historicalRow[8]===0||historicalRow[8]===1,"historical repair bit");seenHistorical++;for(const p of predecessors){const r=h6.get(p);u.ok(!!r,"H6 predecessor");r.baseline++;r.after50+=historicalRow[8];}}
 if(has(prior,index)||has(old,index)||has(before019,index)||has(before020,index)||has(now,index))u.ok(!!historicalRow,"residual has historical target");
 for(const p of predecessors){const r=h6.get(p);if(has(prior,index))r.prior++;if(has(old,index))r.old++;if(has(before019,index))r.before019++;if(has(before020,index))r.before020++;if(has(now,index)){r.current++;r.targets.push(index);}}
 if(has(before020,index)&&!has(now,index))removed.push(index);
 if(!has(now,index))continue;
 const x7=sort([...base,...triple]),x8=sort([...x7,34]);
 u.ok(x7.length===7&&x8.length===8&&!triple.some(p=>[32,34,90].includes(p)),"current counter frame");
 const m7=liveMax(x7,o6),m8=liveMax(x8,o7);
 u.ok(m7<=3&&m8<=3&&!won(x7)&&!won(x8),"quiet actual counter parent and continuation");
 u.ok(!won(o7)&&won(sort([...o7,34])),"actual missing-endpoint OWIN");
 histH7[m7]=(histH7[m7]||0)+1;histH8[m8]=(histH8[m8]||0)+1;
 currentRows.push([index,p7,...triple,...predecessors]);
 if(triple.includes(20)&&triple.includes(100))hard.push(index);
}
u.ok(index===234136&&seenHistorical===7133&&currentRows.length===476&&removed.length===469&&hard.length===100,"exact current and prior domain counts");
same(a.mapping.H6_rows,byPair.map(r=>[r.id,r.pairIndex,...r.pair,r.baseline,r.after50]),"all6555 historical H6 entries independently derived");
const clear=field=>byPair.filter(r=>r[field]===0).map(r=>r.id).sort((a,b)=>a-b);
const histogram=field=>{const out={};for(const r of byPair)out[r[field]]=(out[r[field]]||0)+1;return out;};
const clearNow=clear("current"),clearOld=clear("old"),clearBaseline=clear("baseline"),newly=byPair.filter(r=>r.before020>0&&r.current===0).map(r=>r.id).sort((a,b)=>a-b);
u.ok(clearBaseline.length===2552&&clear("after50").length===2572&&clear("prior").length===3671&&clearOld.length===3687&&clear("before019").length===5045&&clear("before020").length===5652&&clearNow.length===5957&&newly.length===305,"independent earlier-root census");
u.ok(byPair.reduce((s,r)=>s+r.current,0)===1428,"three legal H6 predecessors per residual");
const xym=p=>{const x=Math.floor(p/25),y=Math.floor(p/5)%5,z=p%5;return 25*y+5*x+z;};
same(sort(base.map(xym)),base,"XY base");same(sort(o7.map(xym)),o7,"XY O7");u.ok(xym(34)===34,"XY X8 endpoint");
const orbitKeys=new Set,fixed=[],hardSet=new Set(hard);
for(const r of currentRows){const image=rank(r.slice(2,5).map(xym),v8);u.ok(has(now,image),"residual XY closure");orbitKeys.add(Math.min(image,r[0]));if(image===r[0])fixed.push(image);}
u.ok(2*orbitKeys.size-fixed.length===476,"current XY orbit count identity");
const rows=currentRows.map(r=>{const ids=r.slice(5,8),counts=ids.map(p=>h6.get(p).current),closing=ids.filter((p,i)=>counts[i]===1);return [r[0],r[1],...r.slice(2,5),closing,counts];});
const priorityCompare=(x,y)=>(Number(hardSet.has(x[0]))-Number(hardSet.has(y[0])))||(y[5].length-x[5].length)||(Math.min(...x[6])-Math.min(...y[6]))||(x[6].reduce((s,n)=>s+n,0)-y[6].reduce((s,n)=>s+n,0))||(x[0]-y[0]);
rows.sort(priorityCompare);
const scan=rows.map(r=>r[0]);same(sort(scan),sort(currentRows.map(r=>r[0])),"priority exact target permutation");same(sort(scan.slice(-100)),hard,"hard100 placed last");
const closingTargets=rows.filter(r=>r[5].length),oneGapRoots=byPair.filter(r=>r.current===1).map(r=>r.id).sort((a,b)=>a-b);
same(sort(closingTargets.flatMap(r=>r[5])),oneGapRoots,"one-gap root incidence exact once");
const hardRoot=h6.get(131268);u.ok(hardRoot.current===100&&u.same(hardRoot.pair,[20,100]),"hard H6 root remains");
const hardParents=new Set;for(const r of currentRows)if(hardSet.has(r[0]))for(const p of r.slice(5,8))hardParents.add(p);
u.ok(hardParents.size===201,"hard100 distinct pair predecessors");
const inputPins=Object.fromEntries(Object.entries(PIN).map(([k,p])=>[k,p]));
const report={format:"PRIMARY020-H6-INCIDENCE-REPORT-V1",candidate_only:true,complete_source:false,concrete_Lean_instance:false,ordinary_opening_complete:false,
 scope:"Geometry and candidate residual incidence only. Full earlier-root completion remains conditional on accepted providers for every selected continuation.",
 input_pins:inputPins,frames:{H6:f6,H7:f7,H8:f8},independent_geometry:{ordinary_lines:109,directions:13,O30_live_fixed_base_max:1,H6_roots:6555,H6_legal_X7_interfaces:6555*113,historical_H6_entries_checked:6555,historical_H8_to_H6_entries_checked:7133,current_H7_live_max_histogram:histH7,current_H8_live_max_histogram:histH8},
 residual:{before020:945,after020:476,removed:469,mask:u.pin(a.union.unknown_bitset),actual_H6_incidences:1428,blocked_H6_roots:598,conditional_clear_H6_roots:5957,newly_conditional_clear_vs945:305,newly_conditional_clear_vs1670:912,newly_conditional_clear_vs3337:2270,newly_conditional_clear_vs7133:3405,XY_orbits:orbitKeys.size,XY_fixed_targets:fixed},
 H6_gap_histogram:histogram("current"),prior_H6_gap_histogram:histogram("before020"),conditional_closed_roots:clearNow,newly_conditional_closed_roots:newly,one_gap_H6_roots:oneGapRoots,
 immediate_one_target_closures:{targets:closingTargets.length,H6_roots:oneGapRoots.length,target_histogram:closingTargets.reduce((o,r)=>(o[r[5].length]=(o[r[5].length]||0)+1,o),{})},
 hard20_100:{H6_index:131268,X6:hardRoot.x,remaining_targets:hard,distinct_H6_predecessors:201,other_pair_predecessors:200,H6_roots:sort([...hardParents]).map(p=>[p,h6.get(p).current,h6.get(p).targets.filter(t=>hardSet.has(t)).length]),early24_effect:"An accepted early-O6=24 controller at H6 131268 removes this one H6 obligation only; the 100 original-O6=30 H7 parents remain obligations for their other 200 H6 predecessors."},
 residual_target_indices:sort(currentRows.map(r=>r[0])),removed_target_indices:removed,claims:{actual_X7_counter_safety_geometry_checked:true,fresh_crossing_matching_repeated:false,fresh_public_or_native_execution:false,source_validity_adopted:false}};
const mapping={format:"PRIMARY020-H6-INCIDENCE-MAP-V1",candidate_only:true,complete_source:false,input_pins:inputPins,H6_frame:f6,H7_frame:f7,H8_frame:f8,
 H6_columns:["H6_index","O30_pair_index","variable0","variable1","remaining7133","remaining3337","remaining1670","remaining945","remaining476"],
 H6_rows:byPair.map(r=>[r.id,r.pairIndex,...r.pair,r.baseline,r.old,r.before019,r.before020,r.current]),
 residual_columns:["H8_index","H7_index","variable0","variable1","variable2","H6_without_variable0","H6_without_variable1","H6_without_variable2"],
 residual_rows:currentRows};
const priorities={format:"PRIMARY020-H6-PRIORITIES-V1",candidate_only:true,complete_source:false,input_pins:inputPins,target_count:476,
 columns:["H8_index","H7_index","variable0","variable1","variable2","closing_H6_indices","current_H6_gap_counts"],rows,scan_order:scan,conditional_closed_roots:clearNow,
 ordering:"Hard20/100 last; otherwise more immediately closed H6 roots first, then minimum predecessor gap, then sum of predecessor gaps, then H8 colex index.",
 hard20_100_last:hard,one_gap_H6_roots:oneGapRoots};
return {report:u.encoded(report),mapping:u.encoded(mapping),priorities:u.encoded(priorities)};
}
