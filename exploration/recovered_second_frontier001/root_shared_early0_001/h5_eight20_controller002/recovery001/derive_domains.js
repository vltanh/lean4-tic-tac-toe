function deriveH5EightLazyReceiverDomains(u,git,makeSHA,refs){
"use strict";
const INPUTS={"o30_roots":{"bytes":38689,"git_blob":"91ea18fb0eea9cabccc35d8a1221783b152e2966","sha256":"737f33b8ab2b90738623485a9f5505997281634187f4c169a726961c7fe4204a"},"o30_routing":{"bytes":330581,"git_blob":"a77a6687a56ef1cfee86cb41bd0e3031b8a63074","path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_subset2552_controller001/routing.json","sha256":"fc94f7437f156913c13854679ffc6d8f88bbed6c00c49bf19f75cdcc2b3280a8"},"o30_3100_roots":{"bytes":91114,"git_blob":"f8d2ac4a6e2a449ddc15763334c707de7732819a","sha256":"3008b460d3c6727128bcc4cbb71064fb5d5c24ddad861c4d4191663dd37cdd77"},"o30_3100_routing":{"bytes":330182,"git_blob":"5157a5d76e8e63d6f10f7b6865daff88cdbb8393","path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional3100_controller001/routing.json","sha256":"c46001634f77b9220fdb378da137a7099a73e0abae8c846d6560156206028845"},"o30_362_roots":{"bytes":5712,"git_blob":"9771aeb37c7e5216fab1baea1002985483b7dcb8","sha256":"9bc83561616569a90b5fa5622db9dd883d6e612808ad51bbeba7f9592bc8b718"},"o30_362_routing":{"bytes":329929,"git_blob":"487f0b25d25d5528a33d1dfb69829276899a0371","path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional362_controller001/routing.json","sha256":"45138547e488b3293d1122407613e5b2dd7d801db2c2d2e2773e4e0acab2633f"},"o30_184_roots":{"bytes":3116,"git_blob":"ec7499972746f5ccc69e6136c1a082ded9bc3938","sha256":"6636c31276db04a4a6d8e14018931ff524bc8233bef8ab06b0b5fc78a11408e5"},"o30_184_routing":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional184_controller001/routing.json","git_blob":"50f828a3fb96f3c48dd080c01be9da72ca5dbf86","bytes":330075,"sha256":"3b5d1fba03179cdec09239236a45f5d71766e1e99cc52f28bc81cc7a28894606"},"o30_52_roots":{"bytes":934,"git_blob":"da25ef27ad1a2039eaddff13a86502f45c29eb33","sha256":"87f6296ebcea0ec96a5c292a05db427ef5e0139b8c06303dcd6e32582ca17d53"},"o30_52_routing":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional52_controller001/routing.json","git_blob":"a9b9de0bada320659c933181d83f495221676379","bytes":330089,"sha256":"63fdc5ab9fd82bdf35f19597acd36d50ec8a10e78917c5d9ffb8fff17b1b87a0"},"o30_34_roots":{"bytes":666,"git_blob":"99484cf2f47d31006d7e24008b85f1d281a7e40f","sha256":"b65e860bf7113387c7342930adf0cf253c51c18b41b282d13efc151685b86e70"},"o30_34_routing":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional34_controller001/routing.json","git_blob":"f7ed7affa666800142893050b37e6d206ce757b0","bytes":330106,"sha256":"8a2749ff1d16da1dbf954c4e74ebce83be0b3cb57a9f9c6bb29642a38a04f024"},"o30_20_roots":{"bytes":515,"sha256":"9f7da74a62f508cd2247b2e7f461c08a72776afb7f6ba333c4faeb728f33004e","git_blob":"3951cdf740fbcd0c0f3bd138b2ba9827fcbb3f44"},"o30_20_routing":{"bytes":330211,"sha256":"42daf1538b094e80de8752eb7d2b9b94f9c7110fd234ca4f2cf258a47c23d1ea","git_blob":"05f679d002a2a4253ff9061d42509937f00351bd"},"shared_expected":{"bytes":935078,"git_blob":"5df62e3b112caaa7c739575b79dfab1ae5b3f727","sha256":"d9b0edc1bf0ae8032c34dc702dd195a0989782b358e6f7049b04bf547856a378"}};

const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=a=>a.slice().sort((x,y)=>x-y);
eq(Object.keys(refs).sort(),Object.keys(INPUTS).sort(),"Exact fifteen routing data inputs");
for(const[k,p]of Object.entries(INPUTS)){u.checked(u.bytes(refs[k]),p,2<<20);ok(git.gitBlob(u.bytes(refs[k]))===p.git_blob,"Exact Git input "+k);}
const B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]),L=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const st=C[z].map((v,j)=>(v-C[a][j])/4);if(st.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*st[0])+5*(C[a][1]+k*st[1])+C[a][2]+k*st[2]));}
ok(L.length===109,"Independent 109 lines");
const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;
const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));};
const holes=(x,o)=>{const xs=new Set(x),os=new Set(o);return sort([...new Set(L.filter(l=>!l.some(p=>os.has(p))&&l.filter(p=>xs.has(p)).length===4).map(l=>l.find(p=>!xs.has(p))))]);};
for(const l of L)ok(L.some(z=>u.same(sort(l.map(xy)),sort(z))),"XY line automorphism");

