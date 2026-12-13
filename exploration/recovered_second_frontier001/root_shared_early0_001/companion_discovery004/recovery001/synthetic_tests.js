function testCompanion004Candidates(make,check,u){
"use strict";
const results=[];
const get=(f,name)=>u.parse(u.utf8decode(u.b64decode(f.decoded.bundle.members[name].base64)));
function put(f,name,value){const bytes=u.bytes(u.encoded(value)),b=f.decoded.bundle;b.members[name]={...u.rawMeta(bytes),base64:u.b64encode(bytes)};const n=Object.values(b.members).reduce((s,p)=>s+p.bytes,0);b.member_bytes=n;f.decoded.header.member_bytes=n;f.decoded.header.members=Object.keys(b.members).length;}
function test(name,complete,mutate,expect){const f=make(u,complete);if(mutate)mutate(f);let result,error=null;try{result=check(f.decoded,u,f.observed);}catch(e){error=String(e.message||e);}const pass=expect==="reject"?!!error:!error&&result.classification===expect&&result.source_completion_accepted===false&&result.native_or_public_certificate_replay===false;if(!pass)throw Error(name+": "+(error||JSON.stringify(result)));results.push({name,expected:expect,pass:true,...(error?{rejection:error}:{classification:result.classification})});}
test("synthetic_complete_shape_only",true,null,"complete_candidate_book");
test("synthetic_partial_all109_missing",false,null,"diagnostic_partial");
test("changed_O40_frame",true,f=>{const v=get(f,"h9/candidates.json");v.frame.before_o=v.frame.before_o.map(x=>x===40?41:x);put(f,"h9/candidates.json",v);},"reject");
test("unknown_indices_used_as_cells",false,f=>{const v=get(f,"partial_child.json");v.node.unknown=Array.from({length:109},(_,i)=>i);put(f,"partial_child.json",v);},"reject");
test("one_missing_claimed_complete_child",true,f=>{const v=get(f,"partial_child.json");delete v.node.book["2"];put(f,"partial_child.json",v);},"reject");
test("unlisted_flat_support",true,f=>{const v=get(f,"partial_child.json");v.node.book["2"][1]=[1,[0,0,0,0,0]];put(f,"partial_child.json",v);},"reject");
test("reply_equals_actual_X9",true,f=>{const v=get(f,"partial_child.json");v.node.book["2"][0]=2;put(f,"partial_child.json",v);},"reject");
test("changed_nested_O8_reply",true,f=>{const v=get(f,"finite_candidates.json");v.entries[0].node.book["34"][0]=41;put(f,"finite_candidates.json",v);},"reject");
test("false_OWIN_at_forced34",true,f=>{const v=get(f,"finite_candidates.json");v.entries[0].node.book["34"]=[34,"OWIN"];put(f,"finite_candidates.json",v);},"reject");
test("wrong_parent_index",true,f=>{const v=get(f,"finite_candidates.json");v.entries[0].index=4023;put(f,"finite_candidates.json",v);},"reject");
test("partial_promoted_to_entry",false,f=>{const v=get(f,"finite_candidates.json"),other=make(u,true);v.entries=get(other,"finite_candidates.json").entries;put(f,"finite_candidates.json",v);},"reject");
test("failed_process_is_diagnostic",true,f=>{const v=get(f,"driver_report.json");v.processes[3].returncode=1;put(f,"driver_report.json",v);},"diagnostic_partial");
test("unreaped_final_process_is_diagnostic",true,f=>{const v=get(f,"driver_report.json");v.processes[3].all_children_stopped=false;f.decoded.bundle.all_children_stopped=false;put(f,"driver_report.json",v);},"diagnostic_partial");
test("failed_source_job_is_diagnostic",true,f=>{f.observed.conclusion="failure";},"diagnostic_partial");
test("changed_observed_identity",true,f=>{f.observed.job_id++;},"reject");
test("changed_input_pin",true,f=>{const v=get(f,"build.json");v.inputs.sha256="0".repeat(64);put(f,"build.json",v);},"reject");
test("missing_required_member_is_diagnostic",true,f=>{delete f.decoded.bundle.members["h9-3.log"];const b=f.decoded.bundle;b.member_bytes=Object.values(b.members).reduce((s,p)=>s+p.bytes,0);f.decoded.header.member_bytes=b.member_bytes;f.decoded.header.members=Object.keys(b.members).length;},"diagnostic_partial");
test("budget_boundary_positive_commit",true,f=>{const v=get(f,"h9/report.json");v.budget_stopped=true;v.positive_queries_this_pass=1;put(f,"h9/report.json",v);},"complete_candidate_book");
test("unexplained_positive_count",true,f=>{const v=get(f,"h9/report.json");v.positive_queries_this_pass=1;put(f,"h9/report.json",v);},"reject");
return{format:"COMPANION-DISCOVERY004-CONSUMER-SYNTHETIC-TESTS-V1",passed:results.length,total:results.length,synthetic_only:true,transport_authentication_assumed:true,native_or_public_certificate_replay:false,source_completion_accepted:false,fixture_note:"Shape-only zero masks are intentional; these fixtures assert metadata behavior and never assert valid game certificates.",results};
}