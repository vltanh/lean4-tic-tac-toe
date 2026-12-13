(function adaptH63100ProductionData(u,refs){
"use strict";
const PINS={"roots":{"bytes":91114,"sha256":"3008b460d3c6727128bcc4cbb71064fb5d5c24ddad861c4d4191663dd37cdd77","git_blob":"f8d2ac4a6e2a449ddc15763334c707de7732819a"},"routing":{"bytes":330092,"sha256":"c3149583d74c4f0dc02b35a4dca0e69371998aba4bb2d4d3e9f891e852496ed7","git_blob":"14fed53db95677ea38f58ae29809309f2e4d080e"},"geometry":{"bytes":8140,"sha256":"06fd4af80fa36a71e70e209adda799d95a6fc82c83fa2432f4f9745b286b74c1","git_blob":"172fab2d565fcc25c3f3e8592b99c398f7626ffb"},"interfaces":{"bytes":24316,"sha256":"5bf9b32d6cea715a8953dc708ba3de59842a145a0362b7c4244e3a294e67b2a8","git_blob":"4b824b3cc2631bb83d5e9b9b7d5d72d83cb2691e"},"fixtures":{"bytes":19092,"sha256":"1cae3a730c77995b5b24f1b6c7b522a0a7b8d08c95ffcd117516b5e8c61d3ea5","git_blob":"ab0dacd73c7d04f26ca3740e810c3820cb06d0ff"}}, EXPECTED={"roots3100.json":{"bytes":91114,"sha256":"3008b460d3c6727128bcc4cbb71064fb5d5c24ddad861c4d4191663dd37cdd77","git_blob":"f8d2ac4a6e2a449ddc15763334c707de7732819a"},"routing.json":{"bytes":330182,"sha256":"c46001634f77b9220fdb378da137a7099a73e0abae8c846d6560156206028845","git_blob":"5157a5d76e8e63d6f10f7b6865daff88cdbb8393"},"review/fixture_plan.json":{"bytes":19082,"sha256":"57dc321ccdf8acba405bbc975e5fa72a6ec330e74a48c0e160d8e6a06690806b","git_blob":"1e351141d289e468b57cfde2e99d2541e470f01a"},"review/expected_interfaces.json":{"bytes":24306,"sha256":"d6dca4436fb9b470e60c36f49e300637557cdec5b0ce4d2606860523c1c98f0d","git_blob":"da309b1d4af3b9c7041e439440a4f8d5796b828c"},"review/expected_geometry.json":{"bytes":2276,"sha256":"a551c52ed769267ae309ece7e98d81b5d21cb106e94c8d28eae23c7a1bb99603","git_blob":"912afd5947c251e11b86df93f128754a94c02bd0"}};
u.ok(u.same(Object.keys(refs).sort(),Object.keys(PINS).sort()),"exact plan data refs");
const p={};for(const[k,pin]of Object.entries(PINS)){u.checked(u.bytes(refs[k]),pin,1024*1024);p[k]=JSON.parse(refs[k]);}
const outputs={};
outputs["roots3100.json"]=refs.roots;
const rootPin=u.rawMeta(u.bytes(refs.roots));
const routing=p.routing;routing.format="O30-H6-3100-ROUTING-V1";routing.roots=rootPin;
outputs["routing.json"]=u.encoded(routing);
const routingPin=u.rawMeta(u.bytes(outputs["routing.json"]));
const fixtures=p.fixtures;fixtures.format="O30-H6-3100-FIXTURE-PLAN-V1";
outputs["review/fixture_plan.json"]=u.encoded(fixtures);
const interfaces=p.interfaces;interfaces.format="O30-H6-3100-INTERFACE-EXPECTATIONS-V1";
interfaces.fixture_plan=u.rawMeta(u.bytes(outputs["review/fixture_plan.json"]));interfaces.inputs.routing=routingPin;
outputs["review/expected_interfaces.json"]=u.encoded(interfaces);
const g=p.geometry;
const first={};for(const[k,v]of Object.entries(g.first_interface_by_role)){first[k]={H6_index:v.H6_index,x6:v.x6,X7_move:v.X7_move,H7_index:v.H7_index,local_H7_index:v.provider_H7_index};}
outputs["review/expected_geometry.json"]=u.encoded({
format:"O30-H6-3100-GEOMETRY-V1",
frame:{base_x:[0,1,60,120],before_o5:[4,31,33,62,91],selected_O6:30,global_base_x:[0,1,120],global_raw_positions:260130,local_pair_positions:6555,selected_H6_roots:3100},
runtime_H6_starts:g.runtime_H6_starts,runtime_X7_interfaces:g.runtime_X7_interfaces,
role_handoffs:g.role_handoffs,distinct_H7_children:g.distinct_H7_children,H6_after_O6_live_max:g.H6_after_O6_live_max,H7_live_max:g.H7_live_max,
forced_O6_starts:g.forced_O6_starts,forced_X7_children:g.forced_X7_interfaces,
all_earlier_terminals_checked:g.all_earlier_terminals_checked,all_legal_children_present:g.all_legal_children_present,all_provider_domains_disjoint:g.new_role_domain_disjoint,
routing:routingPin,root_transcript_sha256:g.root_transcript_sha256,interface_transcript_sha256:g.interface_transcript_sha256,transcript_columns:g.transcript_columns,
first_interface_by_role:first,outside_selected_pair_frame:6555-g.runtime_H6_starts,
hard_alternative_H6_index:131268,hard_alternative_disjoint:true,
completed_child_boundaries_required:["direct","primary","alternate","finite26","finite22","finite4","narrow","primary002"],
primary002_completed_boundary_pending:true,complete_controller:false,ordinary_opening_complete:false,concrete_Lean_instance:false});
for(const[k,raw]of Object.entries(outputs))u.checked(u.bytes(raw),EXPECTED[k],1024*1024);
return {outputs,audit:{
format:"O30-H6-3100-PRODUCTION-DATA-ADAPTATION-V1",input_pins:PINS,output_pins:EXPECTED,
runtime_H6_starts:3100,runtime_X7_interfaces:350300,finite_callbacks:11731,fixture_count:82,
geometry_and_interface_derivations_unchanged:true,changes_only_metadata_and_format:true,
new_native_or_public_execution:false,primary002_completed_boundary_pending:true,complete_controller:false,ordinary_opening_complete:false,concrete_Lean_instance:false}};
})