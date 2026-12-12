function makeMain24H9Synthetic(options,u){
 // Synthetic transport/structure fixture only. Zero masks are never a certificate claim.
 const seed=u.parse(options.seedText),spec=u.parse(options.authorityText),prefix=spec.prefix,run=1,attempt=1,head="1".repeat(40),jobId=1;
 const output=prefix+"/runs/actions-"+run+"-"+attempt,files={};
 const enc=x=>{function v(x){if(Array.isArray(x))return"["+x.map(v).join(",")+"]";if(x&&typeof x==="object")return"{"+Object.keys(x).sort().map(k=>JSON.stringify(k)+":"+v(x[k])).join(",")+"}";return JSON.stringify(x);}return v(x)+"\n";};
 const addFile=(name,raw)=>{const b=u.bytes(raw);files[name]={encoding:"base64",content:u.b64encode(b),...u.rawMeta(b)};return u.pin(files[name]);};
 const write=(n,v)=>addFile(n,enc(v));
 const root=[1,91,93],before=[0,24,31,33,62,124],board=Array.from({length:125},(_,i)=>i),sort=x=>[...x].sort((a,b)=>a-b),add=(x,p)=>sort([...x,p]),key=(x,o)=>x.join(",")+"|"+o.join(","),free=(x,o)=>board.filter(p=>!x.includes(p)&&!o.includes(p));
 const lines=[];
 for(let a=-1;a<=1;a++)for(let b=-1;b<=1;b++)for(let c=-1;c<=1;c++){if([a,b,c].find(x=>x)!==1)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++)if([x+4*a,y+4*b,z+4*c].every(v=>v>=0&&v<5))lines.push(Array.from({length:5},(_,i)=>25*(x+i*a)+5*(y+i*b)+z+i*c));}
 const won=x=>lines.some(l=>l.every(p=>x.includes(p)));
 const holes=(x,o)=>sort(new Set(lines.filter(l=>!l.some(p=>o.includes(p))).map(l=>l.filter(p=>!x.includes(p))).filter(t=>t.length===1).map(t=>t[0])));
 const C=(n,k)=>{if(n<k)return 0;let r=1;for(let j=1;j<=k;j++)r=r*(n-j+1)/j;return r;},vars=free(root,before);
 const rank=x=>x.filter(p=>!root.includes(p)).reduce((s,p,j)=>s+C(vars.indexOf(p),j+1),0);
 const posts={},children={},grafts=Object.keys(seed.flat_donors).sort(),needed=new Map();
 let sig="";
 for(const i of seed.target_indices){const n=seed.entries[i].node;
  for(const p of sort(Object.keys(n.book).map(Number))){const[q,c]=n.book[p];sig+=JSON.stringify([i,p,add(n.x,p),add(n.o,q),c])+"\n";}
  for(const p of n.unknown){const x=add(n.x,p),q=holes(x,n.o)[0],o=add(n.o,q),k=key(x,o);
   if(!posts[k])posts[k]={key:k,x8:x,o8:o,bindings:[]};
   posts[k].bindings.push({batch:seed.parent_sources[i].batch,parent:i,arrival:p,reply:q,pre_key:key(x,n.o)});}
 }
 for(const k of Object.keys(posts).sort()){const p=posts[k];p.bindings.sort((a,b)=>a.batch-b.batch||a.parent-b.parent||a.arrival-b.arrival);p.mode=grafts.includes(k)?"flat_graft":"finite";
  if(p.mode==="flat_graft"){sig+=JSON.stringify(["graft",k,seed.flat_donors[k].payload[1]])+"\n";continue;}
  for(const xp of free(p.x8,p.o8)){const x=add(p.x8,xp),ck=key(x,p.o8);children[ck]={key:ck,x9:x,before_o8:p.o8,post_key:k,arrival:xp,bindings:p.bindings.map(a=>[a.parent,a.arrival,xp])};
   const extra=x.filter(z=>!root.includes(z));for(let a=0;a<extra.length;a++)for(let b=a+1;b<extra.length;b++){const sx=x.filter(z=>z!==extra[a]&&z!==extra[b]);needed.set(rank(sx),sx);}}
 }
 const obligations={format:"MAIN24-H9-COMPLEMENT-OBLIGATIONS-V1",candidate_only:true,complete_source:false,expected:seed.expected,posts,children};
 addFile("seed.json",options.seedText);write("obligations.json",obligations);
 const staticPins=Object.fromEntries(Object.entries(spec.files).map(([n,p])=>[n,u.pin(p)]));staticPins[prefix+"/authority.json"]=u.rawMeta(u.bytes(options.authorityText));
 write("preflight.json",{format:"MAIN24-H9-COMPLEMENT-PREFLIGHT-V1",candidate_only:true,complete_source:false,inputs:staticPins,expected:seed.expected,actual_known_payloads_checked:3612,actual_flat_grafts_checked:3,all_51_forced_aliases_checked:true,all_1308_H9_children_quiet:true,native_compiled:true,native_queries:0,runtime_restored:true,nested_exception_restoration:true,terminal_signature_sha256:u.sha(u.bytes(sig)),seconds:1,performance:{}});
 const cert=[0,[0,0,0,0,0]],supports=[],states={},byQ=new Map();
 for(const[i,x]of [...needed].sort((a,b)=>a[0]-b[0])){const q=holes(x,before)[0]??free(x,before)[0];
  if(!byQ.has(q)){byQ.set(q,supports.length+1);supports.push([add(before,q),...cert]);}states[i]=byQ.get(q);}
 const hints={format:"MAIN24-H9-COMPLEMENT-SHADOW-HINTS-V1",candidate_only:true,complete_source:false,base_x:root,before_o6:before,h7:{supports,states,uncovered_shadow_indices:[]},h8:[],all_hints_require_fresh_actual_checks:true};
 write("shadow_hints.json",hints);
 const prepared={...staticPins,...Object.fromEntries(Object.entries(spec.generated).map(([n,p])=>[n,u.pin(p)]))};
 for(const n of ["seed.json","obligations.json","preflight.json"])prepared[output+"/"+n]=u.pin(files[n]);
 write("reconstruction.json",{format:"MAIN24-H9-COMPLEMENT-RECONSTRUCTION-V1",candidate_only:true,complete_source:false,inputs:prepared,
  covered:7075726,retained_originals:36207,remaining_by_flag:{"0":62486,"1":123,"2":2867,"3":59,"4":18984},
  originals:{baseline_records:17283,journal_records:[16005,3051],unique_original_rows:36339,identical_rows_deduplicated:0},native_statistics:{probes:36339},
  selector_hash_only:{bytes:28640980,sha256:"0".repeat(64)},classification_sha256:"0".repeat(64),native_game_queries:0,saved_selectors_used:false,fresh_original_only_reconstruction:true,old_local_games_replayed:false,runtime_restored:true,temporary_selector_intentionally_discarded:true,
  needed_H7_shadows:needed.size,H7_shadow_hits:needed.size,H7_hint_originals:supports.length,H8_hint_occurrences:0,H8_hint_boards_and_certificates:0});
 write("preparation_manifest.json",{format:"MAIN24-H9-COMPLEMENT-PREPARATION-V1",candidate_only:true,complete_source:false,inputs:prepared,files:{"shadow_hints.json":u.pin(files["shadow_hints.json"]),"reconstruction.json":u.pin(files["reconstruction.json"])}});
 const leased={...staticPins};for(const n of ["seed.json","obligations.json","preflight.json","shadow_hints.json","reconstruction.json","preparation_manifest.json"])leased[output+"/"+n]=u.pin(files[n]);
 const lease={format:"MAIN24-H9-COMPLEMENT-LEASE-V1",candidate_only:true,complete_source:false,inputs:leased,seed:u.pin(files["seed.json"]),obligations:u.pin(files["obligations.json"]),hints:u.pin(files["shadow_hints.json"]),expected:seed.expected,profiles:spec.profiles,limits:spec.limits,preserve_every_existing_payload:true,new_H10_expansion:false,all_51_forced_aliases:true,only_actual_flat_admissions:true};
 write("inputs.json",lease);const leaseHash=files["inputs.json"].sha256,entries=u.parse(JSON.stringify(seed.entries)),nodes={};
 for(const k of Object.keys(posts))if(posts[k].mode==="finite"){const p=posts[k],node={x:p.x8,o:p.o8,book:{},unknown:free(p.x8,p.o8)};nodes[k]=node;
  for(const a of p.bindings){const n=entries[a.parent].node;n.book[a.arrival]=[a.reply,node];n.unknown=n.unknown.filter(p=>p!==a.arrival);}}
 const logs={positive:"",attempts:"",results:""},records={positive:[],attempts:[],results:[]},tails={positive:"0".repeat(64),attempts:"0".repeat(64),results:"0".repeat(64)};
 function append(kind,body){const row={format:"MAIN24-H9-COMPLEMENT-"+kind.toUpperCase()+"-V1",candidate_only:true,lease_sha256:leaseHash,sequence:records[kind].length,previous_sha256:tails[kind],...body},raw=enc(row);
  logs[kind]+=raw;records[kind].push(row);tails[kind]=u.sha(u.bytes(raw));return row;}
 for(const k of grafts){const p=posts[k],c=seed.flat_donors[k].payload[1];
  append("positive",{level:8,key:k,reply:null,certificate:c,actual_x:p.x8,actual_o:p.o8,aliases:p.bindings,public_checked:true,origin:{kind:"exact_post_O8_flat_graft",donor:seed.flat_donors[k]}});
  for(const a of p.bindings){const n=entries[a.parent].node;n.book[a.arrival]=[a.reply,c];n.unknown=n.unknown.filter(p=>p!==a.arrival);}}
 for(const k of Object.keys(children).sort()){
  const ch=children[k],a=posts[ch.post_key].bindings[0],parent=seed.entries[a.parent].node,q=free(ch.x9,ch.before_o8)[0],token=states[a.parent];
  const origin={kind:"checked_H7_two_deletion_shadow",shadow_x:parent.x,shadow_o:parent.o,shadow_certificate_sha256:u.sha(u.bytes(JSON.stringify(cert)+"\n")),inserted_X_order:[a.arrival,ch.arrival],virtual_replies:[a.reply,q],final_virtual_o:add(ch.before_o8,q),actual_before_o:ch.before_o8,actual_final_certificate_checked_by_caller:true,shadow_index:a.parent,shadow_token:token};
  append("positive",{level:9,key:k,reply:q,certificate:cert,actual_x:ch.x9,actual_o:add(ch.before_o8,q),aliases:ch.bindings,public_checked:true,origin});
  const n=nodes[ch.post_key];n.book[ch.arrival]=[q,cert];n.unknown=n.unknown.filter(p=>p!==ch.arrival);
 }
 for(const n of Object.keys(logs))addFile(n+".jsonl",logs[n]);
 const candidate={format:"MAIN24-H9-COMPLEMENT-CANDIDATES-V1",candidate_only:true,complete_source:false,complete_candidate:true,base_x:root,before_o6:before,target_indices:seed.target_indices,entries,complete_indices:seed.target_indices};
 write("candidate.json",candidate);
 const ready=Object.keys(posts).sort();
 write("missing.json",{format:"MAIN24-H9-COMPLEMENT-MISSING-V1",candidate_only:true,complete_source:false,poststates:[],remaining_H8_bindings:0,H9_tasks:[],all_partial_nodes_retained:true});
 const remaining=Object.fromEntries(seed.target_indices.map(i=>[i,Object.values(entries[i].node.book).some(z=>!Array.isArray(z[1]))?2:1]));
 write("report.json",{format:"MAIN24-H9-COMPLEMENT-REPORT-V1",candidate_only:true,complete_source:false,inputs:leased,lease_sha256:leaseHash,phase:"shadow",profile:null,seed_fully_checked:true,journal_replay_complete:true,prior_payloads_unchanged:true,original_known_H8_bindings:3612,original_missing_H8_bindings:51,complete_indices:seed.target_indices,remaining_by_complete_root:remaining,complete_poststates:ready,unknown_poststates:[],remaining_H8_bindings:0,remaining_H9_physical_children:0,known_terminal_occurrences:8847,recursive_unknown_occurrences:0,H8_flat_grafts:3,H9_flat_admissions:1308,journal_records:{positive:1311,attempts:0,results:0},queries_by_profile:{},journal_files:Object.fromEntries(Object.keys(logs).map(n=>[n,u.pin(files[n+".jsonl"])])),statistics:{},setup_budget_stopped:false,search_budget_stopped:false,requested_stop:false,error:null,runtime_restored:true,seconds:1,maximum_new_root_remaining:2,new_H10_expansion:false,independent_cold_completed_subset_required:true,whole_main24_complete:false});
 const proof={...leased};for(const n of ["inputs.json","candidate.json","positive.jsonl","attempts.jsonl","results.jsonl","report.json","missing.json"])proof[output+"/"+n]=u.pin(files[n]);
 let terminal="";const stats={callbacks:0,terminals:0,finite_nodes:0};
 function walk(n,x,o){if(Array.isArray(n)){terminal+=JSON.stringify([x,o,n])+"\n";stats.terminals++;return;}stats.finite_nodes++;
  for(const p of sort(Object.keys(n.book).map(Number))){const[q,z]=n.book[p];stats.callbacks++;walk(z,add(x,p),add(o,q));}}
 for(const i of seed.target_indices){const n=entries[i].node;walk(n,n.x,n.o);}
 const digest=u.sha(u.bytes(terminal)),cases=[{index:seed.target_indices[0],reverse:false},{index:seed.target_indices.at(-1),reverse:true},{index:seed.target_indices.find(i=>remaining[i]===2),reverse:false}];
 const fixtures=cases.map(({index,reverse})=>{let n=entries[index].node,x=n.x,o=n.o,depth=0,win=won(o)?0:null;
  while(!Array.isArray(n)){const moves=free(x,o);if(reverse)moves.reverse();const p=moves[0],[q,z]=n.book[p];x=add(x,p);o=add(o,q);n=z;depth++;if(win===null&&won(o))win=depth;}
  return{index,reverse,full_board:true,X_steps:56,actual_outcome:win===null?"DRAW":"OWIN",first_actual_O_win_step:win,continued_pure_checks:55-depth,no_virtual_OWIN_shortcut:true};});
 write("verified.json",{format:"MAIN24-H9-COMPLEMENT-COLD-SUBSET-V1",complete_exact_subset:true,selected_parent_count:33,complete_indices:seed.target_indices,unknown_indices:[],root_count:33,base_x:root,before_o6:before,original_known_payloads_retained:3612,all_51_aliases_checked:true,complete_poststates:ready,unknown_poststates:[],remaining_H8_bindings:0,remaining_H9_physical_children:0,actual_callbacks:stats.callbacks,actual_terminal_occurrences:stats.terminals,finite_nodes:stats.finite_nodes,terminal_signature_sha256:digest,all_known_payloads_actual_replay:stats,all_known_terminal_signature_sha256:digest,all_legal_X_children_checked_for_completed_roots:true,all_partial_nodes_retained:true,fresh_every_known_actual_terminal:true,max_reply_remaining:2,remaining_by_root:remaining,H8_flat_grafts:3,H9_flat_admissions:1308,queries_started:0,journal_candidate_bijection_checked:true,no_virtual_OWIN_shortcut:true,new_H10_expansion:false,pure_continuation_fixtures:fixtures,runtime_restored_after_normal_and_nested_exception:true,proof_inputs:proof,loaded_repository_python:[prefix+"/geometry.py",prefix+"/verify.py"],loaded_repository_python_inputs_bound:true,whole_main24_complete:false,new_opening_claimed:false});
 const value={format:"MAIN24-H9-COMPLEMENT-EXPORT-V1",candidate_only:true,complete_source:false,source_run:String(run),source_attempt:String(attempt),source_head:head,basis_commit:spec.basis_commit,seed_source_run:49006650322,seed_source_head:spec.source_head,output,inputs:staticPins,authority:u.rawMeta(u.bytes(options.authorityText)),candidate_subset_complete:true,cold_checked_indices:seed.target_indices,whole_main24_complete:false,new_H10_expansion:false,files,all_partial_policies_and_full_journals_included:true,temporary_proposal_selector_is_not_an_exported_policy:true};
 const bundle={authenticated_bundle:true,header:{format:"MAIN24-H9-COMPLEMENT-LOG-ENVELOPE-V1",cold_checked_roots:33,gzip:{bytes:1,sha256:"0".repeat(64)},json:{bytes:1,sha256:"0".repeat(64)}},value,original_log:{bytes:1,sha256:"0".repeat(64)}};
 const launch={run,attempt,head,job_id:jobId,workflow:{git_blob:"d85db628c07a9e4c5420f2e95534ada55849b720",bytes:11334,sha256:"ab65dee52188cbd1ee229da6e175fbf03e63d2504deecdf4e28148441e4e0f0e"}};
 return{bundle,options:{...options,launch,job:{id:jobId,run_id:run,run_attempt:attempt,head_sha:head,name:"Exact 33-parent H9 complement",status:"completed",conclusion:"failure"},run:{id:run,run_attempt:attempt,head_sha:head,status:"completed",conclusion:"failure",path:".github/workflows/main24_h9_complement001.yml",event:"push",head_branch:"research/five-cube-recovery-checkpoint"},requireCold:true},synthetic_only:true,contains_unchecked_zero_masks:true,write,addFile,enc,stats,records};
}