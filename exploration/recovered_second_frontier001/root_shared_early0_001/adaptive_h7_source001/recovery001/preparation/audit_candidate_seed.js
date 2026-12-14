function auditAdaptiveH7ArchitectureSeed(u,git,raws,pins){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m);
for(const k of ["seed","library","geometry"]){u.checked(u.bytes(raws[k]),pins[k],2<<20);eq(git.gitBlob(raws[k]),pins[k].git_blob,"Git "+k);}
const g=eval("("+raws.geometry+")")(),seed=u.parse(raws.seed),lib=u.parse(raws.library),B=Array.from({length:125},(_,i)=>i),sort=a=>a.slice().sort((a,b)=>a-b);
const XBASE=[0,1,60,120],BEFORE=[4,30,31,33,62,91],O7=sort([...BEFORE,32]),H8BASE=[0,1,34,60,120];
const scopes=[[67,123213,115177,24,"canonical"],[87,124583,116507,104,"reflected"],[92,124905,116821,24,"canonical"],[99,125507,117409,104,"reflected"],[119,219932,208089,24,"canonical"]];
eq(seed.H7,scopes.map(s=>s[1]),"literal five H7");eq(seed.H8,scopes.map(s=>s[2]),"literal five H8");eq(seed.O8,scopes.map(s=>s[3]),"literal five O8");
eq(seed.roots.length,5,"five distinct roots");eq(lib.rows.length,54,"54 library rows");eq(seed.support_rows.length,101,"101 actual support rows");
const allUnique=new Set(seed.support_rows.map(r=>JSON.stringify(r)));eq(allUnique.size,101,"distinct support row identities");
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
const callbacks=[],terminals=[],fixtures=[],seenFixtures=new Set(),rootReports=[],supportUsed=new Set();
let firstFitChecks=0,selectedMatchingChecks=0,owin=0,pure=0;
for(let ri=0;ri<5;ri++){
 const root=seed.roots[ri],[v,H7,H8,q8,projection]=scopes[ri];eq(root.root,ri,"root ordinal");eq([root.v,root.H7,root.H8,root.O7,root.forced_X8,root.O8,root.projection],[v,H7,H8,32,34,q8,projection],"root address");
 const x=sort([...XBASE,20,100,v]);canonicalCells(x,7,"H7");eq(root.X7,x,"literal X7");eq(root.before_O7,BEFORE,"literal O6");eq(index(x,XBASE,BEFORE),H7,"H7 colex");live(x,BEFORE);eq(g.status(x,BEFORE).holes,[],"zero entry X threats");ok(!x.includes(32)&&!BEFORE.includes(32),"O7 legal");live(x,O7);
 const x8=sort([...x,34]),o8=sort([...O7,q8]);eq(index(x8,H8BASE,O7),H8,"H8 colex");eq(root.frame,{x:x8,o:o8},"forced frame");live(x8,o8);
 const legal8=B.filter(p=>!x.includes(p)&&!O7.includes(p));eq(legal8.length,111,"111 X8");eq(125-x.length-O7.length,111,"actual free111");
 const legal9=B.filter(p=>!x8.includes(p)&&!o8.includes(p));eq(legal9.length,109,"109 X9");eq(root.selectors.map(s=>s[0]),legal9,"ordered selected X9");eq(root.library_selectors.map(s=>s[0]),legal9,"ordered library X9");
 const library=projection==="canonical"?canonical:reflected,prepared=library.map(r=>g.prepare(r,x8,o8));
 let localO=0,localP=0;
 for(const xp of legal8){
  const xx=sort([...x,xp]);ok(!g.won(xx),"X8 wins before O8 forbidden");
  if(xp!==34){ok(!xx.includes(34)&&!O7.includes(34),"offhole O8 legal");const oo=sort([...O7,34]);ok(g.won(oo),"actual offhole OWIN");callbacks.push([H7,[xp],34,"OWIN",0]);terminals.push([H7,[xp],xx,oo,"OWIN"]);owin++;localO++;continue;}
  ok(!xx.includes(q8)&&!O7.includes(q8),"forced O8 legal");callbacks.push([H7,[34],q8,"finite",1]);
  for(let j=0;j<legal9.length;j++){
   const x9=legal9[j],xxx=sort([...xx,x9]),sel=root.selectors[j],lsel=root.library_selectors[j],[_,token,q]=sel;
   ok(Number.isSafeInteger(token)&&token>=1&&token<=101,"strict support token");ok(Number.isSafeInteger(q)&&q>=0&&q<125&&!xxx.includes(q)&&!o8.includes(q),"X9 response legal");ok(!g.won(xxx),"X9 wins before O9 forbidden");
   const row=seed.support_rows[token-1],oo=sort([...o8,q]);eq(row[0],oo,"exact final O9 board");canonicalCells(row[0],9,"O9");ok(!g.won(oo),"pure handoff is not OWIN");eq(125-xxx.length-oo.length,107,"actual pure free107");
   let first=-1;for(let k=0;k<library.length;k++){firstFitChecks++;if(matching(prepared[k],xxx)){first=k;break;}}ok(first>=0,"fresh library coverage");eq(lsel,[x9,first+1,q],"first-compatible library selector");eq(library[first],row,"support token matches actual selected row");ok(matching(g.prepare(row,xx,o8),xxx),"fresh selected BFS matching");selectedMatchingChecks++;supportUsed.add(token);
   callbacks.push([H7,[34,x9],q,"pure",0]);terminals.push([H7,[34,x9],xxx,oo,row.slice(1)]);pure++;localP++;
   const key=JSON.stringify(row);if(!seenFixtures.has(key)){seenFixtures.add(key);fixtures.push({ordinal:fixtures.length,source_index:H7,finite_path:[34,x9],row_token:token,initial_X_marks:9,parity:fixtures.length%2});}
  }
 }
 eq([localO,localP],[110,109],"per-root terminal partition");
 rootReports.push({H7,H8,O7:32,O8:q8,initial_X_threats:0,finite_nodes:2,root_callbacks:111,adaptive_callbacks:109,OWIN_terminals:localO,pure_terminals:localP,actual_free:[111,109,107],finite_remaining:[2,1,0]});
}
eq([owin,pure,callbacks.length,terminals.length,fixtures.length,supportUsed.size],[550,545,1100,1095,101,101],"five-root census");
const hashRecords=a=>{const chunks=a.map(r=>u.encoded(r));return u.sha(u.bytes(chunks.join("")));};
return {format:"ADAPTIVE-H7-INDEPENDENT-ARCHITECTURE-SEED-AUDIT-V1",status:"PASS_CANDIDATE_GEOMETRY_AND_SELECTION",source_admission:false,native_source_execution:false,local_games_replayed:false,original_endpoints_read:0,ref_changes:0,inputs:pins,roots:rootReports,statistics:{roots:5,root_child_bindings:555,finite_nodes:10,callbacks:1100,terminals:1095,pure_terminals:545,OWIN_terminals:550,max_remaining:2,unique_flat_rows:101},first_fit_checks:firstFitChecks,selected_BFS_matching_checks:selectedMatchingChecks,callback_sha256:hashRecords(callbacks),terminal_sha256:hashRecords(terminals),fixture_plan_sha256:hashRecords(fixtures),fixture_plan:fixtures,checks:{literal_five_roots:true,canonical_v92_only:true,zero_entry_X_threats:true,X_before_O_at_every_callback:true,all_offhole_actual_OWIN:true,forced_O8_live:true,all_adaptive_pure_handoffs_live:true,finite_rank_distinct_from_actual_free_cells:true,first_compatible54_library:true,all101_rows_used:true,ascending_H7_and_numeric_paths:true,first_occurrence_row_fixture_order:true},limitations:["Candidate geometry and selector audit only; literal local games and native/public source execution are not claimed.","Receiver identity and transport/default closure remain pending final frozen production."]};
}