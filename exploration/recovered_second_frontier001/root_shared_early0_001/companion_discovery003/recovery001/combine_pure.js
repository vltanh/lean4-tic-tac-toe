function combineCompanion003Candidates(seedRaw, directRaw, directPin, u) {
"use strict";
const ok=u.ok, M=1024*1024;
const seedPin={bytes:54597,sha256:"33b55d3f6a7b2f6f0981b6ede95e200545a75596844aa7f8b2504fbecc0e8068"};
u.checked(u.bytes(seedRaw),seedPin,M);
u.pinShape(directPin,2*M);u.checked(u.bytes(directRaw),directPin,2*M);
const seed=u.parse(seedRaw), direct=u.parse(directRaw);
ok(seed.format==="FORCE30-XY-PROPOSAL-POOL-V1"&&seed.candidate_only===true&&seed.complete_source===false,"Exact seed proposal scope");
ok(direct.format==="COMPANION-PURE-CANDIDATES-V1"&&direct.candidate_only===true&&direct.complete_source===false&&direct.fixed_reply===null,"Direct proposal scope");
const base=[0,1,60,90,120], before=[4,30,31,33,62,91];
const variables=Array.from({length:125},(_,i)=>i).filter(p=>!base.includes(p)&&!before.includes(p));
const frame={name:"force30_free_o7",base_x:base,before_o:before,degree:2,variables,raw:6441};
ok(u.same(seed.frame,frame)&&u.same(direct.frame,frame),"Exact full H7 frame");
ok(Array.isArray(seed.supports)&&seed.supports.length===540&&Array.isArray(direct.supports)&&direct.supports.length<=10000,"Bounded support rows");
const rows=new Map();
for(const row of [...seed.supports,...direct.supports]){
 ok(Array.isArray(row)&&row.length===3&&Array.isArray(row[0])&&row[0].length===7,"Support row");
 const o=row[0];ok(o.every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(!i||o[i-1]<p)),"Sorted final O");
 ok(before.every(p=>o.includes(p))&&base.every(p=>!o.includes(p)),"One legal added O mark");
 ok(Number.isInteger(row[1])&&row[1]>=0&&row[1]<3&&Array.isArray(row[2])&&row[2].length===5&&row[2].every(h=>Number.isInteger(h)&&h>=0&&h<33554432),"Flat proposal shape");
 rows.set(u.encoded(row),row);
}
const supports=Array.from(rows.keys()).sort().map(k=>rows.get(k));
return {format:"COMPANION-PURE-CANDIDATES-V1",candidate_only:true,complete_source:false,ordinary_opening_complete:false,frame,fixed_reply:null,supports,saved_selectors_used:false,conversion:{seed_input:seedPin,direct_input:{bytes:directPin.bytes,sha256:directPin.sha256},seed_rows:540,direct_rows:direct.supports.length,unique_rows:supports.length,operation:"Exact row union; canonical JSON deduplication and lexical order; no row values changed.",coverage_or_validity_adopted:false}};
}