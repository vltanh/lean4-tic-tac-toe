function checkWholeMain60Recovery(transport,u,refs,observed){
 "use strict";
 const ok=(v,m)=>{if(!v)throw Error("Main60 receipt recovery: "+m);};
 const eq=(a,b,m)=>ok(u.same(a,b),m);
 const obj=v=>v!==null&&typeof v==="object"&&!Array.isArray(v);
 const int=(v,min,max,m)=>ok(Number.isSafeInteger(v)&&v>=min&&v<=max,m);
 const hash=(v,m)=>ok(typeof v==="string"&&/^[a-f0-9]{64}$/.test(v),m);
 const keys=(v,w,m)=>{ok(obj(v),m+" object");eq(Object.keys(v).sort(),w.slice().sort(),m+" keys");};
 const pin=v=>({bytes:v.bytes,sha256:v.sha256});
 const pinShape=(v,m)=>{keys(v,["bytes","sha256"],m);int(v.bytes,0,64<<20,m+" size");hash(v.sha256,m+" hash");};
 const sortedUnique=(a,m)=>{ok(Array.isArray(a),m);eq(a,[...new Set(a)].sort((x,y)=>typeof x==="number"?x-y:x<y?-1:x>y?1:0),m+" sorted unique");};
 const path=(s,m)=>ok(typeof s==="string"&&s.length>0&&!s.startsWith("/")&&!s.includes("\\")&&!/[\x00-\x1f\x7f]/.test(s)&&s.split("/").every(p=>p&&p!=="."&&p!==".."),m);
 const P="exploration/recovered_second_frontier001/winning_attack/main60_whole_source001";
 const AUTH={bytes:301394,sha256:"39ec3647a5883df16cc44e6d6f7cdeca1444e35c1070c581de61a13b6d83cff5"};
 const PREM={bytes:348730,sha256:"0c00a2e18d7743b57c2da66c238f207ed8ea0086432370cdffc5489e0eb12c9f"};
 const ID={run_id:"49058286663",job_id:"150903582601",head_sha:"226c73e4ff015e01a40e841285d467b1bc7f72e8",run_attempt:"1",workflow_path:".github/workflows/main60_whole_source001.yml"};
 const BASE=[0,1,120],BEFORE=[4,31,33,60,62,91],TOTAL=7160245,NONWIN=7160234,DIRECT=7157109;
 const WINS=[2623,3377,6479,2266403,2376494,2845283,2973187,3380219,5337058,5546245,7160244];
 const FIN={roots:3125,root_child_bindings:346875,terminals:358755,callbacks:358865,finite_nodes:3235,max_remaining:2};
 const STAT=Object.keys(FIN),DATA=["source.json","source.coverage","policies.jsonl","index.json","assembly.json"];
 const AP=P+"/authority.json",PP=P+"/premises.json",CP=P+"/complete.json";
 ok(obj(transport)&&obj(refs)&&obj(observed),"arguments");
 for(const k of Object.keys(ID))eq(String(observed[k]),ID[k],"observed "+k);
 const success=observed.job_status==="completed"&&observed.job_conclusion==="success";
 for(const [name,want]of [["authority",AUTH],["premises",PREM]]){ok(typeof refs[name]==="string","raw "+name);u.checked(u.bytes(refs[name]),want,1<<20);}
 const spec=u.parse(refs.authority),plan=u.parse(refs.premises);
 eq(spec.format,"MAIN60-WHOLE-AUTHORITY-V1","authority format");eq(plan.format,"MAIN60-WHOLE-PREMISES-V1","premises format");
 eq(spec.prefix,P,"authority prefix");eq(plan.prefix,P,"premises prefix");eq(spec.basis,plan.basis,"basis");
 eq(spec.base_x,BASE,"authority X");eq(spec.before_o6,BEFORE,"authority O");
 eq(plan.base_x,BASE,"premises X");eq(plan.before_o6,BEFORE,"premises O");eq(spec.finite_expected,FIN,"finite declaration");
 const phases=["native","local","interface",...plan.finite_providers.map(v=>"finite-"+v.name)];
 eq(phases.length,30,"phase count");eq(plan.finite_providers.length,27,"finite provider count");
 eq(plan.quiet_providers.length,2,"quiet provider count");
 const finiteIndices=plan.finite_providers.flatMap(v=>v.indices).sort((a,b)=>a-b);
 sortedUnique(finiteIndices,"finite indices");eq(finiteIndices.length,3125,"finite roots");
 const providerByIndex=new Map();for(const v of plan.finite_providers)for(const i of v.indices)providerByIndex.set(i,v.name);
 const quietIndices=plan.quiet_providers.flatMap(v=>v.indices).sort((a,b)=>a-b);
 sortedUnique(quietIndices,"quiet indices");eq(quietIndices.length,3934,"quiet additions");
 ok(!quietIndices.some(i=>providerByIndex.has(i)||WINS.includes(i)),"quiet partition");
 function merge(...maps){const out={};for(const map of maps)for(const [name,v]of Object.entries(map)){path(name,"pin path");const p=pin(v);pinShape(p,name);if(name in out)eq(out[name],p,"conflicting pin "+name);out[name]=p;}return out;}
 const bootstrap=merge(plan.bootstrap_inputs);
 eq(Object.keys(bootstrap).length,63,"bootstrap count");
 const staticPlan=Object.fromEntries(Object.entries(plan.proof_inputs).filter(([name])=>!(name in bootstrap)));
 const statics=merge(staticPlan,spec.files,{[AP]:AUTH});
 const prepared=merge(statics,bootstrap);
 eq(Object.keys(statics).length,743,"static closure");eq(Object.keys(prepared).length,806,"prepared closure");
 eq(statics[PP],PREM,"frozen premises closure");
 if("sourceJobSuccess" in transport)eq(transport.sourceJobSuccess,success,"transport observed success");
 if(transport.allFilesHashChecked!==true||!obj(transport.manifest)||!obj(transport.manifest.value)||typeof transport.manifest.rawText!=="string"){
  return {format:"MAIN60-WHOLE-INDEPENDENT-RECEIPT-RECOVERY-V1",status:"PARTIAL_TRANSPORT_ONLY",sourceCompletionAccepted:false,
   source_complete_receipt_checked:false,source_job:ID,observed_source_job_success:success,
   reason:transport.manifest?"One or more manifest-listed files lacks complete authenticated content.":"No complete authenticated manifest was recovered.",
   missing_transport_files:Array.isArray(transport.missingFiles)?transport.missingFiles:[],
   verified_partial_objects:transport.objectSummary||null,independently_replayed_native_or_public_certificates:false,
   static_repository_files_reread_here:false,local_H7_only:true,ordinary_opening_complete:false,concrete_Lean_instance:false,
   authority:AUTH,premises:PREM};
 }
 eq(transport.missingFiles,[],"all manifest-listed files hash-checked");
 ok(obj(transport.manifest)&&obj(transport.manifest.value)&&typeof transport.manifest.rawText==="string","manifest wrapper");
 u.checked(u.bytes(transport.manifest.rawText),transport.manifest.pin,2<<20);
 const manifest=u.parse(transport.manifest.rawText);eq(manifest,transport.manifest.value,"manifest raw/value");
 eq(manifest.format,"MAIN60-WHOLE-DURABLE-RESTORE-V1","manifest format");
 eq(manifest.authority,AUTH,"manifest authority");
 eq(String(manifest.source_run),ID.run_id,"manifest run");eq(String(manifest.source_attempt),ID.run_attempt,"manifest attempt");
 eq(manifest.source_head,ID.head_sha,"manifest head");
 const OUT=P+"/runs/actions-"+ID.run_id+"-"+ID.run_attempt;
 eq(manifest.output,OUT,"output namespace");
 ok(typeof manifest.complete_source==="boolean"&&manifest.local_H7_only===true&&manifest.ordinary_opening_complete===false,"manifest scope");
 ok(obj(transport.filePins)&&obj(transport.captured),"file maps");
 const filePins=transport.filePins,cap=transport.captured;
 eq(Object.keys(filePins).sort(),Object.keys(manifest.files).sort(),"file union");
 for(const [name,p]of Object.entries(filePins)){path(name,"file path");pinShape(p,name);eq(p,manifest.files[name].raw,"manifest file pin "+name);}
 sortedUnique(manifest.missing_bootstrap_paths,"missing bootstrap");
 const missing=Object.keys(bootstrap).filter(name=>!(name in filePins)).sort();
 eq(manifest.missing_bootstrap_paths,missing,"exact absent bootstrap");
 
 for(const [name,p]of Object.entries(bootstrap))if(name in filePins)eq(filePins[name],p,"restored input "+name);
 const phaseOrder=["restore","assemble","native","local",...plan.finite_providers.map(v=>"finite-"+v.name),"interface","aggregate"];
 const outputRootNames=new Set([...DATA,"verified.json","default_contract.json","bootstrap.json","driver_report.json","failure.txt","termination_preflight.json",...phaseOrder.map(n=>n+".log")]);
 const checkNames=new Set(phases.flatMap(n=>["checks/"+n+".json","checks/"+n+".performance.json"]));
 for(const name of Object.keys(filePins)){
  if(name in bootstrap)continue;
  if(name===CP){ok(manifest.complete_source,"partial default descriptor forbidden");continue;}
  ok(name.startsWith(OUT+"/"),"unexpected output namespace");
  const rel=name.slice(OUT.length+1);
  if(!rel.includes("/"))ok(outputRootNames.has(rel),"output root name");
  else ok(checkNames.has(rel),"output subpath");
 }
 for(const [name,raw]of Object.entries(cap)){ok(name in filePins&&typeof raw==="string","capture binding");u.checked(u.bytes(raw),filePins[name],16<<20);}
 const parsed={};
 function get(name,required=true){const full=name.startsWith(P+"/")?name:OUT+"/"+name;if(!(full in filePins)){ok(!required,"missing "+name);return null;}
  ok(typeof cap[full]==="string","uncaptured metadata "+name);
  if(!(full in parsed))parsed[full]=u.parse(cap[full]);return parsed[full];}
 function loaded(a,closure,m){sortedUnique(a,m);ok(a.length>0,m+" empty");for(const name of a){path(name,m);ok(name.endsWith(".py")&&name in closure,m+" unbound "+name);}}
 function falseScope(r,m){ok(r.local_H7_only===true&&r.ordinary_opening_complete===false,m+" scope");}
 function mapExact(raw,want,m){keys(raw,Object.keys(want),m);for(const name of Object.keys(want)){pinShape(raw[name],m+" "+name);eq(raw[name],want[name],m+" "+name);}}
 function digestRows(rows){return u.sha(u.bytes(rows.map(r=>u.encoded(r)).join("")));}
 const frame={base_x:BASE,before_o6:BEFORE,variables:Array.from({length:125},(_,i)=>i).filter(i=>!BASE.includes(i)&&!BEFORE.includes(i)),degree:4,raw_positions:TOTAL,nonwinning_positions:NONWIN,quiet_positions:7154957,single_four_positions:5223,X_win_positions:11,quiet_fork_positions:54};
 const geometry={raw_positions:TOTAL,nonwinning_positions:NONWIN,quiet_positions:7154957,excluded_X_win_indices:WINS,current_four_positions:5223,quiet_fork_positions:54,classification_sha256:plan.baseline["classification.bin"].sha256};
 function stats(s,m,root=false){keys(s,STAT,m);for(const k of STAT)int(s[k],0,400000,m+" "+k);
  if(root){eq(s.roots,1,m+" roots");eq(s.root_child_bindings,111,m+" root bindings");
   const n=s.finite_nodes-1;int(n,0,111,m+" nested");eq(s.callbacks,111+109*n,m+" callbacks");eq(s.terminals,111+108*n,m+" terminals");eq(s.max_remaining,n?2:1,m+" remaining");}
 }
 function sumStats(a){const s={roots:0,root_child_bindings:0,terminals:0,callbacks:0,finite_nodes:0,max_remaining:0};for(const r of a)for(const k of STAT)s[k]=k==="max_remaining"?Math.max(s[k],r[k]):s[k]+r[k];return s;}
 const bootstrapReceipt=get("bootstrap.json",false);
 if(bootstrapReceipt){
  keys(bootstrapReceipt,["format","candidate_only","complete_source","local_H7_only","ordinary_opening_complete","static_inputs","restored_inputs","baseline","forcing","pilot","new_search_queries","certificate_validity_adopted","all_prepared_input_pins_checked","loaded_repository_python"],"bootstrap");
  eq(bootstrapReceipt.format,"MAIN60-WHOLE-BOOTSTRAP-V1","bootstrap format");falseScope(bootstrapReceipt,"bootstrap");
  ok(bootstrapReceipt.candidate_only===true&&bootstrapReceipt.complete_source===false&&bootstrapReceipt.certificate_validity_adopted===false&&bootstrapReceipt.all_prepared_input_pins_checked===true&&bootstrapReceipt.new_search_queries===0,"bootstrap flags");
  mapExact(bootstrapReceipt.static_inputs,statics,"bootstrap static closure");mapExact(bootstrapReceipt.restored_inputs,bootstrap,"bootstrap restored closure");
  loaded(bootstrapReceipt.loaded_repository_python,prepared,"bootstrap loaded");
  const baselineMap=Object.fromEntries(Object.values(plan.baseline).map(v=>[v.path,pin(v)]));
  const pilotMap=Object.fromEntries(plan.pilot_restoration.outputs.map(name=>[name,bootstrap[name]]));
  const forcingMap=Object.fromEntries(Object.entries(bootstrap).filter(([name])=>!(name in baselineMap)&&!(name in pilotMap)));
  eq(Object.keys(forcingMap).length,48,"forcing restoration count");
  keys(bootstrapReceipt.baseline,["transport","files"],"baseline restoration");mapExact(bootstrapReceipt.baseline.files,baselineMap,"baseline restoration files");
  keys(bootstrapReceipt.forcing,["transport","files","bundles","old_source_validity_adopted"],"forcing restoration");
  mapExact(bootstrapReceipt.forcing.files,forcingMap,"forcing restoration files");eq(bootstrapReceipt.forcing.old_source_validity_adopted,false,"forcing validity boundary");
  eq(bootstrapReceipt.forcing.bundles.length,24,"forcing restored bundles");
  bootstrapReceipt.forcing.bundles.forEach((v,i)=>{keys(v,["batch","gzip","json"],"forcing bundle");eq(v.batch,i,"forcing batch order");pinShape(v.gzip,"forcing gzip");pinShape(v.json,"forcing json");});
  eq(u.rawMeta(u.bytes(u.encoded(bootstrapReceipt.forcing.bundles))),{bytes:5174,sha256:"bff44c398e966f5abe75034df421de144ce9f79fd28a6fb1f45c67185ed6e32b"},"exact24 restored forcing transport pins");
  keys(bootstrapReceipt.pilot,["format","files","all_twelve_old_byte_pins_matched","historical_validity_adopted","new_search_queries"],"pilot restoration");
  eq(bootstrapReceipt.pilot.format,"MAIN60-PILOT-PROVENANCE-RESTORED-V1","pilot format");mapExact(bootstrapReceipt.pilot.files,pilotMap,"pilot files");
  ok(bootstrapReceipt.pilot.all_twelve_old_byte_pins_matched===true&&bootstrapReceipt.pilot.historical_validity_adopted===false&&bootstrapReceipt.pilot.new_search_queries===0,"pilot byte restoration");
  for(const [name,id,bytes,sha]of [["baseline",16645149134,50328250,"51758fa34a57c4b3e1a76ff36d1bd4dc55257bacab506f72d3d0000ff8aa3595"],["forcing",16644876436,110453370,"121d5e4489c16a661ee9be98381398b3e78588903aed373d23813189d09aaaf0"]]){
   const t=bootstrapReceipt[name].transport;keys(t,["metadata","zip","signed_hosts","credential_forwarded"],name+" transport");
   eq(t.zip,{bytes,sha256:sha},name+" zip");eq(t.metadata.id,id,name+" artifact");eq(t.metadata.size_in_bytes,bytes,name+" artifact size");eq(t.metadata.digest,"sha256:"+sha,name+" artifact digest");
   ok(t.metadata.expired===false&&t.credential_forwarded===false&&Array.isArray(t.signed_hosts)&&t.signed_hosts.length<=4,name+" transport flags");
   for(const host of t.signed_hosts)ok(typeof host==="string"&&host.length>0&&!/[\x00-\x20\x7f\/\\]/.test(host)&&(host.endsWith(".blob.core.windows.net")||host.endsWith(".actions.githubusercontent.com")),name+" host");
  }
  eq(bootstrapReceipt.baseline.transport.metadata.name,plan.baseline_artifact.name,"baseline artifact name");
  eq(bootstrapReceipt.forcing.transport.metadata.name,"main60-fanout-observer-49039922485-1","forcing artifact name");
  eq(bootstrapReceipt.forcing.transport.metadata.workflow_run.id,49039922485,"forcing artifact run");
  eq(bootstrapReceipt.forcing.transport.metadata.workflow_run.head_sha,"b04dbd8a40d8cd0ee7794fdf3e9a97d891ce2ffa","forcing artifact head");
  eq(bootstrapReceipt.baseline.transport.metadata.workflow_run.id,plan.baseline_artifact.run_id,"baseline source run");
  eq(bootstrapReceipt.baseline.transport.metadata.workflow_run.head_sha,plan.baseline_artifact.source_head,"baseline source head");
 }
 const source=get("source.json",false),index=get("index.json",false),assembly=get("assembly.json",false);
 let axes=[],supportCount=null,entries=new Map(),providerRecords=[],indexChecked=false;
 if(source){
  keys(source,["format","frame","supports"],"direct source");eq(source.format,"MAIN60-WHOLE-DIRECT-V1","direct format");eq(source.frame,frame,"source frame");
  ok(Array.isArray(source.supports)&&source.supports.length>=45498&&source.supports.length<=49432,"support count");
  const seen=new Set(),usedAxes=new Set();for(const row of source.supports){
   ok(Array.isArray(row)&&row.length===3,"support row");const [o,axis,masks]=row;sortedUnique(o,"support O");eq(o.length,7,"support O size");
   ok(BEFORE.every(p=>o.includes(p))&&o.every(p=>Number.isSafeInteger(p)&&p>=0&&p<125&&!BASE.includes(p)),"support O frame");
   int(axis,0,2,"support axis");ok(Array.isArray(masks)&&masks.length===5,"support masks");masks.forEach(m=>int(m,0,(1<<25)-1,"support mask"));
   const k=u.encoded(row);ok(!seen.has(k),"duplicate support");seen.add(k);usedAxes.add(axis);
  }axes=[...usedAxes].sort();supportCount=source.supports.length;
  if(OUT+"/source.coverage" in filePins)eq(filePins[OUT+"/source.coverage"].bytes,4*TOTAL,"selector size");
 }
 if(index){
  keys(index,["format","candidate_only","complete_source","base_x","before_o6","root_count","root_indices","entries","policies","expected","max_reply_remaining"],"index");
  eq(index.format,"MAIN60-WHOLE-INDEX-V1","index format");ok(index.candidate_only===true&&index.complete_source===false,"index candidate boundary");
  eq(index.base_x,BASE,"index X");eq(index.before_o6,BEFORE,"index O");eq(index.root_count,3125,"index roots");eq(index.expected,FIN,"index statistics");eq(index.max_reply_remaining,2,"index max remaining");
  eq(index.root_indices,finiteIndices,"index selected domain");eq(index.entries.length,3125,"index entries");eq(index.policies,filePins[OUT+"/policies.jsonl"],"index policies pin");
  let offset=0;const sums=[];
  index.entries.forEach((row,n)=>{
   keys(row,["index","provider","bytes","sha256","reply","remaining","statistics","offset"],"index entry");
   eq(row.index,finiteIndices[n],"index order");eq(row.provider,providerByIndex.get(row.index),"index provider");eq(row.offset,offset,"index contiguous offset");int(row.bytes,1,1<<20,"index row bytes");hash(row.sha256,"index row hash");
   int(row.reply,0,124,"index reply");int(row.remaining,1,2,"index remaining");
   const s={...row.statistics};hash(s.terminal_sha256,"root terminal digest");delete s.terminal_sha256;stats(s,"root statistics",true);eq(s.max_remaining,row.remaining,"root remaining");
   offset+=row.bytes;entries.set(row.index,row);sums.push(s);
  });
  eq(offset,index.policies.bytes,"index complete policy byte extent");eq(sumStats(sums),FIN,"index total finite statistics");
  providerRecords=plan.finite_providers.map(v=>{const rows=v.indices.map(i=>entries.get(i));return {name:v.name,indices:v.indices,statistics:sumStats(rows.map(r=>{const s={...r.statistics};delete s.terminal_sha256;return s;})),root_signatures_sha256:digestRows(rows.map(r=>[r.index,r.statistics.terminal_sha256]))};});
  indexChecked=true;
 }
 const dataComplete=DATA.every(n=>OUT+"/"+n in filePins);
 const dataPins=dataComplete?merge(prepared,Object.fromEntries(DATA.map(n=>[OUT+"/"+n,filePins[OUT+"/"+n]]))):null;
 if(dataPins)eq(Object.keys(dataPins).length,811,"data closure");
 if(assembly){
  keys(assembly,["format","candidate_only","complete_source","local_H7_only","ordinary_opening_complete","inputs","baseline_direct_positions","quiet_additions","direct_positions","finite_positions","supports","finite_statistics","finite_providers","quiet_providers","quiet_entry_sha256","all_policy_values_preserved","retained_nested_nodes","excluded_direct_pilot_index","outputs","staged","new_search_queries","certificate_validity_adopted","loaded_repository_python"],"assembly");
  eq(assembly.format,"MAIN60-WHOLE-ASSEMBLY-V1","assembly format");falseScope(assembly,"assembly");
  ok(assembly.candidate_only===true&&assembly.complete_source===false&&assembly.certificate_validity_adopted===false&&assembly.all_policy_values_preserved===true&&assembly.new_search_queries===0,"assembly flags");
  mapExact(assembly.inputs,prepared,"assembly inputs");eq(assembly.baseline_direct_positions,7153175,"baseline positions");eq(assembly.quiet_additions,3934,"quiet positions");eq(assembly.direct_positions,DIRECT,"assembly direct");eq(assembly.finite_positions,3125,"assembly finite");eq(assembly.retained_nested_nodes,110,"assembly nested");eq(assembly.excluded_direct_pilot_index,5545830,"excluded overlapping pilot");
  ok(source&&indexChecked&&dataComplete,"assembly complete candidate data");eq(assembly.supports,supportCount,"assembly supports");eq(assembly.finite_statistics,FIN,"assembly finite statistics");
  eq(assembly.finite_providers,providerRecords,"assembly finite transcripts");
  mapExact(assembly.outputs,Object.fromEntries(DATA.filter(n=>n!=="assembly.json").map(n=>[n,filePins[OUT+"/"+n]])),"assembly output closure");
  keys(assembly.staged,plan.finite_providers.map(v=>v.name),"staged providers");for(const v of plan.finite_providers){pinShape(assembly.staged[v.name],"staged pin");eq(assembly.staged[v.name].bytes,v.indices.reduce((n,i)=>n+entries.get(i).bytes,0),"staged byte count");}
  eq(assembly.quiet_providers.length,2,"quiet transcripts");assembly.quiet_providers.forEach((r,i)=>{keys(r,["name","indices","terminal_sha256"],"quiet transcript");eq(r.name,plan.quiet_providers[i].name,"quiet provider");eq(r.indices,plan.quiet_providers[i].indices,"quiet domain");hash(r.terminal_sha256,"quiet digest");});
  hash(assembly.quiet_entry_sha256,"quiet combined digest");loaded(assembly.loaded_repository_python,prepared,"assembly loaded");
 }
 const results={},completedPhases=[];
 for(const name of phases){
  const r=get("checks/"+name+".json",false);if(!r)continue;
  ok(assembly&&dataPins,"phase requires complete candidate inputs");
  keys(r,["format","phase","complete_source","phase_complete","proof_inputs","result","loaded_repository_python","local_H7_only","ordinary_opening_complete"],"phase "+name);
  eq(r.format,"MAIN60-WHOLE-PHASE-COMPLETE-V1","phase format");eq(r.phase,name,"phase name");falseScope(r,"phase");ok(r.phase_complete===true&&r.complete_source===false,"phase boundary");
  mapExact(r.proof_inputs,dataPins,"phase input closure");loaded(r.loaded_repository_python,dataPins,"phase loaded");
  const v=r.result;
  if(name==="native"){
   keys(v,["native","geometry","native_geometry_matches_python"],"native phase");eq(v.geometry,geometry,"native/Python geometry");eq(v.native_geometry_matches_python,true,"native geometry equality");
   eq(v.native,{complete_matching_binding_gate:true,geometry_only:false,raw_positions:TOTAL,nonwinning_positions:NONWIN,quiet_positions:7154957,current_fours:5223,quiet_forks:54,excluded_X_wins:11,direct_positions:DIRECT,late_positions:3125,used_originals:supportCount,fresh_actual_matchings:DIRECT,forced_replies_checked:5223,saved_matching_truth_used:false},"native report");
  }else if(name==="local"){
   keys(v,["fresh_originals","fresh_all_original_local_games","local_signature_sha256","axes"],"local phase");
   eq(v.fresh_originals,supportCount,"fresh local count");eq(v.fresh_all_original_local_games,true,"fresh local flag");eq(v.axes,axes,"local axes");hash(v.local_signature_sha256,"local signature");
  }else if(name.startsWith("finite-")){
   const provider=name.slice(7),declared=providerRecords.find(v=>v.name===provider),selected=plan.finite_providers.find(v=>v.name===provider);
   keys(v,["provider","indices","statistics","roots","root_signatures_sha256","fresh_every_actual_terminal","all_policy_values_preserved","all_runtime_callbacks_checked"],"finite phase");
   eq(v.provider,provider,"finite provider");eq(v.indices,selected.indices,"finite selected roots");eq(v.statistics,declared.statistics,"finite statistics");eq(v.root_signatures_sha256,declared.root_signatures_sha256,"finite root signatures");
   eq(v.roots,selected.indices.map(i=>({index:i,statistics:entries.get(i).statistics})),"finite actual root details");
   ok(v.fresh_every_actual_terminal===true&&v.all_policy_values_preserved===true&&v.all_runtime_callbacks_checked===true,"finite complete flags");
  }else{
   keys(v,["runtime_safe_replies","runtime_X_win_rejections","forced_initial_replies_checked","fork_positions_included","runtime_binding_sha256","sampled_pure_continuations","sample_indices","sample_axes","full_board_plays","full_board_DRAW_tested","no_virtual_OWIN","runtime_restored_after_normal_and_nested_exception","closed_instances_reject_reply_and_step","incomplete_default_rejected","actual_frame_and_owner_guards_checked"],"interface phase");
   eq(v.runtime_safe_replies,NONWIN,"runtime coverage");eq(v.runtime_X_win_rejections,11,"runtime exclusions");eq(v.forced_initial_replies_checked,5223,"runtime forced");eq(v.fork_positions_included,54,"runtime forks");hash(v.runtime_binding_sha256,"runtime binding digest");
   sortedUnique(v.sample_indices,"runtime samples");int(v.sample_indices.length,1,35,"runtime sample count");for(const i of v.sample_indices){int(i,0,TOTAL-1,"runtime sample");ok(!entries.has(i)&&!WINS.includes(i),"sample direct root");}
   eq(v.sampled_pure_continuations,v.sample_indices.length,"sample continuation count");eq(v.sample_axes,axes,"runtime axes");
   const deepest=finiteIndices.slice().sort((a,b)=>entries.get(b).remaining-entries.get(a).remaining||a-b)[0];
   const fixtures=[...new Set([v.sample_indices[0],v.sample_indices.at(-1),finiteIndices[0],deepest])].sort((a,b)=>a-b);
   eq(v.full_board_plays.map(r=>r.index),fixtures,"fixture root selection");
   for(const row of v.full_board_plays){keys(row,["index","steps","continued_checks","continued_after_O_wins","nested_finite_steps","result"],"fixture");eq(row.steps,56,"fixture steps");eq(row.result,"DRAW","fixture terminal");int(row.continued_checks,54,55,"fixture checks");int(row.continued_after_O_wins,0,55,"continued O wins");int(row.nested_finite_steps,0,1,"fixture nested");}
   ok(v.full_board_plays.some(r=>r.nested_finite_steps===1),"nested fixture coverage");
   for(const k of ["full_board_DRAW_tested","no_virtual_OWIN","runtime_restored_after_normal_and_nested_exception","closed_instances_reject_reply_and_step","incomplete_default_rejected","actual_frame_and_owner_guards_checked"])eq(v[k],true,"interface "+k);
  }
  const perf=get("checks/"+name+".performance.json",false);
  if(perf){keys(perf,["seconds","rss_kib"],"phase performance");ok(typeof perf.seconds==="number"&&Number.isFinite(perf.seconds)&&perf.seconds>=0&&perf.seconds<=1800,"phase seconds");int(perf.rss_kib,1,245760,"phase RSS");}
  results[name]=v;completedPhases.push(name);
 }
 const verified=get("verified.json",false),defaultContract=get("default_contract.json",false),descriptor=get(CP,false);
 let aggregateChecked=false,receiptPins=null;
 if(verified){
  ok(dataPins&&phases.every(n=>n in results),"aggregate requires every phase");
  receiptPins=merge(dataPins,Object.fromEntries(phases.map(n=>[OUT+"/checks/"+n+".json",filePins[OUT+"/checks/"+n+".json"]])));
  eq(Object.keys(receiptPins).length,841,"aggregate input closure");
  loaded(verified.loaded_repository_python,receiptPins,"aggregate loaded");
  const expected={format:"MAIN60-WHOLE-COMPLETE-V1",complete_source:true,local_H7_only:true,ordinary_opening_complete:false,concrete_Lean_instance:false,base_x:BASE,before_o6:BEFORE,...geometry,direct_positions:DIRECT,finite_positions:3125,finite_statistics:FIN,finite_provider_transcripts:providerRecords,max_reply_remaining:2,local_originals:supportCount,native:results.native.native,fresh_all_original_local_games:true,fresh_every_direct_matching:true,fresh_every_finite_terminal:true,native_geometry_matches_python:true,all_policy_values_preserved:true,all_runtime_interfaces_checked:true,runtime_interface_callbacks_checked:FIN.callbacks,runtime_terminal_occurrences_checked:FIN.terminals,loaded_repository_python_inputs_bound:true,loaded_repository_python:verified.loaded_repository_python,new_search_queries:0,candidate_or_old_receipt_validity_adopted:false,...results.interface,proof_inputs:receiptPins};
  eq(verified,expected,"exact aggregate receipt");aggregateChecked=true;
 }
 if(descriptor)eq(descriptor,{format:"MAIN60-WHOLE-DEFAULT-V1",root:OUT,authority:AUTH,verified:filePins[OUT+"/verified.json"]},"default descriptor");
 if(defaultContract){
  keys(defaultContract,["format","verified","fresh_default_contract_passed","no_argument_default_passed","descriptor"],"default contract");
  eq(defaultContract.format,"MAIN60-WHOLE-DEFAULT-CONTRACT-V1","default contract format");
  ok(aggregateChecked&&defaultContract.fresh_default_contract_passed===true&&defaultContract.no_argument_default_passed===true,"fresh no-argument default");
  eq(defaultContract.verified,filePins[OUT+"/verified.json"],"default aggregate pin");
  if(descriptor)eq(defaultContract.descriptor,filePins[CP],"default descriptor pin");
  else pinShape(defaultContract.descriptor,"partial unexported descriptor pin");
 }
 const preflight=get("termination_preflight.json",false);
 if(preflight)eq(preflight,{registration:true,wait:true,all_children_reaped:true,source_or_search_executed:false},"termination preflight");
 const driver=get("driver_report.json");
 const driverKeys=["format","local_H7_only","ordinary_opening_complete","phases","new_search_queries","failed","seconds","all_managed_children_stopped_before_export","unreaped_children"];
 if("complete_source" in driver)driverKeys.push("complete_source");
 keys(driver,driverKeys,"driver");eq(driver.format,"MAIN60-WHOLE-DRIVER-V1","driver format");falseScope(driver,"driver");
 ok(driver.new_search_queries===0&&typeof driver.failed==="boolean"&&typeof driver.seconds==="number"&&Number.isFinite(driver.seconds)&&driver.seconds>=0,"driver scalar fields");
 ok(driver.all_managed_children_stopped_before_export===true,"stopped managed children");eq(driver.unreaped_children,[],"no unreaped child");
 const order=phaseOrder;
 ok(Array.isArray(driver.phases)&&driver.phases.length<=33,"driver phase count");eq(driver.phases.map(v=>v.name),order.slice(0,driver.phases.length),"driver phase order");
 for(const r of driver.phases){
  const expectedKeys=["name","argv","limit_seconds"];if("returncode" in r)expectedKeys.push("returncode");if("failed" in r)expectedKeys.push("failed");if("seconds" in r)expectedKeys.push("seconds");if("log" in r)expectedKeys.push("log");
  keys(r,expectedKeys,"driver phase");ok(Array.isArray(r.argv)&&r.argv.every(v=>typeof v==="string"),"driver argv");
  const isGate=!["restore","assemble"].includes(r.name),script=isGate?"gate.py":r.name+".py";
  eq(r.argv.length,isGate?10:8,"argv length");eq(r.argv.slice(1,3),["-B","-u"],"Python flags");
  ok(r.argv[3].endsWith("/"+P+"/"+script),"phase script path");const root=r.argv[3].slice(0,-(P+"/"+script).length);
  ok(root.startsWith("/")&&root.endsWith("/"),"repository absolute root");
  eq(r.argv.slice(4,8),["--authority-sha256",AUTH.sha256,"--output",root+OUT],"phase authority/output");
  if(isGate)eq(r.argv.slice(8),["--phase",r.name],"gate phase");
  const max=r.name==="restore"?900:r.name==="assemble"?900:r.name==="aggregate"?600:1800;
  ok(typeof r.limit_seconds==="number"&&Number.isFinite(r.limit_seconds)&&r.limit_seconds>0&&r.limit_seconds<=max,"phase process limit");
  if("returncode" in r)int(r.returncode,-255,255,"phase returncode");
  if("seconds" in r)ok(typeof r.seconds==="number"&&Number.isFinite(r.seconds)&&r.seconds>=0,"phase elapsed");
  if("failed" in r)eq(r.failed,true,"phase failure flag");
  if("log" in r)eq(r.log,filePins[OUT+"/"+r.name+".log"],"phase log hash");
 }
 const complete=manifest.complete_source===true;
 const unreferenced=transport.unreferencedObjects===undefined?[]:transport.unreferencedObjects;
 if(complete){
  ok(success,"completed manifest requires successful source job");eq(manifest.validation_error,null,"manifest validation");
  eq(missing,[],"complete bootstrap");eq(unreferenced,[],"no unreferenced durable objects");
  ok(bootstrapReceipt&&source&&indexChecked&&assembly&&aggregateChecked&&defaultContract&&descriptor&&preflight,"complete output set");
  for(const name of phases)ok(OUT+"/checks/"+name+".performance.json" in filePins,"complete phase performance");
  ok(driver.failed===false&&driver.complete_source===true,"complete driver");eq(driver.phases.length,33,"all driver phases");
  for(const r of driver.phases){eq(r.returncode,0,"successful driver phase");ok(!("failed" in r),"failed phase in complete driver");ok("log" in r,"phase log required");if(r.name!=="restore")ok("seconds" in r,"phase time required");}
  ok(!(OUT+"/failure.txt" in filePins),"complete source failure diagnostic");
  const expectedFiles=[...Object.keys(bootstrap),...DATA.map(n=>OUT+"/"+n),...checkNames].map(n=>n.startsWith("checks/")?OUT+"/"+n:n);
  expectedFiles.push(...phaseOrder.map(n=>OUT+"/"+n+".log"),...["verified.json","default_contract.json","bootstrap.json","driver_report.json","termination_preflight.json"].map(n=>OUT+"/"+n),CP);
  eq(Object.keys(filePins).sort(),expectedFiles.sort(),"complete exact exported file set");
  eq(expectedFiles.length,167,"complete export count");
 }else{
  ok(!descriptor,"partial descriptor forbidden");ok(manifest.validation_error===null||typeof manifest.validation_error==="string","partial validation diagnostic");
 }
 return {
  format:"MAIN60-WHOLE-INDEPENDENT-RECEIPT-RECOVERY-V1",
  status:complete?"ACCEPT_COMPLETE_PRODUCER_SOURCE":"PARTIAL_DIAGNOSTIC_ONLY",
  sourceCompletionAccepted:complete,source_complete_receipt_checked:aggregateChecked,
  source_job:ID,observed_source_job_success:success,manifest_claims_complete:complete,
  source_validation_origin:complete?"Fresh native matching, public local-game and finite-terminal checks executed by the pinned producer; accepted with all exact successful phase receipts.":"No completed source accepted; present phase receipts and transport files remain diagnostic.",
  independent_checks:{transport_file_hashes:true,exact_frozen_authority_and_premises:true,static_closure:743,prepared_closure:806,phase_closure:dataPins?811:null,aggregate_closure:receiptPins?841:null,complete_phase_receipts:completedPhases,finite_index_and_transcript_statistics:indexChecked,default_no_argument_contract:!!(descriptor&&defaultContract&&aggregateChecked),bootstrap_byte_inputs:Object.keys(bootstrap).length-missing.length},
  independently_replayed_native_or_public_certificates:false,
  static_repository_files_reread_here:false,
  missing_bootstrap_paths:missing,unreferenced_objects:unreferenced,
  direct_positions:complete?DIRECT:null,finite_positions:complete?3125:null,finite_statistics:complete?FIN:null,
  local_H7_only:true,ordinary_opening_complete:false,concrete_Lean_instance:false,
  manifest:pin(transport.manifest.pin),authority:AUTH,premises:PREM,
  receipt:verified?filePins[OUT+"/verified.json"]:null,
  default_descriptor:descriptor?filePins[CP]:null
 };
}
