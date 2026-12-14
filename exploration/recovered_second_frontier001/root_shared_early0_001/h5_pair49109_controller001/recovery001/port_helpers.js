function portH5Pair49109Helpers(u,git,base){
"use strict";const PINS={"synthetic_fixture.js":{"bytes":22540,"git_blob":"5dc64f7894096a3377338e7baf9ae13b239f364d","path":"exploration/recovered_second_frontier001/root_shared_early0_001/h5_eight20_controller002/recovery001/synthetic_fixture.js","sha256":"5084755352c20397a02c979661c5019a53a7121253c67af8d4f17d1b6e4e0a80"},"focused_tests.js":{"bytes":22763,"git_blob":"ed5217fda8b248a00bf3765db214e2cfd46c6edf","path":"exploration/recovered_second_frontier001/root_shared_early0_001/h5_eight20_controller002/recovery001/focused_tests.js","sha256":"44c9fd57fb543556f86d7779a27be1bf1cb2fa1808621728dda3e7a3856da9a7"},"binding_tests.js":{"bytes":1435,"git_blob":"6d94bee08ff5ee791223dafac9bcc6e8679bf0e5","path":"exploration/recovered_second_frontier001/root_shared_early0_001/h5_eight20_controller002/recovery001/binding_tests.js","sha256":"9347a434b80bdf47c15381f000512491d636abb75606363a0dc1531f5170ac54"},"instantiate_tests.js":{"bytes":644,"git_blob":"679dae55b355df970da88c23d8f4d13de182b8cf","path":"exploration/recovered_second_frontier001/root_shared_early0_001/h5_eight20_controller002/recovery001/instantiate_tests.js","sha256":"4aee8e4b2f212e3f75bd8b5189b7544abba84c596cc2f5babce7b0918e99d834"}},ok=u.ok,files={},ops={};
for(const[n,p]of Object.entries(PINS)){ok(typeof base[n]==="string"&&git.gitBlob(base[n])===p.git_blob,"Exact helper baseline "+n);u.checked(u.bytes(base[n]),p);files[n]=base[n];ops[n]=[];}
function edit(n,old,next,label,countExpected){ok(old!==next,"Different helper edit");const count=files[n].split(old).length-1;ok(count>0&&(countExpected===undefined||count===countExpected),"Helper occurrence "+n+" "+label+" "+count);ops[n].push({label,old,replacement:next,count});files[n]=files[n].split(old).join(next);}
function block(n,start,end,next,label){const i=files[n].indexOf(start),j=files[n].indexOf(end,i+start.length);ok(i>=0&&j>i,"Helper block "+label);edit(n,files[n].slice(i,j),next,label,1);}
for(const n of Object.keys(files))for(const [s,t]of [["H5Eight20Lazy","H5Pair49109"],["H5EightLazy","H5Pair49109"],["h5_eight20_controller002","h5_pair49109_controller001"],["H5-EIGHT20-LAZY","H5-PAIR49109"],["H5_EIGHT20_LAZY_DURABLE","H5_PAIR49109_DURABLE"],["h5-eight20-lazy","h5-pair49109"]])if(files[n].includes(s))edit(n,s,t,"Namespace "+s);
const f="synthetic_fixture.js",t="focused_tests.js",n="binding_tests.js";
edit(f,'["o30","o30_3100","o30_362","o30_184","o30_52","o30_34","o30_20","narrow90","shared9"]','["o30","o30_3100","o30_184","o30_4","narrow90"]',"Five fixture providers",1);
edit(f,"{o30:337,o30_3100:391,o30_362:402,o30_184:451,o30_52:475,o30_34:500,o30_20:552,narrow90:37,shared9:55}","{o30:337,o30_3100:391,o30_184:451,o30_4:578,narrow90:37}","Accepted fixture boundary counts",1);
for(const file of [f,t])for(const [old,next,label]of [
 ['"all_static_constructors_checked":9','"all_static_constructors_checked":5',"Five static probes"],
 ['"H5_starts_checked":8,"role_handoffs_checked":54,"static_provider_constructors_checked":9,"callback_provider_constructions":9,"callback_provider_retirements":9','"H5_starts_checked":2,"role_handoffs_checked":10,"static_provider_constructors_checked":5,"callback_provider_constructions":5,"callback_provider_retirements":5',"Exact constructor units"],
 ["runtime_H5_starts:8","runtime_H5_starts:2","Two roots"],
 ["runtime_X6_interfaces:920","runtime_X6_interfaces:230","230 callbacks"],
 ["opaque_H6_payloads:920","opaque_H6_payloads:230","230 first opaque adoptions"],
 ["geometric_X7_interfaces:103960","geometric_X7_interfaces:25990","25990 next callbacks"],
 ["ordinary_fixture_count:392","ordinary_fixture_count:282","282 fixtures"],
 ["fixture_batches:22","fixture_batches:16","16 batches"],
 ["runtime_provider_constructions:9","runtime_provider_constructions:5","Five callback constructions"],
 ["runtime_provider_retirements:9","runtime_provider_retirements:5","Five retirements"],
 ["failed_explicit_provider_constructors_checked:9","failed_explicit_provider_constructors_checked:5","Five failed constructor probes"],
 ["outside_start_rejections:109","outside_start_rejections:115","115 outside roots"],
 ["mutations_rejected_before_public_access:102","mutations_rejected_before_public_access:41","41 scoped guards"],
 ["mutation_rejection_count:102","mutation_rejection_count:41","41 aggregate guards"],
 ["early_state_projections_checked:2","early_state_projections_checked:0","No early projections"],
 ['premature_DRAW_child_roles:["narrow90","shared9"]','premature_DRAW_child_roles:["narrow90"]',"Narrow draw guard"],
 ["premature_DRAW_projections_checked:3","premature_DRAW_projections_checked:1","One draw projection"]
 ])if(files[file].includes(old))edit(file,old,next,label);
for(const file of [f,n])for(const [old,next]of [[834,728],[859,747],[860,748],[861,749],[392,282],[920,230]]){
 const re=new RegExp("\\b"+old+"\\b","g");if(re.test(files[file])){const before=files[file];edit(file,before,before.replace(re,String(next)),"Exact helper scalar "+old+"→"+next,1);}
}
edit(f,"Object.keys(files).length===57","Object.keys(files).length===45","45 fixture files",1);
edit(n,"r.H5_roots===8","r.H5_roots===2","Two numeric-bound roots",1);
edit(n,"[14,19,54,69,74,79,89,114]","[49,109]","Exact numeric-bound scope",1);
edit(n,"r.original_files===57","r.original_files===45","45 numeric-bound files",1);
edit(t,"complete_compressed57_file26_phase_pipeline","complete_compressed45_file20_phase_pipeline","Complete control name",1);
edit(t,"[57,8,920,103960,392,22,26]","[45,2,230,25990,282,16,20]","Complete scope control",1);
edit(t,"[833,834,859,860,861]","[727,728,747,748,749]","Complete closure control",1);
edit(t,"226_DRAW_and166_fixed_OWIN_compressed_pipeline","256_DRAW_and26_fixed_OWIN_compressed_pipeline","Complete DRAW control name",1);
edit(t,"{DRAW:226,OWIN:166}","{DRAW:256,OWIN:26}","All eligible DRAWs",1);

edit(t,"r.ordinary_fixture_X_callbacks-r.ordinary_fixture_O_replies,226","r.ordinary_fixture_X_callbacks-r.ordinary_fixture_O_replies,256","One final X-only per256 DRAWs",1);
edit(t,"r.original_files===57","r.original_files===45","45 DRAW-control files",1);
edit(t,"Frozen392-fixture plan","Frozen282-fixture plan","Fixture rejection diagnostic",1);
edit(t,"Exact920 actual runtime handoffs","Exact230 actual runtime handoffs","Runtime rejection diagnostic");
edit(t,'["runtime_H5_starts",7]','["runtime_H5_starts",1]',"Incorrect single-root probe");
edit(t,'["runtime_X6_interfaces",919]','["runtime_X6_interfaces",229]',"Missing one first callback probe");
edit(t,"H620","H64","Four-H6 prerequisite");
edit(t,"o30_20","o30_4","Accepted four-H6 role");
edit(t,'["o30_184","o30_52","o30_34","o30_4"]','["o30_184","o30_4"]',"Reached supplemental provider ranks",1);
block(t,'for(const [h,x]of [[19,100],[79,20]])','add("invented_finite_route_rejected"', "", "Remove unreachable Shared9 overlap tests");
edit(t,"{H5_move:14,X6_move:2","{H5_move:49,X6_move:2","Local invented finite scope",1);
edit(t,"batch021","batch015","Final batch names");
edit(t,"fixtures021.json","fixtures015.json","Final batch file");
edit(t,"v.fixture_H5_move=89","v.fixture_H5_move=49","Other actual root in final batch",1);
edit(t,'["primary005","primary006","primary007","primary008","primary009","primary010"]','["primary006","primary011"]',"Reached later primary fixtures",1);
block(t,'for(const projection of ["canonical","xy"])','add("fixture_outer_rank_semantics_changed"', "", "Remove zero reachable early-prefix test setups");
edit(t,'["mutations_rejected_before_public_access",101]','["mutations_rejected_before_public_access",40]',"Missing one scoped state guard",1);
edit(t,'["outside_start_rejections",108]','["outside_start_rejections",114]',"Missing one outside root",1);
edit(t,"Exact102 pre-public mutations","Exact41 pre-public mutations","Guard rejection diagnostic");
edit(t,"default861","default749","Default count names");
edit(t,"v.default_proof_inputs=860","v.default_proof_inputs=748","Incomplete default boundary",1);
edit(t,"managed_phase26_missing","managed_phase20_missing","Twenty phase scope",1);
edit(t,"Twenty-six successful isolated phases","Twenty successful isolated phases","Phase rejection diagnostic",1);
edit(t,"rebound_lazy_dependency_format_rejected","rebound_pair_dependency_format_rejected","Retained accepted premise tag control",1);
for(const [file,raw]of Object.entries(files)){
 ok(!raw.includes("H5-EIGHT20-LAZY")&&!raw.includes("h5_eight20_controller002"),"No prior helper namespace");
 if(file==="synthetic_fixture.js")new Function(raw+";return {make:makeH5Pair49109Fixture,pack:packH5Pair49109Fixture};");
 else eval("("+raw+")");
}
return{files,port:{format:"H5-PAIR49109-HELPER-PORT-V1",baseline:PINS,operations:ops,groups:Object.values(ops).reduce((n,a)=>n+a.length,0),literal_replacements:Object.values(ops).flat().reduce((n,a)=>n+a.count,0),synthetic_only:true,no_actual_source_outputs:true}};
}