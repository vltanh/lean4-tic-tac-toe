function makeCompanion006SyntheticFixture(u,E,targets,complete){
"use strict";
const INPUT={bytes:10892,sha256:"00c91bb1df7b5045d7d5f2fc225afe1d2075ed5af6e49908d3f36c6fde323d52"},TARGET={bytes:3352,sha256:"8eb9189d35abdeaa218703bce04b153d5fdb09b9408941f42a7ddb163b669ffd"},scope={candidate_only:true,complete_source:false};
const source={run_id:E.run_id,run_attempt:E.run_attempt,head_sha:E.head_sha,workflow_path:E.workflow_path,inputs:INPUT,...scope},P="exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery006",OUT=P+"/runs/actions-"+E.run_id+"-"+E.run_attempt;
const C="exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/candidate/",plan=[["prepare",1],["counter32",1],["counter32",2]],files={
 "source.json":source,
 "build.json":{...scope,inputs:INPUT,compiled:{[C+"build/recovered_early124_coverage.so"]:{bytes:1,sha256:"a".repeat(64)},[C+"engine/build/native_finder.so"]:{bytes:1,sha256:"b".repeat(64)}}},
 "driver_report.json":{format:"COMPANION-DISCOVERY-DRIVER-V1",...scope,source,plan,error:null,processes:plan.map(([task,pass],i)=>({task,pass,returncode:0,stop_reason:null,all_children_stopped:true,seconds:1,peak_process_group_rss_kib:1000,wall_cap_seconds:i?210:120,rss_cap_kib:i?245760:393216}))}
};
for(const[task,pass]of plan)files[task+"-"+pass+".log"]="Synthetic fixture; no native execution.\n";
for(let j=0;j<1;j++){
 const name="counter32",t=targets,F=t.frame,selection=t.selection,small=new Set(selection.excluded_indices),targetCount=t.target_count,imports=732,owned=new Uint8Array(29267),rank90=F.variables.indexOf(90);for(let a=0;a<113;a++)for(let b=a+1;b<113;b++){if(a===rank90||b===rank90)continue;const t=[a,b,rank90].sort((a,b)=>a-b),i=t[0]+t[1]*(t[1]-1)/2+t[2]*(t[2]-1)*(t[2]-2)/6;owned[i>>3]|=1<<(i&7);}
 const importSHA="f77bbfd7f73780a292d011c7462dd05aa329ae5cab3fa00824f5637218d05e34",bits=new Uint8Array(29267),sample=[];
 let unknown=0;if(!complete)for(let i=0;i<234136;i++)if(!small.has(i)&&!(owned[i>>3]&(1<<(i&7)))){bits[i>>3]|=1<<(i&7);unknown++;if(sample.length<32)sample.push(i);}
 const bitpin=u.rawMeta(bits),rows=complete?[20,24].map(q=>[F.before_o.concat(q).sort((a,b)=>a-b),0,[0,0,0,0,0]]):[],covered=targetCount-unknown;
 const lease={...scope,frame:F,fixed_reply:null,inputs:INPUT,target_selection:selection,target_count:targetCount,target_file:TARGET,import_pool_sha256:importSHA};
 files[name+"/inputs.json"]=lease;files[name+"/state.json"]={identity:lease,import_cursor:imports};
 files[name+"/candidates.json"]={format:"COMPANION-PURE-COMPACT-CANDIDATES-V1",...scope,frame:F,fixed_reply:null,supports:rows,target_count:targetCount,target_selection:selection,target_file:TARGET,domain_coverage:{raw:234136,required:234136,covered},candidate_covered_targets:covered,unknown_bitset:{encoding:"LSB0-COLEX-UNKNOWN-BITSET-V1",universe:234136,...bitpin,set_bits:unknown,base64:u.b64encode(bits)},inputs:INPUT,saved_selectors_used:false,finite_books_materialized:false};
 files[name+"/report.json"]={...scope,pass:2,frame:name,target_count:targetCount,candidate_covered_targets:covered,all_targets_have_candidates:complete,unknown,unknown_sample:sample,unknown_bitset:bitpin,target_selection_sha256:u.sha(u.bytes(u.encoded(selection))),journal_replayed:true,raw:234136,excluded_actual_x_wins:0,retained_originals:rows.length,queries_this_pass:0,positive_queries_this_pass:0,rejected_actual_proposals:0,public_check_unknowns:0,import_slice_seconds:30,public_check_cap_seconds:3,import_cursor:imports,import_rows:imports,support_cap:4096,budget_stopped:false,seconds:1,statistics:{probes:rows.length,committed_originals:rows.length,Hall_rows:0,fallback_matchings:0,fresh_native_witnesses:rows.length,fresh_public_witnesses:rows.length},finite_books_materialized:false};
}
const members={};let total=0;
for(const[name,value]of Object.entries(files)){const raw=typeof value==="string"?value:u.encoded(value),bytes=u.bytes(raw);members[name]={...u.rawMeta(bytes),base64:u.b64encode(bytes)};total+=bytes.length;}
return{observed:{...E,status:"completed",conclusion:"success"},decoded:{all_member_hashes_checked:true,source_completion_accepted:false,header:{members:Object.keys(members).length,member_bytes:total,skipped_files:[]},bundle:{format:"COMPANION-DISCOVERY-BUNDLE-V1",...scope,ordinary_opening_complete:false,output:OUT,source,members,member_bytes:total,skipped_files:[],all_children_stopped:true}}};
}
