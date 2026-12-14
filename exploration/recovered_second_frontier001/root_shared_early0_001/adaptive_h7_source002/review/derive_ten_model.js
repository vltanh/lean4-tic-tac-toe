function deriveTenAdaptiveFiniteModel(u,git,g,literal,pyEncode,deriveSeed,deriveModel,refs){
"use strict";
const seed=u.parse(refs.seed),expected="c727a659653d5f0a6513c0e472de83936b5539a8";
u.ok(git.gitBlob(refs.seed)===expected,"Exact ten-root compact seed");
u.ok(u.encoded(deriveSeed(u,git,g,refs))===refs.seed,"Fresh full170 first-fit seed derivation");
u.ok(u.same(seed.H7,[121692,121998,122168,122828,122987,123272,124277,124662,124988,138156])&&u.same(seed.O8,[24,24,24,104,24,104,104,24,24,104]),"Exact ten literal roots");
const allRows=seed.support_rows,books=[],supportUsed=new Set();
for(const r of seed.roots){
 const eligible=[];for(let t=0;t<allRows.length;t++)if(g.prepare(allRows[t],r.frame.x,r.frame.o))eligible.push(t);
 const map=new Map(eligible.map((t,k)=>[t,k]));
 const cases=r.selectors.map(([xp,t,q])=>{
  u.ok(map.has(t-1),"Selected compatible actual support");supportUsed.add(t);
  return{X9:xp,row:map.get(t-1),O9:q,pairs:[]};
 });
 const book={format:"INDEPENDENT-COMPLETE-ADAPTIVE-H7-BOOK-CANDIDATE-V1",candidate_only:true,source_admission:false,frame:r.frame,rows:eligible.map(t=>allRows[t]),cases,selected_row_indices:[...new Set(cases.map(c=>c.row))].sort((a,b)=>a-b)};
 books.push({key:"h7_"+r.H7,book,motions:["identity"]});
}
u.ok(supportUsed.size===142&&allRows.length===142,"All142 source supports used");
const model=deriveModel(u,g,literal,pyEncode,books);
model.root_routes=seed.roots.map(r=>({H7_index:r.H7,book:"shared",motion:r.projection,O8:r.O8}));
model.input_seed=expected;
model.first_fit_audit={candidate_only:true,roots:seed.H7,library_rows:170,first_fit_checks:seed.first_fit_checks,selected:1090,actual_supports:142,exact_fresh_seed_reproduced:true,first_fit_sha256:seed.first_fit_sha256,current_residual_count:153,accepted001_overlap:0};
model.source_scope_frozen=true;
return model;
}
