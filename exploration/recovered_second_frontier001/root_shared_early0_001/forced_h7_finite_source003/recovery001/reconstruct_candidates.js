function reconstructForcedFourCandidates(u,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),B=Array.from({length:125},(_,i)=>i),base=[0,1,60,120],before=[4,30,31,33,62,91],ids=[39460,122063,124058,169583],sort=a=>a.slice().sort((a,b)=>a-b),xyz=p=>[p/25|0,(p/5|0)%5,p%5],xy=p=>25*((p/5|0)%5)+5*(p/25|0)+p%5;
const keys=(o,n,m)=>ok(u.object(o)&&u.same(Object.keys(o).sort(),n.slice().sort()),m);
const cells=(a,n)=>{ok(Array.isArray(a)&&a.length===n&&a.every((p,i)=>Number.isInteger(p)&&p>=0&&p<125&&(i===0||a[i-1]<p)),"Canonical cells");return a;};
const lines=[];for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const x=xyz(a),y=xyz(b),d=y.map((v,i)=>(v-x[i])/4);if(d.some(v=>!Number.isInteger(v)||Math.abs(v)>1))continue;lines.push(Array.from({length:5},(_,k)=>25*(x[0]+k*d[0])+5*(x[1]+k*d[1])+x[2]+k*d[2]));}
ok(lines.length===109,"Independent109 lines");
const ls=new Set(lines.map(l=>sort(l).join(",")));for(const l of lines)ok(ls.has(sort(l.map(xy)).join(",")),"Every line preserved byXY");eq(sort(base.map(xy)),base,"XYbase");eq(sort(before.map(xy)),before,"XYbefore");
const variables=B.filter(p=>!base.includes(p)&&!before.includes(p)),choose=(n,k)=>k===2?n*(n-1)/2:n*(n-1)*(n-2)/6;
function decode(index){let k=2;while(choose(k+1,3)<=index)k++;let remainder=index-choose(k,3),j=1;while(choose(j+1,2)<=remainder)j++;const i=remainder-choose(j,2);ok(i<j&&j<k&&k<variables.length,"Colex decode");return sort(base.concat(variables[i],variables[j],variables[k]));}
function flat(cert){ok(Array.isArray(cert)&&cert.length===2&&Number.isInteger(cert[0])&&cert[0]>=0&&cert[0]<3&&Array.isArray(cert[1])&&cert[1].length===5&&cert[1].every(m=>Number.isInteger(m)&&m>=0&&m<33554432),"Flat shape");return cert;}
function row(r){ok(Array.isArray(r)&&r.length===3,"Row shape");cells(r[0],8);flat(r.slice(1));return r;}
function moved(r,motion){row(r);ok(motion==="identity"||motion==="XY","Motion");if(motion==="identity")return r;const axis=[1,0,2][r[1]],m=[0,0,0,0,0];for(const p of B){const c=xyz(p),ij=c.filter((_,i)=>i!==r[1]);if(r[2][c[r[1]]]&(1<<(5*ij[0]+ij[1]))){const q=xyz(xy(p)),ijq=q.filter((_,i)=>i!==axis);m[q[axis]]|=1<<(5*ijq[0]+ijq[1]);}}return[sort(r[0].map(xy)),axis,m];}
const won=x=>lines.some(l=>l.every(p=>x.includes(p))),holes=(x,o)=>sort([...new Set(lines.filter(l=>!l.some(p=>o.includes(p))&&l.filter(p=>x.includes(p)).length===4).map(l=>l.find(p=>!x.includes(p))))]);
const retained=u.parse(refs.retained),origins=u.parse(refs.origins),candidate=u.parse(refs.candidates);
ok(retained.format==="ALTERNATE30-REMAINING-FOUR-H8-CANDIDATES-V1"&&origins.format==="FORCED-H7-FOUR-CANDIDATE-ORIGINS-V1","Input formats");
for(const v of [retained,origins,candidate])ok(v.candidate_only===true&&v.complete_source===false,"Candidate-only input");
ok(candidate.format==="FORCED-H7-FOUR-FINITE-CANDIDATES-V1"&&candidate.source_validity_inherited===false,"Finite candidate scope");
eq(candidate.base_x,base,"Candidatebase");eq(candidate.before_o6,before,"CandidateO6");eq(candidate.literal_indices,ids,"Candidateroster");eq(candidate.unknown_indices,[],"No unknown");
eq(retained.entries.map(f=>f.H7_index),ids,"Retainedroster");eq(origins.H8_retained_origins,retained.entries.map(f=>({H7_index:f.H7_index,origins:f.origins})),"ExactH8 origin roster");
const donors={};for(const key of ["original39460","original122063","original124058","original169583","pool012","pool016"]){const d=u.parse(refs[key]);ok(d.candidate_only===true&&d.complete_source===false&&d.format===(key==="pool016"?"PRIMARY012014-COMPACT-PROPOSALS-V1":"COMPANION-PURE-COMPACT-CANDIDATES-V1")&&Array.isArray(d.supports),"Donor format/scope");donors[key]=d.supports;}
ok(donors.pool012.length===3540&&donors.pool016.length===3388,"Exactpoollengths");
const by=new Map(retained.entries.map(f=>[f.H7_index,f]));let h8=0,h9=0;const continuation=new Map(),used=new Set(),records=[];
for(const e of origins.H9_continuations){keys(e,["H7_index","historical_X8","O8","forced_X9","x9","before_o8","row","origin"],"H9keys");ok(ids.includes(e.H7_index)&&Number.isInteger(e.historical_X8),"H9index");const key=e.H7_index+":"+e.historical_X8;ok(!continuation.has(key),"UniqueH9target");continuation.set(key,e);}
ok(continuation.size===32,"Exact32H9targets");
for(const f of retained.entries){
 const index=f.H7_index,x=decode(index),hole=holes(x,before);ok(!won(x)&&hole.length===1&&f.forced_O7===hole[0],"Unique actual forcedO7");const q=hole[0],o=sort(before.concat(q)),vars=B.filter(p=>!x.includes(p)&&!o.includes(p));
 eq(f.frame.base_x,x,"H8fixedX");eq(f.frame.before_o,o,"H8fixedO");eq(f.frame.variables,vars,"H8variables");ok(f.frame.degree===1&&f.frame.raw===111&&vars.length===111,"H8degree");
 ok(f.supports.length===f.origins.length,"H8origin count");
 for(let j=0;j<f.supports.length;j++){const origin=f.origins[j];keys(origin,["H7_index","kind","motion","row_index"],"H8originfields");ok(origin.kind==="current011"&&ids.includes(origin.H7_index),"Original011 origin");const donor=donors["original"+origin.H7_index],k=origin.row_index;ok(Number.isInteger(k)&&k>=0&&k<donor.length,"Original row index");eq(row(f.supports[j]),moved(donor[k],origin.motion),"Exact transformedH8row");h8++;}
 ok(Array.isArray(f.proposal_selector)&&f.proposal_selector.length===111,"H8selector length");eq(f.unknown_X8,vars.filter((xp,j)=>f.proposal_selector[j]===0),"ExactH8 unknowns");
 const book={};
 for(let j=0;j<vars.length;j++){
  const xp=vars[j],xx=sort(x.concat(xp)),token=f.proposal_selector[j];ok(Number.isInteger(token)&&token>=0&&token<=f.supports.length,"Selector range");
  if(token){const selected=row(f.supports[token-1]),oo=selected[0],extra=oo.filter(p=>!o.includes(p));ok(o.every(p=>oo.includes(p))&&extra.length===1&&!xx.includes(extra[0]),"Actual directO8");book[xp]=[extra[0],selected.slice(1)];continue;}
  const key=index+":"+xp,e=continuation.get(key);ok(e&&!used.has(key),"ExactH9binding");used.add(key);const endpoint=e.O8,forced=e.forced_X9;eq(sort([endpoint,forced]),[32,34],"Counterendpoints");ok(!xx.includes(endpoint)&&!o.includes(endpoint)&&!xx.includes(forced)&&!o.includes(forced),"Free endpoints");
  const oo=sort(o.concat(endpoint)),xxx=sort(xx.concat(forced));eq(e.x9,xxx,"ActualX9");eq(e.before_o8,oo,"ActualO8");
  const origin=e.origin;ok(["pool012","pool016","retained_H8"].includes(origin.source),"H9donor kind");keys(origin,["source","source_row","motion","added_support_cells",...(origin.source==="retained_H8"?["source_parent"]:[])],"H9originfields");
  let donor;if(origin.source==="retained_H8"){ok(ids.includes(origin.source_parent),"H8donor parent");donor=by.get(origin.source_parent).supports;}else donor=donors[origin.source];
  const k=origin.source_row;ok(Number.isInteger(k)&&k>=0&&k<donor.length,"H9donorindex");const proposal=moved(donor[k],origin.motion),finalO=sort([...new Set(proposal[0].concat(oo))]),axis=proposal[1],masks=proposal[2].slice();ok(finalO.length===9,"FinalO9cardinality");
  for(const p of xxx.concat(finalO)){const c=xyz(p),ij=c.filter((_,a)=>a!==axis);masks[c[axis]]&=~(1<<(5*ij[0]+ij[1]));}
  const additions=origin.added_support_cells;cells(additions,additions.length);ok(additions.length<=2,"Boundedmaskrepair");
  for(const p of additions){ok(!xxx.includes(p)&&!finalO.includes(p),"Added free support");const c=xyz(p),ij=c.filter((_,a)=>a!==axis);masks[c[axis]]|=1<<(5*ij[0]+ij[1]);}
  eq(e.row,[finalO,axis,masks],"Exact cropped/repairedH9row");const extra=finalO.filter(p=>!oo.includes(p));ok(extra.length===1&&!xxx.includes(extra[0]),"ActualO9reply");
  const nested={x:xx,o:oo,book:{},unknown:[]};for(const next of B.filter(p=>!xx.includes(p)&&!oo.includes(p)))nested.book[next]=next===forced?[extra[0],[axis,masks]]:[forced,"OWIN"];
  book[xp]=[endpoint,nested];h9++;
 }
 records.push({index,reply:q,node:{x,o,book,unknown:[]}});
}
ok(h8===116&&h9===32&&used.size===continuation.size,"Complete provenance use");
ok(origins.all_H8_rows_original011_or_XY===true&&origins.all_H9_rows_exact_donor_crops_and_repairs===true,"Origin flags");
eq(candidate.entries,records,"Exact four literal candidate books");
return{records,original_H8_rows_reconstructed:116,H9_rows_reconstructed:32,all109_lines_XY_invariant:true,candidate_validity_inherited:false};
}