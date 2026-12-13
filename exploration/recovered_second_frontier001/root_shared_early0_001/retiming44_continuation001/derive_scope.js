function deriveRetiming44Scope(u,refs){
"use strict";
const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s);
const fixed={mask_document:{bytes:41351,sha256:"ce5ef2f3527ad026750a73cbe8973869f44282c5aeb688f9b8eb022a899be7d7"},finite_candidate:{bytes:177719,sha256:"646a31aca4f7d0fd1f95845a7a61836da8915a7403e07f0d37d92b54af836771"},original011_index:{bytes:109046,sha256:"b09003ce647f11a53c6cbd07cd1dacba6314bd6fcac326fd47543bff12475bfe"},targets:{bytes:11728,sha256:"1ce94814f73ca99f7f3a96afc86256def39dda701f0b80ace825953344433cf7"},pool012:{bytes:301923,sha256:"5970afbaba218a598b0dfd7e4e560b8390b8d9137b1c2b24cf5303338cf8ddb8"}};
const v={};for(const[k,p]of Object.entries(fixed)){u.checked(u.bytes(refs[k]),p,512*1024);v[k]=u.parse(refs[k]);}
const mask=u.b64decode(v.mask_document.base64);u.checked(mask,{bytes:30864,sha256:"78fb1f5ffe15a4130014c201d246cef9fa1aafb2b05f8d8269f95ae514d2ee36"},30864);ok(mask[mask.length-1]>>>1===0,"Mask padding");
const Q=Array.from({length:125},(_,i)=>i),B=[0,1,60,120],B3=[0,1,120],O5=[4,31,33,62,91],O6=[4,30,31,33,62,91],M6=[4,31,33,60,62,91],sort=a=>a.slice().sort((a,b)=>a-b);
const V=Q.filter(p=>!B.includes(p)&&!O6.includes(p)),VG=Q.filter(p=>!B3.includes(p)&&!O5.includes(p)),VM=Q.filter(p=>!B3.includes(p)&&!M6.includes(p)),r=new Map(V.map((p,i)=>[p,i])),rg=new Map(VG.map((p,i)=>[p,i])),rm=new Map(VM.map((p,i)=>[p,i]));
const c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6,c4=n=>n*(n-1)*(n-2)*(n-3)/24;
const idx=x=>{const a=sort(x.filter(p=>!B.includes(p)).map(p=>r.get(p)));return a[0]+c2(a[1])+c3(a[2]);};
const gi=x=>{const a=sort(x.filter(p=>!B3.includes(p)).map(p=>rg.get(p)));return a[0]+c2(a[1])+c3(a[2]);};
const mi=x=>{const a=sort(x.filter(p=>!B3.includes(p)).map(p=>rm.get(p)));return a[0]+c2(a[1])+c3(a[2])+c4(a[3]);};
const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5,L=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const x=xyz(a),y=xyz(z),d=y.map((v,j)=>v-x[j]);if(d.some(v=>v%4))continue;const step=d.map(v=>v/4);if(step.some(v=>Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2]));}
ok(L.length===109&&V.length===115&&VG.length===117&&VM.length===116,"Independent geometry");
const live=(x,o)=>L.filter(l=>!l.some(p=>o.includes(p))),won=x=>L.some(l=>l.every(p=>x.includes(p))),holes=(x,o)=>sort([...new Set(live(x,o).filter(l=>l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))]),max=(x,o)=>Math.max(...live(x,o).map(l=>l.filter(p=>x.includes(p)).length));
const C=v.finite_candidate;ok(C.format==="ALTERNATE30-FORCED-FINITE-CANDIDATES-V1"&&C.candidate_only===true&&C.complete_source===false&&C.entries.length===26,"Pending26 candidate only");
eq(C.frame.base_x,B,"Broad base");eq(C.frame.before_o,O6,"Broad O");eq(C.frame.variables,V,"Broad variables");
const entries=new Map(C.entries.map(e=>[e.index,e])),extra=new Set(entries.keys()),selected=i=>!!(mask[i>>>3]&(1<<(i&7)));
for(const e of C.entries){eq(idx(e.node.x),e.index,"Exact finite root index");eq(holes(e.node.x,O6),[e.reply],"Exact forced O7");eq(e.node.o,sort(O6.concat(e.reply)),"Finite starting board");ok(!selected(e.index)&&!won(e.node.x),"Disjoint nonwinning finite root");}
const before=[],after=[],afterFour=[],census=[],four=new Set([748,1369,1438,246903]);
for(let j=1;j<115;j++)for(let i=0;i<j;i++){
 const x=sort(B.concat(V[i],V[j])),index=i+c2(j);if(x.includes(90))continue;
 const moves=Q.filter(p=>!x.includes(p)&&!O6.includes(p)),missing=moves.map(p=>idx(x.concat(p))).filter(i=>!selected(i));
 ok(moves.length===113,"113 H6 interfaces");
 if(!missing.length)before.push(index);
 if(missing.every(k=>extra.has(k)))after.push(index);
 if(missing.every(k=>extra.has(k)||four.has(k)))afterFour.push(index);
 census.push([index,missing.length,missing.filter(k=>!extra.has(k)).length,missing.filter(k=>!extra.has(k)&&!four.has(k)).length]);
}
eq(before,after,"Pending26 yields no new full H6 roots");eq(before,afterFour,"Four extra books yield no new full H6 roots");ok(before.length===341,"Exactly341 direct complete H6 roots");
const wins=L.filter(l=>!l.some(p=>O5.includes(p)||p===60)&&new Set(B3.concat(l)).size<=7).map(l=>sort([...new Set(B3.concat(l))]));
ok(wins.length===11&&wins.every(x=>x.length===7),"Exact11 excluded main60 X7 wins");
const records=[];for(const x7 of wins)for(const q of x7.filter(p=>!B3.includes(p))){const x6=x7.filter(p=>p!==q);records.push({H6_index:gi(x6),x6,reply_O6:q});}
records.sort((a,b)=>a.H6_index-b.H6_index);ok(records.length===44&&new Set(records.map(r=>r.H6_index)).size===44,"44 distinct retimed roots");
const main60Edges=[],broadEdges=[];let earlierOWin=0;
for(const row of records){
 const x=row.x6,q=row.reply_O6,actualO6=sort(O5.concat(q));eq(holes(x,O5),[q],"Actual unique O6 hole");ok(!won(x)&&!won(actualO6)&&!x.includes(30)&&!x.includes(60)&&q!==30&&q!==60,"Earlier terminal and move legality");
 const moves=Q.filter(p=>!x.includes(p)&&!actualO6.includes(p));ok(moves.length===113,"113 actual retiming interfaces");
 for(const p of moves){
  const xx=sort(x.concat(p));ok(!won(xx),"Actual X7 is nonwinning");
  if(p!==60){
   eq(holes(xx,M6),[q],"Virtual main60 forced reply q");ok(!xx.some(p=>M6.includes(p)),"Virtual main60 legal board");
   const actual=sort(actualO6.concat(60)),virtual=sort(M6.concat(q));eq(actual,virtual,"Exact main60 post-O7 board");
   main60Edges.push([row.H6_index,p,mi(xx),q]);if(won(actual))earlierOWin++;
  }else{
   eq(holes(xx,O6),[q],"Virtual broad forced reply q");ok(!xx.some(p=>O6.includes(p)),"Virtual broad legal board");
   eq(sort(actualO6.concat(30)),sort(O6.concat(q)),"Exact broad post-O7 board");
   row.broad_H7_index=idx(xx);row.direct=selected(row.broad_H7_index);row.pending26=extra.has(row.broad_H7_index);row.new_four_candidate=four.has(row.broad_H7_index);
   broadEdges.push([row.H6_index,60,row.broad_H7_index,q]);
  }
 }
}
ok(main60Edges.length===4928&&broadEdges.length===44&&earlierOWin===0,"Exact retiming interface split");
const missing=records.filter(r=>!r.direct&&!r.pending26),gaps=[];
for(const row of missing){
 const base="exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery011/runs/actions-49093942304-1/forced_"+row.broad_H7_index+"/";
 const cp=base+"candidates.json",rp=base+"report.json",ip=v.original011_index.files;ok(ip[cp]&&ip[rp],"Original011 pair");
 for(const path of[cp,rp])u.checked(u.bytes(refs.files[path]),ip[path],65536);
 const t=u.parse(refs.files[cp]),report=u.parse(refs.files[rp]),bits=u.b64decode(t.unknown_bitset.base64);u.checked(bits,t.unknown_bitset,14);ok(bits.length===14&&bits[13]>>>7===0,"111-bit original gap bound");
 eq(t.frame.base_x,sort(row.x6.concat(60)),"Actual forced H7 X");eq(t.frame.before_o,sort(O6.concat(row.reply_O6)),"Actual forced O7");eq(t.frame.variables,Q.filter(p=>!t.frame.base_x.includes(p)&&!t.frame.before_o.includes(p)),"111 actual X8 variables");
 const unknown=Array.from({length:111},(_,i)=>i).filter(i=>bits[i>>>3]&(1<<(i&7)));ok(unknown.length===report.unknown&&unknown.length===t.unknown_bitset.set_bits,"Original candidate gap census");
 gaps.push({H7_index:row.broad_H7_index,forced_O7:row.reply_O6,frame:t.frame,unknown_indices:unknown,unknown_X8:unknown.map(i=>t.frame.variables[i]),candidate:ip[cp],report:ip[rp]});
}
ok(gaps.length===22&&gaps.reduce((n,r)=>n+r.unknown_X8.length,0)===190,"22 initial parents/190 gaps");
const target=v.targets;ok(target.format==="RETIMING44-013-TARGETS-V1"&&target.active_parents.length===18&&target.diagnostic_unknown_H8===117,"Frozen refined target");
const counter=[],hist={32:{},34:{}};
for(const entry of target.entries){
 const old=gaps.find(g=>g.H7_index===entry.H7_index);ok(old,"Refined target was missing");eq(entry.frame,old.frame,"Same actual frame");
 for(const p of entry.unknown_X8){
  ok(old.unknown_X8.includes(p),"Subset of original residual");
  const x=sort(entry.frame.base_x.concat(p)),o=entry.frame.before_o;ok(max(x,o)<=3&&!x.includes(32)&&!x.includes(34),"Quiet H8/free endpoints");
  const orientations=[];
  for(const a of[32,34]){
   const b=66-a,oo=sort(o.concat(a)),xx=sort(x.concat(b)),free=Q.filter(z=>!x.includes(z)&&!oo.includes(z));
   ok(free.length===109&&free.includes(b),"109 X9 interfaces");
   for(const z of free)if(z!==b){ok(!won(x.concat(z))&&won(oo.concat(b)),"108 legal actual O9 wins");}
   const m=max(xx,oo);ok(m<=3,"Forced X9 remains quiet");hist[a][m]=(hist[a][m]||0)+1;
   orientations.push({O8:a,forced_X9:b,base_x9:xx,before_o8:oo,live_max:m,actual_OWIN_branches:108});
  }
  counter.push({H7_index:entry.H7_index,X8:p,orientations});
 }
}
ok(counter.length===117,"117 fixed continuation targets");
const replies={};for(const row of v.pool012.supports){const q=row[0].filter(p=>!v.pool012.frame.before_o.includes(p));ok(q.length===1,"012 final O8");replies[q[0]]=(replies[q[0]]||0)+1;}
const required=sort([...new Set(target.entries.map(e=>e.forced_O7))]),compatible=Object.entries(replies).filter(([p])=>required.includes(Number(p))).reduce((n,[p,m])=>n+m,0);ok(compatible===0,"No exact012 final-O8 donor");
return {format:"RETIMING44-COMPLETION-PLAN-V1",candidate_only:true,complete_source:false,inputs:fixed,
ordinary_O30_H6:{before:341,with_pending26:341,with_extra_four:341,no_new_complete_roots:true,census:u.rawMeta(u.bytes(u.encoded(census)))},
retiming:{roots:44,main60_interfaces:4928,broad_interfaces:44,earlier_X_or_O_wins:0,main60_transcript:u.rawMeta(u.bytes(u.encoded(main60Edges))),broad_transcript:u.rawMeta(u.bytes(u.encoded(broadEdges))),direct_roots:records.filter(r=>r.direct).length,pending26_roots:records.filter(r=>r.pending26).length,new_four_candidates:records.filter(r=>r.new_four_candidate).length,records},
original011_gaps:gaps,initial_unknown_H8:190,refined_active_parents:target.active_parents,refined_unknown_H8:117,
ordinary_counter:{callbacks_per_node:109,OWIN_deviations_per_node:108,OWIN_deviations_all117:12636,forced_H9_targets:117,quiet_histogram:hist,targets:counter},
pool012:{rows:v.pool012.supports.length,reply_counts:replies,required_forced_replies:required,exact_final_O8_compatible_rows:compatible,retargeted_masks_require_fresh_local_checks:true},
fresh_local_games:false,fresh_public_runtime:false,finite_source_validity_adopted:false,new_partial_wrapper_recommended:false,whole44_branch_completion_goal:true,whole_H6_router_complete:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}
