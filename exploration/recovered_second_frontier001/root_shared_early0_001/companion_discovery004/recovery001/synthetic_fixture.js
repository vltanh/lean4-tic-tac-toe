function makeCompanion004SyntheticFixture(u,complete){
"use strict";
const E={run_id:49073125370,job_id:150951024937,head_sha:"d60ec60501b36771e8068eb01fd866631faa61f0",run_attempt:1,workflow_path:".github/workflows/companion_discovery004.yml",status:"completed",conclusion:"success"};
const INPUT={bytes:11789,sha256:"ec22396d58c42a45485daa818d67ac1eec0e547722f7ee3cdfd45058ab743f0e"};
const source={run_id:E.run_id,run_attempt:1,head_sha:E.head_sha,workflow_path:E.workflow_path,inputs:INPUT,candidate_only:true,complete_source:false};
const board=Array.from({length:125},(_,i)=>i),X=[0,1,20,34,60,90,100,120],O=[4,30,31,32,33,40,62,91],V=board.filter(x=>!X.includes(x)&&!O.includes(x)),I=V.map((_,i)=>i);
const F={name:"force30_4022_counter32_block40_h9",base_x:X,before_o:O,degree:1,variables:V,raw:109};
const PB=[0,1,60,90,120],PO=[4,30,31,33,62,91],PX=[0,1,20,60,90,100,120],P7=[4,30,31,32,33,62,91];
const PF={name:"force30_free_o7",base_x:PB,before_o:PO,degree:2,variables:board.filter(x=>!PB.includes(x)&&!PO.includes(x)),raw:6441};
const scope={candidate_only:true,complete_source:false};
const flat=[0,[0,0,0,0,0]],rows=complete?[24,21].map(q=>[O.concat(q).sort((a,b)=>a-b),...flat]):[];
const unknown=complete?[]:I,covered=109-unknown.length,book={};
if(complete)for(const cell of V)book[cell]=[cell===24?21:24,flat];
const child={x:X,o:O,book,unknown:unknown.map(i=>V[i])};
const top={x:PX,o:P7,book:{},unknown:[]};
if(complete)for(const cell of board.filter(x=>!PX.includes(x)&&!P7.includes(x)))top.book[cell]=cell===34?[40,child]:[34,"OWIN"];
const lease={...scope,frame:F,fixed_reply:null,inputs:INPUT,target_indices:I,import_pool_sha256:"3127e700f5fb426c3348b6039efe446ea00bc6d139ef42eb1b34fa602846438a"};
const C="exploration/recovered_second_frontier001/b30/root_early0/h7_preemptive/candidate/";
const plan=[["prepare",1],["h9",1],["h9",2],["h9",3]];
const files={
 "source.json":source,
 "build.json":{...scope,inputs:INPUT,compiled:{[C+"build/recovered_early124_coverage.so"]:{bytes:1,sha256:"a".repeat(64)},[C+"engine/build/native_finder.so"]:{bytes:1,sha256:"b".repeat(64)}}},
 "driver_report.json":{format:"COMPANION-DISCOVERY-DRIVER-V1",...scope,source,plan,error:null,processes:plan.map(([task,pass],i)=>({task,pass,returncode:0,stop_reason:null,all_children_stopped:true,seconds:1,peak_process_group_rss_kib:1000,wall_cap_seconds:i?210:120,rss_cap_kib:i?245760:393216}))},
 "prepare-1.log":"Synthetic fixture; no native execution.\n",
 "h9-1.log":"Synthetic fixture; no native execution.\n",
 "h9-2.log":"Synthetic fixture; no native execution.\n",
 "h9-3.log":"Synthetic fixture; no native execution.\n",
 "h9/inputs.json":lease,
 "h9/state.json":{identity:lease,import_cursor:90},
 "h9/candidates.json":{format:"COMPANION-PURE-CANDIDATES-V1",...scope,frame:F,fixed_reply:null,supports:rows,target_count:109,target_indices:I,domain_coverage:{raw:109,required:109,covered},candidate_covered_targets:covered,unknown_indices:unknown,inputs:INPUT,saved_selectors_used:false},
 "h9/report.json":{...scope,pass:3,target_count:109,candidate_covered_targets:covered,all_targets_have_candidates:complete,unknown:unknown.length,parent_root_index:4022,unknown_leaf_indices:unknown,journal_replayed:true,raw:109,excluded_actual_x_wins:0,fixed_reply_illegal_indices_excluded:0,retained_originals:rows.length,queries_this_pass:0,positive_queries_this_pass:0,rejected_actual_proposals:0,public_check_unknowns:0,import_slice_seconds:30,public_check_cap_seconds:3,import_cursor:90,import_rows:90,budget_stopped:false,seconds:1,statistics:{probes:rows.length,committed_originals:rows.length,Hall_rows:0,fallback_matchings:0,fresh_native_witnesses:rows.length,fresh_public_witnesses:rows.length}},
 "partial_child.json":{format:"FORCE30-4022-H8-CHILD-CANDIDATES-V1",...scope,root_index:4022,reply_chain:[32,40],h9_frame:F,node:child},
 "finite_candidates.json":{format:"FORCE30-FREE-O7-FINITE-CANDIDATES-V1",...scope,frame:PF,target_indices:[4022],entries:complete?[{index:4022,reply:32,node:top}]:[],unknown_indices:complete?[]:[4022],unknown_X9_cells:unknown.map(i=>V[i]),adoption:"Proposals only. Every flat leaf and actual OWIN edge needs the cold source walker."}
};
const members={};let total=0;
for(const[name,value]of Object.entries(files)){const raw=typeof value==="string"?value:u.encoded(value),bytes=u.bytes(raw);members[name]={...u.rawMeta(bytes),base64:u.b64encode(bytes)};total+=bytes.length;}
return{observed:E,decoded:{all_member_hashes_checked:true,source_completion_accepted:false,header:{members:Object.keys(members).length,member_bytes:total,skipped_files:[]},bundle:{format:"COMPANION-DISCOVERY-BUNDLE-V1",...scope,ordinary_opening_complete:false,output:"exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery004/runs/actions-49073125370-1",source,members,member_bytes:total,skipped_files:[],all_children_stopped:true}}};
}