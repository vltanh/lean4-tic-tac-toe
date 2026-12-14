function testExceptional6Port(u,git,checkCode,pinRefs,raws,diffLines,encode,start,end){
"use strict";
if(start===undefined)start=0;if(end===undefined)end=null;
const clone=v=>JSON.parse(JSON.stringify(v)),meta=raw=>({...u.rawMeta(u.bytes(raw)),git_blob:git.gitBlob(u.bytes(raw))}),ok=u.ok,rows=[],cases=[];
const add=(name,expect,edit)=>cases.push({name,expect,edit});
const change=(m,file,a,b)=>{ok(m.r.production[file].split(a).length-1===1,"Exact mutation occurrence "+file+" "+a);m.r.production[file]=m.r.production[file].replace(a,b);};
add("positive","",()=>{});
add("scope_root_109_to108","Literal single-root",m=>m.spec.scope.roots[0].X6=108);
add("retimed_O5_20","Literal single-root",m=>m.spec.scope.roots[0].O5=20);
add("scope_53_reply41","Literal single-root",m=>m.spec.scope.counters[1].forced_reply_O8=41);
add("scope_other_reply43","Literal single-root",m=>m.spec.scope.counters[0].forced_reply_O8=43);
add("scope_missing_counter","Literal single-root",m=>m.spec.scope.counters.pop());
add("outer_rank111","Literal single-root",m=>m.spec.scope.max_start_remaining=111);
add("count_direct_only_bindings","Exact113/666/773",m=>m.spec.statistics.pure_bindings=107);
add("truncated_ordinary_count","Exact113/666/773",m=>m.spec.statistics.ordinary_root_fixtures=107);
add("wide_H6_claim","No wider scope",m=>m.spec.whole_H6_router_complete=true);
add("raised_RSS_cap","Exact245760 RSS cap",m=>change(m,"common.py","assert size<=245760,","assert size<=393216,"));
add("lowered_RSS_cap","Exact245760 RSS cap",m=>change(m,"common.py","assert size<=245760,","assert size<=131072,"));
add("domain_53_reply41","Exact domain declaration",m=>change(m,"domains.py","FORCED_REPLIES={1:41,2:43,3:41,4:41,5:41,6:41}","FORCED_REPLIES={1:41,2:41,3:41,4:41,5:41,6:41}"));
add("domain_other_reply43","Exact domain declaration",m=>change(m,"domains.py","FORCED_REPLIES={1:41,2:43,3:41,4:41,5:41,6:41}","FORCED_REPLIES={1:43,2:43,3:41,4:41,5:41,6:41}"));
add("wrong_counter_domain","Exact domain declaration",m=>change(m,"domains.py","COUNTERS=((0,27,1)","COUNTERS=((0,28,1)"));
add("pending_issue_global41","Exact sealed pending issue change",m=>change(m,"source.py","q==d.FORCED_REPLIES[f]","q==41"));
add("pending_step_global43","Exact pending step change",m=>change(m,"source.py","q==d.FORCED_REPLIES[forced_frame]","q==43"));
add("pending_child_board_unchecked","Exact sealed pending issue change",m=>change(m,"source.py","assert value.x==x|{a} and value.o==o|{q}","assert value.x==x|{a}"));
add("X_before_O_stop_removed","Exact pending step change",m=>change(m,"source.py",'xx=state.x|{xp};assert not d.won(xx),"X wins before the O reply"',"xx=state.x|{xp}"));
add("outer_rank_decrement_twice","Exact sealed pending issue change",m=>change(m,"source.py",'rank=0 if kind in ("OWIN","DRAW") else len(d.BOARD-x-o)','rank=0 if kind in ("OWIN","DRAW") else len(d.BOARD-x-o)-2'));
add("constructor_counter_count665","Exact constructor scope changes",m=>change(m,"source.py",'report["runtime_counter_H8_interfaces"]==666','report["runtime_counter_H8_interfaces"]==665'));
add("unissued_state_check_weakened","22 preserved methods",m=>change(m,"source.py","state.owner is self._owner and state in self._issued","state.owner is self._owner"));
add("native_53_reply41","Native exact counter",m=>change(m,"source_check.cpp","forced_replies{0,41,43,41,41,41,41}","forced_replies{0,41,41,41,41,41,41}"));
add("native_global_reply","Native exact counter",m=>change(m,"source_check.cpp",'require(q==forced_replies[f],"exact per-counter forced O8 reply")','require(q==41,"exact per-counter forced O8 reply")'));
add("native_wrong_excluded_callback","Native exact counter",m=>change(m,"source_check.cpp","p==27||p==53||p==93||p==105||p==106||p==108","p==27||p==54||p==93||p==105||p==106||p==108"));
add("native_truncated_matrix","Native exact counter",m=>change(m,"source_check.cpp","counter==666&&examined==3323","counter==666&&examined==3322"));
add("reply_mutation_probe_misses53","Required verifier contract",m=>change(m,"verify.py","pending=pending_states[2];future=futures[2]","pending=pending_states[1];future=futures[1]"));
add("guard_reply_mutation_no_change","Required verifier contract",m=>change(m,"verify.py","lambda:payload.__setitem__(1,41)","lambda:payload.__setitem__(1,43)"));
add("truncated_ordinary_scenarios","Required verifier contract",m=>change(m,"verify.py","assert len(scenarios)==773","assert len(scenarios)==107"));
add("truncated_pure_fullplays","Required verifier contract",m=>change(m,"verify.py","for token in range(1,38):","for token in range(1,32):"));
add("synthetic_cell112_corruption","Full-board synthetic literal",m=>change(m,"verify.py","106,108,110,112,113","106,108,110,41,113"));
add("aggregate_live_family_retained","Required verifier contract",m=>change(m,"verify.py","family.close();gc.collect();assert family._closed and family._stream is None","gc.collect();assert family._closed and family._stream is None"));
add("runtime_envelope_retained","Required verifier contract",m=>change(m,"verify.py","del pure,ordinary,rr;gc.collect()","del pure,ordinary;gc.collect()"));
add("default_closure42","Required verifier contract",m=>change(m,"verify.py","assert len(explicit_inputs)==42 and len(default_inputs)==43","assert len(explicit_inputs)==42 and len(default_inputs)==42"));
add("no_argument_default_not_exercised","Required verifier contract",m=>change(m,"verify.py","for argument,expected in ((out,explicit_inputs),(None,default_inputs)):","for argument,expected in ((out,explicit_inputs),):"));
add("lifetime_completion_flag_removed","Completion flags",m=>change(m,"common.py",',"phase_envelopes_released_after_validation")',")"));
add("SIGKILL_fallback_weakened","Exact process and OS lifetime port",m=>change(m,"driver.py","os.killpg(proc.pid,signal.SIGKILL)","os.killpg(proc.pid,signal.SIGTERM)"));
add("failed_phase_export_allowed","Failed phase cannot export complete",m=>change(m,"delivery.py",'x.get("returncode")==0 and x.get("failed",False) is False','x.get("returncode") in (0,1) and x.get("failed",False) is False'));
add("push_filter_omits_native","Exact push filters",m=>{const line=m.r.production["workflow.yml"].split("\n").find(v=>v.startsWith("      - '")&&v.includes("/source_check.cpp"));change(m,"workflow.yml",line+"\n","");});
add("unpinned_action","Pinned actions unchanged",m=>change(m,"workflow.yml","actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1","actions/checkout@main"));
add("workflow_counter_count665","Workflow counts",m=>change(m,"workflow.yml",'spec["statistics"]["counter_H8_interfaces"]==666','spec["statistics"]["counter_H8_interfaces"]==665'));
add("native_recurrence_changed","Unchanged native matching core",m=>{const p=Object.keys(m.spec.native_inputs).find(p=>p.endsWith("/check.cpp"));m.r.existing[p]+="\n// changed recurrence input\n";});
add("runtime_recurrence_changed","Unchanged optimized runtime recurrence",m=>{const p=Object.keys(m.spec.runtime_inputs).find(p=>p.endsWith("/three_round/verify.py"));m.r.existing[p]+="\n# changed recurrence input\n";});
add("prepared_policy_mask_changed","All prepared exact bytes",m=>{const lines=m.r.prepared["policies.jsonl"].trimEnd().split("\n"),row=JSON.parse(lines[0]);row[1][2][0]^=1;lines[0]=encode(row).trimEnd();m.r.prepared["policies.jsonl"]=lines.join("\n")+"\n";});
add("saved_native_selector_changed","Fresh native selection",m=>{const q=JSON.parse(m.r.native_selection);q.bindings[0].token=q.bindings[0].token===1?2:1;m.r.native_selection=encode(q);});
add("input_audit_local_count_changed","Fresh entire local/matching audit",m=>{const q=JSON.parse(m.r.input_audit);q.local_states++;m.r.input_audit=encode(q);});
add("local_game_trace_changed","All fresh local games",m=>{const q=JSON.parse(m.r.local_games);q[0].nodes++;m.r.local_games=encode(q);});
add("receiver_pure_steps2065","All complete fixtures",m=>m.expected.runtime.pure_fixture_steps=2065);
add("receiver_53_reply41","Receiver scope",m=>m.expected.scope.counters[1].forced_reply_O8=41);
add("stale_assembly_frame_roster","Exact assembly seven-frame selection port",m=>change(m,"assemble.py",'assert selection["frame_rows"]==[31,1,1,1,1,1,1] and selection["frame_bindings"]==[107,1,1,1,1,1,1]','assert selection["frame_rows"]==[38,41,37,1,1,1] and selection["frame_bindings"]==[111,112,113,1,1,1]'));
function rebind(m){
 const r=m.r,spec=m.spec,pp={};
 for(const[name,raw]of Object.entries(r.production))pp[name]={...pinRefs.production[name],...meta(raw)};
 for(const[path,raw]of Object.entries(r.existing)){
  spec.files[path]={...spec.files[path],...meta(raw)};
  for(const key of ["runtime_inputs","native_inputs"])if(spec[key][path])spec[key][path]={...spec[key][path],...meta(raw)};
  if(spec.theorem_input.path===path)spec.theorem_input={...spec.theorem_input,...meta(raw)};
 }
 for(const[path,p]of Object.entries(spec.code)){const q=pp[path.slice(spec.prefix.length+1)];spec.code[path]=q;spec.files[path]=q;}
 spec.candidate_input=pp["seeds/candidates.json"];spec.files[spec.candidate_input.path]=spec.candidate_input;
 r.authority=encode(spec);const ap={...pinRefs.authority,...meta(r.authority)};
 r.production["workflow.yml"]=r.production["workflow.yml"].replace(pinRefs.authority.sha256,ap.sha256);pp["workflow.yml"]={...pinRefs.production["workflow.yml"],...meta(r.production["workflow.yml"])};
 const freeze=JSON.parse(r.freeze);freeze.files=Object.fromEntries(Object.entries(pp).map(([name,p])=>[p.path,p]));freeze.files[ap.path]=ap;freeze.statistics=spec.statistics;r.freeze=encode(freeze);const fp={...pinRefs.freeze,...meta(r.freeze)};
 const port=JSON.parse(r.port);port.authority=ap;port.workflow=pp["workflow.yml"];port.production_freeze=fp;port.operations=port.operations.map(o=>({...o,production:pp[o.file],edits:diffLines(r.baseline[o.file],r.production[o.file])}));
 port.operation_groups=port.operations.reduce((s,o)=>s+o.edits.length,0);port.old_lines_replaced=port.operations.reduce((s,o)=>s+o.edits.reduce((a,e)=>a+e.old_lines.length,0),0);port.new_lines_inserted=port.operations.reduce((s,o)=>s+o.edits.reduce((a,e)=>a+e.new_lines.length,0),0);r.port=encode(port);
 m.expected.authority=ap;m.expected.initial_inputs=Object.fromEntries(Object.entries(spec.files).map(([p,v])=>[p,{bytes:v.bytes,sha256:v.sha256}]));m.expected.initial_inputs[ap.path]={bytes:ap.bytes,sha256:ap.sha256};r.expected=encode(m.expected);
 const map=(p,x)=>p&&p.git_blob?{...p,...meta(x)}:Object.fromEntries(Object.entries(p).map(([k,v])=>[k,map(v,x[k])]));
 return{r,pins:map(pinRefs,r)};
}
if(end===null)end=cases.length;ok(start>=0&&end<=cases.length&&start<=end,"Valid test range");
for(let i=start;i<end;i++){
 const c=cases[i],m={r:clone(raws),spec:JSON.parse(raws.authority),expected:JSON.parse(raws.expected)};c.edit(m);const{r,pins}=rebind(m);
 const marker="const PINS=",at=checkCode.indexOf(marker),stop=checkCode.indexOf(",SCOPE=",at);ok(at>=0&&stop>at,"Exact auditor rebind span");const code=checkCode.slice(0,at)+marker+JSON.stringify(pins)+checkCode.slice(stop);
 let result,error=null;try{result=eval("("+code+")")(u,git,r);}catch(e){error=String(e);}
 if(c.expect)ok(error!==null&&error.includes(c.expect),"Expected semantic rejection "+c.name+"; got "+error);
 else ok(error===null&&result.passed===true,"Positive exact control "+error);
 rows.push({index:i,name:c.name,passed:true,expected:c.expect||"PASS",observed:error||"PASS",metadata_and_exact_port_rebound:true});
}
return{format:"EXCEPTIONAL6-FOCUSED-PORT-TEST-BATCH-V1",start,end,total:cases.length,passed:rows.length,cases:rows,production_modified:false,native_execution_claimed:false,original_endpoint_reads:0};
}