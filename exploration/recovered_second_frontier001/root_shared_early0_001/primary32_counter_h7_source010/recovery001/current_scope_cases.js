async function runPrimary010CurrentScopeCases(indices,u,api,refs,auditRefs,state){
"use strict";
const names=["missing_current_residual_reference","extra_raw_reference","changed_current170_residual_bytes","already_read_source_binding","old_source009_workflow",
"native_sixth_root","native_missing_immediate_OWIN","native_middle_tie_uses_nonfirst_support","index_middle_tie_uses_nonfirst_support","public_wrong_second_support_witness",
"public_second_support_omitted","default_omits_current_residual","aggregate_omits_current_residual","runtime_missing_source_reply","aggregate_confuses_actual_and_finite_rank",
"changed_retained_policy_bytes","selection_middle_tie_uses_nonfirst_support"];
const values=[["string","1"],["boolean",true],["zero",0],["negative",-1],["fraction",1.5],["unsafe",Number.MAX_SAFE_INTEGER+1]];
for(const k of ["run_id","job_id","run_attempt"])for(const [n]of values)names.push("binding_"+k+"_"+n);
for(const k of ["run_id","job_id","run_attempt"])names.push("observed_"+k+"_string");
names.push("source009_native_overlap","source009_prepared_index_overlap","source009_selection_overlap");
u.ok(Array.isArray(indices)&&indices.length<=8&&indices.every(i=>Number.isInteger(i)&&i>=0&&i<names.length),"Bounded current-scope test indices");
state=state||{};const cache=state.cache||(state.cache={}),data=api.materialize(auditRefs,u),base=api.make(refs,u,data,{});
const bind=u.parse(refs.source_binding),OUT=bind.output,P=OUT.split("/runs/")[0],residualPath=P+"/residual170.json";
const baselinePacket=api.pack(base.files,u,refs,api.gzip,{cache}),results=[];
for(const index of indices){
 const files={...base.files},refs1={...refs},observed={...base.observed};let changedFiles=false,expected;
 function edit(name,f){const path=OUT+"/"+name,v=u.parse(files[path]);f(v);files[path]=u.encoded(v);changedFiles=true;}
 function binding(f){const b=u.parse(refs.source_binding);f(b);refs1.source_binding=u.encoded(b);}
 switch(index){
 case 0:delete refs1.residual;expected="Exact frozen raw references";break;
 case 1:refs1.unbound_extra="{}";expected="Exact frozen raw references";break;
 case 2:refs1.residual+=" ";expected="Frozen complete current170 residual";break;
 case 3:binding(b=>b.source_outputs_read=true);expected="Pre-output binding";break;
 case 4:binding(b=>b.source.workflow_path=b.source.workflow_path.replace("source010","source009"));expected="Frozen workflow and head shape";break;
 case 5:edit("native.json",v=>v.native.selected_positions=6);expected="Native receipt";break;
 case 6:edit("native.json",v=>v.native.actual_OWIN_deviations=549);expected="Native receipt";break;
 case 7:edit("native.json",v=>{v.native.bindings[2].token=2;v.native.bindings[2].reply=104;});expected="Native receipt";break;
 case 8:edit("index.json",v=>{v.bindings[2].token=2;v.bindings[2].reply=104;});expected="Exact independently reconstructed data";break;
 case 9:edit("public-000.json",v=>v.virtual_full_board_plays[1].source_index=191572);expected="Exact fixture start";break;
 case 10:edit("public-000.json",v=>v.virtual_full_board_plays.pop());expected="Every selected support fixture";break;
 case 11:edit("default_contract.json",v=>{u.ok(Object.hasOwn(v.proof_inputs,residualPath),"Fixture residual default premise");delete v.proof_inputs[residualPath];});expected="Real strict defaults";break;
 case 12:edit("verified.json",v=>{u.ok(Object.hasOwn(v.proof_inputs,residualPath),"Fixture residual receipt premise");delete v.proof_inputs[residualPath];});expected="Exact aggregate receipt";break;
 case 13:edit("runtime-000.json",v=>v.source_replies=4);expected="Runtime deterministic transcript";break;
 case 14:edit("verified.json",v=>v.max_reply_remaining=111);expected="Exact aggregate receipt";break;
 case 15:files[OUT+"/policies.jsonl"]+=" ";changedFiles=true;expected="Exact independently reconstructed data";break;
 case 16:edit("selection.json",v=>{v.native_selection.bindings[2].token=2;v.native_selection.bindings[2].reply=104;});expected="Fresh selection metadata";break;
 case 38:edit("native.json",v=>{v.native.bindings[0].index=121637;v.native.bindings[0].H8_index=113716;});expected="Native receipt";break;
 case 39:edit("index.json",v=>{v.bindings[0].index=121637;v.bindings[0].H8_index=113716;});expected="Exact independently reconstructed data";break;
 case 40:edit("selection.json",v=>{v.native_selection.bindings[0].index=121637;v.native_selection.bindings[0].H8_index=113716;});expected="Fresh selection metadata";break;
 default:
  if(index<35){const offset=index-17,k=["run_id","job_id","run_attempt"][Math.floor(offset/6)],value=values[offset%6][1];binding(b=>b.source[k]=value);expected="Numeric source identity";}
  else{const k=["run_id","job_id","run_attempt"][index-35];observed[k]=String(observed[k]);expected="Observed original source "+k;}
 }
 const packet=changedFiles?api.pack(files,u,refs,api.gzip,{cache}):baselinePacket;let error=null;
 try{api.consume(packet.transport,u,refs1,observed);}catch(e){error=String(e.message);}
 u.ok(error&&error.includes(expected),"Current scope rejection "+names[index]+": "+error);
 results.push({index,name:names[index],outcome:"REJECTED_AS_REQUIRED",error});
}
return{format:"PRIMARY010-CURRENT-SCOPE-SYNTHETIC-TESTS-V1",synthetic_only:true,original_source_outputs_read:false,
 source_execution_claimed:false,public_or_native_execution:false,production_schema_changed:false,cases:results,passed:results.length,total_catalog:names.length};
}