function reconstructRegularH7Source002Candidates(u,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m);
const spec=u.parse(refs.authority);
eq(Object.keys(spec.book_inputs).sort(),["library","seed"],"exact adaptive book inputs");
for(const[k,p]of Object.entries({candidates:spec.candidate_input,origins:spec.origins_input,seed:spec.book_inputs.seed,library:spec.book_inputs.library})){ok(typeof refs[k]==="string","raw adaptive reference "+k);u.checked(u.bytes(refs[k]),u.pin(p),2<<20);}
const candidate=u.parse(refs.candidates),origins=u.parse(refs.origins);
const g=(function remainingBroadGeometry(){
const B=Array.from({length:125},(_,i)=>i),C=B.map(p=>[p/25|0,(p/5|0)%5,p%5]),L=[],sort=a=>a.slice().sort((a,b)=>a-b);
for(let a=0;a<125;a++)for(let b=a+1;b<125;b++){const v=C[b].map((c,i)=>(c-C[a][i])/4);if(v.some(c=>!Number.isInteger(c)||Math.abs(c)>1))continue;L.push(Array.from({length:5},(_,k)=>25*(C[a][0]+k*v[0])+5*(C[a][1]+k*v[1])+C[a][2]+k*v[2]));}
if(L.length!==109)throw Error("Geometry");
const won=x=>{const s=new Set(x);return L.some(l=>l.every(p=>s.has(p)));},status=(x,o)=>{const xs=new Set(x),os=new Set(o),live=L.filter(l=>!l.some(p=>os.has(p))),counts=live.map(l=>l.filter(p=>xs.has(p)).length),holes=sort([...new Set(live.filter((l,i)=>counts[i]===4).map(l=>l.find(p=>!xs.has(p))))]),tails=live.filter((l,i)=>counts[i]===3).map(l=>l.filter(p=>!xs.has(p)));return{live_max:Math.max(...counts),holes,fork:tails.some((t,i)=>tails.slice(0,i).some(s=>t.some(p=>s.includes(p))&&t.join(",")!==s.join(",")))};};
const xy=p=>25*C[p][1]+5*C[p][0]+C[p][2];
function transform(row){const[o,axis,m]=row,a=axis===0?1:axis===1?0:2,ms=[0,0,0,0,0];for(const p of B){const ij=C[p].filter((_,k)=>k!==axis);if(m[C[p][axis]]&(1<<(5*ij[0]+ij[1]))){const q=xy(p),uv=C[q].filter((_,k)=>k!==a);ms[C[q][a]]|=1<<(5*uv[0]+uv[1]);}}return[sort(o.map(xy)),a,ms];}
function prepare(row,base,before){if(!Array.isArray(row)||row.length!==3)return null;const[o,a,m]=row;if(![0,1,2].includes(a)||m.length!==5||o.length!==before.length+1||new Set(o).size!==o.length||!before.every(p=>o.includes(p))||base.some(p=>o.includes(p)))return null;
const layer=C.map(c=>c[a]),excluded=B.map(p=>{const ij=C[p].filter((_,k)=>k!==a);return o.includes(p)||!!(m[layer[p]]&(1<<(5*ij[0]+ij[1])));});
if(base.some(p=>excluded[p]))return null;for(const p of o){const ij=C[p].filter((_,k)=>k!==a);if(m[layer[p]]&(1<<(5*ij[0]+ij[1])))return null;}
const slots=L.filter(l=>!l.some(p=>o.includes(p))&&!l.every(p=>layer[p]===layer[l[0]])).map(l=>l.filter(p=>!base.includes(p)&&!excluded[p])).sort((a,b)=>a.length-b.length).flatMap(l=>[l,l]);return{row,excluded,slots};}
function match(prep,x){if(!prep||x.some(p=>prep.excluded[p])||won(x))return false;const xs=new Set(x),slots=prep.slots;if(slots.some(s=>s.filter(p=>!xs.has(p)).length<2))return false;
const own=new Int16Array(125);own.fill(-1);const seen=new Int16Array(125);let stamp=0;function aug(i){for(const p of slots[i])if(!xs.has(p)&&seen[p]!==stamp){seen[p]=stamp;if(own[p]<0||aug(own[p])){own[p]=i;return true;}}return false;}for(let i=0;i<slots.length;i++){stamp++;if(!aug(i))return false;}
const assigned=new Uint8Array(slots.length);for(const p of B)if(own[p]>=0){const i=own[p];if(xs.has(p)||prep.excluded[p]||!slots[i].includes(p))throw Error("Matching witness");assigned[i]++;}if(!assigned.every(n=>n===1))throw Error("Matching slot");return true;}
return{B,C,L,sort,won,status,xy,transform,prepare,match};
})(),seed=u.parse(refs.seed),lib=u.parse(refs.library),B=Array.from({length:125},(_,i)=>i),sort=a=>a.slice().sort((a,b)=>a-b);
const XBASE=[0,1,60,120],BEFORE=[4,30,31,33,62,91],O7=sort([...BEFORE,32]),H8BASE=[0,1,34,60,120];
const scopes=[[[20,24,77],52621,48132,2,"canonical"],[[17,100,104],142524,133696,2,"reflected"],[[20,27,124],240757,228213,2,"canonical"],[[7,100,124],244563,231840,2,"reflected"]];
const residualPin=spec.residual_input;
ok(residualPin.path===spec.prefix+"/residual141.json"&&residualPin.git_blob==="534cb5c84491fab91f176bb1ab8e18446362d28c","Exact residual input");
eq(u.pin(spec.files[residualPin.path]),u.pin(residualPin),"Residual included in static closure");
u.checked(u.bytes(refs.residual),u.pin(residualPin),2<<20);
const residual=u.parse(refs.residual),exclusion={accepted_source_git_blob:"8f1920c73b25facc3cc9ba31631e4808069a5f81",H7:[123213,124583,124905,125507,219932],H8:[115177,116507,116821,117409,208089],source_validity_inherited:false},exclusion2={accepted_source_git_blob:"f0036d222462a575467b2fbc37b5a2c6ccdcf13b",H7:[121692,121998,122168,122828,122987,123272,124277,124662,124988,138156],H8:[113771,114016,114176,114806,114959,115234,116209,116584,116902,129513],source_validity_inherited:false};
const exclusion3={accepted_source_git_blob:"207774e67401cb2236bafe62881b9fb57cc9b794",H7:[2251,142514],H8:[2251,133686],source_validity_inherited:false};
eq(spec.accepted_regular001_exclusion,exclusion3,"Frozen accepted regular001 exclusion");
eq(seed.accepted_regular001_exclusion,exclusion3,"Seed accepted regular001 exclusion");
eq(spec.accepted001_exclusion,exclusion,"Frozen accepted001 exclusion");
eq(seed.accepted001_exclusion,exclusion,"Seed accepted001 exclusion");
eq(spec.accepted002_exclusion,exclusion2,"Frozen accepted002 exclusion");
eq(seed.accepted002_exclusion,exclusion2,"Seed accepted002 exclusion");
ok(residual.format==="PRIMARY-H7-RESIDUAL141-V1"&&residual.accepted_positions_are_external_premises===true&&residual.accepted_sources_revalidated_here===false,"Residual premise boundary");
eq([residual.target_count,residual.regular_query_count,residual.hard_pair_count,residual.accepted_primary_positions,residual.full_primary_positions],[141,68,73,60254,60395],"Residual scope counts");
eq(residual.accepted_sources.slice(-3).map(p=>p.git_blob),[exclusion.accepted_source_git_blob,exclusion2.accepted_source_git_blob,exclusion3.accepted_source_git_blob],"Three accepted source premise identities");
eq(residual.hard_pair,[20,100],"Residual hard-pair domain");
const variables=B.filter(p=>!H8BASE.includes(p)&&!O7.includes(p));
eq(residual.frame,{name:"alternate30_counter32_h8",base_x:H8BASE,before_o:O7,degree:3,variables,raw:234136},"Literal residual frame");
const mask=residual.target_mask;
ok(mask.encoding==="LSB0-COLEX-BITSET-V1"&&mask.universe===234136&&mask.bytes===29267,"Residual mask shape");
const bytes=u.b64decode(mask.base64);eq(u.b64encode(bytes),mask.base64,"Canonical residual base64");u.checked(bytes,{bytes:29267,sha256:"91bfd9f03c760f25e43b57b3ea387c44db6828b6c4907e0a6097bd59eaf09da3"},29267);eq(mask.sha256,u.sha(bytes),"Residual mask digest");
const indices=[];for(let j=0;j<bytes.length;j++)for(let bit=0;bit<8;bit++)if(bytes[j]&(1<<bit))indices.push(8*j+bit);
eq(indices.length,141,"Whole residual cardinality");let hard=0;
for(const n of indices){ok(n<234136,"Residual tail padding");let k=2;while((k+1)*k*(k-1)/6<=n)k++;let left=n-k*(k-1)*(k-2)/6,j=1;while((j+1)*j/2<=left)j++;const i=left-j*(j-1)/2;ok(0<=i&&i<j&&j<k&&k<variables.length,"Residual colex ranks");const triple=[variables[i],variables[j],variables[k]];if(triple.includes(20)&&triple.includes(100))hard++;}
eq([hard,indices.length-hard],[73,68],"Independent hard and regular split");
ok(scopes.every(s=>indices.includes(s[2])&&!(s[0].includes(20)&&s[0].includes(100))&&[exclusion,exclusion2,exclusion3].every(e=>!e.H7.includes(s[1])&&!e.H8.includes(s[2])))&&[exclusion,exclusion2,exclusion3].every(e=>!e.H8.some(i=>indices.includes(i))),"Four regular roots are residual and disjoint from all three accepted sources");
eq([seed.current_residual_git_blob,seed.current_residual_count,seed.accepted_primary_positions,seed.library_git_blob,seed.library_row_count,seed.root_count,seed.support_row_count,seed.first_fit_checks,seed.first_counter_X8_callbacks,seed.immediate_OWIN_X8_callbacks,seed.forced_X8_branches,seed.selected_adaptive_X9_callbacks],["534cb5c84491fab91f176bb1ab8e18446362d28c",141,60254,spec.book_inputs.library.git_blob,89,4,178,14112,444,440,4,436],"Frozen seed scope and provenance");
ok(seed.whole_primary_frame_complete===false&&seed.original_endpoints_read===0,"Candidate-only seed claims");
eq(seed.H7,scopes.map(s=>s[1]),"literal four H7");eq(seed.H8,scopes.map(s=>s[2]),"literal four H8");eq(seed.O8,scopes.map(s=>s[3]),"literal four O8");
eq(seed.roots.length,4,"four distinct roots");eq(lib.rows.length,89,"89 library rows");eq(seed.support_rows.length,178,"178 actual support rows");
eq([seed.compact_seed_git_blob,lib.compact_seed_git_blob],["fe1388643110d42232f35d0433b26e26dda18b77","fe1388643110d42232f35d0433b26e26dda18b77"],"Frozen discovery provenance");
ok(seed.format==="REGULAR-H7-CANDIDATE-SEED-V1"&&seed.candidate_only===true&&seed.source_admission===false&&seed.native_source_execution===false,"candidate seed boundary");
ok(lib.format==="REGULAR-H7-DISCOVERY-LIBRARY-V1"&&lib.candidate_only===true&&lib.source_admission===false&&lib.row_count===89,"candidate donor boundary");
function cmp(a,b){for(let i=0;i<Math.min(a.length,b.length);i++){const d=Array.isArray(a[i])?cmp(a[i],b[i]):a[i]-b[i];if(d)return d;}return a.length-b.length;}
eq(seed.support_rows,seed.support_rows.slice().sort(cmp),"numeric sorted actual support tokens");
const allUnique=new Set(seed.support_rows.map(r=>JSON.stringify(r)));eq(allUnique.size,178,"distinct support row identities");
function canonicalCells(a,n,m){ok(Array.isArray(a)&&a.length===n&&new Set(a).size===n&&a.every(p=>Number.isSafeInteger(p)&&p>=0&&p<125),m);eq(a,sort(a),m+" canonical");}
function live(x,o){ok(!x.some(p=>o.includes(p))&&!g.won(x)&&!g.won(o),"ordinary live board");}
function index(x,base,before){const vars=B.filter(p=>!base.includes(p)&&!before.includes(p)),tail=x.filter(p=>!base.includes(p)).map(p=>vars.indexOf(p)).sort((a,b)=>a-b);eq(tail.length,3,"colex degree3");ok(tail[0]>=0&&tail[0]<tail[1]&&tail[1]<tail[2],"colex ranks");const[i,j,k]=tail;return i+j*(j-1)/2+k*(k-1)*(k-2)/6;}
function matching(prep,x){
 if(!prep||g.won(x)||x.some(p=>prep.excluded[p]))return false;
 const xs=new Set(x),slots=prep.slots.map(s=>s.filter(p=>!xs.has(p)));
 if(slots.some(s=>s.length<2))return false;
 const cellOwner=new Int16Array(125);cellOwner.fill(-1);const assigned=new Int16Array(slots.length);assigned.fill(-1);
 for(let start=0;start<slots.length;start++){
  const prevSlot=new Int16Array(slots.length);prevSlot.fill(-2);prevSlot[start]=-1;
  const viaCell=new Int16Array(slots.length);viaCell.fill(-1);const seenCell=new Uint8Array(125),queue=[start];let endSlot=-1,endCell=-1;
  for(let head=0;head<queue.length&&endCell<0;head++){const s=queue[head];for(const cell of slots[s])if(!seenCell[cell]){seenCell[cell]=1;const owner=cellOwner[cell];if(owner<0){endSlot=s;endCell=cell;break;}if(prevSlot[owner]===-2){prevSlot[owner]=s;viaCell[owner]=cell;queue.push(owner);}}}
  if(endCell<0)return false;let s=endSlot,c=endCell;
  while(s>=0){cellOwner[c]=s;assigned[s]=c;const prev=prevSlot[s];c=viaCell[s];s=prev;}
 }
 const used=new Set();for(let s=0;s<assigned.length;s++){const p=assigned[s];ok(p>=0&&slots[s].includes(p)&&cellOwner[p]===s&&!used.has(p),"fresh BFS witness");used.add(p);}return true;
}
const canonical=lib.rows,reflected=canonical.map(g.transform);for(let i=0;i<canonical.length;i++)eq(g.transform(reflected[i]),canonical[i],"XY row involution");
const callbacks=[],terminals=[],fixtures=[],seenFixtures=new Set(),rootReports=[],supportUsed=new Set(),records=[],observedOrigins=new Map();
let firstFitChecks=0,selectedMatchingChecks=0,owin=0,pure=0;
for(let ri=0;ri<4;ri++){
 const root=seed.roots[ri],[v,H7,H8,q8,projection]=scopes[ri];eq(root.root,ri,"root ordinal");eq([root.variables,root.H7,root.H8,root.O7,root.forced_X8,root.O8,root.projection],[v,H7,H8,32,34,q8,projection],"root address");
 const x=sort([...XBASE,...v]);canonicalCells(x,7,"H7");eq(root.X7,x,"literal X7");eq(root.before_O7,BEFORE,"literal O6");eq(index(x,XBASE,BEFORE),H7,"H7 colex");live(x,BEFORE);eq(g.status(x,BEFORE).holes,[],"zero entry X threats");ok(!x.includes(32)&&!BEFORE.includes(32),"O7 legal");live(x,O7);
 const x8=sort([...x,34]),o8=sort([...O7,q8]);eq(index(x8,H8BASE,O7),H8,"H8 colex");eq(root.frame,{x:x8,o:o8},"forced frame");live(x8,o8);
 const legal8=B.filter(p=>!x.includes(p)&&!O7.includes(p));eq(legal8.length,111,"111 X8");eq(125-x.length-O7.length,111,"actual free111");
 const legal9=B.filter(p=>!x8.includes(p)&&!o8.includes(p));eq(legal9.length,109,"109 X9");eq(root.selectors.map(s=>s[0]),legal9,"ordered selected X9");eq(root.library_selectors.map(s=>s[0]),legal9,"ordered library X9");
 const library=projection==="canonical"?canonical:reflected,prepared=library.map(r=>g.prepare(r,x8,o8)),nested={x:x8,o:o8,book:{},unknown:[]},book={};
 let localO=0,localP=0;
 for(const xp of legal8){
  const xx=sort([...x,xp]);ok(!g.won(xx),"X8 wins before O8 forbidden");
  if(xp!==34){ok(!xx.includes(34)&&!O7.includes(34),"offhole O8 legal");const oo=sort([...O7,34]);ok(g.won(oo),"actual offhole OWIN");callbacks.push([H7,[xp],34,"OWIN",0]);terminals.push([H7,[xp],xx,oo,"OWIN"]);book[xp]=[34,"OWIN"];owin++;localO++;continue;}
  ok(!xx.includes(q8)&&!O7.includes(q8),"forced O8 legal");callbacks.push([H7,[34],q8,"finite",1]);book[34]=[q8,nested];
  for(let j=0;j<legal9.length;j++){
   const x9=legal9[j],xxx=sort([...xx,x9]),sel=root.selectors[j],lsel=root.library_selectors[j],[_,token,q]=sel;
   ok(Number.isSafeInteger(token)&&token>=1&&token<=178,"strict support token");ok(Number.isSafeInteger(q)&&q>=0&&q<125&&!xxx.includes(q)&&!o8.includes(q),"X9 response legal");ok(!g.won(xxx),"X9 wins before O9 forbidden");
   const row=seed.support_rows[token-1],oo=sort([...o8,q]);eq(row[0],oo,"exact final O9 board");canonicalCells(row[0],9,"O9");ok(!g.won(oo),"pure handoff is not OWIN");eq(125-xxx.length-oo.length,107,"actual pure free107");
   let first=-1;for(let k=0;k<library.length;k++){firstFitChecks++;if(matching(prepared[k],xxx)){first=k;break;}}ok(first>=0,"fresh library coverage");eq(lsel,[x9,first+1,q],"first-compatible library selector");eq(library[first],row,"support token matches actual selected row");ok(matching(g.prepare(row,xx,o8),xxx),"fresh selected BFS matching");selectedMatchingChecks++;supportUsed.add(token);nested.book[x9]=[q,row.slice(1)];if(!observedOrigins.has(token))observedOrigins.set(token,new Set());observedOrigins.get(token).add(projection+":"+(first+1));
   callbacks.push([H7,[34,x9],q,"pure",0]);terminals.push([H7,[34,x9],xxx,oo,row.slice(1)]);pure++;localP++;
   const key=JSON.stringify(row);if(!seenFixtures.has(key)){seenFixtures.add(key);fixtures.push({ordinal:fixtures.length,source_index:H7,finite_path:[34,x9],row_token:token,initial_X_marks:9,parity:fixtures.length%2});}
  }
 }
 eq([localO,localP],[110,109],"per-root terminal partition");eq(root.selected_support_tokens,sort([...new Set(root.selectors.map(s=>s[1]))]),"per-root support use");records.push({index:H7,reply:32,node:{x,o:O7,book,unknown:[]}});
 rootReports.push({H7,H8,O7:32,O8:q8,initial_X_threats:0,finite_nodes:2,root_callbacks:111,adaptive_callbacks:109,OWIN_terminals:localO,pure_terminals:localP,actual_free:[111,109,107],finite_remaining:[2,1,0]});
}
eq([owin,pure,callbacks.length,terminals.length,fixtures.length,supportUsed.size],[440,436,880,876,178,178],"four-root census");
const hashRecords=a=>{const chunks=a.map(r=>u.encoded(r));return u.sha(u.bytes(chunks.join("")));};
eq(firstFitChecks,14112,"exact first-compatible donor attempts");eq(selectedMatchingChecks,436,"all selected actual matchings");
eq(seed.support_origins,Array.from({length:178},(_,i)=>({token:i+1,origins:[...observedOrigins.get(i+1)].sort().map(s=>{const[p,t]=s.split(":");return{projection:p,library_token:Number(t)};})})),"all actual support provenance");
eq(origins,{format:"REGULAR-H7-BOOK-ORIGINS-V1",candidate_only:true,complete_source:false,root_routes:scopes.map(s=>({H7_index:s[1],O8:s[3],book:"shared",motion:s[4]})),library_git_blob:spec.book_inputs.library.git_blob,seed_git_blob:spec.book_inputs.seed.git_blob,selection_policy:"Fresh first-fit in89-row discovery order; exact actual support remapping and first-occurrence fixture witnesses."},"exact candidate origins");
eq(candidate,{format:"REGULAR-H7-FINITE-CANDIDATES-V1",candidate_only:true,complete_source:false,base_x:XBASE,before_o6:BEFORE,literal_indices:scopes.map(s=>s[1]),unknown_indices:[],entries:records,current_residual_input:{...u.pin(spec.residual_input),git_blob:spec.residual_input.git_blob},disjoint_from_accepted001:spec.accepted001_exclusion,disjoint_from_accepted002:spec.accepted002_exclusion,disjoint_from_accepted_regular001:spec.accepted_regular001_exclusion,source_execution_claimed:false},"exact four regular books");
return{records,root_count:4,selected_H9_bindings:436,actual_flat_rows:178,first_fit_checks:firstFitChecks,all_adaptive_books_reconstructed:true,all_selected_H9_rows_reconstructed:true,all_donor_selectors_fresh:true,fresh_donor_priority_match_attempts:firstFitChecks,candidate_validity_inherited:false,callback_sha256:hashRecords(callbacks),terminal_sha256:hashRecords(terminals)};
}