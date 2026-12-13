function deriveH5EndpointGeometry(u,refs){
"use strict";
const ok=u.ok,B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]),L=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const d=C[z].map((v,j)=>(v-C[a][j])/4);if(d.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*d[0])+5*(C[a][1]+k*d[1])+C[a][2]+k*d[2]));}
ok(L.length===109,"109 independent lines");
const sort=x=>x.slice().sort((a,b)=>a-b),won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));},holes=(x,o)=>{const xs=new Set(x),os=new Set(o);return sort([...new Set(L.filter(l=>!l.some(p=>os.has(p))&&l.filter(p=>xs.has(p)).length===4).map(l=>l.find(p=>!xs.has(p))))]);};
const BASE=[0,1,60,120],BEFORE=[4,31,33,62],O5=91,AFTER=[...BEFORE,O5],GLOBAL=[0,1,120],V=B.filter(p=>![...GLOBAL,...AFTER].includes(p));
const gi=x=>{const [i,j,k]=sort(x.filter(p=>!GLOBAL.includes(p)).map(p=>V.indexOf(p)));ok(i>=0&&i<j&&j<k,"global colex");return i+j*(j-1)/2+k*(k-1)*(k-2)/6;};
const roots=u.parse(refs.roots2552),selected=new Set(roots.roots.map(r=>r[0])),routing=u.parse(refs.routing2552),flags=u.b64decode(routing.base64);u.checked(flags,routing);
ok(selected.size===2552&&routing.raw_H7_positions===246905,"Exact accepted child domain");
const BV=B.filter(p=>![...BASE,...AFTER,30].includes(p)),bi=x=>{const[i,j,k]=sort(x.filter(p=>!BASE.includes(p)).map(p=>BV.indexOf(p)));ok(i>=0&&i<j&&j<k,"broad colex");return i+j*(j-1)/2+k*(k-1)*(k-2)/6;};
const first=[],second=[],starts=[],unique=new Set(),roleCounts={o30:0,narrow90:0},nextRoles={direct:0,narrow90:0};
for(const v of[32,34]){
 const x5=sort([...BASE,v]);ok(!won(x5)&&!won(BEFORE)&&!won(AFTER)&&!x5.some(p=>AFTER.includes(p)),"O5 legal actual timing");
 const legal=B.filter(p=>!x5.includes(p)&&!AFTER.includes(p));ok(legal.length===115,"115 first replies");starts.push([v,x5,91]);
 for(const p of legal){
  const x6=sort([...x5,p]),index=gi(x6),role=p===30?"narrow90":"o30",q=role==="o30"?30:90,o6=sort([...AFTER,q]);
  ok(!won(x6)&&!x6.includes(q)&&!won(o6)&&holes(x6,o6).length===0,"X6 before O6, ordinary safety");
  if(role==="o30")ok(selected.has(index)&&holes(x6,AFTER).every(h=>h===30),"Accepted2552 H6 exact start");
  else ok(u.same(holes(x6,AFTER),[90]),"Narrow90 forced hole");
  first.push([v,p,index,role,q,role==="o30"?3:2]);roleCounts[role]++;unique.add(index);
  const legal7=B.filter(p=>!x6.includes(p)&&!o6.includes(p));ok(legal7.length===113,"113 future X7");
  for(const xp of legal7){
   const x7=sort([...x6,xp]);ok(!won(x7),"Every X7 nonwinning before O7");
   let childRole="narrow90",childIndex=null;
   if(role==="o30"){childIndex=bi(x7);childRole=routing.role_names[flags[childIndex]-1];ok(childRole==="direct","All reached O30 H7 boards use completed direct source");}
   nextRoles[childRole]++;second.push([v,p,index,xp,role,childRole,childIndex]);
  }
 }
}
ok(first.length===230&&second.length===25990&&unique.size===229&&u.same(roleCounts,{o30:228,narrow90:2})&&u.same(nextRoles,{direct:25764,narrow90:226}),"Complete interface census");
const fixtures=[];for(const v of[32,34])for(const p of[2,30])fixtures.push({id:fixtures.length,H5_move:v,X6_move:p,role:p===30?"narrow90":"o30",first_child_index:gi([...BASE,v,p]),rule:"smallest_legal_X_then_actual_ordinary_terminal",maximum_X_callbacks:58});
const frame={base_x:BASE,before_o4:BEFORE,selected_X5:[32,34],selected_O5:91,selected_H5_roots:2,legal_X6_interfaces:230,local_H5_only:true};
return{geometry:{format:"H5-ENDPOINT32-34-GEOMETRY-V1",frame,lines:109,all_start_boards_and_O5_legal:true,all_legal_X6_nonwinning:true,all_child_O6_legal:true,all_legal_X7_nonwinning:true,H5_starts:2,X6_interfaces:230,distinct_H6_children:229,child_roles:roleCounts,geometric_X7_interfaces:25990,next_roles:nextRoles,all_reached_O30_H7_direct:true,max_start_remaining:4,start_rows:starts,first_interfaces:first,first_interface_sha256:u.sha(u.bytes(u.encoded(first))),second_interface_sha256:u.sha(u.bytes(u.encoded(second))),child_source_validity_replayed:false},fixtures:{format:"H5-ENDPOINT32-34-FIXTURE-PLAN-V1",frame,ordinary_fixture_count:4,rows:fixtures,reachable_finite_policy_fixture_claimed:false},source_completion_claimed:false,native_or_Python_execution:false};
}