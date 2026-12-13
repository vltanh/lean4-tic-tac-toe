function deriveH5V92V94Interfaces(u,refs){
"use strict";
const selected=[92,94];
const ok=u.ok,parse=u.parse,sort=a=>a.slice().sort((a,b)=>a-b);
const B=Array.from({length:125},(_,p)=>p), C=B.map(p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5]),L=[];
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){
 const v=C[b].map((x,i)=>(x-C[a][i])/4);
 if(v.some(x=>!Number.isInteger(x)||Math.abs(x)>1))continue;
 L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*v[0])+5*(C[a][1]+k*v[1])+C[a][2]+k*v[2]));
}
ok(L.length===109,"109 independent endpoint-derived lines");
const xy=p=>25*C[p][1]+5*C[p][0]+C[p][2],won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));};
const B4=[0,1,60,120],O4=[4,31,33,62],O5=[4,31,33,62,91],O6=[4,30,31,33,62,91];
const V6=B.filter(p=>![0,1,120,...O5].includes(p)),V7=B.filter(p=>![...B4,...O6].includes(p)),
 V8=B.filter(p=>![...B4,34,...O6,32].includes(p));
const choose=(n,k)=>k===1?n:k===2?n*(n-1)/2:k===3?n*(n-1)*(n-2)/6:NaN;
function colex(x,base,v){const a=x.filter(p=>!base.includes(p)).map(p=>v.indexOf(p)).sort((a,b)=>a-b);ok(a.every(p=>p>=0)&&new Set(a).size===a.length&&a.length===3,"colex triple");return a.reduce((n,p,i)=>n+choose(p,i+1),0);}
function bits(obj,universe,count){ok(obj.encoding==="LSB0-COLEX-BITSET-V1"&&obj.universe===universe&&obj.bytes===Math.ceil(universe/8),"mask contract");
 const z=u.b64decode(obj.base64);u.checked(z,obj);ok(!(z[z.length-1]>>((universe-1)%8+1)),"unused bits");
 let n=0;for(const v of z){let w=v;while(w){n+=w&1;w>>=1;}}if(count!==undefined)ok(n===count,"mask count");return z;}
