function auditHard24CompleteRepairUnion(u,g,makeLocal,refs){
"use strict";
const ok=u.ok,eq=(a,b,m)=>ok(u.same(a,b),m);
const P={h7:{bytes:4027,sha256:"f035e7a42ed53918171ac196f24b0a99737dede44e1f9d8e94cde0df61091513"},virtual_x32:{bytes:3695,sha256:"67e7f8af1619698c1ce4c8513ba713a9c341f2b29cf5e215858f866e58d68b84"},virtual_x34:{bytes:4546,sha256:"b3bb6797080762aa725bb7cde8a47b9422b2976a332f84a2872a98dc351b28e4"}};
for(const k of Object.keys(P))u.checked(u.bytes(refs.tables[k]),P[k],1<<20);
u.checked(u.bytes(refs.seeds),{bytes:10578,sha256:"8569bfd9912d5d3e7b0d0ede089b9850d56a63602e200e08bc8f44efbd0a7b08"},1<<20);
u.checked(u.bytes(refs.additional),{bytes:5334,sha256:"96d38b09b1a46677021857bae95463cd38170bca6fd4d5c1f9574ac663664d6f"},1<<20);
const old=Object.fromEntries(Object.entries(refs.tables).map(([k,v])=>[k,u.parse(v)])),seed=u.parse(refs.seeds),add=u.parse(refs.additional),local=makeLocal(g,{maxStates:2000000,maxMillis:30000}),frames=[];
ok(add.format==="HARD131268-EARLY24-ADDITIONAL-SEEDS-V1"&&add.candidate_only===true&&add.complete_source===false,"additional boundary");
function bit(row,p){const uv=g.C[p].filter((_,k)=>k!==row[1]);return[ g.C[p][row[1]],1<<(5*uv[0]+uv[1])];}
function crop(row,x,o){const m=row[2].slice(),r=[o,row[1],m];for(const p of [...x,...o]){const[k,v]=bit(r,p);m[k]&=~v;}return r;}
let matching=0,total=0,rows=0,newRows=0;const bindings=[];
for(const original of seed.frames){
const name=original.name,f=original.frame,current=old[name],extra=add.frames.find(z=>z.name===name);eq(f,current.frame,"original frame");eq(extra.frame,f,"new frame");ok(extra.supports.length===extra.origins.length,"origin length");
for(let i=0;i<extra.supports.length;i++){
const {origin,edits,kind}=extra.origins[i];ok(origin.pool==="current","exact archived donor");
const source=old[origin.frame],donor=source.supports[origin.index];ok(donor,"donor index");
const sourceReply=donor[0].filter(p=>!source.frame.before_o.includes(p));ok(sourceReply.length===1,"donor reply");
const q=origin.XY?g.xy(sourceReply[0]):sourceReply[0];ok(q===origin.reply&&!f.base_x.includes(q)&&!f.before_o.includes(q),"target reply");
const x=origin.cropped_target_cell===null?f.base_x:g.sort([...f.base_x,origin.cropped_target_cell]);ok(origin.cropped_target_cell===null||f.variables.includes(origin.cropped_target_cell),"crop target domain");
const row=crop(origin.XY?g.transform(donor):donor,x,g.sort([...f.before_o,q]));
for(const edit of edits){const keys=Object.keys(edit);ok(keys.length===1&&["remove","add"].includes(keys[0]),"one edit");const p=edit[keys[0]];ok(Number.isInteger(p)&&g.B.includes(p)&&!x.includes(p)&&!row[0].includes(p),"edit is actual free cell");const[k,v]=bit(row,p);if(keys[0]==="remove"){ok(!!(row[2][k]&v),"remove existing H");row[2][k]&=~v;}else{ok(!(row[2][k]&v),"add new H");row[2][k]|=v;}}
eq(row,extra.supports[i],"exact donor/crop/repair reconstruction");newRows++;
}
const supports=[...current.supports,...extra.supports];ok(new Set(supports.map(u.encoded)).size===supports.length,"union rows unique");
const selector=new Uint16Array(f.raw),selected=new Set(original.selected_indices),coverage=new Uint8Array(f.raw);
for(let token=1;token<=supports.length;token++){const row=supports[token-1],prep=g.prepare(row,f.base_x,f.before_o);ok(prep,"actual prepared support");
const lr=local.check(row);ok(lr.result==="TRUE","fresh five planar games "+name+":"+token+":"+lr.result);
for(let i=0;i<f.raw;i++){matching++;const x=g.sort([...f.base_x,f.variables[i]]);ok(!g.won(x),"actual nonwinning X");if(g.match(prep,x)){coverage[i]=1;if(!selector[i])selector[i]=token;}}
}
const unknown=[],chosen=[];
for(const i of original.selected_indices){if(!selector[i]){unknown.push(i);continue;}const row=supports[selector[i]-1],q=row[0].filter(p=>!f.before_o.includes(p));ok(q.length===1,"one O reply");const x=g.sort([...f.base_x,f.variables[i]]),holes=g.status(x,f.before_o).holes;ok(!holes.length||holes.length===1&&holes[0]===q[0],"mandatory block");
chosen.push([i,f.variables[i],selector[i],q[0]]);bindings.push([name,i,f.variables[i],q[0],row[1],row[2]]);
}
ok(unknown.length===0,"all selected candidate targets covered");total+=chosen.length;rows+=supports.length;
frames.push({name,frame:f,supports,selected_indices:original.selected_indices,proposal_selector:Array.from(selector),candidate_covered_targets:chosen.length,unknown_indices:[],raw_covered:coverage.reduce((a,b)=>a+b,0),selected_bindings:chosen,new_supports:extra.supports.length,all_selected_actual_matching_checked:true,all_supports_five_local_games_checked:true,pure_virtual_leaves_only:true});
}
ok(total===330&&rows===105&&newRows===11,"exact complete candidate scope");
const ls=local.stats();delete ls.elapsed_ms;
const pool={format:"HARD131268-EARLY24-COMPLETE-CANDIDATE-UNION-V1",H6_index:131268,candidate_only:true,complete_source:false,frames,new_native_or_public_execution:false,ordinary_finite_book_materialized:false,general_counter_recipe_requires_fresh_runtime_gate:true,ordinary_opening_complete:false,concrete_Lean_instance:false};
const audit={format:"HARD131268-EARLY24-COMPLETE-REPAIR-AUDIT-V1",candidate_only:true,complete_source:false,old_table_inputs:P,additional_input:u.rawMeta(u.bytes(refs.additional)),seed_input:u.rawMeta(u.bytes(refs.seeds)),selected_targets:330,selected_covered:330,original_rows:94,new_rows:11,union_rows:105,by_frame:frames.map(f=>({name:f.name,rows:f.supports.length,selected:f.selected_indices.length,covered:f.candidate_covered_targets,raw_covered:f.raw_covered,new_rows:f.new_supports})),fresh_matching_queries:matching,local:ls,local_UNKNOWN:false,selected_binding_sha256:u.sha(u.bytes(u.encoded(bindings))),union:u.rawMeta(u.bytes(u.encoded(pool))),all_new_rows_reconstructed_from_exact_archived_donors:true,no_ordinary_OWIN_shortcuts_in_virtual_books:true,new_native_or_public_execution:false,complete_ordinary_H6:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
return{pool,audit};
}
