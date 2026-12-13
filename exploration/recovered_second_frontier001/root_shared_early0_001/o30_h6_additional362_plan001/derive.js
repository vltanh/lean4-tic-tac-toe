function deriveAccepted525H6Extension(u,refs){
"use strict";const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),parse=u.parse,bytes=u.bytes,pin=s=>u.rawMeta(bytes(s)),digest=o=>u.sha(bytes(u.encoded(o))),B=Array.from({length:125},(_,i)=>i),sort=a=>a.slice().sort((a,b)=>a-b);
const routing=parse(refs.routing2552),r2552=parse(refs.roots2552),r3100=parse(refs.roots3100),old=new Set([...r2552.roots,...r3100.roots].map(r=>r[0]));
ok(r2552.count===2552&&r3100.count===3100&&old.size===5652,"Disjoint existing H6 rosters");
const flags=u.b64decode(routing.base64);u.checked(flags,routing);
eq(routing.role_names,["direct","primary","alternate","finite26","finite22","finite4","narrow"],"Accepted routing labels");
ok(flags.length===246905,"Full broad routing universe");
const roles=["direct","primary001","alternate","finite26","finite22","finite4","narrow","primary003","primary004"],counts=Object.fromEntries(roles.map(n=>[n,0])),domainMasks={};
const base=[0,1,60,120],o5=[4,31,33,62,91],o6=[4,30,31,33,62,91],V=B.filter(p=>![...base,...o6].includes(p)),globalBase=[0,1,120],globalV=B.filter(p=>![...globalBase,...o5].includes(p));
const C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]),L=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const d=C[z].map((v,j)=>(v-C[a][j])/4);if(d.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*d[0])+5*(C[a][1]+k*d[1])+C[a][2]+k*d[2]));}
ok(L.length===109&&V.length===115&&globalV.length===117,"Independent board and colex frames");
const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));},holes=(x,o)=>{const xs=new Set(x),os=new Set(o);return sort([...new Set(L.filter(l=>!l.some(p=>os.has(p))&&l.filter(p=>xs.has(p)).length===4).map(l=>l.find(p=>!xs.has(p))))]);};
const triple=(i,j,k)=>{const a=sort([i,j,k]);return a[0]+a[1]*(a[1]-1)/2+a[2]*(a[2]-1)*(a[2]-2)/6;},gi=x=>triple(...x.filter(p=>!globalBase.includes(p)).map(p=>globalV.indexOf(p))),bi=x=>triple(...x.filter(p=>!base.includes(p)).map(p=>V.indexOf(p)));
const bit=(m,i)=>(m[i>>3]>>(i&7))&1;
for(const[tag,n,count]of [["001",2,53262],["003",8,6188],["004",9,525]]){
 const raw=refs["domain"+tag],d=parse(raw),m=d.H7_mask,rawMask=u.b64decode(m.base64);u.checked(rawMask,m);ok(m.universe===246905&&m.bytes===30864&&d.selected_positions===count,"Exact accepted primary domain");
 eq(d.frame.base_x,base,"Primary base");eq(d.frame.before_o,o6,"Primary O frame");eq(d.frame.variables,V,"Primary colex variables");
 ok((rawMask[rawMask.length-1]>>1)===0,"Unused bit padding");let found=0;
 for(let i=0;i<flags.length;i++)if(bit(rawMask,i)){found++;if(tag==="001")ok(flags[i]===2,"Accepted original primary routing");else{ok(flags[i]===0,"Disjoint accepted primary expansion");flags[i]=n;}}
 ok(found===count,"Exact primary set bits");domainMasks[tag]=rawMask;
 if(tag!=="001"){
  const accepted=parse(refs["accepted"+tag]),wrapper=parse(refs["default"+tag]);
  ok(accepted.sourceCompletionAccepted===true&&accepted.complete_ordinary_H7===true&&accepted.status==="ACCEPTED_COMPLETED_ORDINARY_H7_SOURCE"&&accepted.selected_H7_roots===count,"Independent accepted primary receipt");
  eq(wrapper.default_inputs,accepted.default_inputs,"Exact accepted default map");
  ok(wrapper.default_input_count===(tag==="003"?69:47),"Exact accepted default count");
  const path="exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source"+tag+"/selected_domain.json";
  eq(wrapper.default_inputs[path],pin(raw),"Accepted literal domain bytes");
 }
}
let assigned=0;for(const f of flags){ok(f>=0&&f<=9,"Finite role flag");if(f){assigned++;counts[roles[f-1]]++;}}
eq(counts,{direct:186095,primary001:53262,alternate:362,finite26:26,finite22:22,finite4:4,narrow:1,primary003:6188,primary004:525},"Disjoint completed H7 provider domains");ok(assigned===246485,"420 unassigned H7 boards");
const all=[],newRoots=[],blocked=[],pairRows=[];
for(let j=1;j<V.length;j++)for(let i=0;i<j;i++){
 const x=sort([...base,V[i],V[j]]),index=gi(x),missing=[];
 for(let k=0;k<V.length;k++)if(k!==i&&k!==j){const idx=triple(i,j,k);if(flags[idx]===0)missing.push([V[k],idx]);}
 pairRows.push([index,V[i],V[j],missing.length]);
 if(missing.length)blocked.push([index,V[i],V[j],missing.length]);else{all.push([index,V[i],V[j]]);if(!old.has(index))newRoots.push([index,V[i],V[j]]);}
}
all.sort((a,b)=>a[0]-b[0]);newRoots.sort((a,b)=>a[0]-b[0]);blocked.sort((a,b)=>a[0]-b[0]);
eq([...old].sort((a,b)=>a-b),all.filter(r=>old.has(r[0])).map(r=>r[0]),"All existing H6 roots retained");
ok(all.length===6014&&newRoots.length===362&&blocked.length===541,"Fresh all6555 predecessor closure, not count subtraction");
const interfaces=[],roleCounts=Object.fromEntries(roles.map(n=>[n,0])),unique=Object.fromEntries(roles.map(n=>[n,new Set()]));
for(const[index,v,w]of newRoots){
 const x6=sort([...base,v,w]);ok(gi(x6)===index&&!won(x6)&&!won(o5)&&!won(o6)&&!x6.includes(30)&&holes(x6,o6).length===0,"New H6 ordinary O6=30 legality");
 const legal=B.filter(p=>!x6.includes(p)&&!o6.includes(p));ok(legal.length===113,"All legal X7 callbacks");
 for(const xp of legal){const x7=sort([...x6,xp]),idx=bi(x7),role=roles[flags[idx]-1];ok(role&&!won(x7),"Exact nonwinning X7 accepted-domain handoff");interfaces.push([index,xp,role,idx]);roleCounts[role]++;unique[role].add(idx);}
}
ok(interfaces.length===40906,"362 by113 ordinary handoffs");
const set2552=new Set(r2552.roots.map(r=>r[0])),set3100=new Set(r3100.roots.map(r=>r[0])),setNew=new Set(newRoots.map(r=>r[0])),coveredSet=new Set(all.map(r=>r[0])),H5=[];
for(const v of B.filter(p=>![...base,...o5].includes(p))){
 const x5=sort([...base,v]),rows=[],rc={o30_2552:0,o30_3100:0,o30_362_pending:0,narrow90:0,uncovered:0,immediate_X_win:0};
 for(const xp of B.filter(p=>!x5.includes(p)&&!o5.includes(p))){
  const x6=sort([...x5,xp]),index=gi(x6);let role;
  if(won(x6))role="immediate_X_win";
  else if(x6.includes(30)){if(x6.includes(90))role="uncovered";else{eq(holes(x6,o5),[90],"Exact narrow90 forced safety");role="narrow90";}}
  else if(set2552.has(index))role="o30_2552";else if(set3100.has(index))role="o30_3100";else if(setNew.has(index))role="o30_362_pending";else role="uncovered";
  rc[role]++;rows.push([xp,index,role]);
 }
 ok(rows.length===115,"Complete H5 X6 interface count");
 if(!rc.uncovered&&!rc.immediate_X_win)H5.push({X5_move:v,roles:rc,first_interfaces:rows,first_interface_sha256:digest(rows),ordinary_controller_pending:rc.o30_362_pending>0});
}
return{
 roots:{format:"O30-H6-ADDITIONAL362-ROOTS-V1",frame:{base_x:base,before_o5:o5,selected_O6:30,global_base_x:globalBase,global_raw_positions:260130,local_pair_positions:6555},columns:["H6_index","variable0","variable1"],count:362,X7_interfaces:40906,roots:newRoots,disjoint_accepted2552_and3100:true,complete_H6_controller:false,ordinary_opening_complete:false,concrete_Lean_instance:false},
 routing:{format:"O30-H6-ADDITIONAL362-ROUTING-V1",encoding:"U8-COLEX-ROLE-V1",role_names:roles,raw_H7_positions:246905,assigned_H7_positions:assigned,unassigned_H7_positions:246905-assigned,provider_domains:counts,bytes:flags.length,sha256:u.sha(flags),base64:u.b64encode(flags),complete_controller:false,ordinary_opening_complete:false,concrete_Lean_instance:false},
 report:{format:"O30-H6-ADDITIONAL362-FRESH-DOMAIN-AUDIT-V1",lines:L.length,all_O30_pairs:6555,accepted_H7_union:assigned,unassigned_H7_positions:420,completed_H7_primary_positions:59975,all_covered_H6_roots:6014,old2552:2552,old3100:3100,new_H6_roots:362,blocked_H6_roots:541,new_actual_X7_interfaces:interfaces.length,new_H7_role_counts:roleCounts,distinct_reached_H7_by_role:Object.fromEntries(roles.map(r=>[r,unique[r].size])),reachable_H7_indices_by_role:Object.fromEntries(roles.map(r=>[r,[...unique[r]].sort((a,b)=>a-b)])),interface_sha256:digest(interfaces),pair_census_sha256:digest(pairRows),all_new_start_and_X7_boards_checked:true,no_new_X_wins:true,accepted_source_domain_bytes_checked:true,H6_wrapper_execution:false,source_completion_claimed:false},
 H5:{format:"O30-H6-ADDITIONAL362-H5-COMPOSITION-PLAN-V1",parents:H5,new_H6_controller_required:true,ordinary_opening_complete:false,concrete_Lean_instance:false},
 interfaces
};
}