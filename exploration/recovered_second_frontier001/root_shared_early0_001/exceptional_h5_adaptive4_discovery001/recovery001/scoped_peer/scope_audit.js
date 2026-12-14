function auditExceptionalReceiverScope(u,g,refs){
"use strict";
const T=u.parse(refs.targets),S=u.parse(refs.seeds),C=u.parse(refs.contract),P=u.parse(refs.pins),Q=u.parse(refs.schedule),eq=(a,b,m)=>u.ok(u.same(a,b),m),names=["exceptional30","exceptional91"];
const frames=[],selectedCount=[],rawCount=[],winning=[],selectedHoles=[];
for(let fi=0;fi<2;fi++){
 const t=T.frames[fi],f=t.frame,actual=[],selected=[];
 const push=cells=>{const x=g.sort([...f.base_x,...cells]),index=actual.length;actual.push(x);if(fi===0||cells.some(p=>[32,34,90].includes(p)))selected.push(index);};
 if(fi===0)for(const p of f.variables)push([p]);else for(let j=1;j<f.variables.length;j++)for(let i=0;i<j;i++)push([f.variables[i],f.variables[j]]);
 const bits=new Uint8Array(Math.ceil(actual.length/8));for(const i of selected)bits[i>>3]|=1<<(i&7);
 eq(t.selection,{mode:"only_pinned_bitset",encoding:"LSB0-COLEX-BITSET-V1",universe:actual.length,...u.rawMeta(bits),set_bits:selected.length,base64:u.b64encode(bits)},"Exact selected mask");
 eq(t.selected_colex_cells,selected.map(i=>[i,...actual[i].filter(p=>!f.base_x.includes(p))]),"Exact selected cell order");
 rawCount.push(actual.length);selectedCount.push(selected.length);winning.push(actual.filter(g.won).length);selectedHoles.push(selected.filter(i=>g.status(actual[i],f.before_o).holes.length).length);
 frames.push({f,actual,selected:new Set(selected)});
}
eq(rawCount,[113,6441],"Raw domain");eq(selectedCount,[113,336],"Selected domain");eq(winning,[0,0],"Raw terminal census");eq(selectedHoles,[0,0],"Selected immediate-hole census");
const histories=[[30,90,91,0,30],[91,30,32,1,32],[91,30,34,1,34],[90,30,91,1,90]],projection=[],multiplicity=new Map(),books=[];
for(let bi=0;bi<histories.length;bi++){
 const[H5,O5,X6,fi,family]=histories[bi],{f,actual,selected}=frames[fi],x5=g.sort([0,1,60,120,H5]),o5=g.sort([4,31,33,62,O5]),x6=g.sort([...x5,X6]),o6=g.sort([...o5,20]);
 u.ok(new Set(x5).size===5&&new Set(o5).size===5&&!x5.some(p=>o5.includes(p))&&!g.won(x5)&&!g.won(o5),"Legal earlier prefix");
 u.ok(new Set(x6).size===6&&!x6.some(p=>o6.includes(p))&&!g.won(x6)&&!g.won(o6),"Legal actual O6 prefix");eq(o6,f.before_o,"Actual frame O6");
 const moves=g.B.filter(p=>!x6.includes(p)&&!o6.includes(p));u.ok(moves.length===113,"All113 replies");
 for(const move of moves){const x=g.sort([...x6,move]),cells=x.filter(p=>!f.base_x.includes(p)).map(p=>f.variables.indexOf(p)).sort((a,b)=>a-b),i=fi===0?cells[0]:cells[0]+cells[1]*(cells[1]-1)/2;eq(actual[i],x,"Actual colex child");u.ok(selected.has(i)&&!g.won(x),"Selected nonwinning child");projection.push([family,fi,move,i]);const key=fi+":"+i;multiplicity.set(key,(multiplicity.get(key)||0)+1);}
 books.push({id:T.books[bi].id,H5,O5,X6,O6:20,callbacks:moves.length});
}
eq(projection,T.interfaces,"Actual452 projection");u.ok(projection.length===452&&multiplicity.size===449,"449/452 partition");
const overlaps=[...multiplicity.entries()].filter(([,n])=>n>1).map(([key,n])=>({frame_index:key,multiplicity:n}));u.ok(overlaps.length===3&&overlaps.every(x=>x.multiplicity===2),"Three shared children");
const imports=S.frames.map(f=>f.supports.length),caps=imports.map(n=>n+2*512);eq(imports,[3,11],"Input rows");eq(caps,C.bounds.support_caps,"Support arithmetic");
eq(P.scope.raw_by_frame,rawCount,"Pinned raw");eq(P.scope.selected_by_frame,selectedCount,"Pinned selected");u.ok(P.scope.callback_histories===452&&P.scope.distinct_targets===449,"Pinned projection");
eq(Q.schedules.map(f=>f.name),names,"Schedule frame names");u.ok(Q.pass_count===2&&Q.maximum_queries_per_frame_pass===512,"Schedule bound");
const fileCaps={"inputs.json":8192,"state.json":8192,"report.json":8192,"candidates.json":524288,"positive.jsonl":1048576,"attempts.jsonl":524288,"public_check_unknown.jsonl":32768,"build.json":8192,"route_candidates.json":2097152,"source.json":65536,"driver_report.json":65536};
const files=[...C.required_original_files,...C.optional_original_journals],rawBound=files.reduce((n,p)=>n+(p.endsWith(".log")?131072:fileCaps[p.split("/").at(-1)]),0);
u.ok(files.length===24&&new Set(files).size===24&&rawBound===7331840&&rawBound===C.maximum_raw_member_bytes,"Exact24 raw cap sum");
u.ok(C.bounds.phase_wall_total_seconds===120+4*210+60&&C.bounds.aggregate_support_cap===caps.reduce((a,b)=>a+b,0),"Phase and aggregate bounds");
return{format:"EXCEPTIONAL-H5-ADAPTIVE4-SCOPED-PEER-GEOMETRY-V1",passed:true,raw:rawCount,selected:selectedCount,raw_X_wins:winning,selected_immediate_holes:selectedHoles,books,callbacks:projection.length,distinct_boards:multiplicity.size,shared_children:overlaps,import_rows:imports,support_caps:caps,total_support_bound:2062,maximum_attempt_events:2048,maximum_export_files:24,maximum_raw_member_bytes:rawBound,phase_watchdog_sum_seconds:1020,local_games_or_matching_admissions_reexecuted:false,source_validity_adopted:false};
}
