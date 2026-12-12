(function() {
const g=(function(specs) {
const check=(v,m)=>{if(!v)throw Error(m||"assert")};
const board=Array.from({length:125},(_,i)=>i),B=[1,33,63,124],D=[0,31,62];
const sort=x=>[...x].sort((a,b)=>a-b),key=x=>sort(x).join(",");
function perm(a){return a.length?a.flatMap((x,i)=>perm(a.filter((_,j)=>i!==j)).map(b=>[x,...b])):[[]];}
const mm=new Map();
for(const r of perm([0,1,2,3,4]))if(r.every((x,i)=>r[4-i]===4-x))
for(const axes of perm([0,1,2]))for(let flip=0;flip<8;flip++){
 const m=board.map(p=>{const xyz=[Math.floor(p/25),Math.floor(p/5)%5,p%5];const q=axes.map((a,j)=>(flip>>j)&1?4-r[xyz[a]]:r[xyz[a]]);return 25*q[0]+5*q[1]+q[2];});mm.set(m.join(","),m);
}
const motions=[...mm.values()].sort((a,b)=>{for(let i=0;i<125;i++)if(a[i]!==b[i])return a[i]-b[i];return 0;});check(motions.length===192);
const lines=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const u=[Math.floor(a/25),Math.floor(a/5)%5,a%5],v=[Math.floor(b/25),Math.floor(b/5)%5,b%5],d=v.map((x,i)=>x-u[i]);if(!d.every(x=>[-4,0,4].includes(x)))continue;
 lines.push(Array.from({length:5},(_,i)=>25*(u[0]+i*d[0]/4)+5*(u[1]+i*d[1]/4)+u[2]+i*d[2]/4));
}
const lk=new Set(lines.map(key));check(lines.length===109);check(motions.every(m=>new Set(m).size===125&&lines.every(e=>lk.has(key(e.map(p=>m[p]))))));
const frames=new Map();
for(const s of specs)for(let mi=0;mi<motions.length;mi++){
 const m=motions[mi],bb=sort(s.base.map(p=>m[p])),oo=sort(s.before.map(p=>m[p]));
 if(!D.every(p=>oo.includes(p))||B.some(p=>oo.includes(p))||bb.filter(p=>!B.includes(p)).length>2)continue;
 const k=key(bb)+"|"+key(oo);
 if(!frames.has(k))frames.set(k,{base:bb,before:oo,need:bb.filter(p=>!B.includes(p)),setup:oo.filter(p=>!D.includes(p)),routes:[]});
 frames.get(k).routes.push({name:s.name,motion:mi});
}
return {board,B,D,lines,motions,frames:[...frames.values()].sort((a,b)=>key(a.before).localeCompare(key(b.before))||key(a.base).localeCompare(key(b.base)))};
})([]),{board,lines,motions}=g;
const assert=(v,m)=>{if(!v)throw Error(m||"assert")};
const key=x=>[...x].sort((a,b)=>a-b).join(","),eq=(a,b)=>key(a)===key(b);
const image=(x,m)=>[...x].map(p=>m[p]).sort((a,b)=>a-b);
const complement=(...sets)=>board.filter(p=>!sets.some(s=>s.includes(p)));
const maxLive=(x,o)=>Math.max(...lines.filter(e=>!e.some(p=>o.includes(p))).map(e=>e.filter(p=>x.includes(p)).length));
const status=(x,o)=>{
 const live=lines.filter(e=>!e.some(p=>o.includes(p))),holes=new Set(),tails=[];
 for(const e of live){const n=e.filter(p=>x.includes(p)).length;if(n===5)return {kind:"win",holes:[]};if(n===4)holes.add(e.find(p=>!x.includes(p)));if(n===3)tails.push(e.filter(p=>!x.includes(p)));}
 if(holes.size)return {kind:holes.size===1?"four":"double",holes:[...holes].sort((a,b)=>a-b)};
 return {kind:tails.some((t,i)=>tails.slice(0,i).some(u=>t.some(p=>u.includes(p))))?"fork":"quiet",holes:[]};
};
const B=[1,33,63,124],D=[0,31,62],O4=[0,31,62,93],O5=[0,4,31,62,93];
const F=[1,33,63,120,124],P=[0,4,20,31,62,93],N=[0,4,31,62,93,120];
const XY=board.map(p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5),M=motions[12],inv=[];
M.forEach((p,i)=>inv[p]=i);
assert(eq(image([4,33,62,91],M),O4));
assert(eq(image([0,4,33,62,91,124],M),N));
assert(eq(image([1,120],M),[1,124]));
assert(eq(image(F,XY),F)&&eq(image(O5,XY),O5)&&XY[20]===100);
assert(maxLive(B,O4)===1&&maxLive(F,O5)===2);
const pairCarriers=lines.filter(e=>!e.some(p=>D.includes(p))&&e.filter(p=>B.includes(p)).length>=2);
assert(pairCarriers.length===1&&eq(pairCarriers[0],[3,33,63,93,123]));
const variables=complement(F,P),rank=new Map(variables.map((p,i)=>[p,i]));
const normalVars=complement(B,N),normalRank=new Map(normalVars.map((p,i)=>[p,i]));
assert(variables.length===114&&normalVars.length===115);
const choose=(n,k)=>k===1?n:k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
const sourceIncidence=new Uint8Array(6441),normalIncidence=new Uint8Array(246905),sixthIncidence=new Uint8Array(114);
const sourceIndex=x=>x.filter(p=>!F.includes(p)).sort((a,b)=>a-b).reduce((v,p,k)=>v+choose(rank.get(p),k+1),0);
const normalIndex=x=>x.filter(p=>!B.includes(p)).sort((a,b)=>a-b).reduce((v,p,k)=>v+choose(normalRank.get(p),k+1),0);
const sourceCounts={quiet:0,four:0,fork:0,win:0,double:0},forced=[];let forcedChildren=0;
for(let j=1;j<114;j++)for(let i=0;i<j;i++){
 const x=[...F,variables[i],variables[j]].sort((a,b)=>a-b),index=i+choose(j,2),s=status(x,P);
 assert(sourceIndex(x)===index);sourceCounts[s.kind]++;
 if(s.kind==="four"){
  const h=s.holes[0],children=complement(x,[...P,h]);assert(children.length===111);
  for(const p of children){assert(status([...x,p],[...P,h]).kind==="quiet");forcedChildren++;}
  forced.push({index,x,reply:h});
 }
}
assert(sourceCounts.quiet===6438&&sourceCounts.four===3&&sourceCounts.fork===0&&sourceCounts.win===0&&sourceCounts.double===0);

const counts={fifths:0,legacy_fifths:0,setup_fifths:0,sixths:0,normal_sixths:0,intercept_sixths:0,normal_sevenths:0,intercept_sevenths:0};
const legacy=[];
for(const p of complement(B,O4)){
 counts.fifths++;const x5=[...B,p];assert(status(x5,O4).kind==="quiet");
 if(p===4||p===120){
  const sx=image(x5,inv),K=[4,33,62,91];
  assert(sx.length===5&&[1,120].every(z=>sx.includes(z))&&!sx.some(z=>K.includes(z)));
  assert(status(sx,K).kind==="quiet");
  if(p===4){assert(sx.includes(0)&&!sx.includes(124));}
  else{assert(sx.includes(124)&&!sx.includes(0));}
  legacy.push({actual_x5:[...x5].sort((a,b)=>a-b),before_o4:O4,source:p===4?"initial0_prefix.strategy":"alternate_corner_prefix.strategy",source_x5:sx,source_before_o4:K,motion:12});
  counts.legacy_fifths++;continue;
 }
 counts.setup_fifths++;
 for(const xp of complement(x5,O5)){
  counts.sixths++;const x6=[...x5,xp];assert(status(x6,O5).kind==="quiet");
  if(xp!==120){
   counts.normal_sixths++;assert(!x6.some(p=>N.includes(p))&&maxLive(x6,N)<=3);
   const sx6=image(x6,inv);assert([1,120].every(p=>sx6.includes(p)));
   for(const y of complement(x6,N)){const i=normalIndex([...x6,y]);assert(i>=0&&i<246905);normalIncidence[i]++;counts.normal_sevenths++;}
  }else{
   counts.intercept_sixths++;const flip=x6.includes(20),q=flip?100:20,m=flip?XY:board;
   assert(!x6.includes(q)&&!O5.includes(q));const actualO6=[...O5,q];
   const sx6=image(x6,m);assert(eq(image(actualO6,m),P)&&F.every(p=>sx6.includes(p))&&maxLive(x6,actualO6)<=3);
   const extra=sx6.filter(p=>!F.includes(p));assert(extra.length===1&&rank.has(extra[0]));sixthIncidence[rank.get(extra[0])]++;
   for(const y of complement(x6,actualO6)){const sx7=image([...x6,y],m),i=sourceIndex(sx7);assert(i>=0&&i<6441);sourceIncidence[i]++;counts.intercept_sevenths++;}
  }
 }
}
assert(counts.fifths===117&&counts.legacy_fifths===2&&counts.setup_fifths===115);
assert(counts.sixths===13225&&counts.normal_sixths===13110&&counts.intercept_sixths===115);
assert(counts.normal_sevenths===1481430&&counts.intercept_sevenths===12995);
assert(normalIncidence.every(n=>n===6));
assert(sixthIncidence.filter(n=>n===1).length===113&&sixthIncidence.filter(n=>n===2).length===1);
assert(sourceIncidence.filter(n=>n===2).length===6328&&sourceIncidence.filter(n=>n===3).length===113);
return {format:"REMAINING-FOURTH124-ONE-SOURCE-REDUCTION-V1",conditional_geometry_only:true,source_complete:false,ordinary_fourth_complete:false,
 actual_x4:B,before_o3:D,reply_o4:93,independent_lines:109,line_automorphisms:192,
 live_fixed_pair_carrier:pairCarriers[0],post_O4_max_fixed_incidence:1,
 legacy_fifths:legacy,normal_source:{module:"normal_six.strategy",source_base:[1,120],source_before_o6:[0,4,33,62,91,124],motion:12,actual_before_o6:N,maximum_source_round:10},
 ordinary_routes:{...counts,all_sixth_histories:117*115,all_seventh_histories:117*115*113,legacy_sixth_histories:2*115,legacy_seventh_histories:2*115*113},
 new_source:{base_x:F,before_o6:P,degree:2,variables,total:6441,classification:sourceCounts,forced,
 forced_H8_children:forcedChildren,all_forced_H8_children_quiet:true,excluded_positions:[],
 selector:{first:20,if_occupied:100,normalization:"XY",fixed_x_and_O5_preserved:true,simultaneous_ownership_impossible_at_X6:true},
 canonical_X6_roots:114,source_root_history_multiplicities:{"2":6328,"3":113}},
 normal_H7_roots:246905,normal_H7_history_multiplicity:6,
 complete_source_theorems_are_required_premises:true,source_archives_replayed:false,new_native_queries:0,
 next_closure:{third_x:[1,33,63],before_o2:[31,62],reply_o3:0,legal_fourths:119,
 earlier_completed_fourths_after_midpoint117:118,remaining_fourth:B,
 required:["Complete the exact new6441 pure/finite source with a fresh all-position gate.","Implement and fully check this117-fifth ordinary fourth adapter against unchanged completed providers.","Bind all119 fourth interfaces into the third adapter and check ordinary continuations."],
 second_first_or_empty_board_claim:false}};
})
