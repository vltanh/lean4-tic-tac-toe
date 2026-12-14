function deriveRegularH7Model(u,git,g,literal,pyEncode,generic,seedRaw,libraryRaw){
"use strict";const seed=u.parse(seedRaw),library=u.parse(libraryRaw),eq=(a,b,m)=>u.ok(u.same(a,b),m);
eq(seed.library_git_blob,git.gitBlob(libraryRaw),"Selected library identity");eq(seed.H7,[2251,142514],"Literal roots");eq(seed.O8,[2,2],"O8 replies");eq(seed.support_row_count,82,"Fresh actual supports");eq(seed.first_fit_checks,2914,"Fresh first-fit census");
const all=seed.support_rows,books=[];
for(const r of seed.roots){
 const eligible=[];for(let t=0;t<all.length;t++)if(g.prepare(all[t],r.frame.x,r.frame.o))eligible.push(t);
 const map=new Map(eligible.map((t,k)=>[t,k])),cases=r.selectors.map(([xp,t,q])=>{u.ok(map.has(t-1),"Selected actual support");return{X9:xp,row:map.get(t-1),O9:q,pairs:[]};});
 books.push({key:"h7_"+r.H7,book:{format:"INDEPENDENT-COMPLETE-ADAPTIVE-H7-BOOK-CANDIDATE-V1",candidate_only:true,source_admission:false,frame:r.frame,rows:eligible.map(t=>all[t]),cases,selected_row_indices:[...new Set(cases.map(c=>c.row))].sort((a,b)=>a-b)},motions:["identity"]});
}
const model=generic(u,g,literal,pyEncode,books);
eq(model.unique_flat_rows,82,"All82 pure fixture witnesses");eq(model.statistics,{roots:2,root_child_bindings:222,finite_nodes:4,callbacks:440,terminals:438,pure_terminals:218,OWIN_terminals:220,max_remaining:2},"Fresh finite census");
model.root_routes=seed.roots.map(r=>({H7_index:r.H7,book:"shared",motion:r.projection,O8:r.O8}));
model.input_seed=git.gitBlob(seedRaw);
model.first_fit_audit={candidate_only:true,roots:seed.H7,library_rows:41,first_fit_checks:seed.first_fit_checks,selected:218,actual_supports:82,exact_fresh_seed_reproduced:true,first_fit_sha256:seed.first_fit_sha256,current_residual_count:143,accepted001_overlap:0,accepted002_overlap:0};
model.source_scope_frozen=true;return model;
}