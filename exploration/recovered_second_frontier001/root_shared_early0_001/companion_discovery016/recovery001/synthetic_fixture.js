function makeCompanion016SyntheticFixture(u,refs,complete){
"use strict";
const binding=u.parse(refs.source_binding),E=binding.source,targets=u.parse(refs.targets),INPUT={bytes:7972,sha256:"ee8fb71fc362ceccc4cb8545a2a526f3d94cb52cc5b95f31deab9513cad7d4cf"},TARGET={bytes:81393,sha256:"d4a9a83e53ca81d75deeb2288d0e398bc355ec216af1f2d3e507009906cb45e6"},scope={candidate_only:true,complete_source:false};
const source={run_id:E.run_id,run_attempt:E.run_attempt,head_sha:E.head_sha,workflow_path:E.workflow_path,inputs:INPUT,...scope},OUT=binding.output;
const C="exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/candidate/",plan=[["prepare",1],["counter32",1],["counter32",2]],files={
 "source.json":source,
 "build.json":{...scope,inputs:INPUT,compiled:{[C+"build/recovered_early124_coverage.so"]:{bytes:1,sha256:"a".repeat(64)},[C+"engine/build/native_finder.so"]:{bytes:1,sha256:"b".repeat(64)}}},
 "driver_report.json":{format:"COMPANION-DISCOVERY-DRIVER-V1",...scope,source,plan,error:null,processes:plan.map(([task,pass],i)=>({task,pass,returncode:0,stop_reason:null,all_children_stopped:true,seconds:1,peak_process_group_rss_kib:1000,wall_cap_seconds:i?210:120,rss_cap_kib:i?245760:393216}))}
};
for(const[task,pass]of plan)files[task+"-"+pass+".log"]="Synthetic fixture; no native execution.\n";
const name="counter32",F=targets.frame,selection=targets.selection,targetCount=60395,imports=3388,selected=u.b64decode(targets.target_mask.base64),importSHA="4fbaa6df747e2c207e5b4a7ece1b1228fd0ee68d9147f3582b2c8595dd7b3b66",bits=new Uint8Array(29267),sample=[];
let unknown=0;if(!complete)for(let i=0;i<234136;i++)if(selected[i>>3]&(1<<(i&7))){bits[i>>3]|=1<<(i&7);unknown++;if(sample.length<32)sample.push(i);}
const bitpin=u.rawMeta(bits),rows=complete?[20,24].map(q=>[F.before_o.concat(q).sort((a,b)=>a-b),0,[0,0,0,0,0]]):[],covered=targetCount-unknown;
const lease={...scope,frame:F,fixed_reply:null,inputs:INPUT,target_selection:selection,target_count:targetCount,target_file:TARGET,import_pool_sha256:importSHA};
files[name+"/inputs.json"]=lease;files[name+"/state.json"]={identity:lease,import_cursor:imports};
files[name+"/candidates.json"]={format:"COMPANION-PURE-COMPACT-CANDIDATES-V1",...scope,frame:F,fixed_reply:null,supports:rows,target_count:targetCount,target_selection:selection,target_file:TARGET,domain_coverage:{raw:234136,required:234136,covered},candidate_covered_targets:covered,unknown_bitset:{encoding:"LSB0-COLEX-UNKNOWN-BITSET-V1",universe:234136,...bitpin,set_bits:unknown,base64:u.b64encode(bits)},inputs:INPUT,saved_selectors_used:false,finite_books_materialized:false};
files[name+"/report.json"]={...scope,pass:2,frame:name,target_count:targetCount,candidate_covered_targets:covered,all_targets_have_candidates:complete,unknown,unknown_sample:sample,unknown_bitset:bitpin,target_selection_sha256:u.sha(u.bytes(u.encoded(selection))),journal_replayed:true,raw:234136,excluded_actual_x_wins:0,retained_originals:rows.length,queries_this_pass:0,positive_queries_this_pass:0,rejected_actual_proposals:0,public_check_unknowns:0,import_slice_seconds:45,public_check_cap_seconds:3,import_cursor:imports,import_rows:imports,support_cap:4096,budget_stopped:false,seconds:1,statistics:{probes:rows.length,committed_originals:rows.length,Hall_rows:0,fallback_matchings:0,fresh_native_witnesses:rows.length,fresh_public_witnesses:rows.length},finite_books_materialized:false};
const members={};let total=0;
for(const[name,value]of Object.entries(files)){const raw=typeof value==="string"?value:u.encoded(value),bytes=u.bytes(raw);members[name]={...u.rawMeta(bytes),base64:u.b64encode(bytes)};total+=bytes.length;}
return{refs:{...refs},observed:{...E,status:"completed",conclusion:"success"},decoded:{all_member_hashes_checked:true,source_completion_accepted:false,source_binding:u.rawMeta(u.bytes(refs.source_binding)),header:{members:Object.keys(members).length,member_bytes:total,skipped_files:[]},bundle:{format:"COMPANION-DISCOVERY-BUNDLE-V1",...scope,ordinary_opening_complete:false,output:OUT,source,members,member_bytes:total,skipped_files:[],all_children_stopped:true}}};
}