const VALUES=[14,19,54,69,74,79,89,114],BASE=[0,1,60,120],BEFORE=[4,31,33,62],AFTER=[4,31,33,62,91],GLOBAL=[0,1,120];
const GV=B.filter(p=>![...GLOBAL,...AFTER].includes(p)),BV=B.filter(p=>![...BASE,...AFTER,30].includes(p));
function index(x,base,vars){const is=sort(x.filter(p=>!base.includes(p)).map(p=>vars.indexOf(p)));ok(is.length===3&&is[0]>=0&&is[0]<is[1]&&is[1]<is[2],"Exact colex triple");const[i,j,k]=is;return i+j*(j-1)/2+k*(k-1)*(k-2)/6;}
const gi=x=>index(x,GLOBAL,GV),bi=x=>index(x,BASE,BV),FIXED=["o30","o30_3100","o30_362","o30_184","o30_52","o30_34","o30_20"],ROLES=[...FIXED,"narrow90","shared9"];
const MAX=Object.fromEntries(ROLES.map(r=>[r,r==="shared9"?113:r==="narrow90"?2:3])),SEM=Object.fromEntries(ROLES.map(r=>[r,r==="shared9"?"actual_free_cells":"finite_stage_then_pure"]));
const selected={},routing={},unions=new Set();
for(const role of FIXED){const d=u.parse(refs[role+"_roots"]);ok(d.roots.length===d.count,"Exact root count");const ss=new Set();
 for(const row of d.roots){const x=sort([...BASE,...row.slice(1)]);ok(row.length===3&&new Set(x).size===6&&gi(x)===row[0]&&!x.includes(30),"Exact H6 root");ok(!unions.has(row[0]),"Disjoint fixed child domains");ss.add(row[0]);unions.add(row[0]);}
 selected[role]=ss;const r=u.parse(refs[role+"_routing"]),flags=u.b64decode(r.base64);u.checked(flags,r);ok(r.raw_H7_positions===246905,"Exact H7 routing universe");routing[role]={flags,names:r.role_names};
}
eq(FIXED.map(r=>selected[r].size),[2552,3100,362,184,52,34,20],"Exact child scope sizes");ok(unions.size===6304,"Conditional fixed child union");
const shared=u.parse(refs.shared_expected);ok(shared.scope.supported_H6_roots===18&&shared.native_select.bindings.length===2862,"Exact accepted Shared9 scope");
const byFamily=new Map(shared.runtime_batches.map(r=>[r.family.family_value,r])),pairKey=(f,cells)=>[f,...sort(cells)].join("/"),byBinding=new Map(shared.native_select.bindings.map(r=>[pairKey(r.frame,r.cells),r])),earlyByIndex=new Map();
for(const f of byFamily.values())for(const projection of ["canonical","xy"]){const r=projection==="canonical"?f.family:f.family.XY_companion,x6=r.x6;ok(gi(x6)===r.H6_index&&!earlyByIndex.has(r.H6_index),"Exact early root");eq(f.family.before_o5,AFTER,"Exact Shared9 pre-O6 frame");eq(projection==="canonical"?x6:sort(f.family.x6.map(xy)),x6,"Exact XY projection");earlyByIndex.set(r.H6_index,{family:f.family.family_value,projection,q:projection==="canonical"?104:24,x6});}
const first=[],starts=[],unique=new Set(),roleCounts=Object.fromEntries(ROLES.map(r=>[r,0])),next={},nested={},indices=Object.fromEntries(FIXED.map(r=>[r,new Set()])),early=[],representatives=new Map(),finiteRoutes=[];
const secondHash=makeSHA();secondHash.update(u.bytes("["));let secondCount=0;
function secondRow(row){if(secondCount)secondHash.update(u.bytes(","));secondHash.update(u.bytes(JSON.stringify(row)));secondCount++;}
for(const v of VALUES){const x5=sort([...BASE,v]);ok(!won(x5)&&!won(BEFORE)&&!won(AFTER)&&!holes(x5,AFTER).length,"Actual O5 timing");starts.push([v,x5,91]);const legal=B.filter(p=>!x5.includes(p)&&!AFTER.includes(p));ok(legal.length===115,"Exact X6 domain");
 for(const p of legal){const x6=sort([...x5,p]),i=gi(x6),ev=earlyByIndex.get(i);let role,q,family=null,projection=null;
  if(ev){role="shared9";q=ev.q;family=ev.family;projection=ev.projection;eq(x6,ev.x6,"Exact early child board");ok(FIXED.filter(r=>r!=="o30_20").every(r=>!selected[r].has(i)),"Old fixed domains remain disjoint");ok(selected.o30_20.has(i),"Two explicit Shared9 priority overlaps");
   early.push({H6_index:i,H5_move:v,X6_move:p,role,reply_O6:q,family_value:family,projection,x6});
  }else if(p===30){role="narrow90";q=90;eq(holes(x6,AFTER),[90],"Actual forced narrow90");}
  else{const hit=FIXED.filter(r=>selected[r].has(i));ok(hit.length===1,"Exactly one fixed child domain");role=hit[0];q=30;indices[role].add(i);}
  const o6=sort([...AFTER,q]);ok(!won(x6)&&!x6.includes(q)&&!AFTER.includes(q)&&!won(o6)&&!holes(x6,o6).length,"Every legal actual O6");ok(holes(x6,AFTER).every(h=>h===q),"Every earlier threat blocked");roleCounts[role]++;unique.add(i);
  first.push([v,p,i,role,q,113,MAX[role],SEM[role]]);
  const legal7=B.filter(z=>!x6.includes(z)&&!o6.includes(z));ok(legal7.length===113,"Exact X7 domain");
  for(const z of legal7){const x7=sort([...x6,z]);ok(!won(x7),"Every X7 before O7");let cr="narrow90",ci=null;
   if(FIXED.includes(role)){ci=bi(x7);const r=routing[role];ok(r.flags[ci]>0,"Every fixed H7 assigned");cr=r.names[r.flags[ci]-1];ok(["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010"].includes(cr),"Known exact child role");}
   else if(role==="shared9"){cr=z===90?"shared9_counter":"shared9_direct";
    if(z===90)eq(holes(x7,o6),[30],"Actual Shared9 counter forced O7");
    else{const zc=projection==="xy"?xy(z):z,br=byBinding.get(pairKey(0,[family,zc]));ok(br,"Exact accepted Shared9 selector");ci=br.index;const q7=projection==="xy"?xy(br.reply):br.reply;ok(!x7.includes(q7)&&!o6.includes(q7)&&!won([...o6,q7]),"Actual Shared9 direct O7");ok(holes(x7,o6).every(h=>h===q7),"Shared9 blocks every threat");}
   }
   const row=[v,p,i,z,role,cr,ci];secondRow(row);next[cr]=(next[cr]||0)+1;nested[role+"/"+cr]=(nested[role+"/"+cr]||0)+1;
   const key=[v,role,cr].join("/");if(!representatives.has(key))representatives.set(key,row);
   if(["finite26","finite22","finite4","narrow"].includes(cr))finiteRoutes.push({H5_move:v,X6_move:p,H6_index:i,X7_move:z,role,H7_role:cr,child_H7_index:ci});
  }
 }
}
ok(first.length===920&&secondCount===103960&&unique.size===892,"Exact eight-root geometric domain");
eq(early.map(r=>[r.H5_move,r.X6_move,r.family_value,r.projection]),[[19,100,79,"xy"],[79,20,79,"canonical"]],"Exactly two Shared9 priority projections");ok(finiteRoutes.length===0,"No reachable finite4/22/26/narrow child route");
secondHash.update(u.bytes("]\n"));const secondDigest=secondHash.digest();
const fixtures=[],push=(r,scenario,prefix,extras={})=>fixtures.push({id:fixtures.length,H5_move:r[0],X6_move:r[1],role:r[4],first_child_index:r[2],H7_role:r[5],child_H7_index:r[6],scenario,prefix_X_moves:prefix,early_prefix_contract:null,expected_finite_O_replies:[],expected_finite_rank_path:[],finite_entry_pin:null,expected_terminal_on_prefix:null,rule:"prefix_then_smallest_legal_X_then_actual_ordinary_terminal",maximum_X_callbacks:58,...extras});
for(const v of VALUES)for(const role of[...FIXED,"narrow90"])for(const cr of["direct","primary","primary002","primary004","primary005","primary006","primary007","primary008","primary009","primary010","alternate","narrow90"]){
 const row=representatives.get([v,role,cr].join("/"));if(!row)continue;
 for(const kind of(cr.startsWith("primary")||cr==="alternate"?["forced","OWIN"]:["ordinary"])){
  const prefix=[row[1],row[3]];if(kind!=="ordinary"){const q7=cr==="alternate"?34:32,end=cr==="alternate"?32:34,x7=sort([...BASE,v,...prefix]),o7=sort([...AFTER,30,q7]),legal8=B.filter(p=>!x7.includes(p)&&!o7.includes(p));ok(legal8.includes(end),"Exact counter endpoint");const xp=kind==="forced"?end:legal8.find(p=>p!==end);ok(xp!==undefined&&!won([...x7,xp]),"Actual counter X-before-O");if(kind==="OWIN")ok(won([...o7,end]),"Actual counter OWIN");prefix.push(xp);}
  push(row,kind,prefix);
 }
}
const fixedRoleFixtureCount=fixtures.length;
for(const e of early){
 const f=byFamily.get(e.family_value),t=e.projection==="xy"?xy:q=>q,v=e.H5_move,p=e.X6_move,q6=e.reply_O6;
 const rootx=f.family.x6,rooto=[...AFTER,104],cx=[...rootx,90],co=[...rooto,30];
 const initial=f.initial_H7_records,direct=initial.find(r=>r[2]==="single"&&r[0]!==90&&!won([...rooto,r[1]]));
 ok(direct,"Nonterminal early direct");const ci=byBinding.get(pairKey(0,[e.family_value,direct[0]])).index;
 const directRow=[v,p,e.H6_index,t(direct[0]),"shared9","shared9_direct",ci],counter=[v,p,e.H6_index,90,"shared9","shared9_counter",null];
 const contract=(replies,kinds)=>({family_value:e.family_value,projection:e.projection,actual_O_replies:replies,canonical_kinds:kinds,child_rank_semantics:"actual_free_cells"});
 push(directRow,"early_direct",[p,t(direct[0])],{early_prefix_contract:contract([q6,t(direct[1])],["start","single"])});
 for(const ep of[32,34])push(counter,"early_endpoint"+ep,[p,90,ep],{early_prefix_contract:contract([q6,30,ep===32?34:32],["start","counter","single"])});
 const equal=f.initial_counter_records.find(r=>r[1]==="equal"&&r[3]==="counter"&&!won([...co,r[2]]));
 ok(equal&&!won([...cx,equal[0]]),"Live equal preview");push(counter,"early_equal",[p,90,t(equal[0])],{early_prefix_contract:contract([q6,30,t(equal[2])],["start","counter","counter"])});
 const unequal=f.initial_counter_records.find(r=>r[1]==="unequal"&&r[3]==="pending"&&!won([...co,34,r[5]])&&!won([...cx,r[0],32])&&holes([...cx,r[0]],co).length===0);
 ok(unequal,"Live pending-preview witness");const ql=unequal[5],xx=[...cx,unequal[0]],oo=[...co,34];
 ok(!xx.includes(ql)&&!oo.includes(ql),"Pending forced O reply legal");
 push(counter,"early_pending_forced",[p,90,t(unequal[0]),32],{early_prefix_contract:contract([q6,30,34,t(ql)],["start","counter","pending","single"])});
 const dev=B.find(z=>!xx.includes(z)&&!oo.includes(z)&&z!==32);ok(dev!==undefined&&!won([...xx,dev])&&won([...oo,32]),"Pending actual OWIN");
 push(counter,"early_pending_OWIN",[p,90,t(unequal[0]),t(dev)],{early_prefix_contract:contract([q6,30,34,32],["start","counter","pending","OWIN"]),expected_terminal_on_prefix:"OWIN"});
}

