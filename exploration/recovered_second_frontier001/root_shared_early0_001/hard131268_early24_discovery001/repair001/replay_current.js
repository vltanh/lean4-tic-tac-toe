function replayHardEarly24Recovered(u,g,refs){
"use strict";
const eq=(a,b,m)=>u.ok(u.same(a,b),m), p={bytes:10578,sha256:"8569bfd9912d5d3e7b0d0ede089b9850d56a63602e200e08bc8f44efbd0a7b08"};
u.checked(u.bytes(refs.seeds),p,1<<20);const seeds=u.parse(refs.seeds),out={};
for(const seed of seeds.frames){
const name=seed.name,raw=refs.tables[name];u.checked(u.bytes(raw),refs.tablePins[name],1<<20);
const table=u.parse(raw),f=seed.frame,selected=new Set(seed.selected_indices);eq(table.frame,f,"exact frame "+name);
u.ok(table.format==="COMPANION-PURE-COMPACT-CANDIDATES-V1"&&table.candidate_only===true&&table.complete_source===false,"candidate boundary");
u.ok(table.H6_index===131268&&table.scope_name===name&&table.target_count===selected.size,"exact selected scope");
u.ok(table.supports.length>0&&table.supports.length<=f.raw&&new Set(table.supports.map(u.encoded)).size===table.supports.length,"bounded unique supports");
const union=new Uint8Array(f.raw),first=new Uint16Array(f.raw),preps=[];let queries=0,bindings=0;
for(let token=1;token<=table.supports.length;token++){
const row=table.supports[token-1];u.ok(Array.isArray(row)&&row.length===3&&row[0].length===f.before_o.length+1,"row shape");eq(row[0],g.sort([...new Set(row[0])]),"unique sorted O");
u.ok(row[0].every(q=>Number.isInteger(q)&&q>=0&&q<125)&&[0,1,2].includes(row[1])&&row[2].length===5&&row[2].every(h=>Number.isInteger(h)&&h>=0&&h<2**25),"row bounds");
const prep=g.prepare(row,f.base_x,f.before_o);u.ok(prep,"legal prepared support");preps.push(prep);
for(let i=0;i<f.raw;i++){queries++;const x=g.sort([...f.base_x,f.variables[i]]);u.ok(!g.won(x),"actual X nonwin");if(g.match(prep,x)){union[i]=1;if(!first[i])first[i]=token;}}
}
u.ok(Array.isArray(table.proposal_selector)&&table.proposal_selector.length===f.raw,"selector length");
for(let i=0;i<f.raw;i++){const t=table.proposal_selector[i];u.ok(Number.isInteger(t)&&t>=0&&t<=preps.length,"selector range");if(t){queries++;u.ok(g.match(preps[t-1],g.sort([...f.base_x,f.variables[i]])),"saved token fresh matching");bindings++;}}
const old=u.b64decode(table.unknown_bitset.base64),bits=new Uint8Array(Math.ceil(f.raw/8)),unknown=[];let selectedCoverage=0;
for(let i=0;i<f.raw;i++)if(selected.has(i)){if(union[i])selectedCoverage++;else{bits[i>>3]|=1<<(i&7);unknown.push(i);}u.ok(!!table.proposal_selector[i]===!!union[i],"selector exactly covers available selected union");}
eq(Array.from(old),Array.from(bits),"independent residual bitset");eq(u.rawMeta(bits),{bytes:table.unknown_bitset.bytes,sha256:table.unknown_bitset.sha256},"residual pin");
u.ok(table.unknown_bitset.universe===f.raw&&table.unknown_bitset.set_bits===unknown.length&&table.unknown_bitset.encoding==="LSB0-COLEX-UNKNOWN-BITSET-V1","bitset metadata");
u.ok(table.candidate_covered_targets===selectedCoverage&&table.domain_coverage.raw===f.raw&&table.domain_coverage.required===f.raw,"candidate coverage counts");
u.ok(table.domain_coverage.covered===union.reduce((a,b)=>a+b,0),"full raw coverage");
out[name]={frame:f,supports:table.supports.length,selected_targets:selected.size,selected_covered:selectedCoverage,raw_covered:union.reduce((a,b)=>a+b,0),unknown_indices:unknown,unknown_cells:unknown.map(i=>f.variables[i]),residual_bitset:{bytes:bits.length,sha256:u.sha(bits),base64:u.b64encode(bits)},fresh_matching_queries:queries,selected_saved_bindings:bindings,saved_selector_adopted_without_recheck:false};
}
return{format:"HARD131268-EARLY24-RECOVERED-TABLE-REPLAY-V1",candidate_only:true,complete_source:false,H6_index:131268,table_pins:refs.tablePins,frames:out,targets:Object.values(out).reduce((n,x)=>n+x.selected_targets,0),covered:Object.values(out).reduce((n,x)=>n+x.selected_covered,0),new_local_game_replay:false,new_native_or_public_execution:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}
