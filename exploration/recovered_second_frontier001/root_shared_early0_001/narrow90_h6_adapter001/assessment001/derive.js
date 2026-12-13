function narrow90Geometry(u){
 const B=[0,1,30,60,120],O5=[4,31,33,62,91],O6=[4,31,33,62,90,91],Q=Array.from({length:125},(_,i)=>i),V=Q.filter(p=>!B.includes(p)&&!O6.includes(p)),L=[];
 const xyz=p=>[Math.floor(p/25),Math.floor(p/5)%5,p%5],sort=x=>x.slice().sort((a,b)=>a-b);
 for(let a=0;a<125;a++)for(let z=a+1;z<125;z++){const x=xyz(a),y=xyz(z),d=y.map((v,j)=>v-x[j]);if(d.some(v=>v%4))continue;const step=d.map(v=>v/4);if(step.some(v=>Math.abs(v)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(x[0]+k*step[0])+5*(x[1]+k*step[1])+x[2]+k*step[2]));}
 u.ok(L.length===109&&V.length===114,"Independent geometry");
 const won=x=>L.some(l=>l.every(p=>x.includes(p))),holes=(x,o)=>sort([...new Set(L.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))]);
 const parents=[],edges=[],counts=new Uint8Array(6441),globalV=Q.filter(p=>![0,1,120].includes(p)&&!O5.includes(p)),idx=x=>{const a=sort(x.filter(p=>![0,1,120].includes(p)).map(p=>globalV.indexOf(p)));return a[0]+a[1]*(a[1]-1)/2+a[2]*(a[2]-1)*(a[2]-2)/6;};
 for(let i=0;i<114;i++){const x=sort(B.concat(V[i])),hi=idx(x);u.ok(!won(x)&&u.same(holes(x,O5),[90])&&!won(O6)&&holes(x,O6).length===0,"Actual O6 guard");parents.push([hi,x,V[i]]);let n=0;
  for(const p of Q.filter(p=>!x.includes(p)&&!O6.includes(p))){const xx=sort(x.concat(p));u.ok(!won(xx)&&holes(xx,O6).length===0,"Safe quiet X7 interface");const j=V.indexOf(p),lo=Math.min(i,j),high=Math.max(i,j),ci=lo+high*(high-1)/2;counts[ci]++;edges.push([hi,p,ci]);n++;}
  u.ok(n===113,"113 legal X7 moves");
 }
 u.ok(parents.length===114&&edges.length===12882&&Array.from(counts).every(v=>v===2),"Exact H6/H7 double cover");
 return{format:"NARROW90-H6-GEOMETRY-V1",base_x6:B,before_o5:O5,reply_o6:90,raw_H6:115,excluded_X6_win:[0,1,30,60,90,120],admitted_H6:114,child_H7:6441,legal_X7_interfaces:12882,every_child_multiplicity:2,all_starts_have_unique_winning_hole90:true,all_after_O6_and_X7_nonwinning:true,all_X7_quiet:true,roots:parents,admission:u.rawMeta(u.bytes(u.encoded(parents))),interfaces:u.rawMeta(u.bytes(u.encoded(edges))),multiplicity:u.rawMeta(counts),finite_child_index:14,finite_parent_interfaces:edges.filter(r=>r[2]===14),candidate_only:true,complete_local_H6_controller:false,child_validity_inherited_only_after_completed_contract:true,python_or_native_replayed:false};
}