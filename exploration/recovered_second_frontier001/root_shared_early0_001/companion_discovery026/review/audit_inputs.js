function auditPrimary026(u, refs) {
 const ok=u.ok, same=(a,b,m)=>ok(u.same(a,b),m), J=raw=>u.parse(raw), meta=raw=>u.rawMeta(u.bytes(raw));
 const a=J(refs.authority), t=J(refs.targets), hist=J(refs.history), hints=J(refs.hints), oldHints=J(refs.oldHints),
       old=J(refs.oldTargets), oldAuthority=J(refs.oldAuthority), domain=J(refs.domain), accepted=J(refs.accepted008),
       prior=J(refs.priorAudit), priority=J(refs.priority), ledger=J(refs.ledger), freeze=J(refs.freeze);
 const P="exploration/recovered_second_frontier001/root_shared_early0_001/companion_discovery026";
 const P0=P.replace("026","025"), WF=".github/workflows/companion_discovery026.yml";
 ok(a.format==="COMPANION-DISCOVERY-INPUTS-V1"&&a.basis_head==="3ddedec87984d9a21fec2f88301951d7202ffb3a","authority basis");
 for(const x of [a,t,hist,hints,prior,priority,ledger,freeze])ok(x.candidate_only===true&&x.complete_source===false,"candidate scope");
 ok(a.discovery_only===true&&a.prior_coverage_imported===false&&a.historical_schedule_only===true&&
   a.finite_books_materialized===false&&a.saved_selectors_used===false,"authority scope flags");
 ok(a.query_scope==="regular_endpoint_only"&&a.search_scope==="literal_residual_only","authority query scope");
 const runtime={...refs.dependencies,[P+"/worker.py"]:refs.worker,[P+"/driver.py"]:refs.driver,
   [P+"/seeds/targets.json"]:refs.targets,[P+"/seeds/query_schedule.json"]:refs.history,
   [P+"/seeds/mask_hints.json"]:refs.hints,[P+"/seeds/reply_hints.json"]:refs.replyHints};
 same(Object.keys(runtime).sort(),Object.keys(a.files).sort(),"runtime input closure");
 ok(Object.keys(a.files).length===29&&Object.keys(refs.dependencies).length===23,"29 inputs and23 inherited");
 for(const [path,raw]of Object.entries(runtime)){ok(!path.startsWith("/")&&!path.split("/").includes(".."),"relative input");u.checked(u.bytes(raw),a.files[path]);}
 const inherited=Object.fromEntries(Object.entries(oldAuthority.files).filter(([p])=>!p.startsWith(P0+"/")));
 same(Object.keys(inherited).sort(),Object.keys(refs.dependencies).sort(),"unchanged dependency names");
 for(const [p,pin]of Object.entries(inherited)){same(pin,a.files[p],"unchanged dependency pin");u.checked(u.bytes(refs.dependencies[p]),pin);}
 same(u.pin(oldAuthority.files[P0+"/worker.py"]),meta(refs.oldWorker),"old worker exact");
 same(u.pin(oldAuthority.files[P0+"/driver.py"]),meta(refs.oldDriver),"old driver exact");
 same(u.pin(oldAuthority.files[P0+"/seeds/targets.json"]),meta(refs.oldTargets),"old targets exact");
 same(u.pin(oldAuthority.files[P0+"/seeds/mask_hints.json"]),meta(refs.oldHints),"old hints exact");
 same(u.pin(oldAuthority.files[P0+"/seeds/reply_hints.json"]),meta(refs.replyHints),"reply ranking unchanged");
 ok(freeze.format==="PRIMARY026-PRODUCTION-FROZEN-BEFORE-MATCHED-TESTS-V1"&&freeze.files.length===8&&freeze.workflow_launched===false,"pretest production freeze");
 const newFiles={...runtime,[P+"/pins.json"]:refs.authority,[WF]:refs.workflow};
 const frozenPaths=[P+"/worker.py",P+"/driver.py",P+"/pins.json",P+"/seeds/targets.json",P+"/seeds/query_schedule.json",P+"/seeds/mask_hints.json",P+"/seeds/reply_hints.json",WF].sort();
 same(freeze.files.map(p=>p.path).sort(),frozenPaths,"freeze complete production");
 for(const p of freeze.files)u.checked(u.bytes(newFiles[p.path]),p);
 ok(ledger.format==="PRIMARY026-EXACT-PRODUCER-PORT-V1"&&ledger.groups===46&&ledger.replacements===63,"exact port bounds");
 const port={"worker.py":refs.oldWorker,"driver.py":refs.oldDriver,"workflow.yml":refs.oldWorkflow};
 const counts={};let replacements=0;
 for(const edit of ledger.edits){
  ok(Object.hasOwn(port,edit.file)&&typeof edit.before==="string"&&edit.before&&typeof edit.after==="string","edit shape");
  const n=port[edit.file].split(edit.before).length-1;ok(n===edit.count,"exact edit multiplicity");
  port[edit.file]=port[edit.file].split(edit.before).join(edit.after);
  counts[edit.file]=(counts[edit.file]||0)+1;replacements+=n;
 }
 ok(ledger.edits.length===46&&replacements===63,"edit totals");
 same(port,{"worker.py":refs.worker,"driver.py":refs.driver,"workflow.yml":refs.workflow},"exact port replay");
 function segment(raw,start,end){const a=raw.indexOf(start),b=raw.indexOf(end,a+start.length);ok(a>=0&&b>a,"segment anchors");return raw.slice(a,b);}
 const unchanged=[
  ["public_timer",segment(refs.worker,"class PublicCheckUnknown","def main(a):"),segment(refs.oldWorker,"class PublicCheckUnknown","def main(a):")],
  ["admission",segment(refs.worker,"    def admit(name, row, origin, saved=False):","    with ExitStack() as stack:"),segment(refs.oldWorker,"    def admit(name, row, origin, saved=False):","    with ExitStack() as stack:")],
  ["native_public_commit",segment(refs.worker,"                    axes = sorted(AXES[name][q]","        except r.BudgetStop:"),segment(refs.oldWorker,"                    axes = sorted(AXES[name][q]","        except r.BudgetStop:")],
  ["cleanup",segment(refs.worker,"        except r.BudgetStop:","    print(json.dumps({\"phase\": \"pass_done\""),segment(refs.oldWorker,"        except r.BudgetStop:","    print(json.dumps({\"phase\": \"pass_done\"")]
 ];
 for(const [name,x,y]of unchanged)ok(x===y,"unchanged "+name);
 ok(refs.driver.replace("companion_discovery026.yml","companion_discovery025.yml")===refs.oldDriver,"driver sole identity port");
 const pushes=segment(refs.workflow,"    paths:\n","\npermissions:").split("\n").filter(x=>x.trim().startsWith("- ")).map(x=>x.trim().slice(2));
 same(pushes,[WF,P+"/worker.py",P+"/driver.py",P+"/pins.json"],"push path filter");
 ok(refs.workflow.includes("      - research/five-cube-recovery-checkpoint\n")&&refs.workflow.includes("permissions:\n  contents: read\n")&&
    refs.workflow.includes("  cancel-in-progress: false\n"),"workflow permissions and concurrency");
 ok(!pushes.some(p=>p.includes("runs/")||p.includes("*")),"no output push trigger");
 ok(a.scope_boundary.accepted_primary_positions===60225&&a.scope_boundary.primary_positions===60395&&
    a.scope_boundary.accepted_source008_positions===34&&a.scope_boundary.accepted_sources_revalidated_here===false&&
    a.scope_boundary.current_run_validity_inherited===false&&a.scope_boundary.regular_search_exhaustion_is_not_game_completion===true&&
    a.scope_boundary.hard_targets_preserved_in_output===true&&a.scope_boundary.zero_endpoint_debt_is_not_pending_obligation===true&&
    a.scope_boundary.new_ordinary_source_acceptance_requires_separate_full_gate===true,"scope boundary");
 ok(t.format==="PRIMARY026-UNION-RESIDUAL-TARGETS-V1"&&t.target_count===170&&t.regular_query_count===70&&
    t.accepted_primary_positions===60225&&t.prior_target_count===60395&&t.prior_candidate_covered===60225&&
    t.previous_accepted_primary_positions===60191&&t.accepted_source008_position_count===34&&t.current025_additional_covered===34,"target counts");
 ok(t.accepted_positions_are_external_premises===true&&t.accepted_sources_revalidated_here===false&&
    t.coverage_validity_inherited===false&&t.current_Coverage_prior_imports===0&&t.unaccepted_prior_candidate_positions===0&&
    t.residual_only===true&&t.full_revised_primary_domain===false&&t.ordinary_opening_complete===false&&
    t.concrete_Lean_instance===false&&t.finite_books_materialized===false,"target limited premises");
 ok(t.query_scope==="regular_endpoint_only"&&t.endpoint_only===true&&t.hard_query_cap_per_pass===0&&t.hard_pair_count===100&&
    t.hard_adaptive_search_separate===true&&t.hard_prefix_rule==="empty_hard_queries_disabled","query selection");
 same(t.hard_pair,[20,100],"hard pair");same(t.hard_prefix,[],"hard prefix");same(t.hard_growth_min_by_pass,[0,0],"hard growth");
 ok(accepted.status==="ACCEPTED_COMPLETED_ORDINARY_H7_SOURCE"&&accepted.sourceCompletionAccepted===true&&
    accepted.source_job_success===true&&accepted.selected_H7_roots===34&&accepted.complete_ordinary_H7===true&&
    accepted.ordinary_opening_complete===false&&accepted.whole_H7_frame_complete===false,"accepted008 external premise");
 same(u.pin(t.accepted_source008),meta(refs.accepted008),"accepted008 pointer");
 same(u.pin(t.accepted_source008_domain),meta(refs.domain),"accepted008 domain pointer");
 same(u.pin(accepted.default_inputs["exploration/recovered_second_frontier001/root_shared_early0_001/primary32_counter_h7_source008/selected_domain.json"]),meta(refs.domain),"accepted008 domain bound to default closure");
 same(t.frame,domain.child_frame,"frame bridge");same(t.frame,hist.frame,"schedule frame");same(t.frame,hints.frame,"hint frame");
 same(t.frame,old.frame,"old frame");ok(domain.counter_O7===32&&domain.forced_X8===34&&domain.selected_positions===34,"counter32 forced34 interface");
 const frame=t.frame,N=234136,B=29267;
 ok(frame.raw===N&&frame.degree===3&&frame.variables.length===113,"frame size");
 same(frame.base_x,[0,1,34,60,120],"frame base");same(frame.before_o,[4,30,31,32,33,62,91],"frame O");
 same(frame.variables,Array.from({length:125},(_,i)=>i).filter(p=>!frame.base_x.includes(p)&&!frame.before_o.includes(p)),"literal variable geometry");
 function bits(v,count,universe=N){
  const size=Math.ceil(universe/8);ok(v.encoding==="LSB0-COLEX-BITSET-V1"&&v.universe===universe&&v.bytes===size,"mask shape");
  const b=u.b64decode(v.base64);ok(b.length===size&&u.sha(b)===v.sha256&&u.b64encode(b)===v.base64,"mask byte hash");
  ok((b.at(-1)>>(universe%8||8))===0,"mask padding");const xs=[];for(let i=0;i<universe;i++)if(b[i>>3]&(1<<(i&7)))xs.push(i);
  ok(xs.length===count&&(v.set_bits===undefined||v.set_bits===count),"mask exact count");return{b,xs};
 }
 const curr=bits(t.target_mask,170),before=bits(old.target_mask,204),removed=bits(domain.H8_mask,34),hs=bits(domain.H7_mask,34,246905);
 const beforeSet=new Set(before.xs),removedSet=new Set(removed.xs);
 ok(removed.xs.every(i=>beforeSet.has(i)),"accepted008 old subset");
 same(curr.xs,before.xs.filter(i=>!removedSet.has(i)),"exact residual difference");
 same({...t.target_mask,set_bits:170},hist.selected_residual,"schedule residual exact");
 same({...t.target_mask,set_bits:170},prior.unknown_bitset,"audit residual exact");
 ok(prior.regular_unknown===70&&prior.hard_unknown===100&&prior.accepted_total===60191&&prior.new_unaccepted_candidates===34,"prior audit scope");
 const wanted=new Set([...before.xs]),boards=new Map();
 const choose2=i=>i*(i-1)/2, choose3=i=>i*(i-1)*(i-2)/6;
 for(let c=2;c<113;c++)for(let b=1;b<c;b++)for(let a=0;a<b;a++){
  const i=a+choose2(b)+choose3(c);
  if(wanted.has(i))boards.set(i,[...frame.base_x,frame.variables[a],frame.variables[b],frame.variables[c]].sort((x,y)=>x-y));
 }
 ok(boards.size===204,"independent colex enumeration");
 const h7Ranks=new Map(domain.frame.variables.map((p,i)=>[p,i]));
 function h7index(x){const r=x.filter(p=>p!==34&&!domain.frame.base_x.includes(p)).map(p=>h7Ranks.get(p)).sort((a,b)=>a-b);ok(r.length===3&&r.every(Number.isSafeInteger),"H7 ranks");return r[0]+choose2(r[1])+choose3(r[2]);}
 same(removed.xs.map(i=>h7index(boards.get(i))).sort((a,b)=>a-b),hs.xs,"H7 H8 accepted bijection");
 ok(new Set(curr.xs.map(i=>h7index(boards.get(i)))).size===170,"remaining H7 H8 bijection");
 const hard=curr.xs.filter(i=>boards.get(i).includes(20)&&boards.get(i).includes(100)),hardSet=new Set(hard),regular=curr.xs.filter(i=>!hardSet.has(i));
 ok(hard.length===100&&regular.length===70,"70/100 partition");same(hard,t.hard_query_excluded_indices,"hard indices exact");
 function subsetPin(xs){const b=new Uint8Array(B);xs.forEach(i=>b[i>>3]|=1<<(i&7));return{encoding:"LSB0-COLEX-BITSET-V1",universe:N,...u.rawMeta(b),set_bits:xs.length};}
 same(subsetPin(hard),t.hard_query_excluded_mask,"hard mask");same(subsetPin(regular),t.regular_query_mask,"regular mask");
 same([...t.scan_order].sort((a,b)=>a-b),curr.xs,"scan exact permutation");
 ok(new Set(t.scan_order).size===170&&t.scan_order.length===170,"scan no duplicate");
 same(t.scan_order,priority.scan_order,"frozen priority");same(t.scan_order.slice(0,4),[113720,117750,13514,50386],"priority leading roots");
 same(t.scan_order.slice(70).sort((a,b)=>a-b),hard,"hard last");
 ok(u.sha(u.bytes(u.encoded(t.scan_order)))===t.scan_order_sha256&&t.scan_order_sha256===priority.scan_order_sha256,"priority hash");
 same(t.selection,{mode:"only_pinned_bitset",encoding:t.target_mask.encoding,universe:N,bytes:B,sha256:t.target_mask.sha256},"output selection");
 same(a.frames,[{frame,held_out_hard_targets:100,regular_query_count:70,selection:t.selection,target_count:170}],"authority frame");
 const lines=[];
 for(const dx of [-1,0,1])for(const dy of [-1,0,1])for(const dz of [-1,0,1]){
  const ds=[dx,dy,dz];if(ds.find(v=>v!==0)!==1)continue;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)for(let z=0;z<5;z++){
   const ps=[x,y,z];if(ps.some((p,k)=>p+4*ds[k]<0||p+4*ds[k]>=5))continue;
   lines.push(Array.from({length:5},(_,k)=>(x+k*dx)*25+(y+k*dy)*5+z+k*dz));
  }
 }
 ok(lines.length===109&&new Set(lines.map(l=>l.slice().sort((a,b)=>a-b).join(","))).size===109,"ordinary109lines");
 const live={},beforeO=new Set(frame.before_o),xy=p=>(Math.floor(p/5)%5)*25+Math.floor(p/25)*5+p%5,byCells=new Map([...boards].map(([i,x])=>[x.join(","),i])),currSet=new Set(curr.xs);
 for(const i of curr.xs){const x=boards.get(i);ok(currSet.has(byCells.get(x.map(xy).sort((a,b)=>a-b).join(","))),"remaining XY closure");}
 const ranks=J(refs.replyHints);ok(ranks.scopes.length===2,"reply scope count");
 const ranking=ranks.scopes[0].ranking,allowed=new Set(ranking.map(r=>r.reply));
 ok(ranking.length===78&&allowed.size===78&&allowed.has(20)&&allowed.has(100),"unchanged endpoint ranking");
 for(const i of regular){
  const x=new Set(boards.get(i)), endpoints=[20,100].filter(q=>!x.has(q)&&!beforeO.has(q)&&allowed.has(q));
  ok(endpoints.length===1,"one legal endpoint per regular");
  let max=0;const holes=new Set();
  for(const l of lines){if(l.some(p=>beforeO.has(p)))continue;const n=l.filter(p=>x.has(p)).length;max=Math.max(max,n);if(n===4)holes.add(l.find(p=>!x.has(p)));}
  ok(max<5&&(!holes.size||(holes.size===1&&holes.has(endpoints[0]))),"endpoint legal under actual line response");
  live[max]=(live[max]||0)+1;
 }
 ok(hist.format==="PRIMARY026-HISTORICAL-QUERY-SCHEDULE-PROPOSAL-V1"&&hist.prior_coverage_imported===false&&hist.prior_validity_inherited===false&&
    hist.completed_attempts_may_repeat_replies===true&&hist.regular_targets===70&&hist.hard_targets_excluded_from_queries===100,"history semantics");
 same(hist.entries.map(e=>e.index),regular,"history exact regular targets");
 same(meta(refs.history),t.historical_query_schedule,"history bytes");same(hist.prior_worker,meta(refs.oldWorker),"history worker binding");
 same(hist.prior_journal,t.previous_query_journal,"history journal provenance");same(hist.prior_worker,t.previous_query_worker,"history worker provenance");
 const expectedKeys=["index","x","completed_attempts","tried_replies","last_growth","prior_scan_position","current025_queries","current025_endpoint_retries_by_pass",
   "growth8_endpoint_replies_in025","growth8_endpoint_replies_cumulative","growth8_endpoint_debt","repeated_attempts"].sort();
 let attempts=0,repeats=0,distinct=0;const slots=new Set(),histogram={};
 for(const e of hist.entries){
  same(Object.keys(e).sort(),expectedKeys,"history schema");same(e.x,boards.get(e.index),"history actual board");
  ok(Number.isSafeInteger(e.completed_attempts)&&e.completed_attempts>=19&&e.completed_attempts<=27&&e.last_growth===8,"history attempts");
  ok(Number.isSafeInteger(e.prior_scan_position)&&e.prior_scan_position>=0&&e.prior_scan_position<104&&!slots.has(e.prior_scan_position),"prior unique scan slot");slots.add(e.prior_scan_position);
  same([...new Set(e.tried_replies)].sort((a,b)=>a-b),e.tried_replies,"unique historical replies");
  ok(e.tried_replies.length>0&&e.tried_replies.every(q=>Number.isSafeInteger(q)&&allowed.has(q)&&!e.x.includes(q)&&!beforeO.has(q)),"legal historical replies");
  ok(Number.isSafeInteger(e.repeated_attempts)&&e.repeated_attempts===e.completed_attempts-e.tried_replies.length,"repeat arithmetic");
  ok([8,9].includes(e.current025_queries)&&e.completed_attempts-e.current025_queries>=11&&e.completed_attempts-e.current025_queries<=18,"025 history range");
  const endpoints=[20,100].filter(q=>!e.x.includes(q)&&!beforeO.has(q));
  same(e.growth8_endpoint_debt,[],"no false endpoint debt");same(e.growth8_endpoint_replies_cumulative,endpoints,"cumulative endpoints");
  same(e.growth8_endpoint_replies_in025,endpoints,"025 endpoint completion");
  ok(e.current025_endpoint_retries_by_pass.length===2&&e.current025_endpoint_retries_by_pass.every(q=>q===null||endpoints.includes(q)),"025 repeated pass endpoints");
  attempts+=e.completed_attempts;repeats+=e.repeated_attempts;distinct+=e.tried_replies.length;histogram[e.completed_attempts]=(histogram[e.completed_attempts]||0)+1;
 }
 ok(attempts===1513&&repeats===402&&distinct===1111,"1513 attempts1111 distinct402 repeats");
 same(histogram,{"19":17,"20":5,"21":10,"22":14,"23":15,"24":2,"25":4,"26":2,"27":1},"history distribution");
 ok(hints.format==="PRIMARY025-FINDER-MASK-HINTS-V1"&&hints.hints_only===true&&hints.native_or_public_validity_inherited===false&&
    hints.current_Coverage_prior_imports===0&&hints.mask_count===1943&&hints.masks.length===1943,"hint premise");
 same([...new Set(hints.masks)].sort((a,b)=>a-b),hints.masks,"hint uniqueness");
 ok(hints.masks.every(v=>Number.isSafeInteger(v)&&v>=0&&v<2**25),"hint plane range");
 const hintSet=new Set(hints.masks);ok(oldHints.masks.length===1934&&oldHints.masks.every(v=>hintSet.has(v)),"nine new untrusted masks");
 same(hints.source_previous_hints,meta(refs.oldHints),"hint previous bytes");same(t.prior_finder_hints,hints.source_previous_hints,"target previous hints");
 same(t.original025,hints.source_original025,"untrusted mask origin metadata only");
 ok(u.bytes(refs.hints).length<32768&&u.bytes(refs.history).length<131072,"input byte caps");
 same(t.finder_seed,{base:1513,pass_stride:811},"changed seeds");
 same(t.endpoint_retry,{rule:"first_uncovered_visit_per_target_per_pass",replies_by_pass:[[20,100],[100,20]],growth:8,cap_per_pass:70},"once per endpoint pass");
 same(t.proposal_refresh,{prior_legal_endpoint_debt:0,prior_initial_hint_count:1934,current_hint_count:1943,new_masks_since_prior_initial:9,
   previous_finder_seeds:[8360,9171],finder_seeds_by_pass:[1513,2324],repeated_queries_explicit:true,per_target_per_pass:1,remaining_endpoint_debt:0},"explicit fresh search rationale");
 const b=a.query_bounds;
 const must={output_targets:170,regular_query_targets:70,query_passes:2,queries_per_pass:70,endpoint_only:true,endpoint_retry_queries_per_pass:70,
   endpoint_retry_once_per_target_per_pass:true,endpoint_retry_growth:8,endpoint_retry_count_committed_with_attempt:true,endpoint_retry_current_pass_only:true,
   hard_queries_disabled:true,hard_queries_per_pass:0,hard_queries_two_passes:0,hard_count_committed_with_attempt:true,history_events:140,
   current_journal_unique_target_pass:true,current_journal_prior_pass_only:true,historical_schedule_targets:70,historical_completed_attempts:1513,
   historical_distinct_reply_count:1111,historical_repeated_attempts:402,historical_attempts_may_repeat_replies:true,historical_attempt_min:19,
   historical_attempt_max:27,historical_counts_do_not_consume_current_journal:true,historical_schedule_bytes_cap:131072,historical_coverage_imported:false,
   prior_legal_endpoint_retry_debt:0,finder_hint_file_bytes_cap:32768,finder_hint_masks:1943,new_masks_since_prior_initial:9,native_seconds_per_query:1.5,
   public_check_seconds:3,worker_seconds:170,process_watchdog_seconds:210,process_group_rss_kib:245760,prepare_seconds:120,
   prepare_process_group_rss_kib:393216,process_log_bytes:262144,at_most_two_admissions_per_query:true,extra_interrupted_query_allowance_per_pass:1,
   maximum_rows:284,support_cap:4096,import_rows:0};
 for(const [k,v]of Object.entries(must))same(b[k],v,"query bound "+k);
 same(b.finder_seed,t.finder_seed,"authority seed");same(b.finder_seeds_by_pass,[1513,2324],"authority pass seeds");
 same(b.endpoint_retry_replies_by_pass,[[20,100],[100,20]],"authority reply rotations");same(b.hard_initial_growth_by_pass,[0,0],"authority hard growth");
 same(b.priority_targets,t.scan_order.slice(0,4),"authority priority");
 ok(2*(2*70+2)===284&&140*2048<2*1024*1024&&284*512<2*1024*1024&&284<4096,"conservative output arithmetic");
 const sourceMarkers=[
  '    imports = []','    limit_queries, seconds_per_query = 70, 1.5',
  '                    if index in HARD_TARGETS or index in endpoint_retry_seen:',
  '                assert len(endpoints) == 1 and index not in endpoint_retry_seen',
  '                endpoint_retry = True','                q = endpoints[0]',
  '                    growth = ENDPOINT_RETRY["growth"]',
  '        assert type(event["pass"]) is int and 1 <= event["pass"] < a.pass_number <= 2',
  '        assert slot not in history_slots','        assert event["endpoint_retry"] is True',
  '    assert len(history) <= 140','            stack.enter_context(r.deadline(170))',
  '            stack.enter_context(engine.limits(512))'
 ];
 for(const marker of sourceMarkers)ok(refs.worker.includes(marker),"source semantic marker "+marker);
 ok(refs.worker.split('FINDER_SEED["base"]+FINDER_SEED["pass_stride"]*(a.pass_number-1)').length-1===3,"exact seed formula sites");
 const segments=Object.fromEntries(unchanged.map(([name,raw])=>[name,meta(raw)]));
 return {format:"PRIMARY026-INDEPENDENT-CANDIDATE-INPUT-AUDIT-V1",pass:true,candidate_only:true,complete_source:false,
  ordinary_opening_complete:false,concrete_Lean_instance:false,source_acceptance:false,Python_or_native_execution:false,
  basis:a.basis_head,production_frozen_before_tests:true,runtime_inputs:29,inherited_dependencies:23,production_files:8,
  exact_port_groups:46,exact_port_replacements:63,port_groups_by_file:counts,unchanged_sensitive_segments:segments,
  accepted_primary_positions:60225,accepted008_external_premise:true,accepted_sources_revalidated_here:false,
  output_targets:170,regular_query_targets:70,held_out_hard_targets:100,regular_actual_live_max:live,
  historical_attempts:attempts,historical_distinct_replies:distinct,historical_repeated_attempts:repeats,
  legal_endpoint_debt:0,hint_masks:1943,additional_masks:9,seeds:[1513,2324],query_passes:2,queries_per_pass:70,
  hard_queries:0,current_history_events:140,maximum_candidate_rows:284,current_only_admission:true,prior_Coverage_imports:0,
  process_group_rss_kib:245760,prepare_rss_kib:393216,worker_seconds:170,watchdog_seconds:210,
  push_paths:pushes,original_endpoint_reads:0,raw_log_reads:0,workflow_launched:false,ref_changes:0};
}
