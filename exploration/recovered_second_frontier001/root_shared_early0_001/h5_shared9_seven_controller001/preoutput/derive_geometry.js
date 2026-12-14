function deriveH5Shared9SevenGeometry(u,git,makeSHA,refs){
"use strict";
const INPUTS={"typed_table":{"git_blob":"bfb4e7f9414239f24357a7e4cbdac96faf19cec7","bytes":66270,"sha256":"244a209fbcae4638ae6273cf61cbe13c36ee829a5f890dd99011d7713c89dd51"},"shared_expected":{"git_blob":"5df62e3b112caaa7c739575b79dfab1ae5b3f727","bytes":935078,"sha256":"d9b0edc1bf0ae8032c34dc702dd195a0989782b358e6f7049b04bf547856a378"},"o30_routing":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_subset2552_controller001/routing.json","bytes":330581,"git_blob":"a77a6687a56ef1cfee86cb41bd0e3031b8a63074","sha256":"fc94f7437f156913c13854679ffc6d8f88bbed6c00c49bf19f75cdcc2b3280a8"},"o30_roots":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis001/h6_blockers001/roots2552.json","bytes":38689,"git_blob":"91ea18fb0eea9cabccc35d8a1221783b152e2966","sha256":"737f33b8ab2b90738623485a9f5505997281634187f4c169a726961c7fe4204a"},"o30_3100_roots":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional3100_controller001/roots3100.json","bytes":91114,"git_blob":"f8d2ac4a6e2a449ddc15763334c707de7732819a","sha256":"3008b460d3c6727128bcc4cbb71064fb5d5c24ddad861c4d4191663dd37cdd77"},"o30_3100_routing":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional3100_controller001/routing.json","bytes":330182,"git_blob":"5157a5d76e8e63d6f10f7b6865daff88cdbb8393","sha256":"c46001634f77b9220fdb378da137a7099a73e0abae8c846d6560156206028845"},"o30_362_roots":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional362_controller001/roots362.json","bytes":5712,"git_blob":"9771aeb37c7e5216fab1baea1002985483b7dcb8","sha256":"9bc83561616569a90b5fa5622db9dd883d6e612808ad51bbeba7f9592bc8b718"},"o30_362_routing":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional362_controller001/routing.json","bytes":329929,"git_blob":"487f0b25d25d5528a33d1dfb69829276899a0371","sha256":"45138547e488b3293d1122407613e5b2dd7d801db2c2d2e2773e4e0acab2633f"},"finite22_index":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source002/runs/actions-49111088073-1/finite.index.json","bytes":12815,"sha256":"c447b9530313f18f8c82e1a20bba865ef1e830d4ce0a9d486365b00ac469f1ab","git_blob":"d02d9abe7b100a8dd5656c418003c16f7ba56f11"},"finite26_policies":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source001/runs/actions-49097804769-1/finite.policies.jsonl","bytes":176505,"sha256":"f6aa0dee22d765c63fc27a4e350be025fbdd82371c84f068f1f7e7786af728ef","git_blob":"fda911f8930d0f839595e91a01431a3302402f00"},"finite26_index":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source001/runs/actions-49097804769-1/finite.index.json","bytes":14839,"sha256":"c5c2e4a89628029f5d2413651eec66eed2afb096ed3c8bd4fd508b824814c4b8","git_blob":"ef22e3b37728c280b17539fc419e3b3f9175cea4"},"finite22_policies":{"path":"exploration/recovered_second_frontier001/root_shared_early0_001/forced_h7_finite_source002/runs/actions-49111088073-1/finite.policies.jsonl","bytes":373183,"sha256":"040b8cee743c77b38e9e9e8aad452c4bad5275b50f4116e7287f1dd2992da49c","git_blob":"4336265ab61e1f105f2efc3c95dae617ac92a238"}};
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sort=a=>a.slice().sort((x,y)=>x-y);
for(const[k,p]of Object.entries(INPUTS)){ok(typeof refs[k]==="string","Raw "+k);u.checked(u.bytes(refs[k]),p);ok(git.gitBlob(u.bytes(refs[k]))===p.git_blob,"Git "+k);}
const B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]),L=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const st=C[z].map((v,j)=>(v-C[a][j])/4);if(st.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*st[0])+5*(C[a][1]+k*st[1])+C[a][2]+k*st[2]));}
ok(L.length===109,"Independent 109 lines");
const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;
const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));};
const holes=(x,o)=>{const xs=new Set(x),os=new Set(o);return sort([...new Set(L.filter(l=>!l.some(p=>os.has(p))&&l.filter(p=>xs.has(p)).length===4).map(l=>l.find(p=>!xs.has(p))))]);};
for(const l of L)ok(L.some(z=>u.same(sort(l.map(xy)),sort(z))),"XY line automorphism");
const VALUES=[41,61,64,81,93,121,123],BASE=[0,1,60,120],BEFORE=[4,31,33,62],AFTER=[4,31,33,62,91],GLOBAL=[0,1,120];
const GV=B.filter(p=>![...GLOBAL,...AFTER].includes(p)),BV=B.filter(p=>![...BASE,...AFTER,30].includes(p));
const index=(x,base,vars)=>{const is=sort(x.filter(p=>!base.includes(p)).map(p=>vars.indexOf(p)));ok(is.length===3&&is[0]>=0&&is[0]<is[1]&&is[1]<is[2],"Exact colex triple");const[i,j,k]=is;return i+j*(j-1)/2+k*(k-1)*(k-2)/6;};
const gi=x=>index(x,GLOBAL,GV),bi=x=>index(x,BASE,BV),FIXED=["o30","o30_3100","o30_362"],ROLES=[...FIXED,"narrow90","shared9"];
const MAX={o30:3,o30_3100:3,o30_362:3,narrow90:2,shared9:113},SEM=Object.fromEntries(ROLES.map(r=>[r,r==="shared9"?"actual_free_cells":"finite_stage_then_pure"]));
const selected={},routing={};for(const role of FIXED){selected[role]=new Set(u.parse(refs[role+"_roots"]).roots.map(r=>r[0]));const r=u.parse(refs[role+"_routing"]),flags=u.b64decode(r.base64);u.checked(flags,r);ok(r.raw_H7_positions===246905,"H7 domain");routing[role]={flags,names:r.role_names};}
eq(FIXED.map(r=>selected[r].size),[2552,3100,362],"Exact completed domains");for(const r of FIXED)for(const t of FIXED)if(r!==t)ok(![...selected[r]].some(i=>selected[t].has(i)),"Disjoint completed domains");
const typed=u.parse(refs.typed_table),shared=u.parse(refs.shared_expected);eq(sort(typed.H5_values),VALUES,"Seven literal roots");
ok(typed.rows.length===7&&shared.scope.supported_H6_roots===18&&shared.native_select.bindings.length===2862,"Exact typed and shared scopes");
const byV=new Map(typed.rows.map(r=>[r.X5,r])),byFamily=new Map(shared.runtime_batches.map(r=>[r.family.family_value,r]));
const pairKey=(f,cells)=>[f,...sort(cells)].join("/"),byBinding=new Map(shared.native_select.bindings.map(r=>[pairKey(r.frame,r.cells),r]));
ok(byBinding.size===2862,"Unique shared selected boards");
const first=[],starts=[],unique=new Set(),roleCounts=Object.fromEntries(ROLES.map(r=>[r,0])),next={},nested={},indices=Object.fromEntries(FIXED.map(r=>[r,new Set()])),early=[],representatives=new Map(),finiteRoutes=[];
const secondHash=makeSHA();secondHash.update(u.bytes("["));let secondCount=0;
const secondRow=row=>{if(secondCount)secondHash.update(u.bytes(","));secondHash.update(u.bytes(JSON.stringify(row)));secondCount++;};
for(const v of VALUES){
 const t=byV.get(v),x5=sort([...BASE,v]);eq(t.x5,x5,"Typed X5");eq(t.after_o5,AFTER,"Typed O5");ok(t.reply_O5===91&&t.outer_start_rank===115&&t.shared9_initial_child_rank===113&&!t.pending_52_children.length,"Typed rank/pending52");
 ok(!won(x5)&&!won(BEFORE)&&!won(AFTER)&&!holes(x5,AFTER).length,"Actual O5 legality and timing");
 const legal=B.filter(p=>!x5.includes(p)&&!AFTER.includes(p));eq(sort(t.branches.map(r=>r.X6)),legal,"Full typed 115 callbacks");starts.push([v,x5,91]);const branches=new Map(t.branches.map(r=>[r.X6,r]));
 for(const p of legal){
  const x6=sort([...x5,p]),i=gi(x6),tb=branches.get(p);ok(tb.H6_index===i,"Typed H6 index");
  let role,q,family=null,projection=null;
  if(p===30){role="narrow90";q=90;ok(tb.provider==="accepted_narrow90"&&tb.reply_O6===null&&tb.reply_from_authenticated_child===true,"Narrow literal boundary");eq(holes(x6,AFTER),[90],"Forced narrow90");}
  else if(p===20||p===100){
   role="shared9";q=p===20?104:24;family=tb.family_value;projection=p===20?"canonical":"xy";
   ok(tb.provider==="pending_shared9"&&tb.reply_O6===q&&tb.child_start_rank===113,"Shared typed boundary");
   ok(tb.orientation===(p===20?"canonical":"XY")&&VALUES.includes(family),"Shared family identity");const f=byFamily.get(family);ok(f,"Reached canonical family");
   eq(x6,p===20?f.family.x6:f.family.XY_companion.x6,"Exact canonical or projected root");
   eq(AFTER,f.family.before_o5,"Shared before O5");ok((p===20?f.family.H6_index:f.family.XY_companion.H6_index)===i,"Shared root index");
   ok(FIXED.every(r=>!selected[r].has(i)),"Earlier source disjoint from fixed O30");
   early.push({H6_index:i,H5_move:v,X6_move:p,role,reply_O6:q,family_value:family,projection,x6});
  }else{
   const hit=FIXED.filter(r=>selected[r].has(i));ok(hit.length===1,"One accepted fixed-O30 domain");role=hit[0];q=30;
   ok(tb.provider==="roster6198_fixed_O6_30"&&tb.reply_O6===30,"Typed fixed-O30 boundary");indices[role].add(i);
  }
  const o6=sort([...AFTER,q]);ok(!won(x6)&&!x6.includes(q)&&!AFTER.includes(q)&&!won(o6)&&!holes(x6,o6).length,"Every X6 before legal O6");
  ok(holes(x6,AFTER).every(h=>h===q),"O6 blocks earlier threat");roleCounts[role]++;unique.add(i);
  first.push([v,p,i,role,q,113,MAX[role],SEM[role]]);
  const legal7=B.filter(z=>!x6.includes(z)&&!o6.includes(z));ok(legal7.length===113,"113 legal X7");
  for(const z of legal7){
   const x7=sort([...x6,z]);ok(!won(x7),"Every actual X7 nonwinning");let cr="narrow90",ci=null;
   if(FIXED.includes(role)){ci=bi(x7);const r=routing[role];ok(r.flags[ci]>0,"Assigned completed H7");cr=r.names[r.flags[ci]-1];ok(["direct","primary","primary002","primary004","alternate","finite26","finite22"].includes(cr),"Reached fixed H7 role");}
   else if(role==="shared9"){
    cr=z===90?"shared9_counter":"shared9_direct";
    if(z===90)eq(holes(x7,o6),[30],"Forced special O7");
    else{const zc=projection==="xy"?xy(z):z,br=byBinding.get(pairKey(0,[family,zc]));ok(br,"Exact fresh shared selector");ci=br.index;const q7=projection==="xy"?xy(br.reply):br.reply;ok(!x7.includes(q7)&&!o6.includes(q7)&&!won([...o6,q7]),"Shared direct legal nonterminal O7");ok(holes(x7,o6).every(h=>h===q7),"Shared direct blocks all actual threats");}
   }
   const row=[v,p,i,z,role,cr,ci];secondRow(row);next[cr]=(next[cr]||0)+1;nested[role+"/"+cr]=(nested[role+"/"+cr]||0)+1;
   const key=[v,role,cr].join("/");if(!representatives.has(key))representatives.set(key,row);
   if(cr==="finite26"||cr==="finite22")finiteRoutes.push({H5_move:v,X6_move:p,H6_index:i,X7_move:z,role,H7_role:cr,child_H7_index:ci});
  }
 }
}
secondHash.update(u.bytes("]\n"));const secondDigest=secondHash.digest();
eq(roleCounts,{o30:592,o30_3100:189,o30_362:3,narrow90:7,shared9:14},"Exact five-provider census");
eq(next,{direct:77434,primary:10640,alternate:60,primary002:442,primary004:4,finite26:4,finite22:8,shared9_direct:1568,shared9_counter:14,narrow90:791},"Exact H7 role census");
ok(first.length===805&&secondCount===90965&&unique.size===784&&early.length===14&&finiteRoutes.length===12,"Exact literal seven-root closure");
const finiteBooks={},finiteSummaries={};
for(const role of["finite26","finite22"]){
 const idx=u.parse(refs[role+"_index"]),raw=refs[role+"_policies"];finiteBooks[role]={};
 for(const i of [...new Set(finiteRoutes.filter(r=>r.H7_role===role).map(r=>r.child_H7_index))]){
  const ent=idx.entries.find(e=>e.index===i);ok(ent,"Exact finite index entry");const s=raw.slice(ent.offset,ent.offset+ent.bytes);u.checked(u.bytes(s),ent);const book=u.parse(s);ok(book.index===i&&book.reply===ent.reply&&!book.node.unknown.length,"Exact retained finite book");
  const paths=[],counts={nodes:0,callbacks:0,pure:0,OWIN:0};
  function walk(node,pathX=[],pathO=[]){
   counts.nodes++;const x=node.x,o=node.o;ok(x.length===o.length&&!x.some(p=>o.includes(p))&&!won(x)&&!won(o)&&!node.unknown.length,"Finite preturn is live");
   const legal=B.filter(p=>!x.includes(p)&&!o.includes(p));eq(sort(Object.keys(node.book).map(Number)),legal,"Finite every legal callback");let height=1;
   for(const p of legal){const v=node.book[String(p)];ok(Array.isArray(v)&&v.length===2,"Finite pair");const[q,ch]=v,xx=sort([...x,p]);ok(!won(xx)&&Number.isInteger(q)&&!xx.includes(q)&&!o.includes(q),"Finite X-before-O");const oo=sort([...o,q]);counts.callbacks++;
    if(ch==="OWIN"){ok(won(oo),"Actual finite OWIN");counts.OWIN++;paths.push({x:[...pathX,p],o:[...pathO,q],terminal:"OWIN"});}
    else if(Array.isArray(ch)){ok(ch.length===2&&[0,1,2].includes(ch[0])&&Array.isArray(ch[1])&&ch[1].length===5&&ch[1].every(m=>Number.isInteger(m)&&m>=0&&m<2**25),"Retained pure descriptor shape");ok(!won(oo),"Finite pure continuation remains live");counts.pure++;paths.push({x:[...pathX,p],o:[...pathO,q],terminal:"CONTINUE"});}
    else{ok(ch&&typeof ch==="object","Nested finite node");eq(ch.x,xx,"Nested actual X");eq(ch.o,oo,"Nested actual O");height=Math.max(height,1+walk(ch,[...pathX,p],[...pathO,q]));}
   }return height;
  }
  const height=walk(book.node);ok(height===ent.remaining&&counts.pure===111,"Finite height and pure leaf census");
  finiteBooks[role][i]={book,entry:ent,height,paths};finiteSummaries[role+"/"+i]={height,entry_pin:{bytes:ent.bytes,sha256:ent.sha256},...counts};
 }
}
const fixtures=[],push=(r,scenario,prefix,extras={})=>fixtures.push({id:fixtures.length,H5_move:r[0],X6_move:r[1],role:r[4],first_child_index:r[2],H7_role:r[5],child_H7_index:r[6],scenario,prefix_X_moves:prefix,early_prefix_contract:null,expected_finite_O_replies:[],expected_finite_rank_path:[],finite_entry_pin:null,expected_terminal_on_prefix:null,rule:"prefix_then_smallest_legal_X_then_actual_ordinary_terminal",maximum_X_callbacks:58,...extras});
for(const v of VALUES)for(const role of[...FIXED,"narrow90"])for(const cr of["direct","primary","primary002","primary004","alternate","narrow90"]){
 const row=representatives.get([v,role,cr].join("/"));if(!row)continue;
 for(const kind of(cr.startsWith("primary")||cr==="alternate"?["forced","OWIN"]:["ordinary"])){
  const prefix=[row[1],row[3]];
  if(kind!=="ordinary"){const q7=cr==="alternate"?34:32,end=cr==="alternate"?32:34,x7=sort([...BASE,v,...prefix]),o7=sort([...AFTER,30,q7]),legal8=B.filter(p=>!x7.includes(p)&&!o7.includes(p));ok(legal8.includes(end),"Counter endpoint");const xp=kind==="forced"?end:legal8.find(p=>p!==end);ok(xp!==undefined&&!won([...x7,xp]),"Counter X before O");if(kind==="OWIN")ok(won([...o7,end]),"Actual counter OWIN");prefix.push(xp);}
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
const comparePath=(a,b)=>{for(let i=0;i<Math.min(a.x.length,b.x.length);i++)if(a.x[i]!==b.x[i])return a.x[i]-b.x[i];return a.x.length-b.x.length;};
for(const r of finiteRoutes){
 const v=finiteBooks[r.H7_role][r.child_H7_index],b=v.book,x7=sort([...BASE,r.H5_move,r.X6_move,r.X7_move]),o7=sort([...AFTER,30,b.reply]);eq(b.node.x,x7,"Finite reached X7");eq(b.node.o,o7,"Finite reached O7");
 const deep=v.paths.filter(p=>p.terminal==="CONTINUE"&&p.x.length===v.height).sort(comparePath);ok(deep.length,"Deep finite pure path");
 const plans=[["finite_lowest",deep[0]],["finite_highest",deep[deep.length-1]]],wins=v.paths.filter(p=>p.terminal==="OWIN").sort(comparePath);if(wins.length)plans.push(["finite_OWIN",wins[0]]);
 for(const [scenario,path]of plans){
  const rank=[v.height];let node=b.node;for(const p of path.x){const ch=node.book[String(p)][1];rank.push(ch&&typeof ch==="object"&&!Array.isArray(ch)?1:0);if(rank[rank.length-1])node=ch;}
  push([r.H5_move,r.X6_move,r.H6_index,r.X7_move,r.role,r.H7_role,r.child_H7_index],scenario,[r.X6_move,r.X7_move,...path.x],{expected_finite_O_replies:[b.reply,...path.o],expected_finite_rank_path:rank,finite_entry_pin:{bytes:v.entry.bytes,sha256:v.entry.sha256},expected_terminal_on_prefix:path.terminal});
 }
}
fixtures.sort((a,b)=>VALUES.indexOf(a.H5_move)-VALUES.indexOf(b.H5_move)||a.id-b.id);fixtures.forEach((r,i)=>{r.id=i;});
const batches=[];for(const v of VALUES){const rows=fixtures.filter(r=>r.H5_move===v);for(let i=0;i<rows.length;i+=20){const part=rows.slice(i,i+20);batches.push({number:batches.length,phase:"fixtures"+String(batches.length).padStart(3,"0"),H5_move:v,row_ids:part.map(r=>r.id),ordinary_fixture_count:part.length,fixed_OWIN:part.filter(r=>r.scenario==="OWIN"||r.expected_terminal_on_prefix==="OWIN").length});}}
const scenarioCounts={};for(const r of fixtures)scenarioCounts[r.scenario]=(scenarioCounts[r.scenario]||0)+1;
const fixed=fixtures.filter(r=>r.scenario==="OWIN"||r.expected_terminal_on_prefix==="OWIN").length;
const frame={base_x:BASE,before_o4:BEFORE,selected_X5:VALUES,selected_O5:91,selected_H5_roots:7,legal_X6_interfaces:805,local_H5_only:true,rank_semantics:"actual_free_cells",max_start_remaining:115};
return{geometry:{format:"H5-SHARED9-SEVEN-GEOMETRY-V1",frame,lines:109,all_start_boards_and_O5_legal:true,all_legal_X6_nonwinning:true,all_child_O6_legal:true,all_legal_X7_nonwinning:true,H5_starts:7,X6_interfaces:805,distinct_H6_children:unique.size,child_roles:roleCounts,geometric_X7_interfaces:secondCount,next_roles:next,next_roles_by_H6_role:nested,all_reached_O30_H7_assigned:true,rank_semantics:"actual_free_cells",max_start_remaining:115,rank_after_first_O6:113,child_rank_semantics:SEM,child_max_remaining:MAX,start_rows:starts,first_interfaces:first,first_interface_sha256:u.sha(u.bytes(u.encoded(first))),second_interface_sha256:secondDigest,finite_route_instances:finiteRoutes,finite_entries:finiteSummaries,child_source_validity_replayed:false,shared9_acceptance_pending:true,no_184_or_52_dependency:true},
 fixtures:{format:"H5-SHARED9-SEVEN-FIXTURE-PLAN-V1",frame,ordinary_fixture_count:fixtures.length,scenario_counts:scenarioCounts,fixed_OWIN_on_prefix:fixed,DRAW_eligible:fixtures.length-fixed,ordinary_fixed_role_fixture_count:fixedRoleFixtureCount,shared_family_fixture_count:early.length*6,finite_fixture_count:fixtures.length-fixedRoleFixtureCount-early.length*6,fixture_batches:batches,rows:fixtures,reachable_finite_policy_fixture_claimed:true,pure_certificates_replayed:false,early_binding_choice_is_fixture_scheduling_only:true},
 indices:Object.fromEntries(FIXED.map(r=>[r,sort([...indices[r]])])),early_routes:early,shared_scope_families:shared.scope.families,
 audit:{format:"H5-SHARED9-SEVEN-GEOMETRY-AUDIT-V1",inputs:INPUTS,first_interfaces:805,next_interfaces:90965,first_roles:roleCounts,next_roles:next,unique_H6:unique.size,finite_entries:finiteSummaries,finite_routes:finiteRoutes.length,fixtures:fixtures.length,fixture_batches:batches.length,fixed_OWIN:fixed,DRAW_eligible:fixtures.length-fixed,shared9_acceptance_pending:true,source_execution_claimed:false,pure_certificate_validity_replayed:false}};
}
