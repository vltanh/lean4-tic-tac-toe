function reproduceExceptional6Peer(u,raw,pins){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m);
eq(Object.keys(raw).sort(),Object.keys(pins).sort(),"Exact peer reproduction input domain");
for(const [k,p] of Object.entries(pins)){const bytes=u.bytes(raw[k]);ok(bytes.length===p.bytes&&u.sha(bytes)===p.sha256,"Peer input bytes: "+k);}
const g=eval("("+raw.geometry+")")(),derive=eval("("+raw.derive_index+")"),local=eval("("+raw.local_solver+")");
const fresh=derive(u,g,u.parse(raw.candidates)),index=u.parse(raw.index),expected=u.parse(raw.seed_audit);
eq(fresh.index,index,"Fresh independent matching/index");
ok(fresh.rows.map(r=>u.encoded(r)).join("")===raw.rows,"Fresh framed support bytes");
const games=new Map();let slices=0;
for(let token=1;token<=fresh.rows.length;token++){
 const [frame,row]=fresh.rows[token-1],[o,axis,masks]=row;
 for(let layer=0;layer<5;layer++){
  const edges=[];
  for(const line of g.L){
   if(line.some(p=>o.includes(p))||!line.every(p=>g.C[p][axis]===layer))continue;
   let e=0;for(const p of line){const c=g.C[p].filter((_,j)=>j!==axis);e|=1<<(5*c[0]+c[1]);}
   edges.push(e&masks[layer]);
  }
  const key=edges.sort((a,b)=>a-b).join(",");
  if(!games.has(key))games.set(key,{edges,slices:[]});
  games.get(key).slices.push([token,layer]);slices++;
 }
}
const old=new Map(expected.games.map(v=>[v.edges.slice().sort((a,b)=>a-b).join(","),v]));
eq([...games.keys()].sort(),[...old.keys()].sort(),"Fresh local game domain");
let states=0;for(const [key,game]of games){
 const q=local(game.edges.slice(),{nodes:2000000,memo:500000,millis:30000});
 ok(q.result===true,"Fresh exact local game win");states+=q.nodes;
 eq(game.slices,old.get(key).slices,"Exact slice origins");
 ok(q.nodes===old.get(key).states,"Deterministic local state count");
}
ok(games.size===110&&slices===185&&states===250287,"Fresh local totals");
const audit=eval("("+raw.audit_code+")")(u,g,fresh.rows,index,u.parse(raw.pure),u.parse(raw.ordinary),u.parse(raw.fixture_plan));
eq(audit,u.parse(raw.expected_audit),"Independent full transcript audit");
return{format:"EXCEPTIONAL6-PEER-REPRODUCTION-V1",passed:true,matching_checks:3323,bindings:113,first_compatible_witnesses:37,distinct_local_games:games.size,slices,local_states:states,pure_fixtures:audit.pure_fixtures,pure_steps:audit.pure_virtual_steps,ordinary_fixtures:audit.ordinary_fixtures,ordinary_steps:audit.ordinary_steps,transcript_hashes:{initial:audit.initial_H7_sha256,counter:audit.counter_H8_sha256,pure:audit.pure_fixture_sha256,ordinary:audit.ordinary_fixture_sha256},source_execution_claimed:false,ordinary_source_accepted:false,original_endpoint_reads:0};
}
