function deriveHardFiveAdaptiveFiniteModel(u,git,g,literal,pyEncode,deriveSeed,deriveModel,refs){
"use strict";const seed=u.parse(refs.seed),expected="93db75430e419d3a695ada1a95159e8c0a97c534";
u.ok(git.gitBlob(refs.seed)===expected,"Exact five-root native seed");u.ok(u.encoded(deriveSeed(u,git,refs))===refs.seed,"Fresh86 donor first-fit seed derivation");
u.ok(u.same(seed.H7,[121673,122097,122933,124130,133878])&&u.same(seed.O8,[24,24,24,104,104]),"Exact five literal roots");
const allRows=seed.support_rows,books=[],supportUsed=new Set();
for(const r of seed.roots){
 const eligible=[];for(let t=0;t<allRows.length;t++)if(g.prepare(allRows[t],r.frame.x,r.frame.o))eligible.push(t);
 const map=new Map(eligible.map((t,k)=>[t,k]));
 const cases=r.selectors.map(([xp,t,q])=>{u.ok(map.has(t-1),"Selected compatible actual support");supportUsed.add(t);return{X9:xp,row:map.get(t-1),O9:q,pairs:[]};});
 const book={format:"INDEPENDENT-COMPLETE-ADAPTIVE-H7-BOOK-CANDIDATE-V1",candidate_only:true,source_admission:false,frame:r.frame,rows:eligible.map(t=>allRows[t]),cases,selected_row_indices:[...new Set(cases.map(c=>c.row))].sort((a,b)=>a-b)};
 books.push({key:"h7_"+r.H7,book,motions:["identity"]});
}
u.ok(supportUsed.size===126&&allRows.length===126,"All126 source supports used");
const model=deriveModel(u,g,literal,pyEncode,books);
model.root_routes=seed.roots.map(r=>({H7_index:r.H7,book:"shared",motion:r.projection,O8:r.O8}));model.input_seed=expected;
model.first_fit_audit={candidate_only:true,roots:seed.H7,library_rows:86,first_fit_checks:seed.first_fit_checks,selected:545,actual_supports:126,exact_fresh_seed_reproduced:true,first_fit_sha256:seed.first_fit_sha256,current_residual_count:137,accepted_previous_overlap:0};
model.source_scope_frozen=true;return model;
}