const has=(z,i)=>Boolean(z[i>>3]&(1<<(i&7)));
const target=parse(refs.target60395),d1=parse(refs.domain001),d3=parse(refs.domain003),d4=parse(refs.domain004);
const T=bits(target.target_mask,234136,60395),A1=bits(d1.H8_mask,234136,53262),A3=bits(d3.H8_mask,234136,6188),A4=bits(d4.H8_mask,234136,525);
const H1=bits(d1.H7_mask,246905,53262),H3=bits(d3.H7_mask,246905,6188),H4=bits(d4.H7_mask,246905,525);
let gaps=0;for(let i=0;i<234136;i++){const n=+has(A1,i)+ +has(A3,i)+ +has(A4,i);ok(n<=1&&(!n||has(T,i)),"disjoint subsets");if(has(T,i)&&!n)gaps++;}
ok(gaps===420,"420 candidate unknowns");
const r1=parse(refs.roots2552),r3=parse(refs.roots3100),set1=new Set(r1.roots.map(x=>x[0])),set3=new Set(r3.roots.map(x=>x[0]));
ok(set1.size===2552&&set3.size===3100&&!Array.from(set3).some(i=>set1.has(i)),"H6 disjoint rosters");
const historical=parse(refs.h5),residual=parse(refs.h6gaps),residualMap=new Map(residual.rows.map(r=>[r[0],r]));
const reports=[],allFirst=[],second=[],fullInputs={};
for(const [k,v]of Object.entries(refs))fullInputs[k]=u.rawMeta(u.bytes(v));
for(const v of selected){
 const x5=sort([...B4,v]);ok(x5.length===5&&new Set(x5).size===5&&!x5.some(p=>O5.includes(p))&&xy(v)===v,"selected symmetric H5");
 ok(!won(x5)&&!won(O4)&&!won(O5)&&!O4.includes(91)&&!x5.includes(91),"legal actual O5=91 with no terminal");
 const roles={accepted2552:0,pending3100:0,accepted_narrow90:0,separate_ordinary_pending:0,new_H6_after_source004:0};
 const missing=[],primarySeen=new Set(),coldSeen=new Set(),unknownSeen=new Set(),localFirst=[],localSecond=[];
 let h7Count=0;const legal=B.filter(p=>!x5.includes(p)&&!O5.includes(p));ok(legal.length===115,"115 X6");
 for(const p of legal){
  const x6=sort([...x5,p]),i6=colex(x6,[0,1,120],V6);ok(!won(x6),"X6 nonwinning");
  let role,reply;
  if(p===30){role="accepted_narrow90";reply=90;ok(!x6.includes(90)&&!won([...O5,90]),"narrow90 exact timing");}
  else{
   reply=30;ok(!x6.includes(30)&&!won(O6),"actual O6=30 legal/nonterminal");
   role=set1.has(i6)?"accepted2552":set3.has(i6)?"pending3100":"separate_ordinary_pending";
   const unknown=[],cold=[],legal7=B.filter(q=>!x6.includes(q)&&!O6.includes(q));ok(legal7.length===113,"113 X7");
   for(const q of legal7){
    const x7=sort([...x6,q]);ok(!won(x7),"X7 nonwinning");
    const i7=colex(x7,B4,V7);let scope="other",i8=null;
    if(!x7.includes(32)&&!x7.includes(34)){
     i8=colex(sort([...x7,34]),[...B4,34],V8);
     if(has(T,i8)){
      primarySeen.add(i8);ok(has(H1,i7)===has(A1,i8)&&has(H3,i7)===has(A3,i8)&&has(H4,i7)===has(A4,i8),"H7/H8 exact mask map");
      if(has(A1,i8))scope="accepted_primary001";
      else if(has(A3,i8))scope="accepted_primary003";
      else if(has(A4,i8)){scope="pending_source004";cold.push(i8);coldSeen.add(i8);}
      else{scope="unknown420";unknown.push(i8);unknownSeen.add(i8);}
     }
    }
    localSecond.push([v,p,i6,q,i7,i8,scope]);h7Count++;
   }
   if(role==="separate_ordinary_pending"){
    const actual=sort([...new Set(unknown)]),rr=residualMap.get(i6);
    if(actual.length===0&&cold.length){role="new_H6_after_source004";}
    else{ok(rr&&u.same(rr,[i6,...x6.filter(z=>!B4.includes(z)),actual]),"published residual incidence");missing.push({H6_index:i6,X6_move:p,remaining_primary_targets:actual});}
   }
  }
  roles[role]++;localFirst.push([v,p,i6,reply,role]);
 }
 const old=historical.parents.find(r=>r.X5_move===v);ok(old&&old.legal_X6_interfaces===115&&old.all_X6_nonwinning===true,"published H5 premises");
 ok(u.same(old.unresolved_branches,missing)&&u.same(old.required_primary_targets,sort([...unknownSeen])),"published H5 residual result");
 const images=missing.map(r=>{const x=sort([...x5,r.X6_move]),y=sort(x.map(xy)),j=colex(y,[0,1,120],V6);ok(missing.some(s=>s.H6_index===j),"XY exact paired missing root");return[r.H6_index,j];});
 const top={v,x5,before_O5:O4,actual_O5:91,after_O5:O5,all_actual_X6_nonwinning:true,legal_X6_interfaces:115,child_roles:roles,
 O30_X7_interfaces:h7Count,all_actual_O30_X7_nonwinning:true,unique_primary_targets:primarySeen.size,pending_source004_targets:sort([...coldSeen]),
 unresolved_primary_targets:sort([...unknownSeen]),missing_H6:missing,XY_H6_pairs:images,
 first_interface_digest:u.rawMeta(u.bytes(u.encoded(localFirst))),O30_X7_digest:u.rawMeta(u.bytes(u.encoded(localSecond)))};
 reports.push(top);allFirst.push(...localFirst);second.push(...localSecond);
}
return{format:"H5-CLOSEST-CONDITIONAL-INTERFACE-REVIEW-V1",independent_geometry_lines:109,selected_fifth_cells:selected,
 inputs:fullInputs,parents:reports,total_X6_interfaces:allFirst.length,total_O30_X7_interfaces:second.length,
 first_interfaces:allFirst,first_interface_digest:u.rawMeta(u.bytes(u.encoded(allFirst))),O30_X7_digest:u.rawMeta(u.bytes(u.encoded(second))),
 source_acceptance_inherited:false,whole_H5_accepted:false,ordinary_opening_complete:false,concrete_Lean_instance:false,
 native_or_Python_execution:false,original_endpoint_access:false,ref_changes:false};
}