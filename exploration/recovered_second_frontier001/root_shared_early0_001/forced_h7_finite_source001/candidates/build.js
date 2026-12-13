function buildForcedTwentySixCandidates(current,preserved,near,seed){
"use strict";const ids=[317,494,703,847,897,902,30480,39040,39465,51129,55798,73563,104270,108053,122453,123718,126593,127881,127903,139473,140853,167063,169605,198066,203837,240463],entries=[],origins=[];
if(current.format!=="ALTERNATE30-FORCED-FINITE-CANDIDATES-V1"||current.entries.length!==24)throw Error("Current 011 corpus");
for(const index of ids){
 let item=preserved.entries.find(e=>e.index===index),origin="preserved_six";
 if(!item&&[703,122453].includes(index)){item=near.entries.find(e=>e.index===index);origin="near_counter";}
 if(!item){item=current.entries.find(e=>e.index===index);origin="clean011_current";}
 const e=seed.entries.find(e=>e.H7_index===index);if(!item||!e||item.reply!==e.forced_O7)throw Error("Missing actual root");
 if(JSON.stringify(item.node.x)!==JSON.stringify(e.frame.base_x)||JSON.stringify(item.node.o)!==JSON.stringify(e.frame.before_o))throw Error("Actual root binding");
 entries.push(item);origins.push({index,origin});
}
for(const e of preserved.entries)if(JSON.stringify(e)!==JSON.stringify(entries.find(f=>f.index===e.index)))throw Error("Preserved six changed");
for(const index of[703,122453])if(JSON.stringify(near.entries.find(e=>e.index===index))!==JSON.stringify(entries.find(e=>e.index===index)))throw Error("Counter subtree changed");
return{candidate:{format:"ALTERNATE30-FORCED-FINITE-CANDIDATES-V1",candidate_only:true,complete_source:false,frame:preserved.frame,entries,target_indices:seed.entries.map(e=>e.H7_index),unknown:seed.entries.map(e=>e.H7_index).filter(i=>!ids.includes(i)),saved_selectors_used:false,ordinary_opening_complete:false,concrete_Lean_instance:false},origins,preserved_six_values_unchanged:true,near_two_values_unchanged:true,source_validity_inherited:false};
}
