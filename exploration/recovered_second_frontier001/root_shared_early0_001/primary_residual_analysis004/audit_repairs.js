function auditPrimary017HallRepairs(u,refs){
"use strict";const ok=u.ok,eq=(a,b,s)=>ok(u.same(a,b),s),PINS={
pool:{bytes:262108,sha256:"c856d301531deef1cb6fe94a20938942bab7855300d825b21c3faa4181a8db40"},
plan:{"bytes":273269,"sha256":"322ff25f8fc32cc04645f4b5405b066f0a331df4ea969283bc1cd2d742107bbf"},
mapping:{bytes:484327,sha256:"841947e0f1559821f151d4bb6c6e4705a863d45c9e11339980d3d6e0b7b52481"},
geometry:{bytes:910,sha256:"354e1afebfe52c44a043cff113d519cafc90616cb01517880a5b6229209e4b60"},
matching:{bytes:1533,sha256:"5b865ed6e0a1c40d710f78e882f3914fcbbd7c62c87102b3fd28ca88e2f78f82"},
local:{bytes:1912,sha256:"05cd0abd7a2850aabd190dce17c5fdc08bb67e7cfed5f91732577bd03464bf5d"},
XY:{bytes:365,sha256:"60bc7a8dd03c04aafb701a0e18debfd72dffeb28f98409d6a153c4618267f9be"}};
eq(Object.keys(refs).sort(),Object.keys(PINS).sort(),"Exact repair references");for(const[n,p]of Object.entries(PINS))u.checked(u.bytes(refs[n]),p,1<<20);
const pool=u.parse(refs.pool),plan=u.parse(refs.plan),mapping=u.parse(refs.mapping),G=eval("("+refs.geometry+")")([]),M=eval("("+refs.matching+")")(G.lines),local=eval("("+refs.local+")"),XY=eval("("+refs.XY+")");
ok(pool.supports.length===1752&&pool.unknown_targets===3363&&pool.candidate_only===true&&pool.complete_source===false,"Exact prior pool");
ok(plan.format==="PRIMARY017-HALL-REPAIR004-PROPOSAL-PLAN-V1"&&plan.candidate_only===true&&plan.complete_source===false,"Fixed proposal plan");
eq(plan.search_plan.input_pins.pool,PINS.pool,"Exact donor origin");ok(plan.search_plan.plans.length===1024&&plan.proposals.length===16,"Bounded fixed proposals");
const prior=u.b64decode(pool.unknown_bitset.base64);u.checked(prior,{bytes:29267,sha256:"7babdb66569fb44164c4d6aef17116721361f29b357f4380558a7fa5f486bd5b"});
const coord=p=>[p/25|0,(p/5|0)%5,p%5],V=pool.frame.variables,C2=n=>n*(n-1)/2,C3=n=>n*(n-1)*(n-2)/6,rank=new Map(V.map((p,i)=>[p,i])),xy=p=>25*((p/5|0)%5)+5*(p/25|0)+p%5;
function decode(index){let k=2;while(k+1<V.length&&C3(k+1)<=index)k++;let rest=index-C3(k),j=1;while(j+1<k&&C2(j+1)<=rest)j++;const i=rest-C2(j);ok(i>=0&&i<j&&j<k&&k<V.length,"Exact witness colex");return [...pool.frame.base_x,V[i],V[j],V[k]].sort((a,b)=>a-b);}
function encode(x){const a=x.filter(p=>!pool.frame.base_x.includes(p)).map(p=>rank.get(p)).sort((a,b)=>a-b);ok(a.length===3&&a.every(Number.isInteger)&&a[0]>=0&&a[0]<a[1]&&a[1]<a[2],"Witness frame");return a[0]+C2(a[1])+C3(a[2]);}
const rows=[],origins=[],rowWitnesses=[],localKeys=[],games=new Map(),seen=new Set();let localNodes=0;
function checkLocal(row){const[o,a,m]=row,planes=Array.from({length:5},()=>[]);
for(const line of G.lines){if(line.some(p=>o.includes(p)))continue;const cs=line.map(coord);if(!cs.every(c=>c[a]===cs[0][a]))continue;let edge=0;for(const c of cs){const ij=c.filter((_,k)=>k!==a);edge|=1<<(5*ij[0]+ij[1]);}planes[cs[0][a]].push(edge&m[cs[0][a]]);}
return planes.map(es=>{es.sort((a,b)=>a-b);const key=es.join(",");let q=games.get(key);if(!q){const v=local(es,{nodes:200000,memo:50000,millis:500});q={result:v.result,nodes:v.nodes,memo:v.memo,pairing:v.pairing};games.set(key,q);localNodes+=v.nodes;}ok(q.result===true,"Fresh winning local game");return key;});
}
for(let i=0;i<plan.proposals.length;i++){
const e=plan.proposals[i],o=e.origin;ok(Number.isInteger(o.original_row)&&o.original_row>=0&&o.original_row<1752,"Original donor ordinal");
const original=pool.supports[o.original_row],row=[original[0].slice(),original[1],original[2].slice()],c=coord(o.removed_cell),ij=c.filter((_,j)=>j!==row[1]),bit=1<<(5*ij[0]+ij[1]);ok(row[2][c[row[1]]]&bit,"Remove actual donor support cell");row[2][c[row[1]]]&=~bit;
if(Object.hasOwn(o,"added_cell")){ok(Number.isInteger(o.added_cell)&&o.added_cell>=0&&o.added_cell<125,"Added board cell");const d=coord(o.added_cell),uv=d.filter((_,j)=>j!==row[1]),b=1<<(5*uv[0]+uv[1]);ok(d[row[1]]===c[row[1]]&&!(original[2][d[row[1]]]&b)&&!row[0].includes(o.added_cell)&&!pool.frame.base_x.includes(o.added_cell),"Legal same-plane replacement");row[2][d[row[1]]]|=b;}
eq(row,e.row,"Exact repaired proposal value");ok(Number.isInteger(e.plan)&&e.plan>=0&&e.plan<1024,"Plan ordinal");const intended=plan.search_plan.plans[e.plan];ok(intended.original_row===o.original_row&&intended.removed_cell===o.removed_cell,"Exact planned edit");
const witness=e.witness_indices[0];ok(Number.isInteger(witness)&&intended.witness_indices.includes(witness)&&prior[witness>>3]&(1<<(witness&7)),"Witness in prior residual");const x=decode(witness);ok(!(x.includes(20)&&x.includes(100)),"Hard pair excluded");
for(const flip of[false,true]){const r=flip?XY(row):row,key=JSON.stringify(r);if(seen.has(key))continue;seen.add(key);const actual=flip?x.map(xy).sort((a,b)=>a-b):x,id=encode(actual);ok(prior[id>>3]&(1<<(id&7)),"Mirrored witness remains unresolved");ok(M.match(M.prepare(r),actual),"Fresh positive actual crossing witness");rows.push(r);origins.push({proposal:i,XY:flip});rowWitnesses.push(id);localKeys.push(checkLocal(r));}
}
const prepared=rows.map(r=>M.prepare(r)),next=new Uint8Array(prior),witnesses=[];let targets=0,remaining=0;
for(let k=2;k<V.length;k++)for(let j=1;j<k;j++)for(let i=0;i<j;i++){const index=i+C2(j)+C3(k),bit=1<<(index&7);if(!(prior[index>>3]&bit))continue;targets++;const x=[...pool.frame.base_x,V[i],V[j],V[k]].sort((a,b)=>a-b);let found=-1;for(let r=0;r<prepared.length;r++)if(M.match(prepared[r],x)){found=r;break;}if(found<0)remaining++;else{next[index>>3]&=~bit;witnesses.push([index,found]);}}
ok(targets===3363&&remaining+witnesses.length===targets,"Full residual census");
const counts=new Map(mapping.H6_rows.map(r=>[r[0],0])),oldRows=new Map(mapping.residual_rows.map(r=>[r[0],r]));
for(let i=0;i<234136;i++)if(prior[i>>3]&(1<<(i&7))){const r=oldRows.get(i);ok(r,"Prior H6 incidence");for(const parent of r.slice(5,8))counts.set(parent,counts.get(parent)+1);}
const oldCounts=new Map(counts);ok([...counts.values()].filter(n=>n===0).length===3671,"Prior H6 census");
for(const[i]of witnesses)for(const parent of oldRows.get(i).slice(5,8))counts.set(parent,counts.get(parent)-1);
ok([...counts.values()].every(n=>n>=0),"Nonnegative remaining obligations");const newly=[...counts].filter(([i,n])=>n===0&&oldCounts.get(i)>0).map(([i])=>i).sort((a,b)=>a-b);
const unknown={encoding:"LSB0-COLEX-BITSET-V1",universe:234136,...u.rawMeta(next),set_bits:remaining,base64:u.b64encode(next)};
const report={format:"PRIMARY017-HALL-REPAIR004-AUDIT-V1",candidate_only:true,complete_source:false,input_pins:PINS,original_proposals:16,retained_XY_closed_rows:rows.length,every_retained_row_witness:rowWitnesses,local_checks:localKeys,local_games:[...games],local_nodes:localNodes,matching_queries:M.attempts(),prior_unknown:3363,additional_candidate_covered:witnesses.length,unknown_targets:remaining,total60395_candidate_covered:60395-remaining,unknown_bitset:unknown,witnesses,conditional_H6_newly_clear:newly,conditional_H6_newly_clear_count:newly.length,conditional_H6_clear_total:3671+newly.length,new_native_or_public_execution:false,new_original_output_access:false,primary3800_source_unchanged:true};
return{report,pool:{format:"PRIMARY017-HALL-REPAIR004-PROPOSALS-V1",candidate_only:true,complete_source:false,frame:pool.frame,supports:rows,origins,input_pins:PINS,prior_unknown:3363,additional_candidate_covered:witnesses.length,unknown_bitset:unknown,fresh_V8_local_games:true,fresh_actual_crossing_matching:true,fresh_native_or_public_execution:false}};
}
