function deriveFiveAdaptiveFiniteModel(u,git,g,literal,pyEncode,deriveSeed,deriveModel,refs){
"use strict";
const seed=u.parse(refs.seed),lib=u.parse(refs.library),expected="f5864a7389854ed21b47f50323f7cce0ce736909";
u.ok(git.gitBlob(refs.seed)===expected,"Exact compact seed");
u.ok(u.encoded(deriveSeed(u,git,{library:refs.library,census:refs.census}))===refs.seed,"Exact seed provenance derivation");
u.ok(u.same(seed.H7,[123213,124583,124905,125507,219932])&&u.same(seed.O8,[24,104,24,104,24]),"Exact five literal roots");
const allRows=seed.support_rows,books=[],priority=[],supportUsed=new Set();
for(const r of seed.roots){
 const library=r.projection==="canonical"?lib.rows:lib.rows.map(g.transform);
 u.ok(library.length===54,"Exact donor library");
 const preps=library.map(row=>g.prepare(row,r.frame.x,r.frame.o)),selected=[];
 for(const xp of g.B.filter(p=>!r.frame.x.includes(p)&&!r.frame.o.includes(p))){
  const xx=[...r.frame.x,xp];let token=-1;
  for(let j=0;j<library.length;j++){priority.push([r.H7,xp,j+1]);if(g.match(preps[j],xx)){token=j+1;break;}}
  u.ok(token>0,"Fresh complete library cover");const rr=library[token-1],q=rr[0].filter(p=>!r.frame.o.includes(p));
  u.ok(q.length===1&&!g.won(rr[0]),"Live O9");selected.push([xp,token,q[0]]);
 }
 u.ok(u.same(selected,r.library_selectors),"Fresh donor first-fit "+r.H7);
 const eligible=[];for(let t=0;t<allRows.length;t++)if(g.prepare(allRows[t],r.frame.x,r.frame.o))eligible.push(t);
 const map=new Map(eligible.map((t,k)=>[t,k]));
 const cases=r.selectors.map(([xp,t,q],k)=>{
  u.ok(u.same(allRows[t-1],library[selected[k][1]-1]),"Exact actual support token");
  u.ok(selected[k][0]===xp&&selected[k][2]===q,"Exact selector reply");
  u.ok(map.has(t-1),"Selected compatible actual support");supportUsed.add(t);
  return{X9:xp,row:map.get(t-1),O9:q,pairs:[]};
 });
 const book={format:"INDEPENDENT-COMPLETE-ADAPTIVE-H7-BOOK-CANDIDATE-V1",candidate_only:true,source_admission:false,frame:r.frame,rows:eligible.map(t=>allRows[t]),cases,selected_row_indices:[...new Set(cases.map(c=>c.row))].sort((a,b)=>a-b)};
 books.push({key:"h7_"+r.H7,book,motions:["identity"]});
}
u.ok(supportUsed.size===101&&allRows.length===101,"All101 source supports used");
const model=deriveModel(u,g,literal,pyEncode,books);
model.root_routes=seed.roots.map(r=>({H7_index:r.H7,book:"shared",motion:r.projection,O8:r.O8}));
model.input_seed=expected;
model.first_fit_audit={candidate_only:true,roots:seed.H7,first_fit_checks:priority.length,selected:545,actual_supports:101,exact_original_seed_reproduced:true,first_fit_sha256:u.sha(u.bytes(priority.map(x=>u.encoded(x)).join("")))};
model.source_scope_frozen=true;
return model;
}