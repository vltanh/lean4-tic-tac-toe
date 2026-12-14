function verifyLast93CounterCandidate(u,optimized,literalFactory,candidate){
"use strict";
const C=Array.from({length:125},(_,p)=>[p/25|0,(p/5|0)%5,p%5]),B=C.map((_,p)=>p),id=c=>25*c[0]+5*c[1]+c[2],inside=c=>c.every(v=>v>=0&&v<5),lines=[];
for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){
 const d=[a,b,c];if(!d.some(v=>v)||d.find(v=>v)!==1)continue;
 for(const v of C){if(inside(v.map((v,j)=>v-d[j])))continue;const l=Array.from({length:5},(_,k)=>v.map((v,j)=>v+k*d[j]));if(l.every(inside))lines.push(l.map(id));}
}
u.ok(lines.length===109&&new Set(lines.map(l=>l.join(","))).size===109,"independent cube lines");
const won=marks=>lines.some(l=>l.every(p=>marks.includes(p))),sort=a=>a.slice().sort((a,b)=>a-b);
const x6=[0,1,60,90,91,120],o6=[4,20,30,31,33,62],x7=sort([...x6,93]),o7=sort([...o6,32]),x8=sort([...x7,34]),o8=sort([...o7,41]);
u.ok(!won(x6)&&!won(o6)&&!won(x7)&&!won(o7)&&!won(x8)&&!won(o8),"actual prefixes nonterminal");
const row=candidate.row,axis=row[1],masks=row[2];u.ok(u.same(row[0],o8)&&axis===0&&masks.length===5,"candidate exact handoff");
const children=[];for(const q of B)if(!x7.includes(q)&&!o7.includes(q)){
 const xx=sort([...x7,q]);u.ok(!won(xx),"X-before-O terminal check");
 if(q===34)children.push({X8:q,O8:41,terminal:false,handoff:true});
 else{u.ok(!xx.includes(34)&&won([...o7,34]),"actual immediate O win");children.push({X8:q,O8:34,terminal:"OWIN",winning_line:[30,31,32,33,34]});}
}
u.ok(children.length===111&&children.filter(c=>c.handoff).length===1,"complete X8 response domain");
function projection(p){const c=C[p],d=c.filter((_,j)=>j!==axis);return[c[axis],1<<(5*d[0]+d[1])];}
const support=B.filter(p=>{const[h,b]=projection(p);return!!(masks[h]&b);});
u.ok(support.every(p=>!x8.includes(p)&&!o8.includes(p)),"disjoint actual handoff support");
const live=lines.filter(l=>!l.some(p=>o8.includes(p))),local=Array.from({length:5},()=>[]),crossing=[];
for(const l of live){const h=C[l[0]][axis];if(l.every(p=>C[p][axis]===h)){let e=0;for(const p of l)e|=projection(p)[1];local[h].push(e&masks[h]);}else crossing.push(l);}
const games=[],literal=literalFactory(32768,30000000,40000);
for(let h=0;h<5;h++){
 const edges=[...new Set(local[h])].sort((a,b)=>a-b),r=optimized(edges.slice(),{nodes:500000,memo:250000,millis:30000}),before=literal.stats().calls,independent=literal.solve(edges);
 u.ok(r.result===true&&independent===true,"fresh optimized and literal local recurrence");
 games.push({plane:h,mask:masks[h],edges,optimized:{result:r.result,nodes:r.nodes,memo:r.memo,pairing:r.pairing},independent_literal_result:independent,literal_calls:literal.stats().calls-before});
}
const available=crossing.flatMap((l,j)=>[0,1].map(copy=>({line:j,copy,cells:l.filter(p=>!x8.includes(p)&&!o8.includes(p)&&!support.includes(p))}))).sort((a,b)=>a.cells.length-b.cells.length||a.line-b.line||a.copy-b.copy);
const owner=new Int16Array(125);owner.fill(-1);let seen;
function augment(j){for(const p of available[j].cells){if(seen.has(p))continue;seen.add(p);if(owner[p]<0||augment(owner[p])){owner[p]=j;return true;}}return false;}
for(let j=0;j<available.length;j++){seen=new Set();u.ok(augment(j),"independent crossing matching");}
const pairs=crossing.map((line,j)=>({line,cells:B.filter(p=>owner[p]>=0&&available[owner[p]].line===j)}));
u.ok(pairs.every(p=>p.cells.length===2)&&new Set(pairs.flatMap(p=>p.cells)).size===pairs.length*2,"two distinct cells per live crossing line");
return{format:"EXCEPTIONAL90-LAST93-COUNTER-POSITIVE-PEER-AUDIT-V1",candidate_only:true,complete_source:false,ordinary_source_accepted:false,source_validity_inherited:false,actual_X6:x6,actual_O6:o6,actual_X7:93,counter_O7:32,forced_X8:34,handoff_O8:41,actual_handoff_X:x8,actual_handoff_O:o8,row,independent_cube_line_count:lines.length,all_actual_prefixes_nonterminal:true,all_legal_X8_checked:children.length,immediate_OWIN_children:110,children,local_games:games,optimized_nodes:games.reduce((s,g)=>s+g.optimized.nodes,0),literal_stats:((s)=>({calls:s.calls,misses:s.misses,hits:s.hits,memo:s.memo}))(literal.stats()),local_support_cells:support.length,crossing_line_count:crossing.length,crossing_pairs:pairs,remaining_callback_93_candidate_closed:true,original_endpoint_reads:0,refs_changed:false};
}
