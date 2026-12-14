function auditExceptional5ReceiverCoverage(u,domain,geometry){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m),G=geometry(),records=[],bindings=[],games=new Map();let queries=0;
eq([G.L.length,domain.frames.length],[109,6],"Complete independent geometry");
for(const f of domain.frames){const prepared=f.support_rows.map(row=>G.prepare(row,f.base_x,f.before_o));ok(prepared.every(Boolean),"All frame-disjoint support proposals");
const frameRecords=prepared.map((p,r)=>({frame:f.frame,row_index:r,row_sha256:u.sha(u.bytes(u.encoded(f.support_rows[r]))),selected_cells:[]}));
for(const index of f.selected_indices){const cell=f.variables[index],x=G.sort([...f.base_x,cell]);ok(!G.won(x),"Selected X before O");eq(G.status(x,f.before_o).holes,[],"Pure leaf has no unhandled forced X hole");let choice=null;
for(let row=0;row<prepared.length;row++){queries++;if(!G.match(prepared[row],x))continue;frameRecords[row].selected_cells.push(cell);if(choice===null)choice=row;}
ok(choice!==null,"Every selected board has a matched proposal");bindings.push({frame:f.frame,index,cell,row_index:choice,reply:f.support_rows[choice][0].find(p=>!f.before_o.includes(p))});}
ok(frameRecords.every(r=>r.selected_cells.length),"Every preserved support has a witness");records.push(...frameRecords);
for(let row=0;row<f.support_rows.length;row++){const [o,a,ms]=f.support_rows[row];for(let z=0;z<5;z++){const edges=[];for(const l of G.L)if(l.every(p=>G.C[p][a]===z)&&!l.some(p=>o.includes(p))){let mask=0;for(const p of l){const ij=G.C[p].filter((_,k)=>k!==a);mask|=ms[z]&(1<<(5*ij[0]+ij[1]));}edges.push(mask);}const es=[...new Set(edges)].sort((a,b)=>a-b),key=es.join(",");if(!games.has(key))games.set(key,{edges:es,origins:[]});games.get(key).origins.push([f.frame,row,z]);}}
}
eq([records.length,bindings.length,queries],[119,339,12994],"Exact row matrix and binding roster");
return{format:"EXCEPTIONAL5-INDEPENDENT-RECEIVER-COVERAGE-V1",candidate_only:true,source_completion_claimed:false,source_or_native_execution:false,original_endpoint_reads:0,refs_changed:false,row_board_checks:queries,row_witnesses:records.length,bindings:bindings.length,local_slices:595,distinct_local_games:games.size,records,first_fit_bindings:bindings,games:[...games.entries()].sort(([a],[b])=>a<b?-1:a>b?1:0).map(([key,v])=>v),local_solver_execution:false};
}