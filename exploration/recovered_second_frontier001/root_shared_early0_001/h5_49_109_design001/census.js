function censusH549109(u,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),B=Array.from({length:125},(_,i)=>i),sort=a=>a.slice().sort((a,b)=>a-b),BASE=[0,1,60,120],O4=[4,31,33,62],O5=[...O4,91],GLOBAL=[0,1,120],V=B.filter(p=>!GLOBAL.includes(p)&&!O5.includes(p));
const L=[];
for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){const delta=[a,b,c];if(delta.find(v=>v!==0)!==1)continue;for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){const s=[x,y,z];if(s.some((v,i)=>v+4*delta[i]<0||v+4*delta[i]>4))continue;L.push(Array.from({length:5},(_,i)=>25*(x+i*a)+5*(y+i*b)+z+i*c));}}
ok(L.length===109&&new Set(L.map(e=>sort(e).join(","))).size===109,"Independent109 line geometry");
const won=x=>L.some(e=>e.every(p=>x.includes(p))),holes=(x,o)=>sort([...new Set(L.filter(e=>!e.some(p=>o.includes(p))&&e.filter(p=>x.includes(p)).length===4).map(e=>e.find(p=>!x.includes(p))))]);
const c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6,index=x=>{const q=sort(x.filter(p=>!GLOBAL.includes(p)).map(p=>V.indexOf(p)));ok(q.length===3&&q.every(n=>n>=0),"Global H6 colex");return q[0]+c2(q[1])+c3(q[2]);};
const roles=["o30","o30_3100","o30_362","o30_184","o30_52","o30_34","o30_20","o30_4"],counts=[2552,3100,362,184,52,34,20,4],byIndex=new Map(),domains={};
for(let k=0;k<roles.length;k++){const role=roles[k],doc=u.parse(refs[role]);ok(doc.count===counts[k]&&doc.roots.length===counts[k],"Exact accepted child domain "+role);domains[role]=counts[k];
 for(const row of doc.roots){ok(row.length===3,"H6 root tuple");const x=sort(BASE.concat(row.slice(1)));ok(new Set(x).size===6&&!x.some(p=>O5.includes(p))&&!x.includes(30)&&!won(x)&&!won(O5),"H6 literal timing");ok(index(x)===row[0]&&!byIndex.has(row[0]),"Exact disjoint H6 index");byIndex.set(row[0],{role,x});}}
ok(byIndex.size===6308,"Accepted6308 fixed O6=30 union");
ok(refs.narrow_domains.includes("BASE=frozenset((0,1,30,60,120))")&&refs.narrow_domains.includes("AFTER=BEFORE|{90}")&&refs.narrow_domains.includes("ROOTS,INTERFACES,CHILDREN=114,12882,6441"),"Exact narrow90 domain premise");
const rows=[],parents=[],second=[];let timing=0;
for(const x5cell of [49,109]){
 const x5=sort(BASE.concat(x5cell));ok(!won(x5)&&!won(O4)&&!won(O5)&&!x5.includes(91)&&holes(x5,O5).length===0,"Actual X5 then O5=91");
 const legal=B.filter(p=>!x5.includes(p)&&!O5.includes(p));ok(legal.length===115,"Exactly115 X6");
 const rolesUsed={},missing=[];
 for(const xp of legal){const x=sort(x5.concat(xp)),i=index(x);ok(!won(x),"Actual X6 before O6");let role,q;
  if(x.includes(30)){ok(!x.includes(90)&&[0,1,30,60,120].every(p=>x.includes(p)),"Exact narrow90 admission");eq(holes(x,O5),[90],"Forced narrow O6");role="narrow90";q=90;}
  else{const found=byIndex.get(i);if(!found){missing.push({X6:xp,H6_index:i,x6:x});continue;}eq(found.x,x,"Exact accepted provider start");role=found.role;q=30;}
  const o=sort(O5.concat(q));ok(!x.includes(q)&&!O5.includes(q)&&!won(o)&&holes(x,o).length===0,"Actual live child board");
  rolesUsed[role]=(rolesUsed[role]||0)+1;
  rows.push({H5:x5cell,X6:xp,H6_index:i,role,actual_O5:91,actual_O6:q,x6:x,o6:o,outer_rank_before_X6:115,outer_rank_after_O6:113,child_rank:role==="narrow90"?2:3});
  const x7s=B.filter(p=>!x.includes(p)&&!o.includes(p));ok(x7s.length===113,"Exactly113 X7");for(const x7 of x7s){ok(!won(x.concat(x7)),"Every X7 checked before provider O7");timing++;second.push([x5cell,xp,x7,i,role]);}
 }
 parents.push({H5:x5cell,O5:91,legal_X6:115,covered:115-missing.length,roles:rolesUsed,missing,complete_routing_candidate:missing.length===0});
}
ok(rows.length===230&&timing===25990&&parents.every(p=>!p.missing.length),"Both complete routing candidates");
const fourth=rows.filter(r=>r.role==="o30_4");eq(fourth.map(r=>[r.H5,r.X6,r.H6_index]),[[49,20,27198],[49,100,131295],[109,20,173202],[109,100,176033]],"Exact four newly accepted leaves");
const unique=new Map();for(const r of rows){const key=u.encoded([r.x6,r.o6]);if(!unique.has(key))unique.set(key,[]);unique.get(key).push([r.H5,r.X6,r.H6_index,r.role]);}
ok(unique.size===229,"Exactly229 distinct post-O6 boards");
const totals={};for(const r of rows)totals[r.role]=(totals[r.role]||0)+1;
return{format:"H5-49-109-ACCEPTED-CHILD-ROUTING-CENSUS-V1",basis:"3a22f03de65d48f0d085c2e3b97b51eaba2f268e",frame:{base_x:BASE,before_o4:O4,O5:91,selected_H5:[49,109]},accepted_fixed_O30_union:6308,accepted_domain_counts:domains,parents,roles:totals,first_callbacks:230,distinct_post_O6_boards:229,actual_X7_before_O7_checks:timing,first_callback_sha256:u.sha(u.bytes(rows.map(u.encoded).join(""))),second_prefix_sha256:u.sha(u.bytes(second.map(u.encoded).join(""))),shared_board_histories:[...unique.values()].filter(x=>x.length>1),new_four_h6_branches:fourth,routes:rows,accepted_H5_count_unchanged:25,scope_candidates_only:true,H5_controller_executed:false,H5_admission:false,source_certificates_replayed:false,accepted_H6_sources_are_external_premises:true,full_game_complete:false,original_endpoint_reads:0};
}