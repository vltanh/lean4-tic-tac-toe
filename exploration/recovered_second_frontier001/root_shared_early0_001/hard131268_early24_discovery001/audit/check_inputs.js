function auditHardEarly24Runtime(u,g,git,refs){
 "use strict";
 const ok=u.ok, same=u.same, parse=u.parse, bytes=u.bytes;
 function pin(raw){return {...u.rawMeta(bytes(raw)),git_blob:git.gitBlob(bytes(raw))};}
 const p=parse(refs.pins),seeds=parse(refs.seeds),target=parse(refs.targets),hints=parse(refs.masks),ledger=parse(refs.ledger),contract=parse(refs.contract);
 ok(p.format==="COMPANION-DISCOVERY-INPUTS-V1"&&p.candidate_only===true&&p.complete_source===false&&p.ordinary_opening_complete===false&&p.concrete_Lean_instance===false,"candidate input boundary");
 const prefix="exploration/recovered_second_frontier001/root_shared_early0_001/hard131268_early24_discovery001";
 ok(p.prefix===prefix&&p.basis_head==="1115a24c3d3fe0f9fab2d1cd5195402cb5db82d4","scope/basis");
 const baselines={worker:"1f54b370bb148db6c4d72238edf66cda4c5548af",driver:"6cb605974101d3a457734c62c14f20713876a3f9",workflow:"e9615da291f9060d271608266c8bdefdc52fee08"};
 for(const k of ["worker","driver","workflow"]){
  let text=refs["baseline_"+k];ok(pin(text).git_blob===baselines[k],"baseline "+k);
  ok(same(pin(text),ledger[k].baseline),"baseline ledger "+k);
  if(k==="workflow"){
   ok(ledger[k].replacements.length===5,"workflow edits");
   for(const e of ledger[k].replacements){ok(text.split(e.old).length-1===e.count,"workflow occurrence");text=text.split(e.old).join(e.next);}
  }else{
   ok(ledger[k].edits.length===(k==="worker"?23:3),"code edit counts");
   for(const e of ledger[k].edits){ok(text.indexOf(e.old)>=0&&text.indexOf(e.old)===text.lastIndexOf(e.old),"unique code edit");text=text.replace(e.old,e.next);}
  }
  ok(text===refs[k]&&same(pin(text),ledger[k].result),"exact delta "+k);
 }
 const old=parse(refs.baseline_pins),expected={};
 for(const [path,v] of Object.entries(old.files))if(!path.includes("/companion_discovery013/"))expected[path]=v;
 ok(Object.keys(expected).length===23,"shared input count");
 ok(Object.keys(refs.shared_files).length===23,"shared raw count");
 for(const [path,v] of Object.entries(expected))ok(same(pin(refs.shared_files[path]),v),"shared bytes "+path);
 expected[prefix+"/worker.py"]=pin(refs.worker);expected[prefix+"/driver.py"]=pin(refs.driver);
 expected[prefix+"/seeds/proposals.json"]=pin(refs.seeds);
 expected[prefix+"/seeds/targets.json"]=pin(refs.targets);
 expected[prefix+"/seeds/global_mask_hints.json"]=pin(refs.masks);
 ok(Object.keys(p.files).length===28&&same(p.files,expected),"exact28 input closure");
 ok(same(p.bounds,contract.bounds),"contract bounds");
 ok(contract.maximum_members===36&&Object.keys(contract.member_caps).length===36&&contract.maximum_member_bytes_sum===3538944,"export bounds");
 ok(Object.values(contract.member_caps).reduce((a,b)=>a+b,0)===3538944,"all member caps");
 ok(same(p.bounds.frame_deadline_seconds,[170,120,60])&&same(p.bounds.queries_per_pass,[128,64,16])&&same(p.bounds.import_slice_seconds,[20,40,40]),"query bounds");
 ok(p.bounds.native_seconds_per_query===2&&p.bounds.public_check_cap_seconds===3&&p.bounds.native_local_calls===500000&&p.bounds.native_nodes===500000&&p.bounds.native_options===256,"native/public bounds");
 function section(raw,start,end){const a=raw.indexOf(start),b=raw.indexOf(end,a+start.length);ok(a>=0&&b>a,"code section");return raw.slice(a,b);}
 const unchanged={};
 for(const [label,start,end] of [
   ["public_timer","class PublicCheckUnknown","\ndef frame_main"],
   ["nonce_admission","    def admit(name, row, origin, saved=False):","\n    with ExitStack() as stack:"],
   ["input_check","def check_inputs():","\n\ncheck_inputs()"],
   ["loaded_check","def check_loaded():","\n\ncheck_loaded()"]]){
  const a=section(refs.baseline_worker,start,end),b=section(refs.worker,start,end);ok(a===b,label+" unchanged");unchanged[label]=u.rawMeta(bytes(b));
 }
 const a=section(refs.baseline_driver,"def encoded(value):","\ndef main(output):"),b=section(refs.driver,"def encoded(value):","\ndef main(output):");
 ok(a===b,"driver transport/process helpers");unchanged.driver_helpers=u.rawMeta(bytes(b));
 ok(seeds.format==="HARD131268-EARLY24-PROPOSAL-SEEDS-V1"&&target.format==="HARD131268-EARLY24-TARGETS-V1"&&hints.format==="HARD131268-EARLY24-MASK-HINTS-V1","input formats");
 for(const v of [seeds,target,hints])ok(v.candidate_only===true&&v.complete_source===false,"input claim");
 const x6=[0,1,20,60,100,120],o5=[4,31,33,62,91],o6=g.sort([...o5,24]),x7=g.sort([...x6,90]),o7=g.sort([...o6,30]);
 ok(target.H6_index===131268&&same(target.X6,x6)&&same(target.before_O5,o5)&&target.O6===24,"exact H6");
 ok(target.special_X7===90&&target.mandatory_O7===30&&same(target.post_O7_x,x7)&&same(target.post_O7_o,o7)&&same(target.counter_endpoints,[32,34]),"special counter");
 ok(!g.won(x6)&&!g.won(o6)&&!g.won(x7)&&!g.won(o7)&&g.won(g.sort([...o7,32,34])),"counter geometry");
 ok(seeds.frames.length===3&&same(seeds.frames.map(e=>e.name),["h7","virtual_x32","virtual_x34"]),"frame names");
 function pop(n){let s=0;for(;n;n&=n-1)s++;return s;}
 function cmp(a,b){if(Array.isArray(a)){for(let i=0;i<Math.min(a.length,b.length);i++){const n=cmp(a[i],b[i]);if(n)return n;}return a.length-b.length;}return a-b;}
 const results=[];let queries=0,selected=0;
 for(let j=0;j<3;j++){
  const e=seeds.frames[j],endpoint=j===1?32:34,base=j===0?x6:g.sort([...x7,endpoint]),before=j===0?o6:g.sort([...o7,endpoint===32?34:32]);
  const vars=g.B.filter(p=>!base.includes(p)&&!before.includes(p)),raw=j===0?113:109;
  const frame={name:j===0?"hard131268_early24_h7":"hard131268_virtual_x"+endpoint+"_h9",base_x:base,before_o:before,degree:1,variables:vars,raw};
  ok(same(e.frame,frame)&&vars.length===raw,"exact actual frame");
  const chosen=Array.from({length:raw},(_,i)=>i).filter(i=>j!==0||vars[i]!==90);
  ok(same(e.selected_indices,chosen)&&e.required===chosen.length&&e.required===[112,109,109][j],"selected scope");
  ok(e.candidate_only===true&&e.complete_source===false&&e.supports.length===[3,13,40][j],"seed scope");
  if(j===0)ok(same(target.H7_frame,frame)&&same(target.direct_selected_indices,chosen)&&target.special_H7_index===vars.indexOf(90),"target H7 identity");
  else ok(same(target.pure_virtual_frames[j-1],frame),"target virtual identity");
  for(const xp of vars){const x=g.sort([...base,xp]);ok(!g.won(x)&&g.status(x,before).holes.length<=1,"safe actual board");}
  const rows=e.supports.slice().sort((a,b)=>a[2].reduce((s,n)=>s+pop(n),0)-b[2].reduce((s,n)=>s+pop(n),0)||cmp(a,b));
  ok(new Set(rows.map(r=>JSON.stringify(r))).size===rows.length,"unique imports");
  const values=Array(raw).fill(0),retained=[];
  for(const row of rows){
   ok(Array.isArray(row)&&row.length===3&&Number.isInteger(row[1])&&row[1]>=0&&row[1]<3&&Array.isArray(row[2])&&row[2].length===5&&row[2].every(v=>Number.isInteger(v)&&v>=0&&v<1<<25),"flat pure row");
   const prepared=g.prepare(row,base,before);ok(prepared,"occupied/support row");const hits=[];
   for(let i=0;i<raw;i++){queries++;if(g.match(prepared,g.sort([...base,vars[i]])))hits.push(i);}
   ok(hits.length>0,"every proposed seed has an actual witness");
   if(hits.some(i=>!values[i])){retained.push(row);for(const i of hits)if(!values[i])values[i]=retained.length;}
  }
  const missing=chosen.filter(i=>!values[i]),covered=chosen.length-missing.length;
  ok(covered===[9,63,108][j]&&e.candidate_covered===covered&&same(e.unknown_indices,missing)&&same(e.unknown_cells,missing.map(i=>vars[i])),"initial candidate coverage");
  ok(retained.length===[2,11,37][j],"gain-order retained seeds");
  selected+=chosen.length;
  results.push({name:e.name,frame,selected:chosen.length,input_rows:rows.length,normalized_pool_sha256:u.sha(bytes(u.encoded(rows))),expected_retained_after_full_import:retained.length,candidate_covered:covered,unknown:missing.length,selector:values});
 }
 ok(selected===330&&target.all_X7_interfaces===113&&target.all_virtual_X9_interfaces===218,"total target counts");
 ok(hints.mask_count===961&&hints.masks.length===961&&same(hints.masks,[...new Set(hints.masks)].sort((a,b)=>a-b))&&hints.masks.every(v=>Number.isInteger(v)&&v>=0&&v<1<<25),"exact bounded mask pool");
 ok(results.reduce((s,v)=>s+v.unknown,0)===150,"unknown total");
 return {format:"HARD131268-EARLY24-RUNTIME-INPUT-AUDIT-V1",candidate_only:true,complete_source:false,runtime_inputs:28,shared_inputs:23,raw_frame_boards:331,selected_targets:330,initial_candidate_covered:180,initial_unknown:150,fresh_matching_queries:queries,frames:results,unchanged_sections:unchanged,edit_counts:{worker:23,driver:3,workflow:5},member_cap:36,raw_output_upper:3538944,native_public_or_Python_execution_claimed:false,ordinary_opening_complete:false,concrete_Lean_instance:false};
}
