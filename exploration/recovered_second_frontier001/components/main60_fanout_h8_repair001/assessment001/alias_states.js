(function checkAliasStates(assessment) {
"use strict";
const need=(b,m)=>{if(!b)throw Error(m);};
const groups=assessment.targets,parents=assessment.partial_seed_parents;
need(groups.length===4&&parents.length===6,"domain");
const aliases=groups.flatMap(g=>g.bindings),keys=aliases.map(a=>a.join(":"));
need(new Set(keys).size===6,"alias uniqueness");
const states=[],rejected=[];
for(let mask=0;mask<64;mask++){
 const has=new Set(keys.filter((k,i)=>mask&(1<<i)));
 const active=groups.map(g=>g.bindings.map(a=>has.has(a.join(":"))));
 const atomic=active.every(v=>v.every(p=>p===v[0]));
 if(!atomic){rejected.push(mask);continue;}
 const done=active.map(v=>v[0]),positiveGroups=done.filter(Boolean).length;
 const added=groups.reduce((n,g,i)=>n+(done[i]?g.bindings.length:0),0);
 const complete=parents.filter(i=>aliases.some(a=>a[0]===i&&has.has(a.join(":"))));
 need(added===has.size&&complete.length===added,"weighted binding count");
 need(14202+added+6-added===128*111,"complete domain");
 need(4-positiveGroups===active.filter(v=>!v[0]).length,"group gap count");
 states.push({mask,positive_groups:positiveGroups,new_complete_indices:complete,
              known_H8_bindings:14202+added,unknown_H8_bindings:6-added,
              unknown_actual_boards:4-positiveGroups,cold_callbacks:111*complete.length});
}
need(states.length===16&&rejected.length===48,"all partial alias installations rejected");
need(states[0].cold_callbacks===0&&states.at(-1).cold_callbacks===666,"cold scope");
return{format:"MAIN60-FANOUT-H8-ALIAS-STATE-CENSUS-V1",alias_slots:6,actual_boards:4,
 examined_presence_patterns:64,accepted_atomic_patterns:16,rejected_partial_alias_patterns:48,
 states,native_or_certificate_replay:false};
})
