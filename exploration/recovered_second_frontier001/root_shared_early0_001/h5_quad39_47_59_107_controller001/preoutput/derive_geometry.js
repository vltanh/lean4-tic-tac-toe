function deriveH5Quad39_47_59_107Geometry(u,refs){
"use strict";
const INPUTS={"roots184":{"bytes":3116,"git_blob":"ec7499972746f5ccc69e6136c1a082ded9bc3938","sha256":"6636c31276db04a4a6d8e14018931ff524bc8233bef8ab06b0b5fc78a11408e5"},"roots2552":{"bytes":38689,"git_blob":"91ea18fb0eea9cabccc35d8a1221783b152e2966","sha256":"737f33b8ab2b90738623485a9f5505997281634187f4c169a726961c7fe4204a"},"roots3100":{"bytes":91114,"git_blob":"f8d2ac4a6e2a449ddc15763334c707de7732819a","sha256":"3008b460d3c6727128bcc4cbb71064fb5d5c24ddad861c4d4191663dd37cdd77"},"roots362":{"bytes":5712,"git_blob":"9771aeb37c7e5216fab1baea1002985483b7dcb8","sha256":"9bc83561616569a90b5fa5622db9dd883d6e612808ad51bbeba7f9592bc8b718"},"routing184":{"bytes":329988,"git_blob":"6bf798aae3941c4acee4e30c1a965646dd5af61a","sha256":"9dbb13138d6020073fca1e69be7b0bf28117fb51987a8ab3087344e4865229a7"},"routing2552":{"bytes":330581,"git_blob":"a77a6687a56ef1cfee86cb41bd0e3031b8a63074","sha256":"fc94f7437f156913c13854679ffc6d8f88bbed6c00c49bf19f75cdcc2b3280a8"},"routing3100":{"bytes":330182,"git_blob":"5157a5d76e8e63d6f10f7b6865daff88cdbb8393","sha256":"c46001634f77b9220fdb378da137a7099a73e0abae8c846d6560156206028845"},"routing362":{"bytes":329929,"git_blob":"487f0b25d25d5528a33d1dfb69829276899a0371","sha256":"45138547e488b3293d1122407613e5b2dd7d801db2c2d2e2773e4e0acab2633f"}};
for(const[name,pin]of Object.entries(INPUTS))u.checked(u.bytes(refs[name]),pin);
const ok=u.ok,B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]),L=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const step=C[z].map((v,j)=>(v-C[a][j])/4);if(step.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*step[0])+5*(C[a][1]+k*step[1])+C[a][2]+k*step[2]));}
ok(L.length===109,"109 independent lines");
const sort=x=>x.slice().sort((a,b)=>a-b),won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));},holes=(x,o)=>{const xs=new Set(x),os=new Set(o);return sort([...new Set(L.filter(l=>!l.some(p=>os.has(p))&&l.filter(p=>xs.has(p)).length===4).map(l=>l.find(p=>!xs.has(p))))]);};
const BASE=[0,1,60,120],BEFORE=[4,31,33,62],O5=91,AFTER=[...BEFORE,O5],GLOBAL=[0,1,120],V=B.filter(p=>![...GLOBAL,...AFTER].includes(p)),BV=B.filter(p=>![...BASE,...AFTER,30].includes(p));
const index=(x,base,variables)=>{const[i,j,k]=sort(x.filter(p=>!base.includes(p)).map(p=>variables.indexOf(p)));ok(i>=0&&i<j&&j<k,"colex");return i+j*(j-1)/2+k*(k-1)*(k-2)/6;},gi=x=>index(x,GLOBAL,V),bi=x=>index(x,BASE,BV);
const selected={o30:new Set(u.parse(refs.roots2552).roots.map(r=>r[0])),o30_3100:new Set(u.parse(refs.roots3100).roots.map(r=>r[0])),o30_362:new Set(u.parse(refs.roots362).roots.map(r=>r[0])),o30_184:new Set(u.parse(refs.roots184).roots.map(r=>r[0]))},routing={};
ok(selected.o30.size===2552&&selected.o30_3100.size===3100&&selected.o30_362.size===362&&selected.o30_184.size===184,"Exact child domains");
for(const i of selected.o30)ok(!selected.o30_3100.has(i)&&!selected.o30_362.has(i),"Disjoint H6 domains");
for(const i of selected.o30_3100)ok(!selected.o30_362.has(i),"Disjoint additional H6 domains");
for(const role of ["o30","o30_3100","o30_362"])for(const i of selected[role])ok(!selected.o30_184.has(i),"Candidate184 disjoint from all accepted6014");
for(const[role,key]of[["o30","routing2552"],["o30_3100","routing3100"],["o30_362","routing362"],["o30_184","routing184"]]){const r=u.parse(refs[key]),flags=u.b64decode(r.base64);u.checked(flags,r);ok(r.raw_H7_positions===246905,"H7 frame");routing[role]={flags,names:r.role_names};}
const first=[],second=[],starts=[],unique=new Set(),additional=new Set(),additional362=new Set(),additional184=new Set(),roles={o30:0,o30_3100:0,o30_362:0,o30_184:0,narrow90:0},next={},nested={};
for(const v of[39,47,59,107]){
 const x5=sort([...BASE,v]);ok(!won(x5)&&!won(BEFORE)&&!won(AFTER)&&!x5.some(p=>AFTER.includes(p)),"O5 legal actual timing");
 const legal=B.filter(p=>!x5.includes(p)&&!AFTER.includes(p));ok(legal.length===115,"115 legal X6");starts.push([v,x5,91]);
 for(const p of legal){
  const x6=sort([...x5,p]),i=gi(x6),role=p===30?"narrow90":selected.o30.has(i)?"o30":selected.o30_3100.has(i)?"o30_3100":selected.o30_362.has(i)?"o30_362":selected.o30_184.has(i)?"o30_184":null;
  ok(role!==null,"Every H6 has an exact existing or pending literal child domain");const q=role==="narrow90"?90:30,o6=sort([...AFTER,q]);
  ok(!won(x6)&&!x6.includes(q)&&!won(o6)&&holes(x6,o6).length===0,"X6 before O6");
  if(role==="narrow90")ok(u.same(holes(x6,AFTER),[90]),"Forced narrow90");
  else ok(holes(x6,AFTER).every(h=>h===30),"No unblocked early X four");
  roles[role]++;unique.add(i);if(role==="o30_3100")additional.add(i);if(role==="o30_362")additional362.add(i);if(role==="o30_184")additional184.add(i);
  first.push([v,p,i,role,q,role==="narrow90"?2:3]);
  const legal7=B.filter(z=>!x6.includes(z)&&!o6.includes(z));ok(legal7.length===113,"113 X7 children");
  for(const z of legal7){
   const x7=sort([...x6,z]);ok(!won(x7),"X7 before O7");
   let cr="narrow90",ci=null;
   if(role!=="narrow90"){ci=bi(x7);const r=routing[role];ok(r.flags[ci]>0,"Assigned H7 child");cr=r.names[r.flags[ci]-1];ok(["direct","primary","primary002","primary004","primary005","primary006","alternate"].includes(cr),"Reached direct or counter H7 type; pending validity is not adopted");}
   next[cr]=(next[cr]||0)+1;const key=role+"/"+cr;nested[key]=(nested[key]||0)+1;
   second.push([v,p,i,z,role,cr,ci]);
  }
 }
}
ok(first.length===460&&second.length===51980&&unique.size===454,"Full census");
ok(u.same(roles,{o30:138,o30_3100:286,o30_362:22,o30_184:10,narrow90:4}),"Exact five-child four-root partition");
ok(u.same(next,{direct:41068,primary:8728,primary002:1456,primary004:60,primary006:12,alternate:204,narrow90:452}),"Exact quad next-role counts");
const fixtures=[],nextOrder=["direct","primary","primary002","primary004","primary005","primary006","alternate","narrow90"];
for(const v of[39,47,59,107])for(const role of["o30","o30_3100","o30_362","o30_184","narrow90"])for(const cr of nextOrder){
 const r=second.find(t=>t[0]===v&&t[4]===role&&t[5]===cr);if(!r)continue;
 const cases=["primary","primary002","primary004","primary005","primary006","alternate"].includes(cr)?["forced","OWIN"]:["ordinary"];
 for(const kind of cases){
  const prefix=[r[1],r[3]],x6=sort([...BASE,v,r[1]]),o6=sort([...AFTER,role==="narrow90"?90:30]);
  if(kind!=="ordinary"){
   const q7=cr==="alternate"?34:32,forced=cr==="alternate"?32:34,x7=sort([...x6,r[3]]),o7=sort([...o6,q7]);
   ok(!won(x7)&&!won(o7)&&!x7.includes(q7),"Counter starts after actual legal O7");
   const legal8=B.filter(p=>!x7.includes(p)&&!o7.includes(p));ok(legal8.includes(forced),"Forced opposite endpoint legal");
   const xp=kind==="forced"?forced:legal8.find(p=>p!==forced);ok(xp!==undefined&&!won([...x7,xp]),"X8 before counter reply");
   if(kind==="OWIN")ok(won([...o7,forced]),"Actual O8 win");else ok(!o7.includes(forced),"Forced handoff ordinary board");
   prefix.push(xp);
  }
  fixtures.push({id:fixtures.length,H5_move:v,X6_move:r[1],role,first_child_index:r[2],H7_role:cr,child_H7_index:r[6],counter_case:kind,prefix_X_moves:prefix,rule:"prefix_then_smallest_legal_X_then_actual_ordinary_terminal",maximum_X_callbacks:58});
 }
}
ok(fixtures.length===112&&fixtures.filter(r=>r.counter_case==="forced").length===46&&fixtures.filter(r=>r.counter_case==="OWIN").length===46,"Exact112 fixtures and46 forced/OWIN pairs");
const frame={base_x:BASE,before_o4:BEFORE,selected_X5:[39,47,59,107],selected_O5:91,selected_H5_roots:4,legal_X6_interfaces:460,local_H5_only:true};
return{geometry:{format:"H5-QUAD39-47-59-107-GEOMETRY-V1",frame,lines:109,all_start_boards_and_O5_legal:true,all_legal_X6_nonwinning:true,all_child_O6_legal:true,all_legal_X7_nonwinning:true,H5_starts:4,X6_interfaces:460,distinct_H6_children:454,child_roles:roles,geometric_X7_interfaces:51980,next_roles:next,next_roles_by_H6_role:nested,all_reached_O30_H7_assigned:true,max_start_remaining:4,start_rows:starts,first_interfaces:first,first_interface_sha256:u.sha(u.bytes(u.encoded(first))),second_interface_sha256:u.sha(u.bytes(u.encoded(second))),child_source_validity_replayed:false},fixtures:{format:"H5-QUAD39-47-59-107-FIXTURE-PLAN-V1",frame,ordinary_fixture_count:fixtures.length,forced_counter_fixtures:fixtures.filter(r=>r.counter_case==="forced").length,actual_OWIN_counter_fixtures:fixtures.filter(r=>r.counter_case==="OWIN").length,rows:fixtures,reachable_finite_policy_fixture_claimed:false},additional_H6_indices:sort([...additional]),added362_H6_indices:sort([...additional362]),added184_H6_indices:sort([...additional184]),source_completion_claimed:false,native_or_Python_execution:false};
}