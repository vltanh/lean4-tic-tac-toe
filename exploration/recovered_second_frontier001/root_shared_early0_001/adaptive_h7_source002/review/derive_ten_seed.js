function deriveTenAdaptiveSeed(u,git,g,raws){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),P=u.parse,sort=a=>a.slice().sort((a,b)=>a-b);
const pins={library:"26329cb78244260c4c6dcb2a3e35905417187fad",residual:"d37c202e23f98265d33a03f8ec3209ee925c57c0",accepted001:"8f1920c73b25facc3cc9ba31631e4808069a5f81",book93:"881d1de3f0ad44a693dfccf6759aa9fc8a0e0323",book23:"17b8960e467b546a4bd888fef5aeb1efa98eb768",book63:"f71421293010c5b9a437915d81f37534ec847b78",book88:"019ac14f786567afec73c1ccf1032521fe681262",book38:"5e2b32bb80e32a8cddfdf15b014d5dc5e64ea1ac",book43:"52d105c28b84fdaaf391366ecc7449336e2700db"};
for(const[k,sha]of Object.entries(pins))eq(git.gitBlob(raws[k]),sha,"Exact input "+k);
const lib=P(raws.library),res=P(raws.residual),accepted=P(raws.accepted001),rows=lib.rows;
eq(lib.format,"EXPANDED-HARD-ADAPTIVE-RESEARCH-LIBRARY-V1","Library format");ok(lib.candidate_only===true&&lib.source_admission===false,"Candidate-only library");eq(rows.length,170,"Full170 donor library");eq(lib.row_count,170,"Library count");
eq(lib.base_O8,[4,24,30,31,32,33,62,91],"Canonical donor O8");
eq(res.format,"PRIMARY-H7-RESIDUAL153-V1","Exact current residual");eq([res.target_count,res.regular_query_count,res.hard_pair_count,res.accepted_primary_positions,res.full_primary_positions],[153,70,83,60242,60395],"Residual counts");
eq(res.hard_pair,[20,100],"Residual hard pair");eq(res.frame.base_x,[0,1,34,60,120],"H8 base");eq(res.frame.before_o,[4,30,31,32,33,62,91],"H8 O7");eq(res.frame.degree,3,"H8 degree");eq(res.frame.raw,234136,"H8 universe");
const mask=u.b64decode(res.target_mask.base64);eq(mask.length,29267,"Residual bytes");eq(res.target_mask.bytes,mask.length,"Residual declared bytes");eq(res.target_mask.encoding,"LSB0-COLEX-BITSET-V1","Residual bit order");eq(res.target_mask.universe,234136,"Residual mask universe");eq(u.sha(mask),res.target_mask.sha256,"Residual mask hash");
let population=0;for(const b of mask)for(let j=0;j<8;j++)population+=(b>>>j)&1;eq(population,153,"Actual residual population");
const B=g.B,BASE=[0,1,60,120],BEFORE=[4,30,31,33,62,91],O7=sort([...BEFORE,32]),rank7=new Map(B.filter(p=>!BASE.includes(p)&&!BEFORE.includes(p)).map((p,i)=>[p,i])),rank8=new Map(res.frame.variables.map((p,i)=>[p,i]));
eq(res.frame.variables,B.filter(p=>!res.frame.base_x.includes(p)&&!res.frame.before_o.includes(p)),"Exact H8 variable order");
const colex=(xs,base,rank)=>{const a=sort(xs.filter(p=>!base.includes(p)).map(p=>rank.get(p)));ok(a.length===3&&a.every(Number.isSafeInteger),"Colex three extras");return a[0]+a[1]*(a[1]-1)/2+a[2]*(a[2]-1)*(a[2]-2)/6;};
eq(accepted.H7,[123213,124583,124905,125507,219932],"Accepted001 excluded H7");eq(accepted.H8,[115177,116507,116821,117409,208089],"Accepted001 excluded H8");
for(const i of accepted.H8)ok(((mask[i>>>3]>>>(i&7))&1)===0,"Accepted001 absent from residual");
const requested=[[23,"book23","canonical"],[38,"book38","canonical"],[43,"book43","canonical"],[58,"book38","reflected"],[63,"book63","canonical"],[68,"book88","reflected"],[83,"book43","reflected"],[88,"book88","canonical"],[93,"book93","canonical"],[103,"book23","reflected"]];
const donorRows={canonical:rows,reflected:rows.map(g.transform)};
for(let i=0;i<rows.length;i++){eq(g.transform(donorRows.reflected[i]),rows[i],"XY donor involution");const r=rows[i];ok(Array.isArray(r)&&r.length===3&&r[0].length===9&&new Set(r[0]).size===9&&r[0].every(p=>Number.isSafeInteger(p)&&p>=0&&p<125),"Donor row cells");eq(r[0],sort(r[0]),"Donor O sorted");ok([0,1,2].includes(r[1])&&r[2].length===5&&r[2].every(m=>Number.isSafeInteger(m)&&m>=0&&m<33554432),"Donor masks");ok(lib.base_O8.every(p=>r[0].includes(p))&&!g.won(r[0]),"Live donor extension");}
const chosen=[],actualRows=new Map(),origins=new Map(),priority=[],timing=[];
for(const[v,key,projection]of requested){
 const book=P(raws[key]);eq(book.format,"INDEPENDENT-COMPLETE-ADAPTIVE-H7-BOOK-CANDIDATE-V1","Root book format");ok(book.candidate_only===true&&book.source_admission===false,"Root candidate boundary");
 const frame=book[projection==="canonical"?"frame":"xy_frame"],x8=sort([...BASE,20,34,100,v]),O8=projection==="canonical"?24:104,o8=sort([...O7,O8]),X7=x8.filter(p=>p!==34);
 eq(frame,{x:x8,o:o8},"Exact root book frame "+v);
 const H7=colex(X7,BASE,rank7),H8=colex(x8,res.frame.base_x,rank8);ok(!accepted.H7.includes(H7)&&!accepted.H8.includes(H8),"Disjoint accepted001 roots");ok(((mask[H8>>>3]>>>(H8&7))&1)===1,"Selected exact current residual member");
 ok(!g.won(X7)&&!g.won(BEFORE)&&g.status(X7,BEFORE).holes.length===0&&!g.won(O7),"Live unthreatened H7 entry");
 for(const xp of B.filter(p=>!X7.includes(p)&&!O7.includes(p))){const xx=[...X7,xp];ok(!g.won(xx),"X8-before-O safety");if(xp===34){ok(!xx.includes(O8)&&!O7.includes(O8)&&!g.won(o8),"Live forced O8");timing.push([H7,xp,O8,"finite",1]);}else{ok(!xx.includes(34)&&g.won([...O7,34]),"Offhole actual OWIN");timing.push([H7,xp,34,"OWIN",0]);}}
 const donor=donorRows[projection],prepared=donor.map(r=>g.prepare(r,x8,o8)),selectors=[];
 for(const xp of B.filter(p=>!x8.includes(p)&&!o8.includes(p))){
  const xx=[...x8,xp];ok(!g.won(xx),"X9-before-O safety");let token=0;
  for(let j=0;j<donor.length;j++){priority.push([H7,xp,j+1]);if(g.match(prepared[j],xx)){token=j+1;break;}}
  ok(token>0,"Full170 first-fit cover "+H7+"/"+xp);const rr=donor[token-1],qs=rr[0].filter(p=>!o8.includes(p));ok(qs.length===1&&!xx.includes(qs[0])&&!g.won(rr[0]),"Live exact O9");const q=qs[0],actual=JSON.stringify(rr);actualRows.set(actual,rr);if(!origins.has(actual))origins.set(actual,new Set());origins.get(actual).add(projection+":"+token);selectors.push([xp,token,q]);
 }
 eq(selectors.length,109,"Exact109 X9 domain");
 chosen.push({v,H7,H8,O7:32,forced_X8:34,O8,projection,X7,before_O7:BEFORE,frame,library_selectors:selectors,scope_provenance:{book_git_blob:pins[key],projection}});
}
chosen.sort((a,b)=>a.H7-b.H7);eq(chosen.map(r=>r.v),[23,38,43,58,63,68,83,88,93,103],"Ascending H7/v order");
ok(new Set(chosen.map(r=>r.H7)).size===10&&new Set(chosen.map(r=>r.H8)).size===10,"Ten unique roots");
const cmp=(a,b)=>{for(let i=0;i<Math.min(a.length,b.length);i++){const n=Array.isArray(a[i])?cmp(a[i],b[i]):a[i]-b[i];if(n)return n;}return a.length-b.length;},support=[...actualRows.values()].sort(cmp),tokens=new Map(support.map((r,i)=>[JSON.stringify(r),i+1]));
const roots=chosen.map((r,root)=>{const src=donorRows[r.projection],selectors=r.library_selectors.map(([x,t,q])=>[x,tokens.get(JSON.stringify(src[t-1])),q]);return{root,...r,selectors,selected_support_tokens:sort([...new Set(selectors.map(x=>x[1]))])};});
eq(new Set(roots.flatMap(r=>r.selected_support_tokens)).size,support.length,"Every support selected");
return{format:"BOUNDED-TEN-H7-ADAPTIVE-CANDIDATE-SEED-V1",candidate_only:true,scope_selection:"Ascending H7; canonical O8=24 for XY-fixed v63 and v93; exactly ten additional roots.",library_git_blob:pins.library,library_row_count:170,current_residual_git_blob:pins.residual,current_residual_count:153,accepted_primary_positions:60242,accepted001_exclusion:{accepted_source_git_blob:pins.accepted001,H7:accepted.H7,H8:accepted.H8,source_validity_inherited:false},root_count:10,H7:roots.map(r=>r.H7),H8:roots.map(r=>r.H8),O8:roots.map(r=>r.O8),roots,support_row_count:support.length,support_rows:support,support_origins:support.map((r,i)=>({token:i+1,origins:[...origins.get(JSON.stringify(r))].sort().map(s=>{const[p,t]=s.split(":");return{projection:p,library_token:Number(t)};})})),selected_adaptive_X9_callbacks:1090,first_counter_X8_callbacks:1110,immediate_OWIN_X8_callbacks:1100,forced_X8_branches:10,first_fit_checks:priority.length,first_fit_sha256:u.sha(u.bytes(priority.map(x=>u.encoded(x)).join(""))),counter_timing_sha256:u.sha(u.bytes(timing.map(x=>u.encoded(x)).join(""))),local_validity:"Every selected actual local game and matching must be freshly validated by the independent model and native source gate.",native_source_execution:false,source_admission:false,whole_primary_frame_complete:false,original_endpoints_read:0};
}
