function testExceptional5Producer(u,git,checker,refs){
"use strict";
const ok=u.ok,encode=eval("("+refs.serializer+")"),cases=[];
function row(name,change){cases.push({name,change});}
function json(r,key,change){const v=u.parse(r[key]);change(v);r[key]=encode(v);}
function text(r,group,key,a,b){ok(r[group][key].includes(a),"Negative seam exists: "+a);r[group][key]=r[group][key].replace(a,b);}
row("canonical_H5_changed",r=>json(r,"authority",v=>v.scope.roots[0].H5=90));
row("canonical_O5_retimed",r=>json(r,"authority",v=>v.scope.roots[0].O5=20));
row("canonical_O6_retimed",r=>json(r,"authority",v=>v.scope.roots[0].reply_O6=30));
row("root9_replaced",r=>json(r,"authority",v=>v.scope.roots[0].X6=32));
row("parent_completion_falsely_enabled",r=>json(r,"authority",v=>v.whole_H6_router_complete=true));
row("counter_context_retagged",r=>json(r,"authority",v=>v.scope.counters[0].frame=4));
row("counter_callback_changed",r=>json(r,"authority",v=>v.scope.counters[1].initial_X7=37));
row("forced_reply_changed",r=>json(r,"authority",v=>v.scope.counters[2].forced_reply_O8=42));
row("default_closure_reduced",r=>json(r,"authority",v=>v.expected_closures.default=42));
row("candidate_validity_inherited",r=>{const v=u.parse(r.production["seeds/candidates.json"]);v.no_original_validity_inherited=false;r.production["seeds/candidates.json"]=encode(v);});
row("direct_support_order_changed",r=>{const v=u.parse(r.production["seeds/candidates.json"]);[v.frames[0].supports[0],v.frames[0].supports[1]]=[v.frames[0].supports[1],v.frames[0].supports[0]];r.production["seeds/candidates.json"]=encode(v);});
row("forced_support_cross_context",r=>{const v=u.parse(r.production["seeds/candidates.json"]);v.frames[3].supports=v.frames[4].supports;r.production["seeds/candidates.json"]=encode(v);});
row("ordinary_X_before_O_guard_removed",r=>text(r,"production","source.py",'xx=state.x|{xp};assert not d.won(xx),"X wins before the O reply"','xx=state.x|{xp}'));
row("start_selector_type_broadened",r=>text(r,"production","source.py","type(payload) is int and payload in range(d.ROOT_COUNT)","isinstance(payload,int) and payload in range(d.ROOT_COUNT)"));
row("pending_board_context_bypassed",r=>text(r,"production","source.py","f=d.pending_frame(x,o)","f=3"));
row("forced_future_identity_changed",r=>text(r,"production","source.py","return q,self._ordinary(value)","return q,self._ordinary(self._virtual(value.x,value.o,value.kind,value.policy))"));
row("actual_rank_decreased_early",r=>text(r,"production","source.py",'rank=0 if kind in ("OWIN","DRAW") else len(d.BOARD-x-o)','rank=0 if kind in ("OWIN","DRAW") else len(d.BOARD-x-o)-2'));
row("RSS_cap_raised",r=>text(r,"production","common.py","size<=245760","size<=262144"));
row("fullplay_virtual_count_reduced",r=>text(r,"production","verify.py",'sum(v["virtual_steps"] for v in pure_plays)==6661','sum(v["virtual_steps"] for v in pure_plays)==6605'));
row("cross_counter_guard_removed",r=>text(r,"production","verify.py",'"pending_other_counter_issued_future_replacement",',""));
row("constructor_lifetime_flag_removed",r=>text(r,"production","common.py",'"failed_constructor_probe_disposal_checked",',""));
row("live_family_aggregate_cleanup_removed",r=>text(r,"production","verify.py","family.close();gc.collect();assert family._closed and family._stream is None","assert not family._closed"));
row("receipt_envelope_release_removed",r=>text(r,"production","verify.py","del pure,ordinary,rr;gc.collect()","pass"));
row("native_counter_scope_narrowed",r=>text(r,"production","source_check.cpp","(f==0&&(p==37||p==118))","(f==0&&p==37)"));
row("native_binding_total_changed",r=>text(r,"production","source_check.cpp","bindings_total=339","bindings_total=338"));
row("prepared_first_selected_witness_substituted",r=>{const v=u.parse(r.prepared["index.json"]);v.row_witnesses[2].cell=79;v.row_witnesses[2].index=v.scope.frames[0].variables.indexOf(79);r.prepared["index.json"]=encode(v);});
row("prepared_forced_token_crossed",r=>{const v=u.parse(r.prepared["index.json"]);v.bindings.find(x=>x.frame===3).token=118;r.prepared["index.json"]=encode(v);});
row("receiver_counter_record_root_changed",r=>json(r,"expected",v=>v.runtime.counter_H8_records[0][0]=1));
row("receiver_counter_count_reduced",r=>json(r,"expected",v=>v.runtime.runtime_counter_H8_interfaces=111));
row("workflow_authority_binding_changed",r=>text(r,"production","workflow.yml","AUTHORITY_SHA256: ","AUTHORITY_SHA256: 0"));
row("workflow_source_path_filter_removed",r=>{const line=r.production["workflow.yml"].split("\n").find(x=>x.startsWith("      - '")&&x.endsWith("/source.py'"));ok(!!line,"Source trigger exists");r.production["workflow.yml"]=r.production["workflow.yml"].replace(line+"\n","");});
row("inherited_exact_recurrence_changed",r=>text(r,"existing","ordinary-5x5x5/last4_early104_guards/runtime.py","return recursive(edges)","return True"));
row("local_audit_recurrence_bypassed",r=>{r.deriver_inputs.local=r.deriver_inputs.local.replace("result=solve(edges)","result=true");});
row("candidate_prefix_provenance_rewritten",r=>{const v=u.parse(r.deriver_inputs.direct9);v.actual_O5=30;r.deriver_inputs.direct9=encode(v);});
row("exact_port_operation_removed",r=>json(r,"port",v=>v.operations.pop()));
row("freeze_budget_identity_changed",r=>json(r,"freeze",v=>v.resource_cap_kib=393216));
const rejected=[];
for(const test of cases){
 const r=JSON.parse(JSON.stringify(refs));test.change(r);let error=null;
 try{checker(u,git,r);}catch(e){error=String(e.message||e);}
 ok(error!==null,"Protected artifact substitution accepted: "+test.name);
 rejected.push({name:test.name,rejected:true,scope:"immutable_input_substitution",error:error.slice(0,160)});
}
const positives=[
 [{2:2,10:10},'{"10":10,"2":2}\n'],
 [{a:{"2":[true,null,-7],"10":"\\\""}},'{"a":{"10":"\\\\\\\"","2":[true,null,-7]}}\n'],
 [[0,1,125], "[0,1,125]\n"],
 [u.parse('{"2":2,"10":10}'),'{"10":10,"2":2}\n']
];
for(const[v,want]of positives)ok(encode(v)===want,"Exact ASCII serializer positive");
const badValues=[NaN,Infinity,1.5,-0,"\u00e9",undefined];
for(const v of badValues){let failed=false;try{encode(v);}catch(e){failed=true;}ok(failed,"Invalid exact serializer input");}
return{format:"EXCEPTIONAL5-PRODUCER-STATIC-TESTS-V1",negative_substitutions_rejected:rejected.length,rejected,serializer_positive_cases:positives.length,serializer_invalid_inputs_rejected:badValues.length,
 runtime_or_native_execution:false,ordinary_source_accepted:false,original_endpoint_reads:0,production_unchanged:true,
 limitation:"These tests reject substitutions for frozen artifacts; the32 executable guards and all ordinary/pure fullplays still require the fresh source workflow."};
}