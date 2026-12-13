function deriveEarlierH5Incidence(u,refs){
"use strict";const INPUTS={"H5candidate":{"bytes":119517,"git_blob":"b9c5e81d5299c35b234697f7101d2c73b51700ff","sha256":"e34cd4069ef3088947c579cc4e336bd021d5bc974d18fa4a2c0342c1dcd16298"},"roots2552":{"bytes":38689,"git_blob":"91ea18fb0eea9cabccc35d8a1221783b152e2966","sha256":"737f33b8ab2b90738623485a9f5505997281634187f4c169a726961c7fe4204a"},"roots3100":{"bytes":91114,"git_blob":"f8d2ac4a6e2a449ddc15763334c707de7732819a","sha256":"3008b460d3c6727128bcc4cbb71064fb5d5c24ddad861c4d4191663dd37cdd77"},"roots362":{"bytes":5712,"git_blob":"9771aeb37c7e5216fab1baea1002985483b7dcb8","sha256":"9bc83561616569a90b5fa5622db9dd883d6e612808ad51bbeba7f9592bc8b718"}},ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m);
eq(Object.keys(refs).sort(),Object.keys(INPUTS).sort(),"Exact incidence inputs");for(const[k,p]of Object.entries(INPUTS))u.checked(u.bytes(refs[k]),p);
const B=Array.from({length:125},(_,i)=>i),X4=[0,1,60,120],O4=[4,31,33,62],O5=[...O4,91],C=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],sort=a=>a.slice().sort((a,b)=>a-b),L=[];
for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const x=C(a),y=C(z),s=y.map((v,j)=>(v-x[j])/4);if(s.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(x[0]+k*s[0])+5*(x[1]+k*s[1])+x[2]+k*s[2]));}ok(L.length===109,"109 full lines");
const won=x=>L.some(l=>l.every(p=>x.includes(p))),holes=(x,o)=>sort([...new Set(L.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))]);
const GV=B.filter(p=>![0,1,120,...O5].includes(p)),gi=x=>{const[a,b,c]=sort(x.filter(p=>![0,1,120].includes(p)).map(p=>GV.indexOf(p)));ok(a>=0&&a<b&&b<c,"H6 colex");return a+b*(b-1)/2+c*(c-1)*(c-2)/6;};
const selected={o30:new Set(u.parse(refs.roots2552).roots.map(r=>r[0])),o30_3100:new Set(u.parse(refs.roots3100).roots.map(r=>r[0])),o30_362:new Set(u.parse(refs.roots362).roots.map(r=>r[0]))},all=new Set();
for(const[r,count]of[["o30",2552],["o30_3100",3100],["o30_362",362]]){ok(selected[r].size===count,"Known child roster");for(const i of selected[r]){ok(!all.has(i),"Disjoint child rosters");all.add(i);}}
const cand=u.parse(refs.H5candidate);ok(cand.candidate_only===true&&cand.complete_source===false&&cand.parents.length===114,"Candidate census retains status");
const byV=new Map(cand.parents.map(p=>[p.X5_move,p]));ok(byV.size===114,"Unique candidate H5 values");
const legal=B.filter(p=>![...X4,...O4].includes(p)),rows=[];
for(const v of legal){
 const x=sort([...X4,v]),four=holes(x,O4);ok(!won(x)&&!won(O4),"All legal X5 replies nonterminal");
 const row={X5_move:v,x5:x,legal_and_nonterminal:true,forced_O5_holes:four,O5_91_legal:v!==91};
 if(v!==91&&four.length===0){
  const legal6=B.filter(p=>![...x,...O5].includes(p)),p=byV.get(v);ok(legal6.length===115&&p,"Complete quiet O5=91 scope");
  eq(p.x5,x,"Candidate X5 identity");eq(p.before_O5,O4,"Candidate before board");eq(p.after_O5,O5,"Candidate after board");ok(p.O5_move===91&&p.legal_X6_interfaces===115&&p.all_X6_nonwinning===true,"Candidate frame");
  const roles={o30:0,o30_3100:0,o30_362:0,narrow90:0,outside_three_O30_rosters:0},missing=[];
  for(const q of legal6){const xx=sort([...x,q]);ok(!won(xx),"Every legal X6 nonterminal");const index=gi(xx);let role;if(q===30){role="narrow90";eq(holes(xx,O5),[90],"Forced narrow90 handoff");}else role=Object.keys(selected).find(r=>selected[r].has(index))||"outside_three_O30_rosters";roles[role]++;if(role==="outside_three_O30_rosters")missing.push([q,index]);}
  eq([...new Set(p.unresolved_branches.flatMap(b=>b.remaining_primary_targets))].sort((a,b)=>a-b),p.required_primary_targets,"Candidate target union");
  eq([...new Set([...p.hard_targets,...p.regular_targets])].sort((a,b)=>a-b),p.required_primary_targets,"Candidate hard/regular union");ok(!p.hard_targets.some(t=>p.regular_targets.includes(t)),"Disjoint target types");
  for(const b of p.unresolved_branches){ok(legal6.includes(b.X6_move),"Legal unresolved child");eq(b.H6_index,gi([...x,b.X6_move]),"Candidate H6 index");}
  ok(Object.values(p.role_handoffs).reduce((a,b)=>a+b,0)===115&&p.role_handoffs.narrow90===1,"Candidate first-role census");
  eq(p.conditional_complete,p.required_primary_targets.length===0&&p.unresolved_branches.length===0,"Conditional completeness accounting");
  Object.assign(row,{after_O5_roles:roles,complete_from_three_O30_rosters:missing.length===0,missing_from_three_O30_rosters:missing,candidate_O30_complete:p.conditional_complete,required_candidate_targets:p.required_primary_targets,regular_targets:p.regular_targets,hard_targets:p.hard_targets});
 }
 rows.push(row);
}
ok(legal.length===117&&rows.filter(r=>r.after_O5_roles).length===114,"117 literal moves and114 quiet fixed-reply branches");
eq(rows.filter(r=>r.forced_O5_holes.length).map(r=>[r.X5_move,r.forced_O5_holes]),[[30,[90]],[90,[30]]],"Two forced different O5 responses");
eq(rows.filter(r=>!r.O5_91_legal).map(r=>r.X5_move),[91],"Occupied91 response");
const perms=[[0,1,2],[0,2,1],[1,0,2],[1,2,0],[2,0,1],[2,1,0]],syms=[];
for(const perm of perms)for(let bits=0;bits<8;bits++){
 const f=v=>{const c=C(v),z=perm.map((k,j)=>(bits>>j&1)?4-c[k]:c[k]);return 25*z[0]+5*z[1]+z[2];};
 if(u.same(sort(X4.map(f)),X4)&&u.same(sort(O4.map(f)),O4))syms.push({permutation:perm,reflections:bits,map:B.map(f)});
}
eq(syms.map(({map,...v})=>v),[{permutation:[0,1,2],reflections:0},{permutation:[1,0,2],reflections:0}],"Exact cube stabilizer");
const seen=new Set(),orbits=[];for(const v of legal){if(seen.has(v))continue;const orbit=sort([...new Set(syms.map(s=>s.map[v]))]);orbit.forEach(x=>seen.add(x));orbits.push(orbit);}ok(orbits.length===67,"67 legal response orbits");
const ten=[9,29,32,34,37,39,57,59,92,94],twelve=sort([...ten,47,107]),conditional=rows.filter(r=>r.candidate_O30_complete).map(r=>r.X5_move),current=rows.filter(r=>r.complete_from_three_O30_rosters).map(r=>r.X5_move);
eq(current,[9,29,32,34,37,57],"Six H5 boards covered by accepted child rosters");eq(conditional,[9,29,32,34,37,39,47,57,59,107],"Ten candidate O30-complete H5 boards");
const incomplete=cand.parents.filter(p=>!p.conditional_complete),hardOnly=incomplete.filter(p=>p.hard_targets.length&&!p.regular_targets.length),regularOnly=incomplete.filter(p=>!p.hard_targets.length&&p.regular_targets.length),mixed=incomplete.filter(p=>p.hard_targets.length&&p.regular_targets.length);
return{format:"EARLIER-H4-H5-INCIDENCE023-V1",position:{x4:X4,o4:O4,history_before_O4_not_assumed:true},lines:109,legal_nonterminal_X5_replies:117,fixed_O5_91_quiet_replies:114,other_O5_responses_required:[{X5:30,forced_O5:90},{X5:90,forced_O5:30},{X5:91,reason:"O5=91 is occupied"}],cube_stabilizer:syms.map(({map,...v})=>v),orbits,ten_named:{values:ten,orbits:7,remaining_literal:legal.filter(v=>!ten.includes(v)),remaining_orbits:60},twelve_named:{values:twelve,orbits:8,remaining_literal:legal.filter(v=>!twelve.includes(v)),remaining_orbits:59},accepted_child_roster_complete:current,candidate_O30_complete:conditional,additional_early92_94_requires_separate_accepted_controllers:true,candidate_remaining_quiet:{count:incomplete.length,only_one_hard_target:hardOnly.map(p=>p.X5_move),regular_only:regularOnly.map(p=>({v:p.X5_move,targets:p.required_primary_targets})),mixed:mixed.length},rows,interpretation:"Even all12 named H5 controllers cover only12 of117 legal responses;105 literal successors remain outside their domains. Candidate tables are not ordinary source acceptance.",source_completion_claimed:false,policy_execution:false,original_endpoint_access:false,ref_changes:false};
}