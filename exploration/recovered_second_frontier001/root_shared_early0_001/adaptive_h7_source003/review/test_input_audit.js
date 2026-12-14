function testAdaptiveH7Source003Inputs(u,git,auditRaw,pins,refs,expected,start,end,setupOnly,progress){
"use strict";setupOnly=setupOnly===true;const py=eval("("+refs.serializer+")"),clone=x=>JSON.parse(JSON.stringify(x));
const cases=[
{name:"unchanged_positive",positive:true},
{name:"literal_X_before_O_removed",key:"code/source.py",before:"xx=state.x|{xp};assert not d.won(xx)",after:"xx=state.x|{xp}",error:"Exact accepted-framework code port source.py"},
{name:"issued_identity_and_seal_removed",key:"code/source.py",before:'        assert state.policy is policy and self._fingerprint(state)==digest,"Issued state was modified"',after:"        pass",error:"Exact accepted-framework code port source.py"},
{name:"DRAW_full_board_guard_removed",key:"code/source.py",before:"            assert xx|state.o==d.BOARD and len(xx)==63 and len(state.o)==62",after:"            assert len(xx)>0",error:"Exact accepted-framework code port source.py"},
{name:"donor_first_fit_stop_removed",key:"code/assemble.py",before:"selected=token;break",after:"selected=token",error:"Exact accepted-framework code port assemble.py"},
{name:"residual_validation_skipped",key:"code/common.py",before:"    residual_boundary(spec)",after:"    pass",error:"Exact accepted-framework code port common.py"},
{name:"default_constructor_count_stale10",key:"code/verify.py",before:'assert dict(probes)=={label+"_"+kind:len(d.INDICES)',after:'assert dict(probes)=={label+"_"+kind:10',error:"Exact accepted-framework code port verify.py"},
{name:"native_wrong_entry_reply",key:"code/source_check.cpp",before:"need(root.q==32",after:"need(root.q==34",error:"Exact accepted-framework code port source_check.cpp"},
{name:"RSS_cap_increased",key:"code/common.py",before:"assert size<=245760",after:"assert size<=300000",error:"Exact accepted-framework code port common.py"},
{name:"failed_driver_export_admitted",key:"code/delivery.py",before:'assert stopped["failed"] is False and stopped["complete_source"] is True',after:'assert stopped["complete_source"] is True',error:"Exact accepted-framework code port delivery.py"},
{name:"one_adaptive_callback_missing",key:"input/candidate_input",json:true,change:v=>{delete v.entries[0].node.book["34"][1].book["2"];},error:"Exact candidate data from fresh-model records"},
{name:"forced_O8_wrong",key:"input/candidate_input",json:true,change:v=>{v.entries[0].node.book["34"][0]=104;},error:"Exact candidate data from fresh-model records"},
{name:"O9_occupied_reply",key:"input/candidate_input",json:true,change:v=>{v.entries[0].node.book["34"][1].book["2"][0]=34;},error:"Exact candidate data from fresh-model records"},
{name:"accepted_previous_root_substituted",key:"input/candidate_input",json:true,change:v=>{v.literal_indices[0]=52621;v.entries[0].index=52621;},error:"Exact candidate data from fresh-model records"},
{name:"compact_seed_selector_changed",key:"input/seed",json:true,change:v=>{v.roots[0].selectors[0][1]=v.roots[0].selectors[0][1]===1?2:1;},error:"Exact frozen shared seed"},
{name:"previous_source_validity_inherited",key:"input/seed",json:true,change:v=>{v.accepted_previous_exclusion.source_validity_inherited=true;},error:"Exact exclusion metadata"},
{name:"default_closure_stale46",key:"production_freeze",json:true,change:v=>{v.closure.default=46;},error:"Exact closure"},
{name:"constructor_probe_count_stale10",key:"production_freeze",json:true,change:v=>{v.scope.constructor_counters_per_kind_per_constructor=10;},error:"Exact frozen operational scope"},
{name:"numeric_key_policy_serialization_wrong",key:"prepared/policies",rawChange:s=>s.trimEnd().split("\n").map(x=>u.encoded(JSON.parse(x))).join(""),error:"Exact prepared policies/index/native input"},
{name:"finite_callback_count_stale2200",key:"model",json:true,change:v=>{v.statistics.callbacks=2200;},error:"Exact finite statistics"},
{name:"residual_target_count_stale158",key:"input/residual",json:true,change:v=>{v.target_count=158;},error:"Exact residual137 counts"},
{name:"residual_hard_partition_changed",key:"input/residual",json:true,change:v=>{const a=v.frame.variables.indexOf(20),b=v.frame.variables.indexOf(19);[v.frame.variables[a],v.frame.variables[b]]=[v.frame.variables[b],v.frame.variables[a]];},error:"Fresh full residual partition"},
{name:"donor_priority_order_changed",key:"input/library",json:true,change:v=>{[v.rows[0],v.rows[1]]=[v.rows[1],v.rows[0]];},error:"Exact86 donor library"},
{name:"strict_numeric_key_serializer_control",serializer:true},
{"name":"native_literal_roster_stale","key":"code/source_check.cpp","before":"IDS={121673,122097","after":"IDS={121674,122097","error":"Native literal root roster"},
{"name":"native_root_node_limits_stale10_20","key":"code/source_check.cpp","before":"int nr=read_int(input,5,5),nn=read_int(input,10,10);","after":"int nr=read_int(input,10,10),nn=read_int(input,20,20);","error":"Native root/node input bounds"},
{"name":"native_global_census_stale","key":"code/source_check.cpp","before":"total.nodes==10&&total.callbacks==1100&&total.pure==545&&total.owin==550","after":"total.nodes==20&&total.callbacks==2200&&total.pure==1090&&total.owin==1100","error":"Native global census"},
{"name":"native_reported_root_count_stale10","key":"code/source_check.cpp","before":"\\\"root_count\\\":5,","after":"\\\"root_count\\\":10,","error":"Native emitted root count"},
{"name":"normalized_shape_tag_changed","key":"prepared/normalized","before":"ADAPTIVE_H7_FINITE_V1","after":"ADAPTIVE_H7_FINITE_V2","error":"Normalized native shape tag and dimensions"},
{"name":"transport_file_count_stale32","key":"code/delivery.py","before":"\"max_files\":48","after":"\"max_files\":32","error":"Exact transport byte and count caps"}
];
u.ok(Number.isInteger(start)&&Number.isInteger(end)&&start>=0&&end<=cases.length&&start<end,"Bounded audit-control range");
const out=[],needle=JSON.stringify(pins);u.ok(auditRaw.split(needle).length===2,"Single input identity table");
for(let i=start;i<end;i++){
 const c=cases[i];let row;
 if(c.serializer){u.ok(py({"2":0,"10":0})==='{"10":0,"2":0}\n',"Strict Python numeric-string order");let rejects=0;for(const x of [NaN,1.5,-0,"\u00e9"]){try{py(x);}catch(e){rejects++;}}u.ok(rejects===4,"Non-ASCII/non-exact numeric values rejected");row={ordinal:i,name:c.name,pass:true,positive:true,invalid_serializer_inputs_rejected:4,setup_only:setupOnly};}
 else{
  const rr={...refs},pp=clone(pins);let rehashed=false;
  if(c.key){let value=rr[c.key];if(c.json){const o=JSON.parse(value);c.change(o);value=py(o);}else if(c.rawChange)value=c.rawChange(value);else{u.ok(value.split(c.before).length-1===1,"Unique mutation setup "+c.name);value=value.replace(c.before,c.after);}u.ok(value!==rr[c.key],"Actual changed input "+c.name);rr[c.key]=value;pp[c.key]={...pp[c.key],...u.rawMeta(u.bytes(value)),git_blob:git.gitBlob(value)};rehashed=true;}
  if(setupOnly)row={ordinal:i,name:c.name,pass:true,setup_only:true,metadata_rehashed:rehashed};
  else{const testAudit=auditRaw.replace(needle,JSON.stringify(pp));let result,error;try{result=eval("("+testAudit+")")(u,git,rr);}catch(e){error=String(e);}
   if(c.positive){u.ok(!error&&u.same(result,expected),"Unchanged audit positive");row={ordinal:i,name:c.name,pass:true,positive:true,result_sha256:u.sha(u.bytes(u.encoded(result)))};}
   else{u.ok(error&&error.includes(c.error),"Targeted structural rejection "+c.name+" got "+error);row={ordinal:i,name:c.name,pass:true,positive:false,input:c.key,metadata_rehashed:rehashed,rejection:error};}
  }
 }
 out.push(row);if(progress)progress(row);
}
return{format:"ADAPTIVE-H7-SOURCE003-PRODUCER-CONTROL-SHARD-V1",start,end,total_cases:cases.length,cases:out,pass:out.length,setup_only:setupOnly,source_production_modified:false,source_admission:false};
}
