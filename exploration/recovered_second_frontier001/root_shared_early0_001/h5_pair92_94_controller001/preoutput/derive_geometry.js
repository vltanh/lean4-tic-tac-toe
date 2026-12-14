function deriveH5Pair9294Geometry(u,refs){
"use strict";
const INPUTS={"roots2552":{"bytes":38689,"sha256":"737f33b8ab2b90738623485a9f5505997281634187f4c169a726961c7fe4204a","git_blob":"91ea18fb0eea9cabccc35d8a1221783b152e2966"},"routing2552":{"bytes":330581,"sha256":"fc94f7437f156913c13854679ffc6d8f88bbed6c00c49bf19f75cdcc2b3280a8","git_blob":"a77a6687a56ef1cfee86cb41bd0e3031b8a63074"},"roots3100":{"bytes":91114,"sha256":"3008b460d3c6727128bcc4cbb71064fb5d5c24ddad861c4d4191663dd37cdd77","git_blob":"f8d2ac4a6e2a449ddc15763334c707de7732819a"},"routing3100":{"bytes":330182,"sha256":"c46001634f77b9220fdb378da137a7099a73e0abae8c846d6560156206028845","git_blob":"5157a5d76e8e63d6f10f7b6865daff88cdbb8393"},"parent92_bindings":{"bytes":55583,"sha256":"51e80b99ab521a39ce34e81f3ad75c459d05a5d0f5ca6b0ab8eda2718053c148","git_blob":"b137755ef6d3723f44042f8d331195b9907c38e4"},"parent94_bindings":{"bytes":57478,"sha256":"ede3ff61f7767c193254307cc61886de470f5f50a324bcabaab0256af2806147","git_blob":"80bfc55ecda683ef363bb26d582dcde9fc263609"}};
for(const[name,pin]of Object.entries(INPUTS))u.checked(u.bytes(refs[name]),pin);
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),B=Array.from({length:125},(_,i)=>i),sort=x=>x.slice().sort((a,b)=>a-b),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]),L=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const step=C[z].map((v,j)=>(v-C[a][j])/4);if(step.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*step[0])+5*(C[a][1]+k*step[1])+C[a][2]+k*step[2]));}
ok(L.length===109,"109 independent lines");const xy=p=>25*(Math.floor(p/5)%5)+5*Math.floor(p/25)+p%5;
for(const l of L)ok(L.some(z=>u.same(sort(l.map(xy)),sort(z))),"XY preserves every line");
const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));},holes=(x,o)=>{const xs=new Set(x),os=new Set(o);return sort([...new Set(L.filter(l=>!l.some(p=>os.has(p))&&l.filter(p=>xs.has(p)).length===4).map(l=>l.find(p=>!xs.has(p))))]);};
const BASE=[0,1,60,120],BEFORE=[4,31,33,62],AFTER=[4,31,33,62,91],GLOBAL=[0,1,120],V=B.filter(p=>![...GLOBAL,...AFTER].includes(p)),BV=B.filter(p=>![...BASE,...AFTER,30].includes(p));
const index=(x,base,variables)=>{const[i,j,k]=sort(x.filter(p=>!base.includes(p)).map(p=>variables.indexOf(p)));ok(i>=0&&i<j&&j<k,"Exact colex");return i+j*(j-1)/2+k*(k-1)*(k-2)/6;},gi=x=>index(x,GLOBAL,V),bi=x=>index(x,BASE,BV);
const ROLES=["o30","o30_3100","narrow90","early92","early94"],MAX={o30:3,o30_3100:3,narrow90:2,early92:113,early94:113},SEM={o30:"finite_stage_then_pure",o30_3100:"finite_stage_then_pure",narrow90:"finite_stage_then_pure",early92:"actual_free_cells",early94:"actual_free_cells"};
const selected={o30:new Set(u.parse(refs.roots2552).roots.map(r=>r[0])),o30_3100:new Set(u.parse(refs.roots3100).roots.map(r=>r[0]))},routing={};
ok(selected.o30.size===2552&&selected.o30_3100.size===3100,"Exact completed ordinary domains");for(const i of selected.o30)ok(!selected.o30_3100.has(i),"Disjoint domains");
for(const[role,key]of[["o30","routing2552"],["o30_3100","routing3100"]]){const r=u.parse(refs[key]),flags=u.b64decode(r.base64);u.checked(flags,r);ok(r.raw_H7_positions===246905,"Exact H7 frame");routing[role]={flags,names:r.role_names};}
const early={};for(const v of[92,94]){const data=u.parse(refs["parent"+v+"_bindings"]);ok(data.bindings.length===330&&data.frames.length===3,"Exact early fixture binding metadata");early[v]={data,by:new Map(data.bindings.map(r=>[[r.frame,r.cell].join("/"),r]))};}
const first=[],second=[],starts=[],unique=new Set(),additional=new Set(),roles=Object.fromEntries(ROLES.map(r=>[r,0])),next={},nested={},earlyRoutes=[];
for(const v of[92,94]){
 const x5=sort([...BASE,v]);ok(!won(x5)&&!won(BEFORE)&&!won(AFTER)&&!x5.some(p=>AFTER.includes(p))&&!holes(x5,AFTER).length,"Actual O5 timing");
 const legal=B.filter(p=>!x5.includes(p)&&!AFTER.includes(p));ok(legal.length===115,"115 legal X6");starts.push([v,x5,91]);
 for(const p of legal){
  const x6=sort([...x5,p]),i=gi(x6),special=p===20||p===100;
  const role=p===30?"narrow90":special?"early"+v:selected.o30.has(i)?"o30":selected.o30_3100.has(i)?"o30_3100":null;
  ok(role!==null,"Complete literal five-role routing");
  if(special)ok(!selected.o30.has(i)&&!selected.o30_3100.has(i),"Four distinct earlier-source exceptions");
  const q=role==="narrow90"?90:special?(p===20?104:24):30,o6=sort([...AFTER,q]);
  ok(!won(x6)&&!x6.includes(q)&&!won(o6)&&!holes(x6,o6).length,"X6 before actual legal O6");
  if(role==="narrow90")eq(holes(x6,AFTER),[90],"Forced narrow90");
  else ok(holes(x6,AFTER).every(h=>h===q),"No earlier X threat left open");
  roles[role]++;unique.add(i);if(role==="o30_3100")additional.add(i);if(special)earlyRoutes.push([i,role,q,x6,p===100?"xy":"canonical"]);
  first.push([v,p,i,role,q,113,MAX[role],SEM[role]]);
  const legal7=B.filter(z=>!x6.includes(z)&&!o6.includes(z));ok(legal7.length===113,"113 X7 children");
  for(const z of legal7){
   const x7=sort([...x6,z]);ok(!won(x7),"Every actual X7 nonwinning");
   let cr="narrow90",ci=null;
   if(role==="o30"||role==="o30_3100"){ci=bi(x7);const r=routing[role];ok(r.flags[ci]>0,"Assigned completed H7");cr=r.names[r.flags[ci]-1];ok(["direct","primary","primary002","alternate"].includes(cr),"Reached existing H7 type");}
   else if(special){
    cr=role+(z===90?"_counter":"_direct");
    if(z===90)eq(holes(x7,o6),[30],"Earlier special forced O7");
    else {const actual=p===100?xy(z):z,row=early[v].by.get("0/"+actual);ok(row&&row.index===early[v].data.frames[0].variables.indexOf(actual),"Exact early canonical binding");ci=row.index;const q7=p===100?xy(row.reply):row.reply;ok(!x7.includes(q7)&&!o6.includes(q7),"Early direct O7 legal");ok(holes(x7,o6).every(h=>h===q7),"Early direct blocks actual threat");}
   }
   next[cr]=(next[cr]||0)+1;nested[role+"/"+cr]=(nested[role+"/"+cr]||0)+1;second.push([v,p,i,z,role,cr,ci]);
  }
 }
}
eq(roles,{o30:181,o30_3100:43,narrow90:2,early92:2,early94:2},"Exact five-role census");
eq(next,{direct:22998,primary:2252,primary002:54,alternate:8,early92_direct:224,early92_counter:2,narrow90:226,early94_direct:224,early94_counter:2},"Exact next-role census");
ok(first.length===230&&second.length===25990&&unique.size===229&&additional.size===43,"Full two-root census");
eq(earlyRoutes.map(r=>r[0]),[100272,133391,107497,133562],"Four exact earlier H6 roots");
const fixtures=[],push=(r,scenario,prefix,earlyContract=null)=>fixtures.push({id:fixtures.length,H5_move:r[0],X6_move:r[1],role:r[4],first_child_index:r[2],H7_role:r[5],child_H7_index:r[6],scenario,prefix_X_moves:prefix,early_prefix_contract:earlyContract,rule:"prefix_then_smallest_legal_X_then_actual_ordinary_terminal",maximum_X_callbacks:58});
for(const v of[92,94])for(const role of["o30","o30_3100","narrow90"])for(const cr of["direct","primary","primary002","alternate","narrow90"]){
 const r=second.find(t=>t[0]===v&&t[4]===role&&t[5]===cr);if(!r)continue;
 for(const kind of(["primary","primary002","alternate"].includes(cr)?["forced","OWIN"]:["ordinary"])){
  const prefix=[r[1],r[3]];
  if(kind!=="ordinary"){const q7=cr==="alternate"?34:32,endpoint=cr==="alternate"?32:34,x7=sort([...BASE,v,...prefix]),o7=sort([...AFTER,30,q7]),legal8=B.filter(p=>!x7.includes(p)&&!o7.includes(p));ok(legal8.includes(endpoint),"Endpoint legal");const xp=kind==="forced"?endpoint:legal8.find(p=>p!==endpoint);ok(xp!==undefined&&!won([...x7,xp]),"X8 before ordinary counter");if(kind==="OWIN")ok(won([...o7,endpoint]),"Actual O8 win");prefix.push(xp);}
  push(r,kind,prefix);
 }
}
ok(fixtures.length===20,"Twenty existing-role fixtures");
for(const v of[92,94])for(const p of[20,100]){
 const e=early[v],transform=p===100?xy:q=>q,x6=[...BASE,v,20],o6=[...AFTER,104],cx=[...x6,90],co=[...o6,30],role="early"+v;
 const firstRow=first.find(r=>r[0]===v&&r[1]===p),q6=firstRow[4],direct=e.data.bindings.find(r=>r.frame===0&&r.cell!==90&&!won([...o6,r.reply]));
 ok(direct,"Early direct scheduling witness");const rdirect=second.find(r=>r[0]===v&&r[1]===p&&r[3]===transform(direct.cell)),counter=second.find(r=>r[0]===v&&r[1]===p&&r[3]===90);
 const contract=(replies,kinds)=>({projection:p===100?"xy":"canonical",actual_O_replies:replies,canonical_kinds:kinds,child_rank_semantics:"actual_free_cells"});
 push(rdirect,"early_direct",[p,transform(direct.cell)],contract([q6,transform(direct.reply)],["start","single"]));
 for(const endpoint of[32,34])push(counter,"early_endpoint"+endpoint,[p,90,endpoint],contract([q6,30,endpoint===32?34:32],["start","counter","single"]));
 const legal=B.filter(z=>!cx.includes(z)&&!co.includes(z)&&z!==32&&z!==34);
 const pair=z=>[e.by.get("1/"+z),e.by.get("2/"+z)];
 const equal=legal.find(z=>{const[l,r]=pair(z);return l&&r&&l.reply===r.reply&&!won([...co,l.reply]);});
 ok(equal!==undefined,"Nonterminal equal-preview scheduling witness");const eqReply=pair(equal)[0].reply;
 ok(!won([...cx,equal])&&!won([...co,eqReply]),"Actual equal case timing");
 push(counter,"early_equal",[p,90,transform(equal)],contract([q6,30,transform(eqReply)],["start","counter","counter"]));
 const unequal=legal.find(z=>{const[l,r]=pair(z);return l&&r&&l.reply!==r.reply&&!won([...co,34,l.reply])&&!won([...cx,z,32])&&holes([...cx,z],co).length===0;});
 ok(unequal!==undefined,"Nonterminal unequal-preview scheduling witness");const ql=pair(unequal)[0].reply,afterX=[...cx,unequal],afterO=[...co,34];
 ok(!afterX.includes(ql)&&!afterO.includes(ql)&&!won([...afterO,ql]),"Forced pending continuation legal and nonterminal");
 push(counter,"early_pending_forced",[p,90,transform(unequal),32],contract([q6,30,34,transform(ql)],["start","counter","pending","single"]));
 const dev=B.find(z=>!afterX.includes(z)&&!afterO.includes(z)&&z!==32);ok(dev!==undefined&&!won([...afterX,dev])&&won([...afterO,32]),"Actual pending deviation OWIN");
 push(counter,"early_pending_OWIN",[p,90,transform(unequal),transform(dev)],contract([q6,30,34,32],["start","counter","pending","OWIN"]));
}
ok(fixtures.length===44,"44 full-play schedules");const scenarioCounts={};for(const r of fixtures)scenarioCounts[r.scenario]=(scenarioCounts[r.scenario]||0)+1;
const frame={base_x:BASE,before_o4:BEFORE,selected_X5:[92,94],selected_O5:91,selected_H5_roots:2,legal_X6_interfaces:230,local_H5_only:true,rank_semantics:"actual_free_cells",max_start_remaining:115};
return{geometry:{format:"H5-PAIR92-94-GEOMETRY-V1",frame,lines:109,all_start_boards_and_O5_legal:true,all_legal_X6_nonwinning:true,all_child_O6_legal:true,all_legal_X7_nonwinning:true,H5_starts:2,X6_interfaces:230,distinct_H6_children:229,child_roles:roles,geometric_X7_interfaces:25990,next_roles:next,next_roles_by_H6_role:nested,all_reached_O30_H7_assigned:true,rank_semantics:"actual_free_cells",max_start_remaining:115,rank_after_first_O6:113,child_rank_semantics:SEM,child_max_remaining:MAX,start_rows:starts,first_interfaces:first,first_interface_sha256:u.sha(u.bytes(u.encoded(first))),second_interface_sha256:u.sha(u.bytes(u.encoded(second))),child_source_validity_replayed:false},fixtures:{format:"H5-PAIR92-94-FIXTURE-PLAN-V1",frame,ordinary_fixture_count:44,scenario_counts:scenarioCounts,rows:fixtures,reachable_finite_policy_fixture_claimed:false,early_binding_choice_is_fixture_scheduling_only:true},additional_H6_indices:sort([...additional]),early_routes:earlyRoutes,source_completion_claimed:false,native_or_Python_execution:false};
}