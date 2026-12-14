function deriveRegularH7Source002Model(u,git,g,literal,pyEncode,generic,seedRaw,libraryRaw){
"use strict";const seed=u.parse(seedRaw),library=u.parse(libraryRaw),eq=(a,b,m)=>u.ok(u.same(a,b),m);
eq(seed.library_git_blob,git.gitBlob(libraryRaw),"Selected library identity");eq(seed.H7,[52621,142524,240757,244563],"Literal roots");eq(seed.O8,[2,2,2,2],"O8 replies");eq(seed.support_row_count,178,"Fresh actual supports");eq(seed.first_fit_checks,14112,"Fresh first-fit census");
const all=seed.support_rows,books=[];
for(const r of seed.roots){
 const eligible=[];for(let t=0;t<all.length;t++)if(g.prepare(all[t],r.frame.x,r.frame.o))eligible.push(t);
 const map=new Map(eligible.map((t,k)=>[t,k])),cases=r.selectors.map(([xp,t,q])=>{u.ok(map.has(t-1),"Selected actual support");return{X9:xp,row:map.get(t-1),O9:q,pairs:[]};});
 books.push({key:"h7_"+r.H7,book:{format:"INDEPENDENT-COMPLETE-ADAPTIVE-H7-BOOK-CANDIDATE-V1",candidate_only:true,source_admission:false,frame:r.frame,rows:eligible.map(t=>all[t]),cases,selected_row_indices:[...new Set(cases.map(c=>c.row))].sort((a,b)=>a-b)},motions:["identity"]});
}
const model=generic(u,g,literal,pyEncode,books);
eq(model.unique_flat_rows,178,"All178 pure fixture witnesses");eq(model.statistics,{roots:4,root_child_bindings:444,finite_nodes:8,callbacks:880,terminals:876,pure_terminals:436,OWIN_terminals:440,max_remaining:2},"Fresh finite census");
model.root_routes=seed.roots.map(r=>({H7_index:r.H7,book:"shared",motion:r.projection,O8:r.O8}));
model.input_seed=git.gitBlob(seedRaw);
model.first_fit_audit={candidate_only:true,roots:seed.H7,library_rows:89,first_fit_checks:seed.first_fit_checks,selected:436,actual_supports:178,exact_fresh_seed_reproduced:true,first_fit_sha256:seed.first_fit_sha256,current_residual_count:141,accepted001_overlap:0,accepted002_overlap:0,accepted_regular001_overlap:0};
model.source_scope_frozen=true;return model;
}