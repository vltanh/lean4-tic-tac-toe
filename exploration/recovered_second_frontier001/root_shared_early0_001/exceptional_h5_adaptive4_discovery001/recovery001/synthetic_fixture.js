function makeExceptionalAdaptive4Fixture(u,g,refs,mode,bindingRaw){
"use strict";mode=mode||"complete";
const S=u.parse(refs.seeds),T=u.parse(refs.targets),P="exploration/recovered_second_frontier001/root_shared_early0_001/exceptional_h5_adaptive4_discovery001";
const pin=u.rawMeta(u.bytes(refs.pins)),seedPin=u.rawMeta(u.bytes(refs.seeds)),targetPin=u.rawMeta(u.bytes(refs.targets)),schedulePin=u.rawMeta(u.bytes(refs.schedule));
const binding=bindingRaw?u.parse(bindingRaw):{format:"EXCEPTIONAL-H5-ADAPTIVE4-DISCOVERY-SOURCE-V1",run_id:9944011,job_id:994401101,head_sha:"3".repeat(40),run_attempt:1,workflow_path:".github/workflows/exceptional_h5_adaptive4_discovery001.yml",output:P+"/runs/actions-9944011-1",inputs:pin,original_outputs_read:false};
bindingRaw=bindingRaw||u.encoded(binding);
const scope={candidate_only:true,complete_source:false},source={run_id:binding.run_id,run_attempt:binding.run_attempt,head_sha:binding.head_sha,workflow_path:binding.workflow_path,inputs:pin,...scope},names=["exceptional30","exceptional91"],roles=["H7_ADAPTIVE_PURE","H7_ADAPTIVE_PURE"],caps=[1027,1035],values=T.family_values;
const plan=[["prepare",1],...[1,2].flatMap(pass=>names.map(n=>[n,pass])),["finalize",1]],wall={prepare:120,finalize:60,exceptional30:210,exceptional91:210},fake={bytes:1,sha256:"a".repeat(64)};
const data={"source.json":source,"build.json":{...scope,inputs:pin,compiled:{"synthetic/libcoverage.so":fake,"synthetic/libfinder.so":fake}},"driver_report.json":{format:"COMPANION-DISCOVERY-DRIVER-V1",...scope,source,processes:plan.map(([task,pass])=>({task,pass,returncode:0,stop_reason:null,all_children_stopped:true,seconds:1,peak_process_group_rss_kib:1000,wall_cap_seconds:wall[task],rss_cap_kib:task==="prepare"?393216:245760})),error:null,plan}};
const logs=Object.fromEntries(plan.map(([t,p])=>[t+"-"+p+".log",""])),current={},stats={};
const pop=v=>{let n=0;for(;v;v&=v-1)n++;return n;};
function cmp(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const z=cmp(a[i],b[i]);if(z)return z;}return a.length-b.length;}return a-b;}
for(let fi=0;fi<2;fi++){
 const t=T.frames[fi],f=t.frame,name=names[fi],role=roles[fi],selected=t.selected_colex_cells.map(x=>x[0]),selectedSet=new Set(selected),e=S.frames[fi],rows=[],tokens=Array(f.raw).fill(0),origins=[],witnesses=[],boards=[],pairs=[];
 if(f.degree===1){for(const p of f.variables){pairs.push([p]);boards.push(g.sort([...f.base_x,p]));}}else{u.ok(f.degree===2,"Synthetic frame degree");for(let j=1;j<f.variables.length;j++)for(let i=0;i<j;i++){pairs.push([f.variables[i],f.variables[j]]);boards.push(g.sort([...f.base_x,f.variables[i],f.variables[j]]));}}
 const imports=[...new Map(e.supports.map(row=>[u.encoded(row),row])).values()].sort((a,b)=>a[2].reduce((n,h)=>n+pop(h),0)-b[2].reduce((n,h)=>n+pop(h),0)||cmp(a,b));
 if(mode==="seeded"){
  for(let ri=0;ri<imports.length;ri++){const row=imports[ri],p=g.prepare(row,f.base_x,f.before_o),gains=[];for(let i=0;i<f.raw;i++)if(!tokens[i]&&!g.won(boards[i])&&g.match(p,boards[i]))gains.push(i);if(!gains.length)continue;rows.push(row);origins.push({kind:"current_frame_proposal",index:ri});witnesses.push(gains[0]);for(const i of gains)tokens[i]=rows.length;}
 }else if(mode==="complete"){
  // Empty masks here are deliberately synthetic metadata, never local-game evidence.
  const map=new Map();for(const i of selected){const x=boards[i],s=g.status(x,f.before_o);u.ok(!g.won(x)&&s.holes.length<=1,"Synthetic selected geometry");const q=s.holes.length?s.holes[0]:g.B.find(p=>!x.includes(p)&&!f.before_o.includes(p));const row=[g.sort([...f.before_o,q]),0,[0,0,0,0,0]],key=u.encoded(row);if(!map.has(key)){rows.push(row);map.set(key,rows.length);origins.push({kind:"native_search",index:i,reply:q});witnesses.push(i);}tokens[i]=map.get(key);}
 }else u.ok(mode==="empty","Fixture mode");
 const missing=selected.filter(i=>!tokens[i]),bits=new Uint8Array(Math.ceil(f.raw/8));for(const i of missing)bits[i>>3]|=1<<(i&7);const bp=u.rawMeta(bits),coverage=selected.length-missing.length;
 const identity={...scope,frame:f,fixed_reply:null,inputs:pin,target_selection:t.selection,target_count:selected.length,seed_file:seedPin,frame_role:role,family_values:values,target_file:targetPin,schedule_file:schedulePin,scope_name:name,import_pool_sha256:u.sha(u.bytes(u.encoded(imports)))};
 data[name+"/inputs.json"]=identity;data[name+"/state.json"]={identity,import_cursor:imports.length};
 data[name+"/candidates.json"]={format:"COMPANION-PURE-COMPACT-CANDIDATES-V1",...scope,frame:f,fixed_reply:null,supports:rows,target_count:selected.length,target_selection:t.selection,seed_file:seedPin,frame_role:role,family_values:values,scope_name:name,target_file:targetPin,schedule_file:schedulePin,domain_coverage:{raw:f.raw,required:f.raw-t.raw_X_wins,covered:tokens.filter(Boolean).length},candidate_covered_targets:coverage,unknown_bitset:{encoding:"LSB0-COLEX-UNKNOWN-BITSET-V1",universe:f.raw,...bp,set_bits:missing.length,base64:u.b64encode(bits)},inputs:pin,saved_selectors_used:false,proposal_selector:tokens,finite_books_materialized:false};
 const fh=u.sha(u.bytes(u.encoded(f))),familyAt=i=>fi===0?[30]:pairs[i].filter(v=>[32,34,90].includes(v)),attempts=mode==="complete"?origins.map(v=>({candidate_only:true,frame_sha256:fh,index:v.index,x:boards[v.index],family_values:familyAt(v.index),reply:v.reply,result:"POSITIVE",pass:2,growth:8,axes:[0,1,2],statistics:{}})):[];
 const queried=g.sort([...new Set(attempts.flatMap(a=>a.family_values))]);
 data[name+"/report.json"]={...scope,pass:2,frame:name,target_count:selected.length,candidate_covered_targets:coverage,all_targets_have_candidates:missing.length===0,unknown:missing.length,unknown_sample:missing.slice(0,32),unknown_bitset:bp,target_selection_sha256:u.sha(u.bytes(u.encoded(t.selection))),journal_replayed:true,raw:f.raw,excluded_actual_x_wins:t.raw_X_wins,retained_originals:rows.length,queries_this_pass:attempts.length,positive_queries_this_pass:attempts.length,rejected_actual_proposals:0,public_check_unknowns:0,import_slice_seconds:45,frame_deadline_seconds:170,public_check_cap_seconds:3,global_local_mask_count:1934,query_cap_per_frame_pass:512,attempt_history_cap:1024,queried_family_values_this_pass:queried,queried_family_values_total:queried,import_cursor:imports.length,import_rows:imports.length,import_complete:true,support_cap:caps[fi],budget_stopped:false,seconds:1,statistics:{},finite_books_materialized:false};
 logs[name+"/positive.jsonl"]=rows.map((row,ri)=>u.encoded({candidate_only:true,public_checked:true,frame_sha256:fh,row,witness:witnesses[ri],witness_x:boards[witnesses[ri]],candidate_gain:tokens.filter(v=>v===ri+1).length,origin:origins[ri]})).join("");
 logs[name+"/attempts.jsonl"]=attempts.map(u.encoded).join("");logs[name+"/public_check_unknown.jsonl"]="";
 current[name]={f,rows,tokens,pairs,missing,coverage};
 stats[name]={retained:rows.length,selected:selected.length,covered:coverage,unknown:missing.length,raw_covered:tokens.filter(Boolean).length};
}
const books=[],complete=[],sharedUnknown={},absent=[];let covered=0,unknown=0;
for(const definition of T.books){
 const {f,rows,tokens}=current[definition.frame],x6=definition.x6,book={},missing=[];
 const moves=g.B.filter(p=>!x6.includes(p)&&!f.before_o.includes(p));u.ok(moves.length===113,"Literal113 callback fixture");
 for(const move of moves){
  const positions=g.sort([...x6,move].filter(p=>!f.base_x.includes(p)).map(p=>f.variables.indexOf(p)));
  u.ok(positions.length===f.degree&&positions.every(i=>i>=0),"Actual fixture child");
  const index=f.degree===1?positions[0]:positions[0]+positions[1]*(positions[1]-1)/2,token=tokens[index];
  if(token){const row=rows[token-1];book[String(move)]=[row[0].find(q=>!f.before_o.includes(q)),row.slice(1)];covered++;}else{missing.push(move);unknown++;}
 }
 const all=missing.length===0;if(all)complete.push(definition.id);
 books.push({id:definition.id,family_value:definition.family_value,H5:definition.H5,O5:definition.O5,X6:definition.X6,before_O6:definition.before_O6,O6:20,x:g.sort(x6),o:f.before_o,frame:definition.frame,book,unknown:missing,selected_target_count:113,candidate_covered:Object.keys(book).length,all113_selected_leaves_have_candidates:all,ordinary_strategy_claimed:false});
}
for(const name of names)sharedUnknown[name]=current[name].missing.length;
u.ok(covered+unknown===452,"Literal452 callbacks");
data["route_candidates.json"]={format:"EXCEPTIONAL-H5-ADAPTIVE4-ROUTE-CANDIDATES-V1",...scope,family_values:values,literal_books:4,book_bindings:452,shared_target_count:449,callback_candidate_covered:covered,callback_unknown:unknown,shared_candidate_covered:449-Object.values(sharedUnknown).reduce((a,b)=>a+b,0),shared_unknown:sharedUnknown,absent_frames:absent,complete_book_ids:complete,books,ordinary_finite_book_materialized:false,ordinary_strategy_claimed:false,rank_semantics:"actual_free_cells",start_free_cells:113,inputs:pin,saved_selectors_used:false,current_seeds:seedPin,current_targets:targetPin,current_schedule:schedulePin,ordinary_opening_complete:false,prior_forced_child_count:113,prior_forced_children_separate:true,deeper6327_alternative_separate:true,complete_local_H6_controller:false,concrete_Lean_instance:false};
return{synthetic_only:true,production_execution:false,local_validity_claimed:false,mode,bindingRaw,binding,source,data,logs,skipped_files:[],stats,observed:{run_id:binding.run_id,job_id:binding.job_id,head_sha:binding.head_sha,run_attempt:binding.run_attempt,workflow_path:binding.workflow_path,status:"completed",conclusion:"success"}};
}