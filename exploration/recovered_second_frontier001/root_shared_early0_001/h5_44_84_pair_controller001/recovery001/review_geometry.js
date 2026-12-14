function reviewH54484PairGeometry(u,makeSHA,refs,geometry,plan){
"use strict";
const INPUTS={"census":{"bytes":74828,"git_blob":"9edc8f35e717bdcc85fce6bd18320d9354eb7c79","sha256":"7073d72dafd51dc07726f4ab1e68967605c6b5731319c15879b4a900a8be18ba"},"family44_expected":{"bytes":133121,"git_blob":"d8e35793b6c1b82e50787c3db89bc27cf7681b42","sha256":"f1c6efe869ae94622fc0b8cd20038bdfa202988ba8755de6f28943f93a73caf9"},"o30_3100_roots":{"bytes":91114,"git_blob":"f8d2ac4a6e2a449ddc15763334c707de7732819a","path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional3100_controller001/roots3100.json","sha256":"3008b460d3c6727128bcc4cbb71064fb5d5c24ddad861c4d4191663dd37cdd77"},"o30_3100_routing":{"bytes":330182,"git_blob":"5157a5d76e8e63d6f10f7b6865daff88cdbb8393","path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_additional3100_controller001/routing.json","sha256":"c46001634f77b9220fdb378da137a7099a73e0abae8c846d6560156206028845"},"o30_roots":{"bytes":38689,"git_blob":"91ea18fb0eea9cabccc35d8a1221783b152e2966","path":"exploration/recovered_second_frontier001/root_shared_early0_001/primary_residual_analysis001/h6_blockers001/roots2552.json","sha256":"737f33b8ab2b90738623485a9f5505997281634187f4c169a726961c7fe4204a"},"o30_routing":{"bytes":330581,"git_blob":"a77a6687a56ef1cfee86cb41bd0e3031b8a63074","path":"exploration/recovered_second_frontier001/root_shared_early0_001/alternate30_h6_subset2552_controller001/routing.json","sha256":"fc94f7437f156913c13854679ffc6d8f88bbed6c00c49bf19f75cdcc2b3280a8"},"shared_expected":{"bytes":935078,"git_blob":"5df62e3b112caaa7c739575b79dfab1ae5b3f727","sha256":"d9b0edc1bf0ae8032c34dc702dd195a0989782b358e6f7049b04bf547856a378"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),sorted=a=>a.slice().sort((a,b)=>a-b);
for(const[k,p]of Object.entries(INPUTS)){ok(typeof refs[k]==="string","Pinned reviewer input "+k);u.checked(u.bytes(refs[k]),p);}
const board=Array.from({length:125},(_,i)=>i),coord=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],cell=([a,b,c])=>25*a+5*b+c,lines=[];
for(const dx of [-1,0,1])for(const dy of [-1,0,1])for(const dz of [-1,0,1]){
 const d=[dx,dy,dz],first=d.find(x=>x!==0);if(first!==1)continue;
 for(const p of board){const start=coord(p),end=start.map((x,i)=>x+4*d[i]);if(end.some(x=>x<0||x>4))continue;lines.push(Array.from({length:5},(_,k)=>cell(start.map((x,i)=>x+k*d[i]))));}
}
ok(lines.length===109&&new Set(lines.map(l=>sorted(l).join(","))).size===109,"109 independent direction-generated lines");
const win=a=>{const s=new Set(a);return lines.some(l=>l.every(p=>s.has(p)));},holes=(x,o)=>{const xs=new Set(x),os=new Set(o);return sorted([...new Set(lines.filter(l=>l.every(p=>!os.has(p))&&l.filter(p=>xs.has(p)).length===4).map(l=>l.find(p=>!xs.has(p))))]);};
const xy=p=>{const[a,b,c]=coord(p);return cell([b,a,c]);},BASE=[0,1,60,120],O5=[4,31,33,62,91],ROOT=[0,1,120],values=[44,84];
const globalVars=board.filter(p=>![...ROOT,...O5].includes(p)),localVars=board.filter(p=>![...BASE,...O5,30].includes(p));
function colex(x,base,vars){const a=sorted(x.filter(p=>!base.includes(p)).map(p=>vars.indexOf(p)));ok(a.length===3&&a[0]>=0&&a[0]<a[1]&&a[1]<a[2],"Independent exact colex triple");return a[0]+a[1]*(a[1]-1)/2+a[2]*(a[2]-1)*(a[2]-2)/6;}
const roots={},routing={};for(const role of ["o30","o30_3100"]){roots[role]=new Set(u.parse(refs[role+"_roots"]).roots.map(r=>r[0]));const r=u.parse(refs[role+"_routing"]);routing[role]={names:r.role_names,flags:u.b64decode(r.base64)};u.checked(routing[role].flags,r);}
eq([roots.o30.size,roots.o30_3100.size],[2552,3100],"Accepted fixed child domains");
const earlyExpected={shared9:u.parse(refs.shared_expected),family44:u.parse(refs.family44_expected)},earlyBindings={},earlyFamilies={};
for(const role of ["shared9","family44"]){const e=earlyExpected[role];earlyBindings[role]=new Map(e.native_select.bindings.map(r=>[[r.frame,...sorted(r.cells)].join("/"),r]));earlyFamilies[role]=new Map(e.runtime_batches.map(r=>[r.family.family_value,r.family]));}
const max={o30:3,o30_3100:3,narrow90:2,shared9:113,family44:113},sem=Object.fromEntries(Object.keys(max).map(r=>[r,r==="shared9"||r==="family44"?"actual_free_cells":"finite_stage_then_pure"]));
const first=[],roles={},nextRoles={},nested={},nextByPath=new Map(),firstByPath=new Map(),unique=new Set(),earlyStarts=[],starts=[],hash=makeSHA();let nextCount=0;hash.update(u.bytes("["));
for(const h of values){
 const x5=sorted([...BASE,h]);ok(!win(x5)&&!win(O5)&&!holes(x5,O5).length,"Initial O5 is legal and live");starts.push([h,x5,91]);
 const legal=board.filter(p=>!x5.includes(p)&&!O5.includes(p));ok(legal.length===115,"Every legal outer first callback");
 for(const p of legal){
  const x=sorted([...x5,p]),index=colex(x,ROOT,globalVars);let role,q,family=null,projection=null;
  if(p===30){role="narrow90";q=90;eq(holes(x,O5),[90],"Forced narrow90 reply");}
  else if(p===20||p===100){family=p===20?h:xy(h);role=family===44?"family44":"shared9";projection=p===20?"canonical":"xy";q=p===20?104:24;const f=earlyFamilies[role].get(family);ok(f,"Exact accepted early family");eq(x,p===20?f.x6:f.XY_companion.x6,"Exact canonical or XY root");ok(index===(p===20?f.H6_index:f.XY_companion.H6_index),"Exact early provider colex index");earlyStarts.push([role,h,p,family,projection]);}
  else{const hits=["o30","o30_3100"].filter(r=>roots[r].has(index));ok(hits.length===1,"Unique accepted fixed provider");role=hits[0];q=30;}
  const o=sorted([...O5,q]);ok(!win(x)&&!x.includes(q)&&!O5.includes(q)&&!win(o)&&!holes(x,o).length,"Actual X-before-O and O6 threat closure");ok(holes(x,O5).every(z=>z===q),"O6 blocks every preceding threat");
  const row=[h,p,index,role,q,113,max[role],sem[role]];first.push(row);firstByPath.set(h+":"+p,row);roles[role]=(roles[role]||0)+1;unique.add(index);
  const legal7=board.filter(z=>!x.includes(z)&&!o.includes(z));ok(legal7.length===113,"All legal child callbacks");
  for(const z of legal7){
   const x7=sorted([...x,z]);ok(!win(x7),"All X7 precede any O response");let childRole="narrow90",ci=null;
   if(role==="o30"||role==="o30_3100"){ci=colex(x7,BASE,localVars);const route=routing[role],flag=route.flags[ci];ok(flag>0&&flag<=route.names.length,"Assigned accepted child interface");childRole=route.names[flag-1];ok(["direct","primary","primary002","alternate"].includes(childRole),"No excluded primary004 or finite22/26 route");}
   else if(role==="shared9"||role==="family44"){
    childRole=role+(z===90?"_counter":"_direct");
    if(z===90)eq(holes(x7,o),[30],"Unique special counter reply");
    else{const canon=projection==="xy"?xy(z):z,b=earlyBindings[role].get([0,...sorted([family,canon])].join("/"));ok(b,"Exact accepted early direct binding");ci=b.index;const reply=projection==="xy"?xy(b.reply):b.reply;ok(!x7.includes(reply)&&!o.includes(reply)&&!win([...o,reply])&&holes(x7,o).every(t=>t===reply),"Actual early direct reply is legal and blocks every threat");}
   }
   const rr=[h,p,index,z,role,childRole,ci];nextByPath.set(h+":"+p+":"+z,rr);nextRoles[childRole]=(nextRoles[childRole]||0)+1;nested[role+"/"+childRole]=(nested[role+"/"+childRole]||0)+1;if(nextCount++)hash.update(u.bytes(","));hash.update(u.bytes(JSON.stringify(rr)));
  }
 }
}
hash.update(u.bytes("]\n"));eq(first,geometry.first_interfaces,"All230 exact first interfaces");eq(starts,geometry.start_rows,"Both exact H5 starts");eq(roles,geometry.child_roles,"Exact five role totals");eq(nextRoles,geometry.next_roles,"All25990 exact next-role totals");eq(nested,geometry.next_roles_by_H6_role,"All nested role totals");
eq(u.sha(u.bytes(u.encoded(first))),geometry.first_interface_sha256,"Exact first-interface digest");eq(hash.digest(),geometry.second_interface_sha256,"Exact next-interface digest");
ok(first.length===230&&nextCount===25990&&unique.size===229&&earlyStarts.length===4,"Literal complete two-root domain");eq(geometry.finite_entries,{},"No finite entries");eq(geometry.finite_route_instances,[],"No finite routes");
eq(geometry.child_max_remaining,max,"Separate child ranks");eq(geometry.child_rank_semantics,sem,"Separate child rank meanings");ok(geometry.no_362_184_52_or_34_provider===true&&!geometry.shared9_acceptance_pending&&!geometry.family44_acceptance_pending,"Only accepted providers");
ok(plan.rows.length===50&&plan.ordinary_fixture_count===50&&plan.fixed_OWIN_on_prefix===14&&plan.DRAW_eligible===36&&plan.finite_fixture_count===0,"Exact50 fixture scope");
const expectedKinds={early_direct:["start","single"],early_endpoint32:["start","counter","single"],early_endpoint34:["start","counter","single"],early_equal:["start","counter","counter"],early_pending_forced:["start","counter","pending","single"],early_pending_OWIN:["start","counter","pending","OWIN"]},projections=new Map(),scenarioCounts={},fixtureRoles={};let prefixCalls=0,earlyFixtures=0,fixedWins=0;
for(const [i,p]of plan.rows.entries()){
 ok(p.id===i&&values.includes(p.H5_move)&&p.maximum_X_callbacks===58&&p.rule==="prefix_then_smallest_legal_X_then_actual_ordinary_terminal","Exact fixture identity and rule");
 const f=firstByPath.get(p.H5_move+":"+p.X6_move),n=nextByPath.get(p.H5_move+":"+p.prefix_X_moves[0]+":"+p.prefix_X_moves[1]);ok(f&&n&&f[2]===p.first_child_index&&f[3]===p.role&&n[5]===p.H7_role&&n[6]===p.child_H7_index&&p.prefix_X_moves[0]===p.X6_move,"Exact fixture native route");
 eq(p.expected_finite_O_replies,[],"No finite O replies");eq(p.expected_finite_rank_path,[],"No finite ranks");eq(p.finite_entry_pin,null,"No finite entry pin");
 scenarioCounts[p.scenario]=(scenarioCounts[p.scenario]||0)+1;fixtureRoles[p.role]=(fixtureRoles[p.role]||0)+1;
 if(["shared9","family44"].includes(p.role)){
  earlyFixtures++;const e=p.early_prefix_contract;ok(e&&e.family_value===(p.role==="family44"?44:84)&&e.family_value===(p.X6_move===20?p.H5_move:xy(p.H5_move))&&e.projection===(p.X6_move===20?"canonical":"xy")&&e.child_rank_semantics==="actual_free_cells","Distinct early provider family/projection seal");
  eq(e.canonical_kinds,expectedKinds[p.scenario],"Exact six early branch-kind contracts");ok(e.actual_O_replies.length===p.prefix_X_moves.length&&e.actual_O_replies[0]===f[4],"Complete actual early prefix");
  const x=new Set([...BASE,p.H5_move]),o=new Set(O5);for(let j=0;j<p.prefix_X_moves.length;j++){const z=p.prefix_X_moves[j],reply=e.actual_O_replies[j];ok(!win(x)&&!win(o)&&!x.has(z)&&!o.has(z),"Live legal early X callback");x.add(z);ok(!win(x)&&Number.isInteger(reply)&&reply>=0&&reply<125&&!x.has(reply)&&!o.has(reply),"Early actual X before O");o.add(reply);const terminal=p.scenario==="early_pending_OWIN"&&j===p.prefix_X_moves.length-1;ok(win(o)===terminal&&125-x.size-o.size===115-2*(j+1),"Exact early ordinary terminal and actual rank");prefixCalls++;}
  const key=[p.role,p.H5_move,p.X6_move,e.family_value,e.projection].join("/");if(!projections.has(key))projections.set(key,[]);projections.get(key).push(p.scenario);
  eq(p.expected_terminal_on_prefix,p.scenario==="early_pending_OWIN"?"OWIN":null,"Exact early planned terminal");
 }else{eq(p.early_prefix_contract,null,"No early tag on fixed/narrow provider");ok(["ordinary","forced","OWIN"].includes(p.scenario),"Fixed fixture scenario");eq(p.expected_terminal_on_prefix,null,"Fixed terminal encoded by scenario");if(p.scenario!=="ordinary"){const endpoint=p.H7_role==="alternate"?32:34;ok(p.prefix_X_moves.length===3&&((p.scenario==="forced")=== (p.prefix_X_moves[2]===endpoint)),"Exact fixed counter endpoint");}else ok(p.prefix_X_moves.length===2,"Direct/narrow prefix");}
 if(p.scenario==="OWIN"||p.scenario==="early_pending_OWIN")fixedWins++;
}
eq(scenarioCounts,plan.scenario_counts,"All fixture scenario counts");eq(fixtureRoles,{o30:10,o30_3100:14,narrow90:2,shared9:12,family44:12},"All five fixture role totals");
ok(earlyFixtures===24&&projections.size===4&&fixedWins===14,"24 early fixtures/four projections and14 fixed wins");for(const s of projections.values())eq(s.slice().sort(),Object.keys(expectedKinds).sort(),"All six scenarios in each family projection");
eq(plan.fixture_batches.map(b=>[b.number,b.H5_move,b.phase,b.ordinary_fixture_count,b.fixed_OWIN]),[[0,44,"fixtures000",20,6],[1,44,"fixtures001",5,1],[2,84,"fixtures002",20,6],[3,84,"fixtures003",5,1]],"Four bounded batches");
eq(plan.fixture_batches.flatMap(b=>b.row_ids),Array.from({length:50},(_,i)=>i),"Exact complete batch partition");for(const b of plan.fixture_batches)ok(b.row_ids.every(i=>plan.rows[i].H5_move===b.H5_move),"Every batch retains its H5 root");
return{format:"H5-44-84-PAIR-INDEPENDENT-GEOMETRY-REVIEW-V1",passed:true,H5_roots:2,first_interfaces:230,geometric_X7_interfaces:nextCount,distinct_H6:unique.size,role_handoffs:roles,next_roles:nextRoles,first_interface_sha256:geometry.first_interface_sha256,second_interface_sha256:geometry.second_interface_sha256,early_provider_projections:earlyStarts,early_fixtures:earlyFixtures,actual_early_prefix_callbacks:prefixCalls,fixtures:50,batches:4,finite_routes:0,fixed_OWIN:14,DRAW_eligible:36,original_endpoint_reads:0,child_certificate_validity_replayed:false,source_execution_claimed:false};
}