fixtures.sort((a,b)=>VALUES.indexOf(a.H5_move)-VALUES.indexOf(b.H5_move)||a.id-b.id);fixtures.forEach((r,i)=>{r.id=i;});
const batches=[];for(const v of VALUES){const rows=fixtures.filter(r=>r.H5_move===v);for(let i=0;i<rows.length;i+=20){const part=rows.slice(i,i+20);batches.push({number:batches.length,phase:"fixtures"+String(batches.length).padStart(3,"0"),H5_move:v,row_ids:part.map(r=>r.id),ordinary_fixture_count:part.length,fixed_OWIN:part.filter(r=>r.scenario==="OWIN"||r.expected_terminal_on_prefix==="OWIN").length});}}
const scenarioCounts={};for(const r of fixtures)scenarioCounts[r.scenario]=(scenarioCounts[r.scenario]||0)+1;
const fixed=fixtures.filter(r=>r.scenario==="OWIN"||r.expected_terminal_on_prefix==="OWIN").length;
const frame={base_x:BASE,before_o4:BEFORE,selected_X5:VALUES,selected_O5:91,selected_H5_roots:8,legal_X6_interfaces:920,local_H5_only:true,rank_semantics:"actual_free_cells",max_start_remaining:115};
return{geometry:{format:"H5-EIGHT20-LAZY-GEOMETRY-V1",frame,lines:109,all_start_boards_and_O5_legal:true,all_legal_X6_nonwinning:true,all_child_O6_legal:true,all_legal_X7_nonwinning:true,H5_starts:8,X6_interfaces:920,distinct_H6_children:unique.size,child_roles:roleCounts,geometric_X7_interfaces:secondCount,next_roles:next,next_roles_by_H6_role:nested,all_reached_O30_H7_assigned:true,rank_semantics:"actual_free_cells",max_start_remaining:115,rank_after_first_O6:113,child_rank_semantics:SEM,child_max_remaining:MAX,start_rows:starts,first_interfaces:first,first_interface_sha256:u.sha(u.bytes(u.encoded(first))),second_interface_sha256:secondDigest,finite_route_instances:finiteRoutes,finite_entries:{},child_source_validity_replayed:false,completed_child_receipts_required:true,H620_receipt_required:true},
fixtures:{format:"H5-EIGHT20-LAZY-FIXTURE-PLAN-V1",frame,ordinary_fixture_count:fixtures.length,scenario_counts:scenarioCounts,fixed_OWIN_on_prefix:fixed,DRAW_eligible:fixtures.length-fixed,ordinary_fixed_role_fixture_count:fixedRoleFixtureCount,shared_family_fixture_count:early.length*6,finite_fixture_count:0,fixture_batches:batches,rows:fixtures,reachable_finite_policy_fixture_claimed:true,pure_certificates_replayed:false,early_binding_choice_is_fixture_scheduling_only:true},
indices:Object.fromEntries(FIXED.map(r=>[r,sort([...indices[r]])])),early_routes:early,source_completion_claimed:false,source_execution_claimed:false};
}