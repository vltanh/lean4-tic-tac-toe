function deriveH6Additional184Geometry(u,g,makeSHA,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),pins={"roots":{"bytes":3116,"sha256":"6636c31276db04a4a6d8e14018931ff524bc8233bef8ab06b0b5fc78a11408e5"},"routing":{"bytes":330075,"sha256":"3b5d1fba03179cdec09239236a45f5d71766e1e99cc52f28bc81cc7a28894606"}};
eq(Object.keys(refs).sort(),Object.keys(pins).sort(),"Exact geometry input roster");
const v={};for(const[k,p]of Object.entries(pins)){u.checked(u.bytes(refs[k]),p,1<<20);v[k]=u.parse(refs[k]);}
const B=Array.from({length:125},(_,i)=>i),BASE=[0,1,60,120],BEFORE=[4,31,33,62,91],O=[4,30,31,33,62,91],GBASE=[0,1,120];
const variables=B.filter(p=>!BASE.includes(p)&&!O.includes(p)),globalVariables=B.filter(p=>!GBASE.includes(p)&&!BEFORE.includes(p));
const c2=n=>n*(n-1)/2,c3=n=>n*(n-1)*(n-2)/6,rankTriple=xs=>{const z=xs.slice().sort((a,b)=>a-b);return z[0]+c2(z[1])+c3(z[2]);};
ok(variables.length===115&&globalVariables.length===117&&c3(115)===246905&&c3(117)===260130,"Exact colex spaces");
const coordinate=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],cell=(x,y,z)=>25*x+5*y+z;
const lineMap=new Map();
for(const p of B)for(let dx=-1;dx<=1;dx++)for(let dy=-1;dy<=1;dy++)for(let dz=-1;dz<=1;dz++){
 const d=[dx,dy,dz];if(d.every(x=>x===0)||d.find(x=>x!==0)<0)continue;
 const a=coordinate(p),q=a.map((x,i)=>x+4*d[i]);if(q.some(x=>x<0||x>4))continue;
 const line=Array.from({length:5},(_,k)=>cell(a[0]+k*dx,a[1]+k*dy,a[2]+k*dz)).sort((a,b)=>a-b);
 lineMap.set(line.join(","),line);
}
const lines=[...lineMap.values()];ok(lines.length===109,"Independent direction geometry");
eq([...g.L].map(x=>[...x].sort((a,b)=>a-b).join(",")).sort(),lines.map(x=>x.join(",")).sort(),"Pinned endpoint geometry agrees");
const live=oo=>lines.filter(line=>!line.some(p=>oo.includes(p))),live5=live(BEFORE),live6=live(O);
const won=x=>lines.some(line=>line.every(p=>x.includes(p)));
ok(!won(BEFORE)&&!won(O),"No earlier O win");
function status(xx,ls){let max=0;const holes=[];const set=new Set(xx);for(const line of ls){let n=0,h=-1;for(const p of line)if(set.has(p))n++;else h=p;max=Math.max(max,n);if(n===4)holes.push(h);}return{max,holes:[...new Set(holes)].sort((a,b)=>a-b)};}
const roots=v.roots.roots,routing=v.routing,roles=["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006"];
eq(routing.role_names,roles,"Fixed provider role codes");ok(routing.encoding==="U8-COLEX-ROLE-CODES-V1","Encoding");
eq(routing.roots,pins.roots,"Root binding");const flags=u.b64decode(routing.base64);u.checked(flags,routing,246905);ok(u.b64encode(flags)===routing.base64,"Canonical flags");
const domainCounts=Object.fromEntries(roles.map((r,i)=>[r,flags.filter(c=>c===i+1).length]));
eq(domainCounts,routing.provider_domains,"Whole disjoint provider-domain counts");
ok(flags.filter(c=>c===0).length===240&&flags.every(c=>c>=0&&c<=roles.length),"Exact unassigned domain");
eq(roots,roots.slice().sort((a,b)=>a[0]-b[0]),"Ordered roots");
ok(roots.length===184&&new Set(roots.map(r=>r[0])).size===184&&!roots.some(r=>r[0]===131268),"Exact disjoint selected domain");
const pairs=new Map();
for(let j=1;j<variables.length;j++)for(let i=0;i<j;i++){const a=variables[i],z=variables[j],index=rankTriple([60,a,z].map(p=>globalVariables.indexOf(p)));pairs.set(index,[a,z]);}
ok(pairs.size===6555&&pairs.size-roots.length===6371,"Exhaustive pair frame");
const rh=makeSHA(),ih=makeSHA(),counts=Object.fromEntries(roles.map(r=>[r,0])),distinct=Object.fromEntries(roles.map(r=>[r,new Set()])),first={},hist6=[0,0,0,0,0],hist7=[0,0,0,0,0];
let forced6=0,forced7=0,total=0;
for(const[index,a,z]of roots){
 eq(pairs.get(index),[a,z],"Literal root and global index");const x=[...BASE,a,z].sort((a,b)=>a-b);
 const before=status(x,live5),after=status(x,live6);
 ok(x.length===6&&new Set(x).size===6&&!x.some(p=>BEFORE.includes(p))&&!x.includes(30)&&!won(x),"Legal X6");
 ok(before.holes.every(q=>q===30)&&after.holes.length===0&&after.max<=3,"Actual O6 blocks every X threat");
 forced6+=before.holes.length>0;hist6[after.max]++;rh.update(u.bytes(u.encoded([index,x,30])));
 let children=0;
 for(const xp of B){if(x.includes(xp)||O.includes(xp))continue;
  const xx=[...x,xp].sort((a,b)=>a-b),i=rankTriple(xx.filter(p=>!BASE.includes(p)).map(p=>variables.indexOf(p))),code=flags[i];
  ok(code>=1&&code<=roles.length&&!won(xx),"All actual X7 moves are bound and nonwinning");
  const st=status(xx,live6);ok(st.holes.length<=1&&st.max<=4,"No X7 fork");
  const role=roles[code-1],local=role==="narrow"?4022:i;counts[role]++;distinct[role].add(i);hist7[st.max]++;forced7+=st.holes.length>0;children++;total++;
  if(!first[role])first[role]={H6_index:index,x6:x,X7_move:xp,H7_index:i,local_H7_index:local};
  ih.update(u.bytes(u.encoded([index,xp,role,i,local])));
 }
 ok(children===113,"Every legal X7 once");
}
ok(total===20792,"Exact runtime interface scope");
eq(counts,{"direct":12378,"primary":6725,"alternate":58,"finite26":8,"finite22":6,"finite4":2,"narrow":0,"primary002":1193,"primary004":174,"primary005":50,"primary006":198},"Independently repeated fresh census");
return{
 format:"O30-H6-184-GEOMETRY-V1",frame:{base_x:BASE,before_o5:BEFORE,selected_O6:30,global_base_x:GBASE,global_raw_positions:260130,local_pair_positions:6555,selected_H6_roots:184},
 runtime_H6_starts:184,runtime_X7_interfaces:total,role_handoffs:counts,distinct_H7_children:Object.fromEntries(roles.map(r=>[r,distinct[r].size])),
 H6_after_O6_live_max:hist6,H7_live_max:hist7,forced_O6_starts:forced6,forced_X7_children:forced7,
 all_earlier_terminals_checked:true,all_legal_children_present:true,all_provider_domains_disjoint:true,routing:pins.routing,
 root_transcript_sha256:rh.digest(),interface_transcript_sha256:ih.digest(),
 transcript_columns:["H6_index","X7_move","role","broad_H7_index","provider_H7_index"],first_interface_by_role:first,outside_selected_pair_frame:6371,
 hard_alternative_H6_index:131268,hard_alternative_disjoint:true,completed_child_boundaries_required:roles,
 all_child_boundaries_previously_accepted:false,pending_completed_children:["primary005","primary006"],complete_controller:false,ordinary_opening_complete:false,concrete_Lean_instance:false
};}
