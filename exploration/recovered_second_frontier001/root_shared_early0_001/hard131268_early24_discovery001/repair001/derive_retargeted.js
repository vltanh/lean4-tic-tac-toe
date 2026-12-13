function screenHard24Retargeted(u,g,makeLocal,refs,replay){
"use strict";
const frames=u.parse(refs.seeds).frames,tables=Object.fromEntries(Object.entries(refs.tables).map(([k,v])=>[k,u.parse(v)]));
const donors=[];for(const frame of frames)for(const[pool,rows]of[["current",tables[frame.name].supports],["original_seeds",frame.supports]])for(let i=0;i<rows.length;i++)donors.push({pool,frame:frame.name,index:i,row:rows[i]});
const verifier=makeLocal(g,{maxStates:1500000,maxMillis:30000}),accepted=[],stats={},allCandidates={};
function crop(row,x,o){const axis=row[1],m=row[2].slice();for(const p of [...x,...o]){const uv=g.C[p].filter((_,k)=>k!==axis);m[g.C[p][axis]]&=~(1<<(5*uv[0]+uv[1]));}return[o,axis,m];}
let matching=0,localPositive=0,localFalse=0,localUnknown=0;
for(const target of frames.filter(f=>replay.frames[f.name].unknown_indices.length)){
const f=target.frame,gaps=replay.frames[target.name].unknown_indices,catalog=new Map(),found=new Set();
for(const donor of donors)for(const xy of[false,true]){
const sf=frames.find(f=>f.name===donor.frame).frame,extra=donor.row[0].filter(q=>!sf.before_o.includes(q));u.ok(extra.length===1,"original donor reply");
const q=xy?g.xy(extra[0]):extra[0];if(f.base_x.includes(q)||f.before_o.includes(q))continue;
const mapped=xy?g.transform(donor.row):donor.row,o=g.sort([...f.before_o,q]);
for(const xp of[null,...gaps.map(i=>f.variables[i])]){
if(xp===q)continue;const row=crop(mapped,xp===null?f.base_x:[...f.base_x,xp],o),key=u.encoded(row);
if(!catalog.has(key))catalog.set(key,{row,origin:{pool:donor.pool,frame:donor.frame,index:donor.index,XY:xy,reply:q,cropped_target_cell:xp}});
}}
u.ok(catalog.size<=5000,"bounded proposal catalog");allCandidates[target.name]=[...catalog.values()];
let tested=0,matched=0;
for(const item of catalog.values()){
if(found.size===gaps.length)break;
const prep=g.prepare(item.row,f.base_x,f.before_o);if(!prep)continue;const covers=[];
for(const i of gaps){matching++;u.ok(matching<=100000,"matching cap");if(g.match(prep,g.sort([...f.base_x,f.variables[i]])))covers.push(i);}
tested++;if(!covers.some(i=>!found.has(i)))continue;matched++;
const result=verifier.check(item.row);if(result.result==="UNKNOWN"){localUnknown++;break;}if(result.result==="FALSE"){localFalse++;continue;}
localPositive++;accepted.push({...item,frame:target.name,covered_indices:covers,covered_cells:covers.map(i=>f.variables[i]),five_local_games:true});for(const i of covers)found.add(i);
}
stats[target.name]={catalog:catalog.size,tested,matching_positive_rows:matched,gained_indices:g.sort([...found]),gained_cells:g.sort([...found].map(i=>f.variables[i])),remaining_indices:gaps.filter(i=>!found.has(i)),remaining_cells:gaps.filter(i=>!found.has(i)).map(i=>f.variables[i])};
}
const local=verifier.stats();delete local.elapsed_ms;
return{format:"HARD24-RETARGET-REPAIR-SCREEN-V1",candidate_only:true,complete_source:false,input_pins:refs.tablePins,accepted,statistics:stats,matching_queries:matching,local_positive:localPositive,local_false:localFalse,local_unknown:localUnknown,local,ordinary_opening_complete:false,concrete_Lean_instance:false,catalogs:allCandidates};
}
